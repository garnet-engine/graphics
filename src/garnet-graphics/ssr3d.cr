require "garnet-math"
require "./frame3d"

module Garnet::Graphics
  # Result of a screen-space reflection ray-march query.
  record SSRHit, uv_x : Float32, uv_y : Float32, confidence : Float32, steps : Int32

  # Screen-Space Reflections (SSR) configuration attached to a `Frame3D`.
  struct SSR3D
    getter max_steps : Int32
    getter step_size : Float32
    getter max_distance : Float32
    getter thickness : Float32
    getter roughness_cutoff : Float32
    getter intensity : Float32
    getter edge_fade : Float32

    def initialize(
      @max_steps : Int32 = 32,
      @step_size : Float32 = 0.25_f32,
      @max_distance : Float32 = 24_f32,
      @thickness : Float32 = 0.15_f32,
      @roughness_cutoff : Float32 = 0.6_f32,
      @intensity : Float32 = 1_f32,
      @edge_fade : Float32 = 0.15_f32,
    )
      raise ArgumentError.new("SSR max_steps must be positive") unless @max_steps > 0
      raise ArgumentError.new("SSR step_size and max_distance must be positive") unless @step_size > 0 && @max_distance > 0
      raise ArgumentError.new("SSR thickness must be positive") unless @thickness > 0
      raise ArgumentError.new("SSR roughness_cutoff must be in 0..1") unless 0_f32 <= @roughness_cutoff <= 1_f32
      raise ArgumentError.new("SSR intensity must be nonnegative") unless @intensity >= 0_f32
    end

    # Packed uniform parameters `[max_steps, step_size, max_distance, thickness, roughness_cutoff, intensity, edge_fade, 0]`.
    def uniform_data : StaticArray(Float32, 8)
      StaticArray[
        @max_steps.to_f32, @step_size, @max_distance, @thickness,
        @roughness_cutoff, @intensity, @edge_fade, 0_f32,
      ]
    end

    # Deterministic CPU reference screen-space ray march against a `[0, 1]` NDC depth buffer
    # `(width x height, row-major top-to-bottom)`. Returns hit UV + edge-faded confidence, or `nil`.
    def trace_cpu(
      world_pos : Garnet::Math::Vec3,
      reflect_dir : Garnet::Math::Vec3,
      roughness : Float32,
      view_projection : Garnet::Math::Mat4,
      depth_buffer : Indexable(Float32),
      width : Int32,
      height : Int32,
    ) : SSRHit?
      return if roughness > @roughness_cutoff || @intensity <= 0_f32
      dir = reflect_dir.normalized
      step_len = {@step_size, @max_distance / @max_steps}.min
      @max_steps.times do |step|
        dist = (step + 1) * step_len
        break if dist > @max_distance
        proj = project_ndc(view_projection, world_pos + dir * dist)
        next unless proj
        u, v, ray_depth = proj
        break unless in_frustum?(u, v, ray_depth)
        scene_depth = sample_depth(depth_buffer, width, height, u, v)
        diff = ray_depth - scene_depth
        if diff >= 0_f32 && diff <= @thickness
          return SSRHit.new(u, v, hit_confidence(u, v, dist, roughness), step + 1)
        end
      end
      nil
    end

    private def in_frustum?(u : Float32, v : Float32, depth : Float32) : Bool
      0_f32 <= u <= 1_f32 && 0_f32 <= v <= 1_f32 && 0_f32 <= depth <= 1_f32
    end

    private def sample_depth(depth_buffer : Indexable(Float32), width : Int32, height : Int32,
                             u : Float32, v : Float32) : Float32
      px = (u * (width - 1)).round.to_i.clamp(0, width - 1)
      py = (v * (height - 1)).round.to_i.clamp(0, height - 1)
      depth_buffer[py * width + px]
    end

    private def project_ndc(vp : Garnet::Math::Mat4, point : Garnet::Math::Vec3) : Tuple(Float32, Float32, Float32)?
      x = vp.unsafe_fetch(0) * point.x + vp.unsafe_fetch(4) * point.y + vp.unsafe_fetch(8) * point.z + vp.unsafe_fetch(12)
      y = vp.unsafe_fetch(1) * point.x + vp.unsafe_fetch(5) * point.y + vp.unsafe_fetch(9) * point.z + vp.unsafe_fetch(13)
      z = vp.unsafe_fetch(2) * point.x + vp.unsafe_fetch(6) * point.y + vp.unsafe_fetch(10) * point.z + vp.unsafe_fetch(14)
      w = vp.unsafe_fetch(3) * point.x + vp.unsafe_fetch(7) * point.y + vp.unsafe_fetch(11) * point.z + vp.unsafe_fetch(15)
      return if w <= 1e-5_f32
      inv_w = 1_f32 / w
      {(x * inv_w) * 0.5_f32 + 0.5_f32, 0.5_f32 - (y * inv_w) * 0.5_f32, z * inv_w}
    end

    private def hit_confidence(u : Float32, v : Float32, dist : Float32, roughness : Float32) : Float32
      edge = {u, 1_f32 - u, v, 1_f32 - v}.min
      edge_factor = @edge_fade > 1e-5_f32 ? (edge / @edge_fade).clamp(0_f32, 1_f32) : 1_f32
      dist_factor = (1_f32 - dist / @max_distance).clamp(0_f32, 1_f32)
      rough_factor = @roughness_cutoff > 1e-5_f32 ? (1_f32 - roughness / @roughness_cutoff).clamp(0_f32, 1_f32) : 1_f32
      (edge_factor * dist_factor * rough_factor * @intensity).clamp(0_f32, 1_f32)
    end
  end

  class Frame3D
    @ssr : SSR3D? = nil

    # Screen-space reflection configuration (color frames only), or `nil` in debug views.
    def ssr : SSR3D?
      @ssr if debug_view.lit?
    end

    def ssr=(value : SSR3D?) : SSR3D?
      raise ArgumentError.new("SSR needs a color frame") if value && !output.color?
      @ssr = value
    end
  end
end
