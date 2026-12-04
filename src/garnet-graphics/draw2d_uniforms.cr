require "./shaders/draw2d"
require "./shaders/draw2d_post"

module Garnet::Graphics
  # Packs the per-draw uniform blocks of the 2D pipeline
  # (`shaders/draw2d.slang` and `shaders/draw2d_post.slang`) that every
  # renderer uploads for each `Draw`: the shared `Shaders::Draw2D::Draw2D`
  # block, which the vertex stage and every fragment stage read, and the
  # parameter block of the draw's fragment stage (`Draw2DFragment.for`). Create
  # one per renderer with its clip-space conventions, then call `#draw` for
  # each draw and upload the bytes it returns at `Shaders::Draw2D::BINDINGS["draw"]`
  # and `#params` at `PARAMS_BINDING` before the next call.
  class Draw2DUniforms
    # The binding every fragment stage's parameter block shares.
    PARAMS_BINDING = Shaders::Draw2D::BINDINGS["paint"]

    # Legacy paint parameters (`Draw2D.g`): 35 vectors of four floats.
    PAINT_SIZE = 140

    # Byte offset of the legacy paint parameters inside the block.
    PAINT_OFFSET = Shaders::Draw2D::Draw2D::FIELDS.find!(&.name.== "g").offset

    getter block = Shaders::Draw2D::Draw2D.new
    @paint = Array(Float32).new(PAINT_SIZE, 0_f32)

    # The parameter block of the last `#draw`'s fragment stage, valid until
    # the next call. Empty for a stage without one (antialiasing), which
    # needs nothing bound at `PARAMS_BINDING`.
    getter params = Bytes.empty

    @paint_block = Shaders::Draw2D::Draw2DPaint.new
    @blend = Shaders::Draw2D::BlendParams.new
    @displacement = Shaders::Draw2D::DisplacementParams.new
    @color_matrix = Shaders::Draw2D::ColorMatrixParams.new
    @blur = Shaders::Draw2D::BlurParams.new
    @tone_map = Shaders::Draw2D::ToneMapParams.new
    @bloom_threshold = Shaders::Draw2D::BloomThresholdParams.new
    @bloom_composite = Shaders::Draw2D::BloomCompositeParams.new
    @color_lut = Shaders::Draw2D::ColorLutParams.new
    @vignette = Shaders::Draw2D::VignetteParams.new
    @depth_of_field = Shaders::Draw2DPost::DepthOfFieldParams.new
    @ssr = Shaders::Draw2DPost::SSRParams.new
    @taa = Shaders::Draw2DPost::TAAParams.new
    @upscale = Shaders::Draw2DPost::UpscaleParams.new
    @lighting_2d = Shaders::Draw2DPost::Lighting2DParams.new

    # *flip_y* multiplies clip-space y (-1 where NDC y runs down the
    # framebuffer, as on Vulkan); *zero_to_one_depth* maps clip depth from
    # OpenGL's [-w, w] to [0, w] (Metal and Vulkan).
    def initialize(*, flip_y : Float32 = 1_f32, zero_to_one_depth : Bool = false)
      @block.target = StaticArray[flip_y, flag(zero_to_one_depth), 0_f32, 0_f32]
    end

    # Packs *draw* and returns the `Draw2D` block's bytes, which stay valid
    # until the next call; `#params` then holds its stage's parameter block. *image* describes the region's texture as the renderer
    # stores it and *mask* the secondary (mask or effect backdrop) texture.
    # *image_bottom_up* and *mask_bottom_up* say a texture's rows are stored
    # bottom-up; *vertex_tint* says a vertex tint image is bound;
    # *encode_output* encodes the output to sRGB for screens without
    # GL_FRAMEBUFFER_SRGB.
    def draw(draw : Draw, image : ImageInfo, mask : ImageInfo? = nil, *, image_bottom_up : Bool = false,
             mask_bottom_up : Bool = false, vertex_tint : Bool = false, encode_output : Bool = false) : Bytes
      material = draw.material
      region = material.region
      width = image.width.to_f32
      height = image.height.to_f32
      tint = material.tint
      block.transform = draw.transform
      block.region = StaticArray[region.x.to_f32 / width, region.y.to_f32 / height,
        region.width.to_f32 / width, region.height.to_f32 / height]
      block.tint = StaticArray[tint.red, tint.green, tint.blue, tint.alpha]
      block.flags = StaticArray[flag(region.rotated), flag(image.alpha_mode.premultiplied?),
        material.mask.try(&.shader_mode) || 0_f32, flag(mask.try(&.alpha_mode.premultiplied?) || false)]
      block.sources = StaticArray[flag(image_bottom_up), flag(mask_bottom_up), flag(vertex_tint), flag(encode_output)]
      paint = paint(material)
      Slice.new(paint.to_unsafe.as(UInt8*), PAINT_SIZE * sizeof(Float32)).copy_to(block.bytes[PAINT_OFFSET, PAINT_SIZE * sizeof(Float32)])
      @params = params(material)
      block.bytes
    end

    # Packs the parameter block of the stage that draws *material* and
    # returns its bytes (empty for antialiasing), valid until the next call.
    # ameba:disable Metrics/CyclomaticComplexity
    def params(material : Material) : Bytes
      case effect = material.effect
      when Nil
        paint_params(material)
      when ToneMap
        block = @tone_map.clear
        block.exposure = effect.exposure
        block.curve = effect.mode.value.to_f32
        block.bytes
      when Vignette
        block = @vignette.clear
        color = effect.color
        block.color = StaticArray[color.red, color.green, color.blue]
        block.intensity = effect.intensity
        block.smoothness = effect.smoothness
        block.roundness = effect.roundness
        block.bytes
      when Antialias
        Bytes.empty
      when BlendPass
        block = @blend.clear
        block.mode = effect.mode.value.to_f32
        block.bytes
      when DisplacementPass
        block = @displacement.clear
        block.red = StaticArray[effect.red.x, effect.red.y]
        block.green = StaticArray[effect.green.x, effect.green.y]
        block.bytes
      when ColorMatrix
        block = @color_matrix.clear
        block.coefficients = effect.values.each_slice(4).map { |row| StaticArray[row[0], row[1], row[2], row[3]] }.to_a
        block.bytes
      when BlurPass
        block = @blur.clear
        block.sigma = effect.sigma
        block.horizontal = flag(effect.horizontal?)
        block.bytes
      when BloomExtractPass
        block = @bloom_threshold.clear
        block.threshold = effect.threshold
        block.knee = effect.knee
        block.bytes
      when BloomCombinePass
        block = @bloom_composite.clear
        block.intensity = effect.intensity
        block.bytes
      when DepthOfField
        depth_of_field_params(effect)
      when ColorLUT
        block = @color_lut.clear
        block.size = effect.size.to_f32
        block.intensity = effect.intensity
        block.srgb_input = flag(effect.srgb_input?)
        block.bytes
      when SSRPass
        ssr_params(effect)
      when TAAPass
        block = @taa.clear
        cfg = effect.settings
        block.blend_factor = cfg.blend_factor
        block.variance_gamma = cfg.variance_gamma
        block.sharpening = cfg.sharpening
        block.motion = StaticArray[effect.motion_u, effect.motion_v]
        block.bytes
      when UpscalerPass
        block = @upscale.clear
        cfg = effect.settings
        block.sharpness = cfg.sharpness
        block.mode = cfg.mode.value.to_f32
        block.bytes
      when Lighting2DPass
        lighting_2d_params(effect)
      else
        raise ArgumentError.new("Unsupported material effect #{effect.class}")
      end
    end

    private def paint_params(material : Material) : Bytes
      block = @paint_block.clear
      if gradient = material.gradient
        values = @paint
        values.fill(0_f32)
        gradient(values, gradient)
        block.gradient = values[0, 4]
        block.geometry = values[4, 4]
        block.gradient_rows = [values[8, 4], values[12, 4]]
        block.stops = Array.new(gradient.stops.size) { |index| values[16 + index * 4, 4] }
        block.offsets = Array.new(4) { |index| values[80 + index * 4, 4] }
      end
      if pattern = material.pattern
        region = pattern.region
        t = pattern.transform
        block.pattern = StaticArray[pattern.width, pattern.height, pattern.extend_x.value.to_f32, pattern.extend_y.value.to_f32]
        block.pattern_rows = [StaticArray[t.a, t.c, t.e, 0_f32], StaticArray[t.b, t.d, t.f, 0_f32]]
        block.pattern_source = StaticArray[region.original_width.to_f32, region.original_height.to_f32, region.trim_x.to_f32, region.trim_y.to_f32]
        block.pattern_texture = StaticArray[region.texture.width.to_f32, region.texture.height.to_f32, 1_f32, flag(pattern.sampler.filter.linear?)]
      end
      block.bytes
    end

    private def depth_of_field_params(effect : DepthOfField) : Bytes
      block = @depth_of_field.clear
      block.focus_distance = effect.focus_distance
      block.focus_range = effect.focus_range
      block.near = effect.near
      block.far = effect.far
      block.near_radius = effect.near_radius
      block.far_radius = effect.far_radius
      block.orthographic = flag(effect.orthographic?)
      block.bytes
    end

    private def ssr_params(pass : SSRPass) : Bytes
      block = @ssr.clear
      vp = pass.view_projection
      inv = pass.inverse_view_projection
      block.view_projection = Array.new(4) { |column| StaticArray(Float32, 4).new { |row| vp.unsafe_fetch(column * 4 + row) } }
      block.inverse_view_projection = Array.new(4) { |column| StaticArray(Float32, 4).new { |row| inv.unsafe_fetch(column * 4 + row) } }
      block.eye = StaticArray[pass.eye.x, pass.eye.y, pass.eye.z]
      cfg = pass.settings
      block.max_steps = cfg.max_steps.to_f32
      block.step_size = cfg.step_size
      block.max_distance = cfg.max_distance
      block.thickness = cfg.thickness
      block.roughness_cutoff = cfg.roughness_cutoff
      block.intensity = cfg.intensity
      block.edge_fade = cfg.edge_fade
      block.bytes
    end

    private def lighting_2d_params(pass : Lighting2DPass) : Bytes
      block = @lighting_2d.clear
      lights = pass.lighting.lights
      count = {lights.size, 8}.min
      ambient = pass.lighting.ambient
      block.light_count = count.to_f32
      block.viewport = StaticArray[pass.viewport_width, pass.viewport_height]
      block.normal_map = flag(!pass.normal_map.nil?)
      block.ambient = StaticArray[ambient.red, ambient.green, ambient.blue]
      count.times do |index|
        light = lights[index]
        kind = case light.kind
               in .directional? then -2_f32
               in .spot?        then light.outer_cos
               in .point?       then 2_f32
               end
        block.set_light_placement(index, StaticArray[light.position.x, light.position.y, light.radius, light.height])
        block.set_light_color(index, StaticArray[light.color.red, light.color.green, light.color.blue, light.intensity])
        block.set_light_shape(index, StaticArray[light.direction.x, light.direction.y, light.inner_cos, kind])
      end
      block.bytes
    end

    # The legacy paint parameters (`Draw2D.g`) of *material*: metadata, geometry, two affine
    # rows, sixteen straight colors and packed stop offsets for a gradient
    # (0 to 95), then the image pattern (96 to 115) and the image effect
    # (116 to 139, and the slots below 116 that SSR and 2D lighting use). See
    # `shaders/draw2d.slang` and `shaders/draw2d_post.slang` for each field.
    #
    # Raises `ArgumentError` for an effect with a gradient or pattern paint:
    # an effect's fragment stage draws neither.
    def paint(material : Material) : Array(Float32)
      if material.effect && (material.gradient || material.pattern)
        raise ArgumentError.new("Image effects cannot have a gradient or pattern paint")
      end
      data = @paint
      data.fill(0_f32)
      gradient(data, material.gradient)
      effect(data, material)
      pattern(data, material.pattern)
      data
    end

    private def gradient(data : Array(Float32), gradient : Gradient?) : Nil
      return unless gradient
      stops = gradient.stops
      raise ArgumentError.new("This renderer supports at most 16 gradient stops") if stops.size > 16
      data[1] = gradient.spread.value.to_f32
      data[2] = stops.size.to_f32
      data[3] = gradient.interpolation.value.to_f32
      case gradient
      when LinearGradient
        data[0] = 1_f32
        put(data, 4, gradient.x0, gradient.y0, gradient.x1, gradient.y1)
      when TwoCircleGradient
        data[0] = 3_f32
        put(data, 4, gradient.x1, gradient.y1, gradient.radius1, gradient.radius0)
      when RadialGradient
        data[0] = 2_f32
        put(data, 4, gradient.x, gradient.y, gradient.radius, 0_f32)
      else
        raise ArgumentError.new("Unsupported gradient type")
      end
      t = gradient.transform
      put(data, 8, t.a, t.c, t.e, 0_f32)
      put(data, 12, t.b, t.d, t.f, 0_f32)
      if gradient.is_a?(TwoCircleGradient)
        data[11] = gradient.x0
        data[15] = gradient.y0
      end
      stops.each_with_index do |stop, index|
        color = stop.color
        put(data, 16 + index * 4, color.red, color.green, color.blue, color.alpha)
        data[80 + index] = stop.offset
      end
    end

    private def pattern(data : Array(Float32), pattern : ImagePattern?) : Nil
      return unless pattern
      region = pattern.region
      t = pattern.transform
      put(data, 96, pattern.width, pattern.height, pattern.extend_x.value.to_f32, pattern.extend_y.value.to_f32)
      put(data, 100, t.a, t.c, t.e, 0_f32)
      put(data, 104, t.b, t.d, t.f, 0_f32)
      put(data, 108, region.original_width.to_f32, region.original_height.to_f32, region.trim_x.to_f32, region.trim_y.to_f32)
      put(data, 112, region.texture.width.to_f32, region.texture.height.to_f32, 1_f32, flag(pattern.sampler.filter.linear?))
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def effect(data : Array(Float32), material : Material) : Nil
      case effect = material.effect
      when ToneMap
        put(data, 116, 5_f32, effect.exposure, effect.mode.value.to_f32)
      when Vignette
        color = effect.color
        put(data, 116, 11_f32, effect.intensity, effect.smoothness, effect.roundness, color.red, color.green, color.blue)
      when Antialias
        data[116] = 6_f32
      when BlendPass
        unmasked(material, "Blend")
        put(data, 116, 3_f32, effect.mode.value.to_f32)
      when DisplacementPass
        unmasked(material, "Displacement")
        put(data, 116, 4_f32, effect.red.x, effect.red.y, effect.green.x, effect.green.y)
      when ColorMatrix
        data[116] = 1_f32
        effect.values.each_with_index { |value, index| data[120 + index] = value }
      when BlurPass
        put(data, 116, 2_f32, effect.sigma, flag(effect.horizontal?))
      when BloomExtractPass
        put(data, 116, 7_f32, effect.threshold, effect.knee)
      when BloomCombinePass
        unmasked(material, "Bloom")
        put(data, 116, 8_f32, effect.intensity)
      when DepthOfField
        unmasked(material, "Depth-of-field")
        put(data, 116, 9_f32, effect.focus_distance, effect.focus_range, effect.near, effect.far,
          effect.near_radius, effect.far_radius, flag(effect.orthographic?))
      when ColorLUT
        unmasked(material, "Color LUT")
        put(data, 116, 10_f32, effect.size.to_f32, effect.intensity, flag(effect.srgb_input?))
      when SSRPass
        unmasked(material, "SSR")
        pack_ssr(data, effect)
      when TAAPass
        unmasked(material, "TAA")
        cfg = effect.settings
        put(data, 116, 13_f32, cfg.blend_factor, cfg.variance_gamma, cfg.sharpening,
          effect.motion_u, effect.motion_v)
      when UpscalerPass
        cfg = effect.settings
        put(data, 116, 14_f32, cfg.sharpness, cfg.mode.value.to_f32)
      when Lighting2DPass
        unmasked(material, "Lighting2D") if effect.normal_map
        pack_lighting_2d(data, effect)
      when Nil
      else
        raise ArgumentError.new("Unsupported material effect #{effect.class}")
      end
    end

    private def pack_ssr(data : Array(Float32), pass : SSRPass) : Nil
      vp = pass.view_projection
      inv = pass.inverse_view_projection
      16.times { |idx| data[4 + idx] = vp.unsafe_fetch(idx) }
      16.times { |idx| data[20 + idx] = inv.unsafe_fetch(idx) }
      put(data, 36, pass.eye.x, pass.eye.y, pass.eye.z, 0_f32)
      cfg = pass.settings
      put(data, 116, 12_f32, cfg.max_steps.to_f32, cfg.step_size, cfg.max_distance,
        cfg.thickness, cfg.roughness_cutoff, cfg.intensity, cfg.edge_fade)
    end

    private def pack_lighting_2d(data : Array(Float32), pass : Lighting2DPass) : Nil
      lights = pass.lighting.lights
      count = {lights.size, 8}.min
      amb = pass.lighting.ambient
      put(data, 116, 15_f32, count.to_f32, pass.viewport_width, flag(!pass.normal_map.nil?),
        amb.red, amb.green, amb.blue, pass.viewport_height)
      count.times do |idx|
        light = lights[idx]
        base = 4 + idx * 12
        put(data, base, light.position.x, light.position.y, light.radius, light.height)
        put(data, base + 4, light.color.red, light.color.green, light.color.blue, light.intensity)
        kind_val = case light.kind
                   in .directional? then -2_f32
                   in .spot?        then light.outer_cos
                   in .point?       then 2_f32
                   end
        put(data, base + 8, light.direction.x, light.direction.y, light.inner_cos, kind_val)
      end
    end

    # Effects that read the secondary texture as a backdrop leave no slot
    # for a coverage mask.
    private def unmasked(material : Material, name : String) : Nil
      raise ArgumentError.new("#{name} passes cannot have a coverage mask") if material.mask
    end

    private def put(data : Array(Float32), offset : Int32, *values : Float32) : Nil
      values.each_with_index { |value, index| data[offset + index] = value }
    end

    private def flag(value : Bool) : Float32
      value ? 1_f32 : 0_f32
    end
  end
end
