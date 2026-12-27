module Garnet::Graphics
  # How long one render pass (or sub-pass) took on the GPU, plus optional
  # calibrated wall-clock start timestamp (`start_ns`, in monotonic CPU ticks)
  # and hardware stage/fragment/primitive counters when the backend supports them.
  record GPUPassTiming,
    name : String,
    milliseconds : Float64,
    vertex_milliseconds : Float64? = nil,
    fragment_milliseconds : Float64? = nil,
    samples_passed : Int64? = nil,
    primitives_generated : Int64? = nil,
    start_ns : Int64? = nil

  # Per-pass GPU timings that a renderer measures with hardware queries
  # (Metal counter sample buffers, Vulkan timestamp queries, OpenGL
  # `GL_TIME_ELAPSED` / `GL_SAMPLES_PASSED` queries). A renderer that can
  # measure them returns one from `DrawingRenderer#gpu_timings`; the rest
  # return `nil`, which callers show as unavailable.
  #
  # Measuring is off until `#enabled=` turns it on. Timestamps resolve a few
  # frames after their passes run, so `#latest` holds the most recent frame
  # whose results are back, not the frame just submitted. Renderers name
  # passes after what they draw, using these names where they apply:
  # `shadow`, `reflection`, `scene`, `ssao`, `edges`, `outline`, `effects`
  # and `2d`. A pass that runs several times in one frame is reported once
  # per run.
  class GPUTimings
    # Whether the renderer measures its passes.
    @enabled = Atomic(Bool).new(false)

    def enabled? : Bool
      @enabled.get(:acquire)
    end

    def enabled=(value : Bool) : Bool
      @enabled.set(value, :release)
    end

    @publication = Thread::Mutex.new

    # The passes of the most recently resolved frame, in submission order.
    getter latest = [] of GPUPassTiming
    # How many frames have resolved since measuring started.
    getter frames = 0_u64

    # Read both values together from a different thread. The pass array is
    # shared, so treat it as read-only, as with `#latest`.
    def snapshot : Tuple(UInt64, Array(GPUPassTiming))
      @publication.synchronize { {@frames, @latest} }
    end

    # Transfers one resolved frame to the reader. Renderers must not
    # modify *passes* after publishing it.
    def publish(passes : Array(GPUPassTiming)) : Nil
      @publication.synchronize do
        @latest = passes
        @frames += 1
      end
    end

    # The summed GPU time of `#latest`, in milliseconds.
    def total_milliseconds : Float64
      @latest.sum(&.milliseconds)
    end

    # Drops `#latest`, for a renderer that stops measuring.
    def clear : Nil
      @publication.synchronize { @latest = [] of GPUPassTiming }
    end
  end

  module DrawingRenderer
    # This renderer's per-pass GPU timings, or `nil` when the backend cannot
    # measure them.
    def gpu_timings : GPUTimings?
      nil
    end
  end
end
