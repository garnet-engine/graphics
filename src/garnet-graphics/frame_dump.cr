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
  class FrameProfiler
    DUMP_ENV = "GARNET_RENDER_DUMP"

    property? enabled : Bool = false
    property dump_path : String?
    getter backend : String
    getter latest : FrameDump? = nil
    getter frames : UInt64 = 0_u64

    @recording = false
    @frame_started : Time::Instant? = nil
    @passes = [] of RenderPassDump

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
      @passes = [] of RenderPassDump
    end

    def record_pass(pass : RenderPassDump) : Nil
      return unless @recording
      @passes << pass
    end

    def end_frame(gpu_timings : GPUTimings? = nil) : FrameDump?
      return unless @recording
      @recording = false
      started = @frame_started
      elapsed_ms = started ? (Time.instant - started).total_milliseconds : @passes.sum(&.cpu_milliseconds)
      merged, total_gpu = merge_gpu_timings(@passes, gpu_timings)
      @frames += 1
      dump = FrameDump.new(@frames, @backend, elapsed_ms, total_gpu, merged)
      @latest = dump
      if path = @dump_path
        write_dump(path, dump)
      end
      dump
    end

    def clear : Nil
      @latest = nil
      @passes.clear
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

    private def merge_gpu_timings(passes : Array(RenderPassDump), timings : GPUTimings?) : Tuple(Array(RenderPassDump), Float64?)
      return {passes, nil} if timings.nil? || timings.latest.empty?
      remaining = timings.latest.dup
      merged = passes.map do |pass|
        if idx = remaining.index(&.name.==(pass.name))
          matched = remaining.delete_at(idx)
          pass.with_gpu(matched.milliseconds)
        else
          pass
        end
      end
      # Include backend-internal subpasses (such as `ssao` or `edges`) reported
      # by GPU timestamps so the total matches `GPUTimings#total_milliseconds`.
      remaining.each do |extra|
        merged << RenderPassDump.new(extra.name, 0, 0, 1, "internal", 0, 0, 0_i64, 0.0, extra.milliseconds)
      end
      {merged, timings.total_milliseconds}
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
