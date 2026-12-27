require "json"
require "./gpu_timings"
require "./render_target"

module Garnet::Graphics
  # Per-shader/material draw & triangle breakdown within a single render pass.
  record MaterialBucket,
    name : String,
    draws : Int32,
    instances : Int32,
    triangles : Int64 do
    def to_json_any : JSON::Any
      JSON::Any.new({
        "name"      => JSON::Any.new(name),
        "draws"     => JSON::Any.new(draws.to_i64),
        "instances" => JSON::Any.new(instances.to_i64),
        "triangles" => JSON::Any.new(triangles),
      })
    end
  end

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
    gpu_milliseconds : Float64? = nil,
    vertex_gpu_milliseconds : Float64? = nil,
    fragment_gpu_milliseconds : Float64? = nil,
    samples_passed : Int64? = nil,
    primitives_generated : Int64? = nil,
    materials : Array(MaterialBucket) = EMPTY_MATERIALS,
    allocated_bytes : Int64 = 0_i64,
    gpu_start_ns : Int64? = nil do
    EMPTY_MATERIALS = [] of MaterialBucket

    def with_gpu(milliseconds : Float64) : self
      self.class.new(name, width, height, msaa, format, draws, instances, triangles, cpu_milliseconds,
        milliseconds, vertex_gpu_milliseconds, fragment_gpu_milliseconds, samples_passed,
        primitives_generated, materials, allocated_bytes, gpu_start_ns)
    end

    def with_gpu(timing : GPUPassTiming) : self
      self.class.new(name, width, height, msaa, format, draws, instances, triangles, cpu_milliseconds,
        timing.milliseconds, timing.vertex_milliseconds, timing.fragment_milliseconds,
        timing.samples_passed, timing.primitives_generated, materials, allocated_bytes, timing.start_ns)
    end

    # Estimated overdraw multiplier (`samples_passed / (width * height * msaa)`),
    # or `nil` when fragment sample counts or target dimensions are unavailable.
    def overdraw : Float64?
      samples = samples_passed || return
      return if width <= 0 || height <= 0
      pixels = width.to_f64 * height.to_f64 * {msaa, 1}.max
      return if pixels <= 0.0
      (samples.to_f64 / pixels).round(2)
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
      if vtx = vertex_gpu_milliseconds
        fields["vertex_gpu_milliseconds"] = JSON::Any.new(vtx.round(4))
      end
      if frag = fragment_gpu_milliseconds
        fields["fragment_gpu_milliseconds"] = JSON::Any.new(frag.round(4))
      end
      if samples = samples_passed
        fields["samples_passed"] = JSON::Any.new(samples)
      end
      if prims = primitives_generated
        fields["primitives_generated"] = JSON::Any.new(prims)
      end
      if od = overdraw
        fields["overdraw"] = JSON::Any.new(od)
      end
      unless materials.empty?
        fields["materials"] = JSON::Any.new(materials.map(&.to_json_any))
      end
      if allocated_bytes > 0
        fields["allocated_kb"] = JSON::Any.new((allocated_bytes / 1024.0).round(2))
      end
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
    passes : Array(RenderPassDump),
    vram_bytes : Int64 = 0_i64 do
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
    # Resident GPU video memory in bytes reported by the renderer on the
    # latest finished frame (0 when unavailable).
    property vram_bytes : Int64 = 0_i64

    @recording = false
    @frame_started : Time::Instant? = nil
    @passes = [] of RenderPassDump
    @finished = [] of RenderPassDump
    @gpu_matched = [] of Bool
    @latest_cpu = 0.0
    @latest_gpu : Float64? = nil
    @latest_dump : FrameDump? = nil
    @batches = DrawBatch3D::Pool.new
    @pass_alloc_stack = [] of Int64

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
      @pass_alloc_stack.clear
    end

    # Tracks nested pass allocations so parent passes (e.g. `scene` invoking
    # `shadow`) record self-allocated bytes without double-counting child passes.
    def push_pass_alloc : Int64
      @pass_alloc_stack << 0_i64
      GC.stats.total_bytes.to_i64
    end

    def pop_pass_alloc(start_bytes : Int64) : Int64
      total = (GC.stats.total_bytes.to_i64 - start_bytes).clamp(0_i64, Int64::MAX)
      child_bytes = @pass_alloc_stack.pop? || 0_i64
      unless @pass_alloc_stack.empty?
        @pass_alloc_stack[@pass_alloc_stack.size - 1] += total
      end
      (total - child_bytes).clamp(0_i64, Int64::MAX)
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
      coalesce_2d_passes(@passes)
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
      @latest_dump ||= FrameDump.new(@latest_frame, @backend, @latest_cpu, @latest_gpu, @finished.dup, @vram_bytes)
    end

    # Draw, instance and triangle counts of *frame*, like `.stats_for_3d`
    # but batching through a pool this profiler keeps, so it doesn't
    # allocate once the pool has grown.
    def stats_3d(frame : Frame3D) : Tuple(Int32, Int32, Int64)
      batches = DrawBatch3D.collect(frame, @batches, depth_only: frame.output.depth?)
      instances = 0
      triangles = 0_i64
      batches.each do |batch|
        count = batch.size
        instances += count
        triangles += (batch.draw.mesh.indices.size // 3).to_i64 * count
      end
      {batches.size, instances, triangles}
    end

    # Collects draw/instance/triangle totals and a per-material/shader bucket
    # breakdown for *frame* using the profiler's pooled batch list.
    def stats_3d_detailed(frame : Frame3D) : Tuple(Int32, Int32, Int64, Array(MaterialBucket))
      depth_only = frame.output.depth?
      batches = DrawBatch3D.collect(frame, @batches, depth_only: depth_only)
      instances = 0
      triangles = 0_i64
      by_mat = Hash(String, Tuple(Int32, Int32, Int64)).new
      batches.each do |batch|
        count = batch.size
        tris = (batch.draw.mesh.indices.size // 3).to_i64 * count
        instances += count
        triangles += tris
        label = material_bucket_name(batch.draw.material, depth_only)
        if prev = by_mat[label]?
          by_mat[label] = {prev[0] + 1, prev[1] + count, prev[2] + tris}
        else
          by_mat[label] = {1, count, tris}
        end
      end
      buckets = by_mat.map { |name, (d, inst, tr)| MaterialBucket.new(name, d, inst, tr) }
      buckets.sort_by! { |bucket| -bucket.triangles }
      buckets.truncate(0, 12) if buckets.size > 12
      {batches.size, instances, triangles, buckets}
    end

    private def material_bucket_name(material : Material3D, depth_only : Bool) : String
      return "shadow_depth" if depth_only
      if prog = material.program
        return prog.class.name.split("::").last.underscore
      end
      if material.reads_scene_depth?
        "pbr.depth_read"
      elsif material.alpha.translucent?
        "pbr.translucent"
      elsif material.alpha.cutout?
        "pbr.alpha_cutout"
      elsif material.unlit?
        "unlit"
      elsif material.double_sided?
        "pbr.double_sided"
      else
        "pbr.standard"
      end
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
      if label = frame.profile_label
        return label
      end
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
      return unless timings
      _, reported = timings.snapshot
      return if reported.empty?
      matched = @gpu_matched
      matched.clear
      reported.size.times { matched << false }
      match_reported_passes(passes, reported, matched)
      append_unmatched_gpu_passes(passes, reported, matched)
      reported.sum(&.milliseconds)
    end

    private def match_reported_passes(passes : Array(RenderPassDump), reported : Array(GPUPassTiming),
                                      matched : Array(Bool)) : Nil
      passes.size.times do |index|
        pass = passes.unsafe_fetch(index)
        reported.each_with_index do |timing, slot|
          next if matched.unsafe_fetch(slot) || timing.name != pass.name
          matched[slot] = true
          passes[index] = pass.with_gpu(timing)
          break
        end
      end
    end

    private def append_unmatched_gpu_passes(passes : Array(RenderPassDump), reported : Array(GPUPassTiming),
                                            matched : Array(Bool)) : Nil
      reported.each_with_index do |extra, slot|
        next if matched.unsafe_fetch(slot)
        parent = parent_pass_for(passes, extra.name)
        passes << RenderPassDump.new(
          extra.name,
          parent.try(&.width) || 0,
          parent.try(&.height) || 0,
          parent.try(&.msaa) || 1,
          parent.try(&.format) || "internal",
          0, 0, extra.primitives_generated || 0_i64, 0.0,
          extra.milliseconds,
          extra.vertex_milliseconds,
          extra.fragment_milliseconds,
          extra.samples_passed,
          extra.primitives_generated,
          gpu_start_ns: extra.start_ns,
        )
      end
    end

    private def parent_pass_for(passes : Array(RenderPassDump), name : String) : RenderPassDump?
      if dot = name.index('.')
        prefix = name[0, dot]
        return passes.find { |pass| pass.name == prefix }
      end
      if name == "ssao" || name == "edges" || name == "outline"
        return passes.find { |pass| pass.name == "scene" }
      end
      nil
    end

    # Combines repeated internal 2D/UI sub-passes (such as nested rounded-clip
    # or offscreen mask layers) into one summary pass per name so the Profiler
    # shows one clean `2d` or `editor.ui` row with accurate total cost.
    private def coalesce_2d_passes(passes : Array(RenderPassDump)) : Nil
      return if passes.size < 2
      two_d = 0
      editor_ui = 0
      passes.each do |pass|
        two_d += 1 if pass.name == "2d"
        editor_ui += 1 if pass.name == "editor.ui"
      end
      return if two_d < 2 && editor_ui < 2
      merged = [] of RenderPassDump
      positions = {} of String => Int32
      passes.each do |pass|
        if (pass.name == "2d" || pass.name == "editor.ui") && (pos = positions[pass.name]?)
          merged[pos] = combine_pass_dumps(merged[pos], pass)
        else
          positions[pass.name] = merged.size if pass.name == "2d" || pass.name == "editor.ui"
          merged << pass
        end
      end
      return if merged.size == passes.size
      passes.clear
      passes.concat(merged)
    end

    private def combine_pass_dumps(left : RenderPassDump, right : RenderPassDump) : RenderPassDump
      gpu = sum_opt_f64(left.gpu_milliseconds, right.gpu_milliseconds)
      vtx = sum_opt_f64(left.vertex_gpu_milliseconds, right.vertex_gpu_milliseconds)
      frag = sum_opt_f64(left.fragment_gpu_milliseconds, right.fragment_gpu_milliseconds)
      samples = sum_opt_i64(left.samples_passed, right.samples_passed)
      prims = sum_opt_i64(left.primitives_generated, right.primitives_generated)
      RenderPassDump.new(
        left.name,
        {left.width, right.width}.max,
        {left.height, right.height}.max,
        {left.msaa, right.msaa}.max,
        left.format == "internal" ? right.format : left.format,
        left.draws + right.draws,
        left.instances + right.instances,
        left.triangles + right.triangles,
        left.cpu_milliseconds + right.cpu_milliseconds,
        gpu, vtx, frag, samples, prims,
        left.materials.empty? ? right.materials : left.materials,
        left.allocated_bytes + right.allocated_bytes,
      )
    end

    private def sum_opt_f64(left : Float64?, right : Float64?) : Float64?
      return left + right if left && right
      left || right
    end

    private def sum_opt_i64(left : Int64?, right : Int64?) : Int64?
      return left + right if left && right
      left || right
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
