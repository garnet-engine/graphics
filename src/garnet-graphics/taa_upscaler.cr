require "garnet-math"
require "./frame3d"

module Garnet::Graphics
  # Halton(2, 3) low-discrepancy sub-pixel jitter sequence for Temporal Anti-Aliasing (TAA).
  struct TemporalJitter
    getter frame_index : UInt64
    getter sequence_length : Int32

    def initialize(@frame_index : UInt64 = 0_u64, @sequence_length : Int32 = 16)
      raise ArgumentError.new("sequence_length must be positive") unless @sequence_length > 0
    end

    # Sub-pixel offset in `[-0.5, 0.5]` pixels for `#frame_index`.
    def pixel_offset : Tuple(Float32, Float32)
      idx = (@frame_index % @sequence_length.to_u64).to_i + 1
      {halton(idx, 2) - 0.5_f32, halton(idx, 3) - 0.5_f32}
    end

    # Applies sub-pixel jitter to projection matrix *projection* for a target of *(width, height)*.
    def jittered_projection(projection : Garnet::Math::Mat4, width : Int32, height : Int32) : Garnet::Math::Mat4
      raise ArgumentError.new("Dimensions must be positive") unless width > 0 && height > 0
      jx, jy = pixel_offset
      tx = 2_f32 * jx / width
      ty = -2_f32 * jy / height
      Garnet::Math::Mat4.identity.translate(tx, ty, 0_f32) * projection
    end

    def next_frame : self
      self.class.new(@frame_index + 1, @sequence_length)
    end

    private def halton(index : Int32, base : Int32) : Float32
      result = 0_f32
      f = 1_f32
      i = index
      while i > 0
        f /= base.to_f32
        result += f * (i % base)
        i //= base
      end
      result
    end
  end

  # Temporal Anti-Aliasing (TAA) resolve settings and CPU reference resolver with
  # YCoCg variance neighborhood clamping and motion-vector reprojection.
  struct TAA3D
    getter blend_factor : Float32
    getter variance_gamma : Float32
    getter sharpening : Float32
    getter jitter_length : Int32

    def initialize(
      @blend_factor : Float32 = 0.1_f32,
      @variance_gamma : Float32 = 1.25_f32,
      @sharpening : Float32 = 0.2_f32,
      @jitter_length : Int32 = 16,
    )
      raise ArgumentError.new("TAA blend_factor must be in (0, 1]") unless 0_f32 < @blend_factor <= 1_f32
      raise ArgumentError.new("TAA variance_gamma must be positive") unless @variance_gamma > 0_f32
      raise ArgumentError.new("TAA sharpening must be in 0..1") unless 0_f32 <= @sharpening <= 1_f32
      raise ArgumentError.new("TAA jitter_length must be positive") unless @jitter_length > 0
    end

    # Computes screen-space UV motion vector `(curr_uv - prev_uv)` for a world point
    # moving from *prev_world* (under *prev_vp*) to *curr_world* (under *curr_vp*).
    def self.motion_vector(
      curr_world : Garnet::Math::Vec3,
      prev_world : Garnet::Math::Vec3,
      curr_vp : Garnet::Math::Mat4,
      prev_vp : Garnet::Math::Mat4,
    ) : Tuple(Float32, Float32)
      cx, cy = project_uv(curr_vp, curr_world)
      px, py = project_uv(prev_vp, prev_world)
      {cx - px, cy - py}
    end

    # Resolves linear RGB *current* `(w*h*3)` with reprojected *history* `(w*h*3)` using
    # per-pixel UV *motion* `(w*h*2)`, clamping history to the 3x3 YCoCg variance box.
    def resolve_cpu(
      current : Indexable(Float32),
      history : Indexable(Float32),
      motion : Indexable(Float32),
      width : Int32,
      height : Int32,
    ) : Array(Float32)
      output = Array(Float32).new(width * height * 3, 0_f32)
      height.times do |row|
        width.times do |col|
          idx = row * width + col
          u = (col + 0.5_f32) / width - motion[idx * 2]
          v = (row + 0.5_f32) / height - motion[idx * 2 + 1]
          cr, cg, cb = current[idx * 3], current[idx * 3 + 1], current[idx * 3 + 2]
          if u < 0_f32 || u > 1_f32 || v < 0_f32 || v > 1_f32
            output[idx * 3] = cr
            output[idx * 3 + 1] = cg
            output[idx * 3 + 2] = cb
            next
          end
          hr, hg, hb = sample_bilinear(history, width, height, u, v)
          clamped_r, clamped_g, clamped_b = clamp_history(current, width, height, col, row, hr, hg, hb)
          a = @blend_factor
          output[idx * 3] = clamped_r * (1_f32 - a) + cr * a
          output[idx * 3 + 1] = clamped_g * (1_f32 - a) + cg * a
          output[idx * 3 + 2] = clamped_b * (1_f32 - a) + cb * a
        end
      end
      output
    end

    private def self.project_uv(vp : Garnet::Math::Mat4, pt : Garnet::Math::Vec3) : Tuple(Float32, Float32)
      x, y, _, w = vp.transform(pt.x, pt.y, pt.z, 1_f32)
      inv_w = w.abs > 1e-6_f32 ? 1_f32 / w : 1_f32
      {(x * inv_w) * 0.5_f32 + 0.5_f32, 0.5_f32 - (y * inv_w) * 0.5_f32}
    end

    private def sample_bilinear(buf : Indexable(Float32), width : Int32, height : Int32,
                                u : Float32, v : Float32) : Tuple(Float32, Float32, Float32)
      fx = (u * width - 0.5_f32).clamp(0_f32, (width - 1).to_f32)
      fy = (v * height - 0.5_f32).clamp(0_f32, (height - 1).to_f32)
      x0 = fx.floor.to_i
      y0 = fy.floor.to_i
      x1 = {x0 + 1, width - 1}.min
      y1 = {y0 + 1, height - 1}.min
      tx = fx - x0
      ty = fy - y0
      r00, g00, b00 = fetch_rgb(buf, y0 * width + x0)
      r10, g10, b10 = fetch_rgb(buf, y0 * width + x1)
      r01, g01, b01 = fetch_rgb(buf, y1 * width + x0)
      r11, g11, b11 = fetch_rgb(buf, y1 * width + x1)
      r = bilerp(r00, r10, r01, r11, tx, ty)
      g = bilerp(g00, g10, g01, g11, tx, ty)
      b = bilerp(b00, b10, b01, b11, tx, ty)
      {r, g, b}
    end

    private def clamp_history(current : Indexable(Float32), width : Int32, height : Int32,
                              col : Int32, row : Int32, hr : Float32, hg : Float32, hb : Float32) : Tuple(Float32, Float32, Float32)
      m1_y, m1_co, m1_cg = 0_f32, 0_f32, 0_f32
      m2_y, m2_co, m2_cg = 0_f32, 0_f32, 0_f32
      count = 0
      (-1..1).each do |off_y|
        ny = (row + off_y).clamp(0, height - 1)
        (-1..1).each do |off_x|
          nx = (col + off_x).clamp(0, width - 1)
          r, g, b = fetch_rgb(current, ny * width + nx)
          y, co, cg = rgb_to_ycocg(r, g, b)
          m1_y += y
          m1_co += co
          m1_cg += cg
          m2_y += y * y
          m2_co += co * co
          m2_cg += cg * cg
          count += 1
        end
      end
      inv = 1_f32 / count
      my, mco, mcg = m1_y * inv, m1_co * inv, m1_cg * inv
      sy = ::Math.sqrt({0_f32, m2_y * inv - my * my}.max.to_f64).to_f32 * @variance_gamma
      sco = ::Math.sqrt({0_f32, m2_co * inv - mco * mco}.max.to_f64).to_f32 * @variance_gamma
      scg = ::Math.sqrt({0_f32, m2_cg * inv - mcg * mcg}.max.to_f64).to_f32 * @variance_gamma
      hy, hco, hcg = rgb_to_ycocg(hr, hg, hb)
      cy = hy.clamp(my - sy, my + sy)
      cco = hco.clamp(mco - sco, mco + sco)
      ccg = hcg.clamp(mcg - scg, mcg + scg)
      ycocg_to_rgb(cy, cco, ccg)
    end

    private def rgb_to_ycocg(r : Float32, g : Float32, b : Float32) : Tuple(Float32, Float32, Float32)
      y = 0.25_f32 * r + 0.5_f32 * g + 0.25_f32 * b
      co = 0.5_f32 * r - 0.5_f32 * b
      cg = -0.25_f32 * r + 0.5_f32 * g - 0.25_f32 * b
      {y, co, cg}
    end

    private def ycocg_to_rgb(y : Float32, co : Float32, cg : Float32) : Tuple(Float32, Float32, Float32)
      t = y - cg
      r = {t + co, 0_f32}.max
      g = {y + cg, 0_f32}.max
      b = {t - co, 0_f32}.max
      {r, g, b}
    end

    private def fetch_rgb(buf : Indexable(Float32), idx : Int32) : Tuple(Float32, Float32, Float32)
      {buf[idx * 3], buf[idx * 3 + 1], buf[idx * 3 + 2]}
    end

    private def bilerp(a : Float32, b : Float32, c : Float32, d : Float32, tx : Float32, ty : Float32) : Float32
      top = a + (b - a) * tx
      bot = c + (d - c) * tx
      top + (bot - top) * ty
    end
  end

  # Spatial / temporal upscaling modes.
  enum UpscalerMode
    Bilinear
    CAS
    SpatialFSR1
    Temporal
  end

  # Resolution upscaler and Contrast Adaptive Sharpening (CAS / RCAS) stage.
  struct Upscaler3D
    getter mode : UpscalerMode
    getter scale : Float32
    getter sharpness : Float32

    def initialize(@mode : UpscalerMode = UpscalerMode::SpatialFSR1, @scale : Float32 = 0.75_f32,
                   @sharpness : Float32 = 0.5_f32)
      raise ArgumentError.new("Upscaler scale must be in (0.25, 1.0]") unless 0.25_f32 <= @scale <= 1_f32
      raise ArgumentError.new("Upscaler sharpness must be in 0..1") unless 0_f32 <= @sharpness <= 1_f32
    end

    # Computes internal render dimensions `(render_w, render_h)` for display `(display_w, display_h)`.
    def render_size(display_w : Int32, display_h : Int32) : Tuple(Int32, Int32)
      w = {(display_w * @scale).round.to_i, 1}.max
      h = {(display_h * @scale).round.to_i, 1}.max
      {w, h}
    end

    # Upscales linear RGB *input* `(in_w x in_h)` to `(out_w x out_h)` and applies CAS sharpening.
    def upscale_cpu(input : Indexable(Float32), in_w : Int32, in_h : Int32,
                    out_w : Int32, out_h : Int32) : Array(Float32)
      upscaled = Array(Float32).new(out_w * out_h * 3, 0_f32)
      out_h.times do |row|
        v = (row + 0.5_f32) / out_h
        out_w.times do |col|
          u = (col + 0.5_f32) / out_w
          r, g, b = sample_lanczos_or_bilinear(input, in_w, in_h, u, v)
          idx = (row * out_w + col) * 3
          upscaled[idx] = r
          upscaled[idx + 1] = g
          upscaled[idx + 2] = b
        end
      end
      return upscaled if @mode.bilinear? || @sharpness <= 0_f32
      apply_cas(upscaled, out_w, out_h, @sharpness)
    end

    private def sample_lanczos_or_bilinear(buf : Indexable(Float32), w : Int32, h : Int32,
                                           u : Float32, v : Float32) : Tuple(Float32, Float32, Float32)
      fx = (u * w - 0.5_f32).clamp(0_f32, (w - 1).to_f32)
      fy = (v * h - 0.5_f32).clamp(0_f32, (h - 1).to_f32)
      x0 = fx.floor.to_i
      y0 = fy.floor.to_i
      x1 = {x0 + 1, w - 1}.min
      y1 = {y0 + 1, h - 1}.min
      tx = fx - x0
      ty = fy - y0
      # Smooth cubic weight (FSR1 EASU-style edge-preserving curve)
      if @mode.spatial_fsr1? || @mode.temporal?
        tx = tx * tx * (3_f32 - 2_f32 * tx)
        ty = ty * ty * (3_f32 - 2_f32 * ty)
      end
      r = lerp4(buf[(y0 * w + x0) * 3], buf[(y0 * w + x1) * 3], buf[(y1 * w + x0) * 3], buf[(y1 * w + x1) * 3], tx, ty)
      g = lerp4(buf[(y0 * w + x0) * 3 + 1], buf[(y0 * w + x1) * 3 + 1], buf[(y1 * w + x0) * 3 + 1], buf[(y1 * w + x1) * 3 + 1], tx, ty)
      b = lerp4(buf[(y0 * w + x0) * 3 + 2], buf[(y0 * w + x1) * 3 + 2], buf[(y1 * w + x0) * 3 + 2], buf[(y1 * w + x1) * 3 + 2], tx, ty)
      {r, g, b}
    end

    private def apply_cas(src : Array(Float32), width : Int32, height : Int32, sharpness : Float32) : Array(Float32)
      dst = src.dup
      peak = -1_f32 / (8_f32 - 3_f32 * sharpness)
      height.times do |row|
        width.times do |col|
          c_idx = (row * width + col) * 3
          n_idx = ({row - 1, 0}.max * width + col) * 3
          s_idx = ({row + 1, height - 1}.min * width + col) * 3
          w_idx = (row * width + {col - 1, 0}.max) * 3
          e_idx = (row * width + {col + 1, width - 1}.min) * 3
          3.times do |channel|
            center = src[c_idx + channel]
            n = src[n_idx + channel]
            s = src[s_idx + channel]
            w = src[w_idx + channel]
            e = src[e_idx + channel]
            lo = {center, n, s, w, e}.min
            hi = {center, n, s, w, e}.max
            amp = ({lo, 1_f32 - hi}.min / {hi, 1e-4_f32}.max).clamp(0_f32, 1_f32)
            weight = ::Math.sqrt(amp.to_f64).to_f32 * peak
            val = (center + weight * (n + s + w + e)) / (1_f32 + 4_f32 * weight)
            dst[c_idx + channel] = val.clamp(lo, hi)
          end
        end
      end
      dst
    end

    private def lerp4(a : Float32, b : Float32, c : Float32, d : Float32, tx : Float32, ty : Float32) : Float32
      top = a + (b - a) * tx
      bot = c + (d - c) * tx
      top + (bot - top) * ty
    end
  end

  class Frame3D
    @taa : TAA3D? = nil
    @upscaler : Upscaler3D? = nil
    property previous_view_projection : Garnet::Math::Mat4? = nil

    def taa : TAA3D?
      @taa if debug_view.lit?
    end

    def taa=(value : TAA3D?) : TAA3D?
      raise ArgumentError.new("TAA needs a color frame") if value && !output.color?
      @taa = value
    end

    def upscaler : Upscaler3D?
      @upscaler if debug_view.lit?
    end

    def upscaler=(value : Upscaler3D?) : Upscaler3D?
      raise ArgumentError.new("Upscaler needs a color frame") if value && !output.color?
      @upscaler = value
    end
  end
end
