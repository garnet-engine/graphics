require "./shaders/draw2d"

module Garnet::Graphics
  # Packs the per-draw `Shaders::Draw2D::Draw2D` uniform block of the 2D
  # pipeline (`shaders/draw2d.slang` and `shaders/draw2d_post.slang`) that
  # every renderer uploads for each `Draw`. Create one per renderer with its
  # clip-space conventions, then call `#draw` for each draw and upload the
  # bytes it returns before the next call. Every 2D fragment stage reads this
  # block; `Draw2DFragment.for` picks the stage that draws a material.
  class Draw2DUniforms
    # Paint parameters: 35 vectors of four floats.
    PAINT_SIZE = 140

    # Byte offset of the paint parameters inside the block.
    PAINT_OFFSET = Shaders::Draw2D::Draw2D::FIELDS.find!(&.name.== "g").offset

    getter block = Shaders::Draw2D::Draw2D.new
    @paint = Array(Float32).new(PAINT_SIZE, 0_f32)

    # *flip_y* multiplies clip-space y (-1 where NDC y runs down the
    # framebuffer, as on Vulkan); *zero_to_one_depth* maps clip depth from
    # OpenGL's [-w, w] to [0, w] (Metal and Vulkan).
    def initialize(*, flip_y : Float32 = 1_f32, zero_to_one_depth : Bool = false)
      @block.target = StaticArray[flip_y, flag(zero_to_one_depth), 0_f32, 0_f32]
    end

    # Packs *draw* and returns the block's bytes, which stay valid until the
    # next call. *image* describes the region's texture as the renderer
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
      block.bytes
    end

    # The paint parameters of *material*: metadata, geometry, two affine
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
