require "garnet-jobs"

module Garnet::Graphics
  # Returns the key under which renderer caches and the residency ledger
  # store *object*: its address with every bit inverted, like bdwgc's
  # `HIDE_POINTER`.
  #
  # `object_id` is the object's address, and Boehm scans `Hash` and `Array`
  # storage conservatively, so a raw `object_id` key looks like a pointer and
  # keeps the object alive. That made every cache `WeakRef` effectively
  # strong: `collect` and `auto_collect` freed nothing, and on iPhone the heap
  # grew until jetsam killed the app. The inverted value never points into
  # the heap. Use it wherever a long-lived table is keyed by object identity
  # and the object should stay collectable.
  def self.cache_key(object : Reference) : UInt64
    {% if flag?(:wasm32) %}
      # On wasm32 the complement of an address is often another plausible
      # heap address. Keep both 32-bit halves at or above 0xF0000000, where
      # the web build's heap never reaches.
      address = object.object_id
      (((address >> 4) | 0xF000_0000_u64) << 32) | (address & 0xF_u64) | 0xF000_0000_u64
    {% else %}
      ~object.object_id
    {% end %}
  end

  # Cache ownership accounting; published native references and render results
  # retain their own lifetimes outside this ledger.
  class Residency
    alias Key = Tuple(UInt8, UInt64)
    record Entry, bytes : Int64, revision : UInt64
    getter bytes = 0_i64
    getter limit : Int64
    getter evictions = 0_u64
    @revision = 0_u64
    @entries = {} of Key => Entry

    DEFAULT_LIMIT = {% if flag?(:ios) || flag?(:android) || flag?(:wasm32) %}
                      256_i64 * 1024 * 1024
                    {% else %}
                      2048_i64 * 1024 * 1024
                    {% end %}

    def initialize(@limit = DEFAULT_LIMIT)
      raise ArgumentError.new("Invalid resident cache budget") if limit < 0
    end

    def limit=(value : Int64)
      raise ArgumentError.new("Invalid resident cache budget") if value < 0
      @limit = value
    end

    def touch(key : Key, size : Int64)
      raise ArgumentError.new("Invalid resident allocation size") if size < 0
      @bytes -= @entries[key]?.try(&.bytes) || 0_i64
      @revision += 1
      @entries[key] = Entry.new(size, @revision)
      @bytes += size
    end

    def remove(key : Key)
      @bytes -= @entries.delete(key).try(&.bytes) || 0_i64
    end

    # Returns the bytes recorded for *key*, or 0.
    def bytes_of(key : Key) : Int64
      @entries[key]?.try(&.bytes) || 0_i64
    end

    def trim(&block : Key ->)
      return if bytes <= limit
      @entries.to_a.sort_by(&.[1].revision).each do |(key, entry)|
        break if bytes <= limit
        block.call(key)
        remove(key)
        @evictions += 1
      end
    end

    def clear
      @entries.clear
      @bytes = 0_i64
    end
  end

  module ResidentCache
    # A resource whose GPU copy `#release` can free.
    alias ReleaseTarget = TextureResource | Stream(Float32) | Stream(UInt32)

    @__auto_collect_interval : Time::Span? = 2.seconds
    @__last_auto_collect : Time::Instant? = nil
    @__auto_collect_pending = false
    # Explicit releases: `incoming` is filled from any thread; `present`
    # moves it to `in_flight` when it starts and releases `ready` (moved
    # there by the previous present) once the GPU has finished.
    @__release_lock = Thread::Mutex.new
    @__release_incoming = [] of Tuple(UInt8, UInt64, ReleaseTarget)
    @__release_in_flight = [] of Tuple(UInt8, UInt64, ReleaseTarget)
    @__release_ready = [] of Tuple(UInt8, UInt64, ReleaseTarget)
    @__released_bytes = 0_i64

    # Releases the GPU copy of *texture* (or a mesh's or stream's buffers)
    # deterministically instead of waiting for the garbage collector to clear
    # the cache's `WeakRef`.
    #
    # Call it when the game is done with the resource, typically from an
    # ECS `on_remove` observer. It is thread-safe and returns at once: the
    # GPU copy is freed by a later `present`, after a whole frame has been
    # presented since the call and the GPU has finished with it (OpenGL waits
    # with `glFinish`; Metal and Vulkan complete each submission before
    # `present` returns). The resource may still be drawn by frames already
    # in flight, but not by frames built after the call: drawing it again
    # uploads a new copy. Freed bytes are reported to `GCRuntime.note_native`.
    #
    # `auto_collect` stays as the backstop for resources nobody releases.
    def release(texture : Texture) : Nil
      release(texture.resource)
    end

    # :ditto:
    def release(resource : TextureResource) : Nil
      enqueue_release(0_u8, resource)
    end

    # :ditto:
    def release(stream : Stream(Float32)) : Nil
      enqueue_release(1_u8, stream)
    end

    # :ditto:
    def release(stream : Stream(UInt32)) : Nil
      enqueue_release(2_u8, stream)
    end

    # :ditto:
    def release(mesh : Mesh) : Nil
      release(mesh.positions)
      release(mesh.uvs)
      release(mesh.indices)
    end

    # Returns the number of releases not yet performed.
    def pending_releases : Int32
      @__release_lock.synchronize { @__release_incoming.size } + @__release_in_flight.size + @__release_ready.size
    end

    # Returns the total bytes freed through `#release`.
    def released_bytes : Int64
      @__released_bytes
    end

    private def enqueue_release(kind : UInt8, value : ReleaseTarget) : Nil
      entry = {kind, Graphics.cache_key(value), value}
      @__release_lock.synchronize { @__release_incoming << entry }
    end

    # Wraps a presentation, which must only return once the GPU has finished
    # every submission made so far.
    private def release_cycle(&) : Nil
      started = @__release_lock.synchronize do
        taken = @__release_incoming
        @__release_incoming = @__release_in_flight
        taken
      end
      @__release_in_flight = started
      yield
      # Release what the previous present started with; keep this present's
      # batch until the next one has completed too.
      due = @__release_ready
      @__release_ready = @__release_in_flight
      @__release_in_flight = due
      perform_releases(due) unless due.empty?
    end

    # Performs releases that have survived a whole present. Called on the
    # owner thread.
    private def perform_releases(entries : Array(Tuple(UInt8, UInt64, ReleaseTarget))) : Nil
      finish_cache_release
      bytes = 0_i64
      entries.each do |(kind, key, _value)|
        residency_key = {kind, key}
        size = resource_residency.bytes_of(residency_key)
        released = case kind
                   when 0
                     @textures.delete(key).try { |entry| release_cached_texture(entry.native); true } ||
                       release_untracked_texture(_value)
                   when 1
                     @floats.delete(key).try { |entry| discard_cached_buffer(entry.handle); true }
                   when 2
                     @indices.delete(key).try { |entry| discard_cached_buffer(entry.handle); true }
                   end
        if released
          resource_residency.remove(residency_key)
          bytes += size
        end
      end
      entries.clear
      @__released_bytes += bytes
      GCRuntime.note_native(bytes)
    end

    # Releases the remaining queued releases at close.
    private def drop_releases : Nil
      @__release_lock.synchronize { @__release_incoming.clear }
      @__release_in_flight.clear
      @__release_ready.clear
    end

    # How often `present` sweeps cache entries whose source mesh, stream or
    # texture has been garbage collected, releasing their GPU copies.
    #
    # Removing content from a scene is then enough to free its GPU memory; games
    # no longer need to call `collect` themselves. Each sweep costs what
    # `collect` costs (OpenGL waits for the GPU first). Set to `nil` to sweep
    # only when `collect` is called explicitly. Defaults to two seconds.
    def auto_collect_interval : Time::Span?
      @__auto_collect_interval
    end

    # :ditto:
    def auto_collect_interval=(interval : Time::Span?) : Time::Span?
      if interval && interval < Time::Span.zero
        raise ArgumentError.new("Automatic collection interval cannot be negative")
      end
      @__auto_collect_interval = interval
    end

    # Sweeps dead cache entries when the automatic interval has elapsed.
    # Renderers call this after presenting a frame. If presentation happens
    # inside an active `render_scope` (such as `with_frame_targets`), the
    # sweep is deferred until the outermost scope exits.
    private def auto_collect : Nil
      return if @closed
      if render_storage_active?
        @__auto_collect_pending = true
        return
      end
      @__auto_collect_pending = false
      interval = @__auto_collect_interval || return
      now = Time.instant
      last = @__last_auto_collect
      unless last
        @__last_auto_collect = now
        return
      end
      return if now - last < interval
      @__last_auto_collect = now
      collect_automatic
    end

    private def collect_automatic : Nil
      collect
    end

    private def release_untracked_texture(value : ReleaseTarget) : Bool
      false
    end

    private def resource_residency : Residency
      @__resource_residency ||= Residency.new
    end

    def cached_resource_bytes : Int64
      resource_residency.bytes
    end

    def resident_cache_budget : Int64
      resource_residency.limit
    end

    def cache_evictions : UInt64
      resource_residency.evictions
    end

    def resident_cache_budget=(bytes : Int64)
      check
      raise Error.new("Cannot change cache budget inside rendering") if render_storage_active?
      resource_residency.limit = bytes
      trim_resident_storage
    end

    private def cache_texture(resource : TextureResource)
      resource_residency.touch({0_u8, Graphics.cache_key(resource)}, resource.gpu_bytes)
      trim_resident_storage unless render_storage_active?
    end

    # GPU allocation footprint recorded for a cached vertex/index stream.
    # Backends with page-aligned buffer allocations (such as Metal) override
    # this so small buffers cannot silently outgrow the residency budget.
    private def stream_gpu_bytes(logical_bytes : Int64) : Int64
      logical_bytes
    end

    private def release_ephemeral_mesh(mesh : Mesh) : Nil
      release(mesh)
    end

    private def cache_stream(stream : Stream(T)) forall T
      kind = {% if T == Float32 %} 1_u8 {% else %} 2_u8 {% end %}
      resource_residency.touch({kind, Graphics.cache_key(stream)}, stream_gpu_bytes(stream.size.to_i64 * sizeof(T)))
    end

    private def forget_stream(stream : Stream(T)) forall T
      kind = {% if T == Float32 %} 1_u8 {% else %} 2_u8 {% end %}
      resource_residency.remove({kind, Graphics.cache_key(stream)})
    end

    private def trim_resident_storage : Nil
      return if @closed
      if @__auto_collect_pending && !render_storage_active?
        auto_collect
      end
      return if resource_residency.bytes <= resource_residency.limit
      finish_cache_release
      resource_residency.trim do |(kind, key)|
        case kind
        when 0
          # Dropping cache ownership must not invalidate a caller's prepared
          # native texture, which remains a separately retained reference.
          @textures.delete(key)
        when 1
          @floats.delete(key).try { |entry| discard_cached_buffer(entry.handle) }
        when 2
          @indices.delete(key).try { |entry| discard_cached_buffer(entry.handle) }
        end
      end
    end
  end
end
