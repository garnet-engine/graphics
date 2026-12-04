require "json"
require "./gpu_timings"
require "./render_target"

module Garnet::Graphics
  # Structural and timing metrics for one render pass inside a `FrameDump`.
  record RenderPassDump,
    name : String,
    width : Int32,
    height : Int32,
    msaa : Int32,
    format : String,
    draws : Int32,
    instances : Int32,
    triangles : Int64,
    cpu_milliseconds : Float64,
    gpu_milliseconds : Float64? = nil do
    def with_gpu(milliseconds : Float64) : self
      self.class.new(name, width, height, msaa, format, draws, instances, triangles, cpu_milliseconds, milliseconds)
    end

    def to_json_any : JSON::Any
      fields = {
        "name"             => JSON::Any.new(name),
        "width"            => JSON::Any.new(width.to_i64),
        "height"           => JSON::Any.new(height.to_i64),
        "msaa"             => JSON::Any.new(msaa.to_i64),
        "format"           => JSON::Any.new(format),
        "draws"            => JSON::Any.new(draws.to_i64),
        "instances"        => JSON::Any.new(instances.to_i64),
        "triangles"        => JSON::Any.new(triangles),
        "cpu_milliseconds" => JSON::Any.new(cpu_milliseconds.round(4)),
        "gpu_milliseconds" => gpu_milliseconds.try { |value| JSON::Any.new(value.round(4)) } || JSON::Any.new(nil),
      }
      JSON::Any.new(fields)
    end
  end

  # Structured per-pass snapshot of one rendered frame, emitted by
  # `DrawingRenderer#frame_profiler` and `GARNET_RENDER_DUMP`.
  record FrameDump,
    frame : UInt64,
    backend : String,
    total_cpu_milliseconds : Float64,
    total_gpu_milliseconds : Float64?,
    passes : Array(RenderPassDump) do
    VERSION = 1

    def total_draws : Int32
      passes.sum(&.draws)
    end

    def total_instances : Int32
      passes.sum(&.instances)
    end

    def total_triangles : Int64
      passes.sum(&.triangles)
    end

    def to_json_any : JSON::Any
      JSON::Any.new({
        "version"                => JSON::Any.new(VERSION.to_i64),
        "frame"                  => JSON::Any.new(frame.to_i64),
        "backend"                => JSON::Any.new(backend),
        "total_cpu_milliseconds" => JSON::Any.new(total_cpu_milliseconds.round(4)),
        "total_gpu_milliseconds" => total_gpu_milliseconds.try { |value| JSON::Any.new(value.round(4)) } || JSON::Any.new(nil),
        "totals"                 => JSON::Any.new({
          "passes"    => JSON::Any.new(passes.size.to_i64),
          "draws"     => JSON::Any.new(total_draws.to_i64),
          "instances" => JSON::Any.new(total_instances.to_i64),
          "triangles" => JSON::Any.new(total_triangles),
        }),
        "passes" => JSON::Any.new(passes.map(&.to_json_any)),
      })
    end

    def to_json : String
      to_json_any.to_pretty_json + "\n"
    end

    def to_json(json : JSON::Builder) : Nil
      to_json_any.to_json(json)
    end
  end

  # Collects per-pass draw/instance/triangle counts, render-target dimensions,
  # CPU timings and (when supported by the backend) GPU timestamp timings for
  # every top-level `DrawingRenderer#render` call.
  #
  # Recording is inactive (zero overhead) unless `#enabled=` is set or
  # `GARNET_RENDER_DUMP` is set in the environment. When `#dump_path` is set,
  # each completed frame atomically writes its JSON dump to that path.
  #
  # Recording doesn't allocate once its buffers have grown to a frame's
  # passes: the passes of the frame being recorded and of the latest
  # finished frame live in two arrays that swap, and GPU timings are merged
  # in place. Read the latest frame with `#latest_frame`, `#each_latest_pass`,
  # `#latest_cpu_milliseconds` and `#latest_gpu_milliseconds`, which don't
  # allocate either; `#latest` builds a `FrameDump` copy on demand (once per
  # frame). Writing `#dump_path` files allocates.
  class FrameProfiler
    DUMP_ENV = "GARNET_RENDER_DUMP"

    property? enabled : Bool = false
    property dump_path : String?
    getter backend : String
    # How many frames have finished.
    getter frames : UInt64 = 0_u64
    # The latest finished frame's number, or 0 before the first (and after
    # `#clear`).
    getter latest_frame : UInt64 = 0_u64

    @recording = false
    @frame_started : Time::Instant? = nil
    @passes = [] of RenderPassDump
    @finished = [] of RenderPassDump
    @gpu_matched = [] of Bool
    @latest_cpu = 0.0
    @latest_gpu : Float64? = nil
    @latest_dump : FrameDump? = nil
    @batches = DrawBatch3D::Pool.new

    def initialize(@backend : String = "unknown", @dump_path : String? = ENV[DUMP_ENV]?.try(&.presence))
    end

    def active? : Bool
      @enabled || !@dump_path.nil?
    end

    def recording? : Bool
      @recording
    end

    def begin_frame : Nil
      return unless active?
      @recording = true
      @frame_started = Time.instant
      @passes.clear
    end

    def record_pass(pass : RenderPassDump) : Nil
      return unless @recording
      @passes << pass
    end

    # Finishes the frame begun by `#begin_frame`, merging *gpu_timings*'
    # latest passes by name. Returns whether a frame was recorded.
    def end_frame(gpu_timings : GPUTimings? = nil) : Bool
      return false unless @recording
      @recording = false
      started = @frame_started
      elapsed_ms = started ? (Time.instant - started).total_milliseconds : @passes.sum(&.cpu_milliseconds)
      @latest_gpu = merge_gpu_timings(@passes, gpu_timings)
      @latest_cpu = elapsed_ms
      @passes, @finished = @finished, @passes
      @passes.clear
      @frames += 1
      @latest_frame = @frames
      @latest_dump = nil
      if path = @dump_path
        write_dump(path, latest || return true)
      end
      true
    end

    # Yields each pass of the latest finished frame, in submission order,
    # followed by backend-internal passes only GPU timestamps reported.
    def each_latest_pass(& : RenderPassDump ->) : Nil
      @finished.each { |pass| yield pass } if @latest_frame > 0
    end

    # The latest finished frame's CPU time, in milliseconds.
    def latest_cpu_milliseconds : Float64
      @latest_cpu
    end

    # The latest finished frame's GPU time, or `nil` without GPU timings.
    def latest_gpu_milliseconds : Float64?
      @latest_gpu
    end

    # A snapshot of the latest finished frame, or `nil` before the first.
    # Built on the first call after each frame.
    def latest : FrameDump?
      return if @latest_frame == 0
      @latest_dump ||= FrameDump.new(@latest_frame, @backend, @latest_cpu, @latest_gpu, @finished.dup)
    end

    # Draw, instance and triangle counts of *frame*, like `.stats_for_3d`
    # but batching through a pool this profiler keeps, so it doesn't
    # allocate once the pool has grown.
    def stats_3d(frame : Frame3D) : Tuple(Int32, Int32, Int64)
      batches = DrawBatch3D.collect(frame, @batches)
      instances = 0
      triangles = 0_i64
      batches.each do |batch|
        count = batch.size
        instances += count
        triangles += (batch.draw.mesh.indices.size // 3).to_i64 * count
      end
      {batches.size, instances, triangles}
    end

    # Forgets the latest frame (`#latest` returns `nil` until the next one).
    def clear : Nil
      @latest_frame = 0_u64
      @latest_dump = nil
      @passes.clear
      @finished.clear
    end

    def self.format_name(format : ColorFormat) : String
      format.hdr? ? "rgba16f" : "rgba8"
    end

    def self.stats_for_3d(frame : Frame3D) : Tuple(Int32, Int32, Int64)
      batches = DrawBatch3D.collect(frame)
      instances = 0
      triangles = 0_i64
      batches.each do |batch|
        count = batch.size
        instances += count
        triangles += (batch.draw.mesh.indices.size // 3).to_i64 * count
      end
      {batches.size, instances, triangles}
    end

    def self.stats_for_2d(draws : Enumerable(Draw)) : Tuple(Int32, Int32, Int64)
      count = 0
      triangles = 0_i64
      draws.each do |draw|
        count += 1
        triangles += (draw.mesh.indices.size // 3).to_i64
      end
      {count, count, triangles}
    end

    def self.pass_name_for_3d(frame : Frame3D, hint : String? = nil) : String
      return hint if hint
      case frame.output
      when Output3D::Depth then "depth"
      when Output3D::Mask  then "mask"
      else                      "scene"
      end
    end

    # Fills in *passes*' GPU times from *timings* in place, matching names
    # in order, and appends backend-internal subpasses (such as `ssao` or
    # `edges`) that only GPU timestamps reported, so the total matches
    # `GPUTimings#total_milliseconds`. Returns that total, or `nil`.
    private def merge_gpu_timings(passes : Array(RenderPassDump), timings : GPUTimings?) : Float64?
      return if timings.nil? || timings.latest.empty?
      reported = timings.latest
      matched = @gpu_matched
      matched.clear
      reported.size.times { matched << false }
      passes.size.times do |index|
        pass = passes.unsafe_fetch(index)
        reported.each_with_index do |timing, slot|
          next if matched.unsafe_fetch(slot) || timing.name != pass.name
          matched[slot] = true
          passes[index] = pass.with_gpu(timing.milliseconds)
          break
        end
      end
      reported.each_with_index do |extra, slot|
        next if matched.unsafe_fetch(slot)
        passes << RenderPassDump.new(extra.name, 0, 0, 1, "internal", 0, 0, 0_i64, 0.0, extra.milliseconds)
      end
      timings.total_milliseconds
    end

    private def write_dump(path : String, dump : FrameDump) : Nil
      dir = File.dirname(path)
      Dir.mkdir_p(dir) unless dir.empty? || dir == "."
      tmp = "#{path}.tmp.#{Process.pid}"
      File.write(tmp, dump.to_json)
      File.rename(tmp, path)
    rescue ex
      File.delete(tmp) if tmp && File.exists?(tmp)
      raise ex
    end
  end
end
