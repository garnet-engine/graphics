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

    getter block = Shaders::Draw2D::Draw2D.new

    # The parameter block of the last `#draw`'s fragment stage, valid until
    # the next call. Empty for a stage without one (antialiasing), which
    # needs nothing bound at `PARAMS_BINDING`.
    getter params = Bytes.empty

    # True when `#params` is the zeroed default `Draw2DPaint` block (no
    # gradient, pattern, or effect), so renderers can bind a static zeroed
    # uniform buffer once per pass instead of re-uploading per draw.
    getter? default_paint_params = false

    # True when `#params` references an immutable cached `Bytes` slice (either
    # the zeroed default paint block or a cached gradient paint block), so
    # renderers can elide redundant parameter uploads when consecutive draws
    # reuse the same slice.
    getter? stable_paint_params = false

    MAX_GRADIENT_CACHE = 256

    @paint_block = Shaders::Draw2D::Draw2DPaint.new
    @default_paint_bytes = Bytes.new(Shaders::Draw2D::Draw2DPaint::SIZE, 0_u8)
    @gradient_cache = {} of Gradient => Bytes
    @last_gradient : Gradient? = nil
    @last_gradient_bytes : Bytes? = nil
    @blend = Shaders::Draw2D::BlendParams.new
    @displacement = Shaders::Draw2D::DisplacementParams.new
    @color_matrix = Shaders::Draw2D::ColorMatrixParams.new
    @blur = Shaders::Draw2D::BlurParams.new
    @tone_map = Shaders::Draw2D::ToneMapParams.new
    @bloom_threshold = Shaders::Draw2D::BloomThresholdParams.new
    @bloom_composite = Shaders::Draw2D::BloomCompositeParams.new
    @color_lut = Shaders::Draw2D::ColorLutParams.new
    @vignette = Shaders::Draw2D::VignetteParams.new
    @color_grade = Shaders::Draw2D::ColorGradeParams.new
    @depth_of_field = Shaders::Draw2DPost::DepthOfFieldParams.new
    @ssr = Shaders::Draw2DPost::SSRParams.new
    @taa = Shaders::Draw2DPost::TAAParams.new
    @upscale = Shaders::Draw2DPost::UpscaleParams.new
    @lighting_2d = Shaders::Draw2DPost::Lighting2DParams.new
    @motion_blur = Shaders::Draw2DPost::MotionBlurParams.new
    @msdf_text = Shaders::Draw2D::MsdfTextParams.new
    @flip_y : Float32
    @zero_to_one_depth : Float32

    # *flip_y* multiplies clip-space y (-1 where NDC y runs down the
    # framebuffer, as on Vulkan); *zero_to_one_depth* maps clip depth from
    # OpenGL's [-w, w] to [0, w] (Metal and Vulkan).
    def initialize(*, flip_y : Float32 = 1_f32, zero_to_one_depth : Bool = false)
      @flip_y = flip_y
      @zero_to_one_depth = flag(zero_to_one_depth)
      @block.target = StaticArray[@flip_y, @zero_to_one_depth, 0_f32, 0_f32]
    end

    # Packs *draw* and returns the `Draw2D` block's bytes, which stay valid
    # until the next call; `#params` then holds its stage's parameter block.
    # *image* describes the region's texture as the renderer stores it and *mask* the secondary (mask or effect backdrop) texture.
    # *image_bottom_up*, *mask_bottom_up* and *aux_bottom_up* say a texture's rows are stored
    # bottom-up; *vertex_tint* says a vertex tint image is bound;
    # *encode_output* encodes the output to sRGB for screens without
    # GL_FRAMEBUFFER_SRGB.
    def draw(draw : Draw, image : ImageInfo, mask : ImageInfo? = nil, *, image_bottom_up : Bool = false,
             mask_bottom_up : Bool = false, vertex_tint : Bool = false, encode_output : Bool = false,
             aux_bottom_up : Bool = false) : Bytes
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
      block.target = StaticArray[@flip_y, @zero_to_one_depth, flag(aux_bottom_up), 0_f32]
      @params = params(material)
      block.bytes
    end

    # Packs the parameter block of the stage that draws *material* and
    # returns its bytes (empty for antialiasing), valid until the next call.
    #
    # Raises `ArgumentError` for an effect with a gradient or pattern paint
    # (an effect's stage draws neither), and for a coverage mask on an
    # effect that reads its secondary texture as an input.
    # ameba:disable Metrics/CyclomaticComplexity
    def params(material : Material) : Bytes
      if material.effect && (material.gradient || material.pattern)
        raise ArgumentError.new("Image effects cannot have a gradient or pattern paint")
      end
      @default_paint_params = false
      @stable_paint_params = false
      case effect = material.effect
      when Nil
        paint_params(material)
      when ToneMap
        @default_paint_params = false
        block = @tone_map.clear
        block.exposure = effect.exposure
        block.curve = effect.mode.value.to_f32
        block.bytes
      when Vignette
        @default_paint_params = false
        block = @vignette.clear
        color = effect.color
        block.color = StaticArray[color.red, color.green, color.blue]
        block.intensity = effect.intensity
        block.smoothness = effect.smoothness
        block.roundness = effect.roundness
        block.bytes
      when Antialias
        @default_paint_params = false
        Bytes.empty
      when ColorGrade
        @default_paint_params = false
        unmasked(material, "Color grade") if effect.lut || effect.bloom
        color_grade_params(effect)
      when BlendPass
        @default_paint_params = false
        unmasked(material, "Blend")
        block = @blend.clear
        block.mode = effect.mode.value.to_f32
        block.bytes
      when DisplacementPass
        @default_paint_params = false
        unmasked(material, "Displacement")
        block = @displacement.clear
        block.red = StaticArray[effect.red.x, effect.red.y]
        block.green = StaticArray[effect.green.x, effect.green.y]
        block.bytes
      when ColorMatrix
        @default_paint_params = false
        block = @color_matrix.clear
        block.coefficients = effect.values.each_slice(4).map { |row| StaticArray[row[0], row[1], row[2], row[3]] }.to_a
        block.bytes
      when BlurPass
        @default_paint_params = false
        block = @blur.clear
        block.sigma = effect.sigma
        block.horizontal = flag(effect.horizontal?)
        block.spacing = effect.spacing
        block.bytes
      when BloomExtractPass
        @default_paint_params = false
        block = @bloom_threshold.clear
        block.threshold = effect.threshold
        block.knee = effect.knee
        block.downsample = flag(effect.downsample?)
        block.bytes
      when BloomCombinePass
        @default_paint_params = false
        unmasked(material, "Bloom")
        block = @bloom_composite.clear
        block.intensity = effect.intensity
        block.bytes
      when DepthOfField
        @default_paint_params = false
        unmasked(material, "Depth-of-field")
        depth_of_field_params(effect)
      when ColorLUT
        @default_paint_params = false
        unmasked(material, "Color LUT")
        block = @color_lut.clear
        block.size = effect.size.to_f32
        block.intensity = effect.intensity
        block.srgb_input = flag(effect.srgb_input?)
        block.bytes
      when SSRPass
        @default_paint_params = false
        unmasked(material, "SSR")
        ssr_params(effect)
      when TAAPass
        @default_paint_params = false
        unmasked(material, "TAA")
        block = @taa.clear
        cfg = effect.settings
        block.blend_factor = cfg.blend_factor
        block.variance_gamma = cfg.variance_gamma
        block.sharpening = cfg.sharpening
        block.use_velocity = flag(!effect.velocity.nil?)
        block.motion = StaticArray[effect.motion_u, effect.motion_v]
        block.bytes
      when MotionBlurPass
        @default_paint_params = false
        unmasked(material, "Motion blur")
        block = @motion_blur.clear
        cfg = effect.settings
        block.intensity = cfg.intensity
        block.max_radius_px = cfg.max_radius_px
        block.samples = cfg.samples.to_f32
        block.bytes
      when UpscalerPass
        @default_paint_params = false
        block = @upscale.clear
        cfg = effect.settings
        block.sharpness = cfg.sharpness
        block.mode = cfg.mode.value.to_f32
        block.bytes
      when Lighting2DPass
        @default_paint_params = false
        unmasked(material, "Lighting2D") if effect.normal_map
        lighting_2d_params(effect)
      when MsdfTextEffect
        @default_paint_params = false
        msdf_text_params(effect, material)
      when CanvasShaderPass
        @default_paint_params = false
        unmasked(material, "CanvasShader") if effect.secondary
        effect.parameter_bytes
      else
        raise ArgumentError.new("Unsupported material effect #{effect.class}")
      end
    end

    private def paint_params(material : Material) : Bytes
      gradient = material.gradient
      pattern = material.pattern
      if gradient.nil? && pattern.nil?
        @default_paint_params = true
        @stable_paint_params = true
        return @default_paint_bytes
      end
      if pattern.nil? && gradient
        @default_paint_params = false
        @stable_paint_params = true
        if (last = @last_gradient) && (last.same?(gradient) || last == gradient) && (bytes = @last_gradient_bytes)
          return bytes
        end
        if cached = @gradient_cache[gradient]?
          @last_gradient = gradient
          @last_gradient_bytes = cached
          return cached
        end
        block = @paint_block.clear
        gradient_params(block, gradient)
        packed = block.bytes.dup
        @gradient_cache.clear if @gradient_cache.size >= MAX_GRADIENT_CACHE
        @gradient_cache[gradient] = packed
        @last_gradient = gradient
        @last_gradient_bytes = packed
        return packed
      end
      @default_paint_params = false
      @stable_paint_params = false
      block = @paint_block.clear
      gradient_params(block, gradient)
      if pattern
        region = pattern.region
        t = pattern.transform
        block.pattern = StaticArray[pattern.width, pattern.height, pattern.extend_x.value.to_f32, pattern.extend_y.value.to_f32]
        block.pattern_rows = [StaticArray[t.a, t.c, t.e, 0_f32], StaticArray[t.b, t.d, t.f, 0_f32]]
        block.pattern_source = StaticArray[region.original_width.to_f32, region.original_height.to_f32, region.trim_x.to_f32, region.trim_y.to_f32]
        block.pattern_texture = StaticArray[region.texture.width.to_f32, region.texture.height.to_f32, 1_f32, flag(pattern.sampler.filter.linear?)]
      end
      block.bytes
    end

    # The gradient's kind (1 linear, 2 radial, 3 two-circle), spread, stop
    # count and interpolation; its geometry (two-circle: the end circle, the
    # start circle's centre in the rows' last column); its inverse
    # transform's rows; its straight stop colors; and their offsets, four to
    # a vector.
    private def gradient_params(block : Shaders::Draw2D::Draw2DPaint, gradient : Gradient?) : Nil
      return unless gradient
      count = gradient.stop_count
      raise ArgumentError.new("This renderer supports at most 16 gradient stops") if count > 16
      kind, geometry = case gradient
                       when LinearGradient
                         {1_f32, StaticArray[gradient.x0, gradient.y0, gradient.x1, gradient.y1]}
                       when TwoCircleGradient
                         {3_f32, StaticArray[gradient.x1, gradient.y1, gradient.radius1, gradient.radius0]}
                       when RadialGradient
                         {2_f32, StaticArray[gradient.x, gradient.y, gradient.radius, 0_f32]}
                       else
                         raise ArgumentError.new("Unsupported gradient type")
                       end
      block.gradient = StaticArray[kind, gradient.spread.value.to_f32, count.to_f32, gradient.interpolation.value.to_f32]
      block.geometry = geometry
      t = gradient.transform
      start_x, start_y = gradient.is_a?(TwoCircleGradient) ? {gradient.x0, gradient.y0} : {0_f32, 0_f32}
      block.gradient_rows = {StaticArray[t.a, t.c, t.e, start_x], StaticArray[t.b, t.d, t.f, start_y]}
      offsets = StaticArray(Float32, 16).new(0_f32)
      gradient.each_stop do |stop, index|
        color = stop.color
        block.set_stops(index, StaticArray[color.red, color.green, color.blue, color.alpha])
        offsets[index] = stop.offset
      end
      4.times { |index| block.set_offsets(index, offsets.to_slice[index * 4, 4]) }
    end

    # The fused grade's steps; a missing LUT, vignette or bloom has zero intensity.
    private def color_grade_params(grade : ColorGrade) : Bytes
      block = @color_grade.clear
      if tone_map = grade.tone_map
        block.tone_map = 1_f32
        block.exposure = tone_map.exposure
        block.curve = tone_map.mode.value.to_f32
      end
      if lut = grade.lut
        block.lut_intensity = lut.intensity
        block.lut_size = lut.size.to_f32
        block.lut_srgb_input = flag(lut.srgb_input?)
      end
      if vignette = grade.vignette
        color = vignette.color
        block.vignette_intensity = vignette.intensity
        block.vignette_smoothness = vignette.smoothness
        block.vignette_color = StaticArray[color.red, color.green, color.blue]
        block.vignette_roundness = vignette.roundness
      end
      block.bloom_intensity = grade.bloom_intensity if grade.bloom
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
      block.use_aux = flag(!pass.normal_roughness.nil?)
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
      block.material_params = StaticArray[
        flag(!pass.specular_map.nil?),
        pass.normal_scale,
        pass.shininess,
        pass.shadow_softness,
      ]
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
        block.set_light_flags(index, StaticArray[flag(light.casts_shadows?), 0_f32, 0_f32, 0_f32])
      end
      occ_index = 0
      pass.lighting.occluders.each do |occluder|
        break if occ_index >= 64
        occluder.each_segment do |seg_a, seg_b|
          break if occ_index >= 64
          block.set_occluders(occ_index, StaticArray[seg_a.x, seg_a.y, seg_b.x, seg_b.y])
          occ_index += 1
        end
      end
      block.occluder_count = occ_index.to_f32
      block.bytes
    end

    private def msdf_text_params(effect : MsdfTextEffect, material : Material) : Bytes
      block = @msdf_text.clear
      tex = material.region.texture
      outline = effect.outline_color
      shadow = effect.shadow_color
      block.px_range = effect.px_range
      block.mode = effect.mode.value.to_f32
      block.outline_width = effect.outline_width
      block.shadow_softness = effect.shadow_softness
      block.outline_color = StaticArray[outline.red, outline.green, outline.blue, outline.alpha]
      block.shadow_color = StaticArray[shadow.red, shadow.green, shadow.blue, shadow.alpha]
      block.shadow_offset = StaticArray[effect.shadow_offset.x, effect.shadow_offset.y]
      block.atlas_size = StaticArray[tex.width.to_f32, tex.height.to_f32]
      block.bytes
    end

    # Effects that read the secondary texture as a backdrop leave no slot
    # for a coverage mask.
    private def unmasked(material : Material, name : String) : Nil
      raise ArgumentError.new("#{name} passes cannot have a coverage mask") if material.mask
    end

    private def flag(value : Bool) : Float32
      value ? 1_f32 : 0_f32
    end
  end
end
