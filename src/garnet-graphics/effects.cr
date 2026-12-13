module Garnet::Graphics
  enum BlurSpace
    OutputPixels
    DrawingUnits
  end

  abstract class ImageEffect
  end

  # Maps premultiplied linear HDR to SDR using exposure and a tone-mapping curve
  # (`Reinhard`, luminance-preserving `Filmic`, Narkowicz `ACES`, or `AGX`).
  class ToneMap < ImageEffect
    enum Mode
      Reinhard
      Filmic
      ACES
      AGX
    end

    getter exposure : Float32
    getter mode : Mode

    def initialize(*, @exposure = 1_f32, @mode = Mode::Reinhard)
      raise ArgumentError.new("Exposure must be positive and finite") unless exposure.finite? && exposure > 0
    end

    def drawing(texture : Texture, *, overlay : Drawing? = nil) : Drawing
      raise ArgumentError.new("Tone mapping requires an HDR texture") unless texture.resource.info.format.hdr?
      Drawing.record do |canvas|
        canvas.save do
          canvas.scale(texture.width.to_f32, texture.height.to_f32)
          canvas.draw_mesh(Drawing::QUAD, Material.new(TextureRegion.new(texture), effect: self))
        end
        canvas.draw(overlay) if overlay
      end
    end
  end

  # Smooths jagged edges in an opaque rendered image (a 3D view): a fast
  # approximate antialiasing pass that blends each pixel along the edge
  # through it, found from its corners' luma. One draw, nine texture reads a
  # pixel, so far cheaper than multisampling the scene.
  class Antialias < ImageEffect
    # Draws *texture* antialiased, *width* by *height* drawing units.
    def drawing(texture : Texture, width : Number = texture.width, height : Number = texture.height) : Drawing
      Drawing.record { |canvas| draw(canvas, texture, width, height) }
    end

    # Records *texture*, antialiased, onto *canvas* at *width* by *height*.
    def draw(canvas : Recorder, texture : Texture, width : Number = texture.width, height : Number = texture.height) : Nil
      canvas.save do
        canvas.scale(width.to_f32, height.to_f32)
        canvas.draw_mesh(Drawing::QUAD, Material.new(TextureRegion.new(texture), effect: self))
      end
    end
  end

  # Row-major 4x5 matrix acting on straight linear RGBA, clamped then premultiplied.
  class ColorMatrix < ImageEffect
    @values : Array(Float32)

    def initialize(values : Enumerable(Float32))
      @values = values.to_a.dup
      raise ArgumentError.new("Color matrix needs twenty finite coefficients") unless @values.size == 20 && @values.all?(&.finite?)
    end

    def values : Array(Float32)
      @values.dup
    end
  end

  # Standard deviations in output pixels or drawing units, before antialias supersampling.
  class GaussianBlur < ImageEffect
    getter sigma_x : Float32, sigma_y : Float32
    getter space : BlurSpace

    def initialize(sigma_x : Number, sigma_y : Number = sigma_x, @space = BlurSpace::OutputPixels)
      @sigma_x, @sigma_y = sigma_x.to_f32, sigma_y.to_f32
      raise ArgumentError.new("Blur sigma must be finite within 0..32") unless {@sigma_x, @sigma_y}.all? { |s| s.finite? && 0 <= s <= 32 }
    end
  end

  # Uniform or progressive Gaussian backdrop/layer blur configuration.
  #
  # - Uniform: `BackdropBlur.new(sigma)` blurs the entire region uniformly with
  #   standard deviation *sigma*.
  # - Progressive: `BackdropBlur.progressive(sigma, x0, y0, x1, y1, ...)` ramps
  #   blur radius smoothly from *start_strength* at `(x0, y0)` to *end_strength*
  #   at `(x1, y1)` across *steps* (2..4) Gaussian pyramid bands with partition-of-unity
  #   tent blending, producing a glass-like progressive blur without ghosting.
  #   Set `normalized: true` to express `(x0, y0, x1, y1)` as fractions of the
  #   target region's `(width, height)`.
  struct BackdropBlur
    getter sigma : Float32
    getter space : BlurSpace
    getter steps : Int32
    getter x0 : Float32
    getter y0 : Float32
    getter x1 : Float32
    getter y1 : Float32
    getter start_strength : Float32
    getter end_strength : Float32
    getter? normalized : Bool

    def initialize(
      sigma : Number,
      *,
      @space : BlurSpace = BlurSpace::DrawingUnits,
      @steps : Int32 = 1,
      x0 : Number = 0_f32,
      y0 : Number = 0_f32,
      x1 : Number = 0_f32,
      y1 : Number = 0_f32,
      start_strength : Number = 1_f32,
      end_strength : Number = 1_f32,
      @normalized : Bool = false,
    )
      @sigma = sigma.to_f32
      @x0 = x0.to_f32
      @y0 = y0.to_f32
      @x1 = x1.to_f32
      @y1 = y1.to_f32
      @start_strength = start_strength.to_f32
      @end_strength = end_strength.to_f32
      unless @sigma.finite? && 0_f32 <= @sigma <= 32_f32
        raise ArgumentError.new("BackdropBlur sigma must be finite within 0..32")
      end
      unless 1 <= @steps <= 4
        raise ArgumentError.new("BackdropBlur steps must be in 1..4")
      end
      unless {@x0, @y0, @x1, @y1}.all?(&.finite?)
        raise ArgumentError.new("BackdropBlur axis coordinates must be finite")
      end
      unless {@start_strength, @end_strength}.all? { |s| s.finite? && 0_f32 <= s <= 1_f32 }
        raise ArgumentError.new("BackdropBlur strengths must be finite within 0..1")
      end
    end

    def self.progressive(
      sigma : Number,
      x0 : Number,
      y0 : Number,
      x1 : Number,
      y1 : Number,
      *,
      start_strength : Number = 1_f32,
      end_strength : Number = 0_f32,
      steps : Int32 = 3,
      space : BlurSpace = BlurSpace::DrawingUnits,
      normalized : Bool = false,
    ) : self
      new(
        sigma,
        space: space,
        steps: steps,
        x0: x0,
        y0: y0,
        x1: x1,
        y1: y1,
        start_strength: start_strength,
        end_strength: end_strength,
        normalized: normalized,
      )
    end

    def progressive? : Bool
      (@x0 != @x1 || @y0 != @y1) && (@start_strength - @end_strength).abs > 0.0005_f32
    end
  end

  # Blurs the already-rendered backdrop behind the local `[0..width, 0..height]`
  # region (optionally shaped by *mesh* with normalized `0..1` UVs).
  class BackdropBlurOp < DrawingOp
    getter blur : BackdropBlur
    getter width : Float32
    getter height : Float32
    getter mesh : Mesh?
    getter transform : Garnet::Math::Mat4

    def initialize(@blur, @width, @height, @mesh = nil, @transform = Garnet::Math::Mat4.identity)
    end
  end

  # Renders *content* into a tightly cropped local sub-target, applies uniform
  # or multi-band progressive Gaussian blur, and composites it onto the canvas
  # (optionally shaped by *mesh* with normalized `0..1` UVs).
  class ProgressiveBlurOp < DrawingOp
    getter content : Drawing
    getter blur : BackdropBlur
    getter width : Float32
    getter height : Float32
    getter mesh : Mesh?
    getter transform : Garnet::Math::Mat4

    def initialize(@content, @blur, @width, @height, @mesh = nil, @transform = Garnet::Math::Mat4.identity)
    end
  end

  # Image effects applied in order to a drawing (`Recorder#effects`).
  #
  # By default the pass planner fuses each run of `ToneMap`, `ColorLUT` and
  # `Vignette` in that order into one `ColorGrade` pass, and a `Bloom`'s
  # final composite into the grade that follows it when that grade has no
  # LUT. Fused results match the steps drawn in turn up to their
  # intermediate targets' rounding. Pass `fuse_color_grade: false` to draw
  # every step with its own stage instead, as when comparing against a
  # reference or isolating one step.
  class EffectChain
    @effects : Array(ImageEffect)
    # Whether the pass planner fuses grade steps (see the type docs).
    getter? fuse_color_grade : Bool

    def initialize(effects : Enumerable(ImageEffect), *, @fuse_color_grade : Bool = true)
      @effects = effects.to_a.dup
    end

    def effects : Array(ImageEffect)
      @effects.dup
    end
  end

  class EffectsOp < DrawingOp
    getter content : Drawing, chain : EffectChain

    def initialize(@content, @chain)
    end
  end

  # One axis of the separable Gaussian kernel, produced by the pass planner.
  # *sigma* is in taps, and *spacing* the distance between taps in texture
  # coordinates along the axis (0 for one input texel). Drawn into a target
  # half the input's size with a spacing of one output texel, the blur also
  # downsamples: each linear-filtered tap averages a 2x2 block, exactly as a
  # separate downsampling pass would.
  class BlurPass < ImageEffect
    getter sigma : Float32
    getter? horizontal : Bool
    getter spacing : Float32

    def initialize(@sigma, @horizontal, spacing : Number = 0_f32)
      @spacing = spacing.to_f32
      raise ArgumentError.new("Blur pass sigma must be finite within 0..64") unless sigma.finite? && 0 <= sigma <= 64
      raise ArgumentError.new("Blur pass spacing must be finite and nonnegative") unless @spacing.finite? && @spacing >= 0
    end
  end

  # Thresholded multi-mip HDR bloom. Extracts luminance above *threshold* with a
  # soft quadratic *knee*, blurs through a *levels*-deep half-resolution mip
  # pyramid using separable Gaussian passes of standard deviation *radius*, and
  # additively recombines the pyramid onto the source scaled by *intensity*.
  class Bloom < ImageEffect
    MAX_LEVELS = 8

    getter threshold : Float32
    getter knee : Float32
    getter intensity : Float32
    getter levels : Int32
    getter radius : Float32

    def initialize(*, threshold : Number = 1_f32, knee : Number = 0.5_f32,
                   intensity : Number = 0.5_f32, @levels : Int32 = 5,
                   radius : Number = 1.5_f32)
      @threshold = threshold.to_f32
      @knee = knee.to_f32
      @intensity = intensity.to_f32
      @radius = radius.to_f32
      unless @threshold.finite? && @threshold >= 0 &&
             @knee.finite? && @knee >= 0 &&
             @intensity.finite? && @intensity >= 0 &&
             @radius.finite? && 0.5_f32 <= @radius <= 8_f32 &&
             1 <= @levels <= MAX_LEVELS
        raise ArgumentError.new("Invalid bloom threshold, knee, intensity, radius, or levels")
      end
    end

    # Records a drawing applying bloom to *texture*, optionally followed by
    # *tone_map* and a 2D *overlay* (such as a HUD).
    def drawing(texture : Texture, width : Number = texture.width, height : Number = texture.height, *,
                tone_map : ToneMap? = nil, overlay : Drawing? = nil) : Drawing
      Drawing.record do |canvas|
        draw(canvas, texture, width, height, tone_map: tone_map)
        canvas.draw(overlay) if overlay
      end
    end

    # Records *texture* with bloom (and optional *tone_map*) onto *canvas*.
    def draw(canvas : Recorder, texture : Texture, width : Number = texture.width, height : Number = texture.height, *,
             tone_map : ToneMap? = nil) : Nil
      effects = [self.as(ImageEffect)]
      effects << tone_map.as(ImageEffect) if tone_map
      canvas.effects(EffectChain.new(effects)) do
        canvas.draw_image(TextureRegion.new(texture), width.to_f32, height.to_f32)
      end
    end
  end

  # Bright-pass extraction pass produced by the pass planner for `Bloom`.
  # With *downsample* it draws into a target smaller than its input and
  # thresholds before filtering, which equals thresholding at full size and
  # then downsampling.
  class BloomExtractPass < ImageEffect
    getter threshold : Float32
    getter knee : Float32
    getter? downsample : Bool

    def initialize(@threshold : Float32, @knee : Float32, *, @downsample : Bool = false)
      unless threshold.finite? && threshold >= 0 && knee.finite? && knee >= 0
        raise ArgumentError.new("Bloom extract threshold and knee must be finite and nonnegative")
      end
    end
  end

  # Additive recombination pass produced by the pass planner for `Bloom`.
  class BloomCombinePass < ImageEffect
    getter bloom : Texture
    getter intensity : Float32

    def initialize(@bloom : Texture, @intensity : Float32)
      unless intensity.finite? && intensity >= 0
        raise ArgumentError.new("Bloom combine intensity must be finite and nonnegative")
      end
    end
  end

  # Depth-buffer bokeh / tilt-shift depth of field. Reads a 24-bit RGB depth
  # texture (from `Frame3D#depth_frame` or `Output3D::Depth`), reconstructs
  # linear view distance from *near* and *far*, computes per-pixel signed Circle
  # of Confusion around *focus_distance* over *focus_range* with independent
  # *near_radius* and *far_radius* (in pixels), and gathers a circular Vogel
  # bokeh disc with foreground-bleed prevention.
  class DepthOfField < ImageEffect
    getter depth : Texture
    getter focus_distance : Float32
    getter focus_range : Float32
    getter near : Float32
    getter far : Float32
    getter near_radius : Float32
    getter far_radius : Float32
    getter? orthographic : Bool

    def initialize(@depth : Texture, *,
                   focus_distance : Number,
                   focus_range : Number = 4_f32,
                   near : Number = 0.1_f32,
                   far : Number = 100_f32,
                   near_radius : Number = 6_f32,
                   far_radius : Number = near_radius,
                   @orthographic : Bool = false)
      @focus_distance = focus_distance.to_f32
      @focus_range = focus_range.to_f32
      @near = near.to_f32
      @far = far.to_f32
      @near_radius = near_radius.to_f32
      @far_radius = far_radius.to_f32
      valid_near = @orthographic ? @near >= 0 : @near > 0
      unless @focus_distance.finite? && @focus_distance > 0 &&
             @focus_range.finite? && @focus_range > 0 &&
             @near.finite? && @far.finite? && valid_near && @near < @far &&
             @near_radius.finite? && 0 <= @near_radius <= 32 &&
             @far_radius.finite? && 0 <= @far_radius <= 32
        raise ArgumentError.new("Invalid depth-of-field focus, frustum, or blur radius")
      end
    end

    # Records *texture* with depth of field applied, optionally followed by *overlay*.
    def drawing(texture : Texture, width : Number = texture.width, height : Number = texture.height, *,
                overlay : Drawing? = nil) : Drawing
      Drawing.record do |canvas|
        draw(canvas, texture, width, height)
        canvas.draw(overlay) if overlay
      end
    end

    # Records *texture* with depth of field onto *canvas* at *width* by *height*.
    def draw(canvas : Recorder, texture : Texture, width : Number = texture.width, height : Number = texture.height) : Nil
      canvas.save do
        canvas.scale(width.to_f32, height.to_f32)
        canvas.draw_mesh(Drawing::QUAD, Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear), effect: self))
      end
    end
  end

  # Deferred depth-of-field effect resolved inside `Renderer`: renders
  # `frame.depth_frame` automatically during an `EffectsOp` chain so declarative
  # `Drawing` pipelines (such as `Scene#draw_3d`) can apply DoF without manual
  # multi-pass renderer orchestration.
  class DepthOfField3D < ImageEffect
    getter frame : Frame3D
    getter focus_distance : Float32
    getter focus_range : Float32
    getter near : Float32
    getter far : Float32
    getter near_radius : Float32
    getter far_radius : Float32
    getter? orthographic : Bool

    def initialize(@frame : Frame3D, *,
                   focus_distance : Number,
                   focus_range : Number = 4_f32,
                   near : Number = 0.1_f32,
                   far : Number = 100_f32,
                   near_radius : Number = 6_f32,
                   far_radius : Number = near_radius,
                   @orthographic : Bool = false)
      @focus_distance = focus_distance.to_f32
      @focus_range = focus_range.to_f32
      @near = near.to_f32
      @far = far.to_f32
      @near_radius = near_radius.to_f32
      @far_radius = far_radius.to_f32
      valid_near = @orthographic ? @near >= 0 : @near > 0
      unless @focus_distance.finite? && @focus_distance > 0 &&
             @focus_range.finite? && @focus_range > 0 &&
             @near.finite? && @far.finite? && valid_near && @near < @far &&
             @near_radius.finite? && 0 <= @near_radius <= 32 &&
             @far_radius.finite? && 0 <= @far_radius <= 32
        raise ArgumentError.new("Invalid depth-of-field focus, frustum, or blur radius")
      end
    end
  end

  # Screen-space vignette darkening/tinting the frame edges. *roundness* blends
  # between vertical cinema bands (`0.0`) and a full elliptical vignette (`1.0`).
  class Vignette < ImageEffect
    getter intensity : Float32
    getter smoothness : Float32
    getter roundness : Float32
    getter color : Garnet::Color

    def initialize(*, intensity : Number = 0.25_f32, smoothness : Number = 0.5_f32,
                   roundness : Number = 1_f32, @color : Garnet::Color = Garnet::Color::BLACK)
      @intensity = intensity.to_f32
      @smoothness = smoothness.to_f32
      @roundness = roundness.to_f32
      unless @intensity.finite? && 0 <= @intensity <= 1 &&
             @smoothness.finite? && 0.01_f32 <= @smoothness <= 1 &&
             @roundness.finite? && 0 <= @roundness <= 1 &&
             {color.red, color.green, color.blue}.all?(&.finite?)
        raise ArgumentError.new("Invalid vignette parameters")
      end
    end
  end

  # 3D color lookup table grading pass. Applies a 2D horizontal strip LUT
  # texture of size `N * N` by `N` (blue slices left-to-right, red left-to-right
  # within each slice, green top-to-bottom) using trilinear interpolation and
  # blends the graded color with the source by *intensity* (`0..1`).
  class ColorLUT < ImageEffect
    getter lut : Texture
    getter size : Int32
    getter intensity : Float32

    def initialize(@lut : Texture, intensity : Number = 1_f32)
      @size = lut.height
      @intensity = intensity.to_f32
      unless @size >= 2 && lut.width == @size * @size && @intensity.finite? && 0 <= @intensity <= 1
        raise ArgumentError.new("Color LUT expects an (N*N)xN texture with N >= 2 and intensity in 0..1")
      end
    end

    def srgb_input? : Bool
      @lut.resource.info.color_space.srgb?
    end

    # Builds an identity horizontal-strip LUT image of *size* cubed entries
    # (dimensions `size * size` by `size`) in *color_space*.
    def self.identity_image(size : Int32 = 16, *, color_space : ColorSpace = ColorSpace::SRGB) : Image
      build_image(size, color_space: color_space) { |r, g, b| {r, g, b} }
    end

    # Builds a horizontal-strip 3D LUT image of *size* cubed entries by yielding
    # each normalized `(r, g, b)` lattice coordinate in `0..1` and writing the
    # returned `(r, g, b)` triplet (clamped to `0..1`).
    def self.build_image(size : Int32 = 16, *, color_space : ColorSpace = ColorSpace::SRGB,
                         &block : Float32, Float32, Float32 -> Tuple(Float32, Float32, Float32)) : Image
      raise ArgumentError.new("LUT size must be between 2 and 64") unless 2 <= size <= 64
      width = size * size
      bytes = Bytes.new(width * size * 4)
      denom = (size - 1).to_f32
      size.times do |g_idx|
        g = g_idx / denom
        size.times do |b_idx|
          b = b_idx / denom
          size.times do |r_idx|
            r = r_idx / denom
            out_r, out_g, out_b = yield r, g, b
            offset = (g_idx * width + b_idx * size + r_idx) * 4
            bytes[offset] = (out_r.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
            bytes[offset + 1] = (out_g.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
            bytes[offset + 2] = (out_b.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
            bytes[offset + 3] = 255_u8
          end
        end
      end
      Image.new(width, size, bytes, color_space: color_space)
    end

    # Records *texture* graded with this LUT, optionally followed by *overlay*.
    def drawing(texture : Texture, width : Number = texture.width, height : Number = texture.height, *,
                overlay : Drawing? = nil) : Drawing
      Drawing.record do |canvas|
        draw(canvas, texture, width, height)
        canvas.draw(overlay) if overlay
      end
    end

    # Records *texture* graded with this LUT onto *canvas* at *width* by *height*.
    def draw(canvas : Recorder, texture : Texture, width : Number = texture.width, height : Number = texture.height) : Nil
      canvas.save do
        canvas.scale(width.to_f32, height.to_f32)
        canvas.draw_mesh(Drawing::QUAD, Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear), effect: self))
      end
    end
  end

  # Tone mapping, a color LUT and a vignette applied in one pass, in that
  # order. An `ImageChain` fuses each run of `ToneMap`, `ColorLUT` and
  # `Vignette` in that order into one, so a grade of several steps costs one
  # draw and no intermediate targets; its result matches running the steps
  # in turn up to the intermediate targets' rounding. Put one in a chain to
  # fuse the steps explicitly.
  #
  # With *bloom*, the grade first adds that bloom pyramid times
  # *bloom_intensity*, as `BloomCombinePass` does: the planner fuses a
  # `Bloom`'s final composite into the grade after it this way. Both read
  # the effect's secondary texture, so a grade with a bloom has no LUT.
  class ColorGrade < ImageEffect
    getter tone_map : ToneMap?
    getter lut : ColorLUT?
    getter vignette : Vignette?
    getter bloom : Texture?
    getter bloom_intensity : Float32

    def initialize(*, @tone_map : ToneMap? = nil, @lut : ColorLUT? = nil, @vignette : Vignette? = nil,
                   @bloom : Texture? = nil, bloom_intensity : Number = 0_f32)
      @bloom_intensity = bloom_intensity.to_f32
      raise ArgumentError.new("A color grade needs a tone map, LUT or vignette") unless tone_map || lut || vignette
      raise ArgumentError.new("A color grade cannot add a bloom and apply a LUT") if bloom && lut
      unless @bloom_intensity.finite? && @bloom_intensity >= 0
        raise ArgumentError.new("Color grade bloom intensity must be finite and nonnegative")
      end
    end
  end

  # Per-pixel camera & object motion blur settings driven by `Output3D::Velocity`.
  struct MotionBlur3D
    getter intensity : Float32
    getter max_radius_px : Float32
    getter samples : Int32

    def initialize(intensity : Number = 0.5_f32, max_radius_px : Number = 24_f32, @samples : Int32 = 8)
      @intensity = intensity.to_f32
      @max_radius_px = max_radius_px.to_f32
      unless @intensity.finite? && @intensity >= 0_f32
        raise ArgumentError.new("MotionBlur3D intensity must be finite and nonnegative")
      end
      unless @max_radius_px.finite? && @max_radius_px > 0_f32
        raise ArgumentError.new("MotionBlur3D max_radius_px must be positive")
      end
      raise ArgumentError.new("MotionBlur3D samples must be in 2..32") unless (2..32).includes?(@samples)
    end
  end

  # GPU Screen-Space Reflections post-process pass (`ssrFragment` in
  # `shaders/draw2d_post.slang`).
  # Reads the rendered 3D color texture as primary image, a 24-bit RGB depth
  # texture (from `Frame3D#depth_frame`), and an optional smooth normal+roughness
  # texture (from `Frame3D#normal_roughness_frame`).
  class SSRPass < ImageEffect
    getter depth : Texture
    getter settings : SSR3D
    getter view_projection : Garnet::Math::Mat4
    getter inverse_view_projection : Garnet::Math::Mat4
    getter eye : Garnet::Math::Vec3
    getter normal_roughness : Texture?

    def initialize(@depth : Texture, @settings : SSR3D,
                   @view_projection : Garnet::Math::Mat4,
                   @inverse_view_projection : Garnet::Math::Mat4,
                   @eye : Garnet::Math::Vec3,
                   @normal_roughness : Texture? = nil)
    end
  end

  # GPU Temporal Anti-Aliasing resolve pass (`taaFragment` in
  # `shaders/draw2d_post.slang`).
  # Blends current frame (`image`) with *history* (`maskImage`) using 3x3 YCoCg
  # variance neighborhood clamping, optional per-pixel *velocity* reprojection,
  # and optional Contrast Adaptive Sharpening.
  class TAAPass < ImageEffect
    getter history : Texture
    getter settings : TAA3D
    getter motion_u : Float32
    getter motion_v : Float32
    getter velocity : Texture?

    def initialize(@history : Texture, @settings : TAA3D,
                   @motion_u : Float32 = 0_f32, @motion_v : Float32 = 0_f32,
                   @velocity : Texture? = nil)
    end
  end

  # GPU per-pixel motion blur pass sampling along `Output3D::Velocity`.
  class MotionBlurPass < ImageEffect
    getter velocity : Texture
    getter settings : MotionBlur3D

    def initialize(@velocity : Texture, @settings : MotionBlur3D = MotionBlur3D.new)
    end
  end

  # GPU Spatial Upscaler pass (`upscaleFragment`
  # in `shaders/draw2d_post.slang`): FSR1-inspired EASU edge-directed
  # upsampling with anti-ringing clamp + RCAS contrast-adaptive sharpening.
  class UpscalerPass < ImageEffect
    getter settings : Upscaler3D

    def initialize(@settings : Upscaler3D = Upscaler3D.new)
    end
  end

  # GPU 2D Dynamic Lighting pass (`lighting2dFragment`
  # in `shaders/draw2d_post.slang`): shades a 2D scene texture
  # with ambient plus up to 8 point/spot/directional `Light2D` sources,
  # analytic GPU 2D shadow casting against up to 64 `Occluder2D` segments,
  # an optional tangent-space normal map (`maskImage`), and an optional
  # specular map (`auxImage`).
  class Lighting2DPass < ImageEffect
    getter lighting : Lighting2D
    getter viewport_width : Float32
    getter viewport_height : Float32
    getter normal_map : Texture?
    getter specular_map : Texture?
    getter normal_scale : Float32
    getter shininess : Float32
    getter shadow_softness : Float32

    def initialize(@lighting : Lighting2D, viewport_width : Number, viewport_height : Number,
                   normal_map : (Texture | Material2D)? = nil, *, specular_map : Texture? = nil,
                   normal_scale : Number? = nil, shininess : Number? = nil,
                   shadow_softness : Number = 0_f32)
      @viewport_width = viewport_width.to_f32
      @viewport_height = viewport_height.to_f32
      case normal_map
      when Material2D
        @normal_map = normal_map.normal_map
        @specular_map = specular_map || normal_map.specular_map
        @normal_scale = (normal_scale || normal_map.normal_scale).to_f32
        @shininess = (shininess || normal_map.shininess).to_f32
      else
        @normal_map = normal_map
        @specular_map = specular_map
        @normal_scale = (normal_scale || 1_f32).to_f32
        @shininess = (shininess || 16_f32).to_f32
      end
      @shadow_softness = shadow_softness.to_f32
      validate!
    end

    private def validate! : Nil
      unless @viewport_width.finite? && @viewport_width > 0_f32 &&
             @viewport_height.finite? && @viewport_height > 0_f32
        raise ArgumentError.new("Lighting2DPass requires positive viewport dimensions")
      end
      raise ArgumentError.new("Lighting2DPass normal_scale must be finite") unless @normal_scale.finite?
      raise ArgumentError.new("Lighting2DPass shininess must be positive") unless @shininess.finite? && @shininess > 0_f32
      raise ArgumentError.new("Lighting2DPass shadow_softness must be nonnegative") unless @shadow_softness.finite? && @shadow_softness >= 0_f32
    end
  end

  class Recorder
    def effects(chain : EffectChain, &)
      content = group { yield }
      @operations << EffectsOp.new(content, chain)
    end

    # Blurs the already-recorded backdrop behind the local `[0..width, 0..height]`
    # rectangle (or *mesh* with normalized `0..1` UVs matching that rectangle).
    def backdrop_blur(blur : BackdropBlur, width : Number, height : Number, *, mesh : Mesh? = nil) : Nil
      w = width.to_f32
      h = height.to_f32
      return unless w > 0_f32 && h > 0_f32
      @operations << BackdropBlurOp.new(blur, w, h, mesh, @transform)
    end

    # Records a group and applies a uniform or multi-band progressive blur to
    # only that group within `[0..width, 0..height]` (or *mesh* with normalized
    # `0..1` UVs), leaving already-drawn surfaces underneath crisp and unaffected.
    def progressive_blur(blur : BackdropBlur, width : Number, height : Number, *, mesh : Mesh? = nil, &) : Nil
      w = width.to_f32
      h = height.to_f32
      content = group { yield }
      return unless w > 0_f32 && h > 0_f32
      @operations << ProgressiveBlurOp.new(content, blur, w, h, mesh, @transform)
    end
  end
end
