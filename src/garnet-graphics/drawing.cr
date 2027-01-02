module Garnet::Graphics
  enum MaskMode
    Alpha
    Luminance
    LuminanceSRGB
  end

  struct CoverageMask
    getter texture : Texture
    getter mode : MaskMode
    getter? inverted : Bool

    def initialize(@texture, @mode = MaskMode::Alpha, @inverted = false)
    end

    def shader_mode : Float32
      return inverted? ? 6_f32 : 5_f32 if mode.luminance_srgb?
      (1 + (mode.luminance? ? 1 : 0) + (inverted? ? 2 : 0)).to_f32
    end
  end

  # Immutable geometry producer. Optional modules can provide primitives without
  # introducing a dependency from graphics to their own data types.
  abstract class Primitive
    abstract def each_draw(&block : Draw ->)

    def each_draw(tolerance : Float64, &block : Draw ->)
      each_draw(&block)
    end

    # Optional preparation context for geometry specified in output pixel units.
    # Returned mesh positions and paint coordinates remain primitive-local.
    def each_draw(tolerance : Float64, local_to_pixels : Garnet::Math::Mat4, &block : Draw ->)
      each_draw(tolerance, &block)
    end

    # :nodoc:
    # Reports whether this primitive samples an HDR texture.
    def hdr_source? : Bool
      false
    end
  end

  class MeshPrimitive < Primitive
    def initialize(@draw : Draw)
    end

    # :nodoc:
    # Reports whether this primitive draws *mesh* with *material*. Only
    # meaningful for primitives built by `Recorder#draw_mesh`, whose draw
    # otherwise has default settings.
    def same_mesh?(mesh : Mesh, material : Material) : Bool
      @draw.mesh == mesh && @draw.material == material
    end

    # :nodoc:
    def hdr_source? : Bool
      @draw.material.region.texture.resource.info.format.hdr?
    end

    def each_draw(&block : Draw ->)
      block.call(@draw)
    end
  end

  # An opaque rectangle used as clip geometry. Keeping its dimensions lets
  # renderers use hardware clipping when the transform preserves the axes.
  class RectangleClip < MeshPrimitive
    getter width : Float32, height : Float32

    def initialize(@width, @height)
      super(Draw.new(Drawing::QUAD, Material.new(TextureRegion.new(Drawing.white)),
        Garnet::Math::Mat4.identity.scale(width, height)))
    end
  end

  abstract class DrawingOp
  end

  class PrimitiveOp < DrawingOp
    getter primitive : Primitive
    getter transform : Garnet::Math::Mat4

    def initialize(@primitive, @transform = Garnet::Math::Mat4.identity)
    end
  end

  class LayerOp < DrawingOp
    getter content : Drawing
    getter mask : Drawing?
    getter opacity : Float32
    getter mask_mode : MaskMode
    getter? inverted : Bool

    def initialize(@content, @opacity = 1_f32, @mask = nil, @mask_mode = MaskMode::Alpha, @inverted = false)
      raise ArgumentError.new("Opacity must be finite and within 0..1") unless opacity.finite? && (0_f32..1_f32).includes?(opacity)
    end
  end

  class RectangleClipOp < DrawingOp
    getter content : Drawing, rectangle : RectangleClip, transform : Garnet::Math::Mat4

    def initialize(@content, @rectangle, @transform)
    end

    def mask : Drawing
      Drawing.adopt([PrimitiveOp.new(rectangle, transform).as(DrawingOp)])
    end
  end

  class PictureOp < DrawingOp
    getter content : Drawing
    getter transform : Garnet::Math::Mat4

    def initialize(@content, @transform = Garnet::Math::Mat4.identity)
    end
  end

  # Stores an ordered snapshot of drawing operations for rendering or composition.
  class Drawing
    include Indexable(DrawingOp)
    @operations : Array(DrawingOp)

    # Copies *operations* in enumeration order.
    def initialize(operations : Enumerable(DrawingOp))
      @operations = operations.to_a.dup
    end

    private def initialize(*, adopt operations : Array(DrawingOp))
      @operations = operations
    end

    # :nodoc:
    # Wraps *operations* without copying them. The caller hands the array
    # over and must never modify it again, because the drawing may already
    # be in use by a render thread.
    def self.adopt(operations : Array(DrawingOp)) : Drawing
      new(adopt: operations)
    end

    # Returns the number of top-level operations.
    def size : Int32
      @operations.size
    end

    # Returns the operation at *index* for `Indexable`.
    def unsafe_fetch(index : Int)
      @operations[index]
    end

    # Yields a recorder and returns a drawing containing the recorded operations.
    def self.record(&block : Recorder ->) : Drawing
      recorder = Recorder.new
      yield recorder
      recorder.take
    end

    # Creates a unit quad mesh with matching normalized UV coordinates.
    def self.quad : Mesh
      Mesh.new(Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 0_f32, 1_f32, 1_f32]),
        Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 0_f32, 1_f32, 1_f32]),
        Stream(UInt32).new([0_u32, 1_u32, 2_u32, 2_u32, 1_u32, 3_u32]))
    end

    WHITE = Texture.new(Image.new(1, 1, Bytes[255, 255, 255, 255]))
    QUAD  = quad

    # Returns the shared opaque white texture used for untextured draws.
    def self.white : Texture
      WHITE
    end
  end

  # Builds a `Drawing` from primitives, nested drawings, and compositing layers.
  #
  # Each recorded operation captures the current transform. Use `#save` to
  # scope transform changes while retaining the operations recorded in its block.
  class Recorder
    @operations = [] of DrawingOp
    @transform : Garnet::Math::Mat4 = Garnet::Math::Mat4.identity
    # The most recent `#draw_mesh` primitive, reused while mesh and material
    # repeat. Primitives are immutable, so sharing one between operations
    # (and frames) is safe.
    @last_mesh : MeshPrimitive? = nil

    # Returns a snapshot of the currently recorded operations.
    def finish : Drawing
      Drawing.new(@operations)
    end

    # :nodoc:
    # Returns the recorded operations as a drawing without copying them and
    # starts a new, empty list. Used when the recorder is about to be dropped.
    def take : Drawing
      drawing = Drawing.adopt(@operations)
      @operations = [] of DrawingOp
      drawing
    end

    # :nodoc:
    # Records the block into a separate operation list under a saved
    # transform and returns it as a drawing. The outer list is restored.
    def group(&) : Drawing
      parent = @operations
      @operations = [] of DrawingOp
      begin
        save { yield }
        Drawing.adopt(@operations)
      ensure
        @operations = parent
      end
    end

    # Records *primitive* with the current transform.
    def draw(primitive : Primitive)
      @operations << PrimitiveOp.new(primitive, @transform)
    end

    # Composes *content* as a nested drawing under the current transform.
    def draw(content : Drawing)
      @operations << PictureOp.new(content, @transform)
    end

    # Records *content* to use as the pattern source for *primitive*.
    #
    # *target* defines the pattern's intermediate rendering extent and *mapping*
    # optionally maps primitive coordinates into the pattern.
    def draw_pattern(content : Drawing, target : RenderTarget, primitive : Primitive, mapping : PatternMapping? = nil)
      @operations << PatternOp.new(content, target, primitive, mapping, @transform)
    end

    # Records *mesh* using *material* and the current transform.
    def draw_mesh(mesh : Mesh, material : Material)
      primitive = @last_mesh
      unless primitive && primitive.same_mesh?(mesh, material)
        primitive = @last_mesh = MeshPrimitive.new(Draw.new(mesh, material))
      end
      draw(primitive)
    end

    # Draws *region* from the local origin with *width* and *height* in drawing units.
    def draw_image(region : TextureRegion, width : Number, height : Number)
      save do
        scale(width, height)
        draw_mesh(Drawing::QUAD, Material.new(region))
      end
    end

    # Draws a 9-slice *patch* from the local origin sized to *width* by *height* in one draw call.
    def draw_nine_patch(patch : NinePatch, width : Number, height : Number, *,
                        sampler : Sampler = Sampler.new, tint : Garnet::Color = Garnet::Color::WHITE,
                        blend : DirectBlend = DirectBlend::SourceOver) : Nil
      draw(MeshPrimitive.new(patch.draw(width, height, sampler: sampler, tint: tint, blend: blend)))
    end

    # Postmultiplies the current transform by *matrix* for subsequent operations.
    def transform(matrix : Garnet::Math::Mat4)
      @transform = @transform * matrix
    end

    # Appends a translation by *x* and *y* in local drawing units.
    def translate(x : Number, y : Number)
      transform(Garnet::Math::Mat4.identity.translate(x, y))
    end

    # Appends a translation by *offset* in local drawing units.
    def translate(offset : Garnet::Math::Vec2)
      translate(offset.x, offset.y)
    end

    # Appends scaling by the dimensionless factors *x* and *y*.
    def scale(x : Number, y : Number)
      transform(Garnet::Math::Mat4.identity.scale(x, y))
    end

    # Appends uniform scaling by *factor*.
    def scale(factor : Number)
      scale(factor, factor)
    end

    # Appends scaling by the per-axis *factors*.
    def scale(factors : Garnet::Math::Vec2)
      scale(factors.x, factors.y)
    end

    # Appends a rotation about the local Z axis through *radians*.
    def rotate(radians : Number)
      transform(Garnet::Math::Mat4.identity.rotate_z(radians))
    end

    # Restores the previous transform after yielding, even if the block raises.
    def save(&)
      previous = @transform
      begin
        yield
      ensure
        @transform = previous
      end
    end

    # Records a group and composites it with *opacity* and an optional *mask*.
    #
    # *mask_mode* controls how coverage is sampled. *inverted* reverses the sampled coverage.
    def layer(opacity : Number = 1_f32, mask : Drawing? = nil, mask_mode : MaskMode = MaskMode::Alpha, inverted = false, &)
      content = group { yield }
      @operations << LayerOp.new(content, opacity.to_f32, mask, mask_mode, inverted)
    end
  end

  # Plans shared drawing and compositing passes for concrete renderer backends.
  #
  # `Drawing` operations use top-left user coordinates. Legacy `Draw` arrays use
  # clip coordinates. The backend owns draw execution and mask sampling.
  module DrawingRenderer
    # Capability flags reported by this renderer backend.
    def features : RendererFeatures
      RendererFeatures.compatibility
    end

    # Dispatches a compute pass on backends that support compute shaders.
    def dispatch_compute(pass : ComputePass) : Nil
      raise NotImplementedError.new("Compute shaders are not supported by #{self.class}")
    end

    # Reads back the current GPU bytes of a writable `StorageBuffer` populated by `dispatch_compute`.
    def readback_storage(buffer : StorageBuffer) : Bytes
      buffer.bytes.dup
    end

    # Uploads *mesh* streams to the cache used by 3D draws and returns the mesh descriptor.
    def prepare(mesh : Mesh3D) : Mesh3D
      check
      render_scope do
        upload(mesh.positions, @floats)
        upload(mesh.indices, @indices)
        mesh.uvs.try { |stream| upload(stream, @floats) }
        mesh.normals.try { |stream| upload(stream, @floats) }
        mesh.colors.try { |stream| upload(stream, @floats) }
        mesh.tangents.try { |stream| upload(stream, @floats) }
      end
      mesh
    end

    # Renders a 3D *frame* and returns the color texture for its target.
    #
    # The renderer may recycle that target when used again. Use a distinct target
    # when subsequent rendering must preserve a previous result.
    def render(frame : Frame3D) : Texture
      render_scope do
        mark = transient_targets.checkpoint
        begin
          render_3d_pipeline(frame, scratch: false)
        ensure
          transient_targets.release_since(mark)
        end
      end
    end

    private def render_transient_3d(frame : Frame3D) : Texture
      mark = transient_targets.checkpoint
      output = nil.as(Texture?)
      begin
        output = render_3d_pipeline(frame, scratch: true)
        output
      ensure
        transient_targets.release_since(mark, keep: output)
      end
    end

    private class TAAHistorySlot
      getter targets : Tuple(RenderTarget, RenderTarget)
      property texture : Texture? = nil
      property previous_vp : Garnet::Math::Mat4? = nil
      property previous_time : Float32? = nil
      property parity : Int32 = 0

      def initialize(width : Int32, height : Int32, format : ColorFormat)
        @targets = {
          RenderTarget.new(width, height, format: format),
          RenderTarget.new(width, height, format: format),
        }
      end

      def next_target : RenderTarget
        target = @targets[@parity]
        @parity = 1 - @parity
        target
      end
    end

    @__taa_history : Hash(Tuple(Int32, Int32, ColorFormat), TAAHistorySlot)?
    @__taa_frame_index : UInt64 = 0_u64

    # Clear the TAA textures, jitter index and velocity history after a camera cut.
    def reset_taa_history : Nil
      @__taa_history.try(&.clear)
      @__taa_frame_index = 0_u64
    end

    private def render_3d_pipeline(frame : Frame3D, *, scratch : Bool) : Texture
      upscaler = frame.output.color? ? frame.upscaler : nil
      needs_upscale = !upscaler.nil? && upscaler.scale < 0.999_f32
      ssr = frame.output.color? ? frame.ssr : nil
      taa = frame.output.color? ? frame.taa : nil
      motion_blur = frame.output.color? ? frame.motion_blur : nil
      has_post = needs_upscale || !ssr.nil? || !taa.nil? || !motion_blur.nil?

      work_frame = scaled_work_frame(frame, upscaler, needs_upscale)
      scene_frame = jittered_work_frame(work_frame, taa)
      image = render_color_input_3d(scene_frame, scratch || has_post)

      if (outline = work_frame.outline) && (mask = work_frame.outline_mask)
        image = outline_3d(image, render_transient_3d(mask), work_frame.target, outline, scratch: scratch || has_post)
      end

      return image unless has_post
      apply_3d_post_passes(frame, work_frame, image, ssr, taa, motion_blur, needs_upscale ? upscaler : nil, scratch: scratch)
    end

    private def render_color_input_3d(frame, transient)
      source = frame.scene_color_source
      return render_profiled_scene_3d(frame, transient) unless source

      # One transient image for the whole view. Use the same jitter, scale,
      # shadow atlas and lighting for both passes, and run post only once.
      previous = @__shared_shadow_inputs
      with_shadow_atlas_scope do
        if frame.shadow || !frame.shadows.empty?
          shared = shadow_inputs_3d(frame)
          @__shared_shadow_inputs = {frame.shadow, frame.shadows, shared}
        end
        snapshot = render_profiled_scene_3d(source, true)
        render_profiled_scene_3d(frame.with_scene_color(snapshot), transient)
      ensure
        @__shared_shadow_inputs = previous
      end
    end

    private def render_profiled_scene_3d(frame, transient)
      profile_3d_pass(frame) do
        transient ? render_scene_3d_transient(frame) : render_scene_3d(frame)
      end
    end

    private def scaled_work_frame(frame : Frame3D, upscaler : Upscaler3D?, needs_upscale : Bool) : Frame3D
      return frame unless needs_upscale && upscaler
      uw, uh = upscaler.render_size(frame.target.width, frame.target.height)
      frame.with_target(RenderTarget.new(uw, uh, format: frame.target.format, msaa: frame.target.msaa))
    end

    private def jittered_work_frame(work_frame : Frame3D, taa : TAA3D?) : Frame3D
      return work_frame unless taa
      jitter = TemporalJitter.new(@__taa_frame_index, taa.jitter_length)
      @__taa_frame_index &+= 1
      vp = jitter.jittered_projection(work_frame.view_projection, work_frame.target.width, work_frame.target.height)
      work_frame.with_view_projection(vp)
    end

    private def render_velocity_3d(work_frame : Frame3D, slot : TAAHistorySlot) : Texture
      vel_frame = work_frame.velocity_frame(previous_time: work_frame.previous_time || slot.previous_time)
      vel_frame.previous_view_projection = work_frame.previous_view_projection || slot.previous_vp || work_frame.view_projection
      render_transient_3d(vel_frame)
    end

    private def taa_slot(target : RenderTarget) : TAAHistorySlot
      history_map = (@__taa_history ||= {} of Tuple(Int32, Int32, ColorFormat) => TAAHistorySlot)
      key = {target.width, target.height, target.format}
      history_map[key] ||= TAAHistorySlot.new(target.width, target.height, target.format)
    end

    private def apply_3d_post_passes(frame : Frame3D, work_frame : Frame3D, image : Texture,
                                     ssr : SSR3D?, taa : TAA3D?, motion_blur : MotionBlur3D?, upscaler : Upscaler3D?,
                                     *, scratch : Bool) : Texture
      current = image
      if ssr
        depth_tex = render_transient_3d(work_frame.depth_frame)
        nr_tex = render_transient_3d(work_frame.normal_roughness_frame)
        pass = SSRPass.new(depth_tex, ssr, work_frame.view_projection, work_frame.inverse_view_projection, work_frame.eye,
          normal_roughness: nr_tex)
        final_step = !taa && !motion_blur && !upscaler && !scratch
        current = final_step ? render([effect_draw(current, pass)], frame.target) : render_transient([effect_draw(current, pass)], work_frame.target)
      end

      if taa || (motion_blur && motion_blur.intensity > 0_f32)
        slot = taa_slot(work_frame.target)
        velocity = render_velocity_3d(work_frame, slot)
        if taa
          current = apply_taa_pass(slot, current, taa, velocity)
        else
          # Blur alone advances the clock without producing a new TAA image.
          slot.texture = nil
        end
        if motion_blur && motion_blur.intensity > 0_f32
          pass = MotionBlurPass.new(velocity, motion_blur)
          final_step = !upscaler && !scratch
          current = final_step ? render([effect_draw(current, pass)], frame.target) : render_transient([effect_draw(current, pass)], work_frame.target)
        end
        slot.previous_vp = work_frame.view_projection
        slot.previous_time = work_frame.environment.time
      end

      if upscaler
        pass = UpscalerPass.new(upscaler)
        current = scratch ? render_transient([effect_draw(current, pass)], frame.target) : render([effect_draw(current, pass)], frame.target)
      end

      current
    end

    private def apply_taa_pass(slot : TAAHistorySlot, current : Texture, taa : TAA3D,
                               velocity : Texture) : Texture
      write_target = slot.next_target
      resolved = if prev_tex = slot.texture
                   render([effect_draw(current, TAAPass.new(prev_tex, taa, velocity: velocity))], write_target)
                 else
                   render([surface_draw(current)], write_target)
                 end
      slot.texture = resolved
      resolved
    end

    private def supports_transient_3d? : Bool
      false
    end

    private def render_scene_3d(frame : Frame3D) : Texture
      raise ArgumentError.new("This renderer does not support 3D frames")
    end

    private def render_scene_3d_into(frame : Frame3D, destination : Texture?) : Texture
      render_scene_3d(frame)
    end

    private def render_scene_3d_transient(frame : Frame3D) : Texture
      return render_scene_3d(frame) unless supports_transient_3d?
      created = false
      output = transient_targets.acquire(frame.target) do
        created = true
        render_scene_3d_into(frame, nil)
      end
      render_scene_3d_into(frame, output) unless created
      output
    end

    private def render_shadow_atlas_3d(faces : Array(Frame3D), tile : RenderTarget, cols : Int32, rows : Int32) : Texture?
      nil
    end

    private def render_shadow_atlas_direct_3d(shadow : Shadow3D, tile : RenderTarget, cols : Int32, rows : Int32) : Texture?
      nil
    end

    private def render_shadow_3d(shadow : Shadow3D) : Texture
      with_pass_hint("shadow") do
        # The direct atlas path caches static caster geometry and has no
        # per-view uniforms. Animated casters need complete face frames.
        if !shadow.vertex_casters? && (shadow.cascaded? || shadow.point?)
          tile = shadow.target
          cols, rows = shadow.cascaded? ? {shadow.cascade_count, 1} : {3, 2}
          if direct = render_shadow_atlas_direct_3d(shadow, tile, cols, rows)
            return direct
          end
        end
        faces = shadow.frames
        return render_transient_3d(faces.first) if faces.size == 1
        tile = shadow.target
        cols, rows = shadow.cascaded? ? {faces.size, 1} : {3, 2}
        if direct = render_shadow_atlas_3d(faces, tile, cols, rows)
          return direct
        end
        if shadow.cascaded?
          target = RenderTarget.new(faces.size * tile.width, tile.height)
          images = faces.map { |face| render_transient_3d(face) }
          atlas = Drawing.record do |canvas|
            images.each_with_index do |image, slot|
              canvas.save do
                canvas.translate((slot * tile.width).to_f32, 0_f32)
                canvas.draw_image(TextureRegion.new(image), tile.width.to_f32, tile.height.to_f32)
              end
            end
          end
          return render_content(atlas, target, 1, true)
        end
        target = RenderTarget.new(3 * tile.width, 2 * tile.height)
        images = faces.map { |face| render_transient_3d(face) }
        atlas = Drawing.record do |canvas|
          images.each_with_index do |image, slot|
            canvas.save do
              canvas.translate((slot % 3 * tile.width).to_f32, (slot // 3 * tile.height).to_f32)
              canvas.draw_image(TextureRegion.new(image), tile.width.to_f32, tile.height.to_f32)
            end
          end
        end
        render_content(atlas, target, 1, true)
      end
    end

    EMPTY_SHADOW_FIELDS = Array(Float32).new(Environment3D::UNIFORM_MAX_LIGHTS * 24, 0_f32)
    EMPTY_CASCADES      = Array(Float32).new(60, 0_f32)

    @__shared_shadow_inputs : Tuple(Shadow3D?, Array(BoundShadow3D), Tuple(Texture, Array(Float32), Array(Float32)))? = nil

    private def same_shadow_spec?(cached_shadow : Shadow3D?, cached_bound : Array(BoundShadow3D),
                                  shadow : Shadow3D?, bound : Array(BoundShadow3D)) : Bool
      return false unless cached_shadow.same?(shadow)
      return false unless cached_bound.size == bound.size
      cached_bound.each_with_index do |entry, index|
        other = bound[index]
        return false unless entry.light_index == other.light_index && entry.settings.same?(other.settings)
      end
      true
    end

    private def shadow_inputs_3d(frame : Frame3D) : Tuple(Texture, Array(Float32), Array(Float32))
      shadows = frame.shadows
      if (shared = @__shared_shadow_inputs) && same_shadow_spec?(shared[0], shared[1], frame.shadow, shadows)
        return shared[2]
      end
      if shadows.empty?
        if settings = frame.shadow
          cascades = settings.cascaded? ? settings.cascade_uniforms : EMPTY_CASCADES
          return {render_shadow_3d(settings.for_view(frame)), EMPTY_SHADOW_FIELDS, cascades}
        end
        return {Drawing.white, EMPTY_SHADOW_FIELDS, EMPTY_CASCADES}
      end
      fields = Array(Float32).new(Environment3D::UNIFORM_MAX_LIGHTS * 24, 0_f32)
      cascades = EMPTY_CASCADES

      maps = shadows.map { |bound| {bound, render_shadow_3d(bound.settings.for_view(frame))} }
      if local_atlas = frame.local_shadow_atlas
        return pack_local_shadow_atlas(local_atlas, maps, fields)
      end
      rows = maps.each_slice(2).to_a
      width = rows.max_of { |row| row.sum { |entry| entry[1].width } }
      height = rows.sum { |row| row.max_of { |entry| entry[1].height } }
      target = RenderTarget.new(width, height)
      atlas = Drawing.record do |canvas|
        y = 0
        rows.each do |row|
          x = 0
          row.each do |bound, texture|
            canvas.save do
              canvas.translate(x.to_f32, y.to_f32)
              canvas.draw_image(TextureRegion.new(texture), texture.width.to_f32, texture.height.to_f32)
            end
            settings = bound.settings
            rect = StaticArray[x.to_f32 / width, y.to_f32 / height, texture.width.to_f32 / width, texture.height.to_f32 / height]
            write_bound_shadow_fields(fields, bound, rect)
            cascades = settings.cascade_uniforms(rect) if settings.cascaded?
            x += texture.width
          end
          y += row.max_of { |entry| entry[1].height }
        end
      end
      {render_content(atlas, target, 1, true), fields, cascades}
    end

    private def pack_local_shadow_atlas(local_atlas : LocalShadowAtlas, maps : Array(Tuple(BoundShadow3D, Texture)),
                                        fields : Array(Float32)) : Tuple(Texture, Array(Float32), Array(Float32))
      cascades = EMPTY_CASCADES
      requests = maps.map { |(bound, tex)| {bound.light_index, {tex.width, tex.height}.max} }
      tiles = local_atlas.pack(requests)
      tile_by_light = {} of Int32 => LocalShadowTile
      tiles.each { |tile| tile_by_light[tile.light_index] = tile }
      target = RenderTarget.new(local_atlas.resolution, local_atlas.resolution)
      atlas = Drawing.record do |canvas|
        maps.each do |(bound, texture)|
          next unless tile = tile_by_light[bound.light_index]?
          canvas.save do
            canvas.translate(tile.x.to_f32, tile.y.to_f32)
            canvas.draw_image(TextureRegion.new(texture), tile.size.to_f32, tile.size.to_f32)
          end
          uv = tile.uv_rect
          rect = StaticArray[uv[0], uv[1], uv[2], uv[3]]
          write_bound_shadow_fields(fields, bound, rect)
          cascades = bound.settings.cascade_uniforms(rect) if bound.settings.cascaded?
        end
      end
      {render_content(atlas, target, 1, true), fields, cascades}
    end

    private def write_bound_shadow_fields(fields : Array(Float32), bound : BoundShadow3D, rect : StaticArray(Float32, 4)) : Nil
      return unless bound.light_index < Environment3D::UNIFORM_MAX_LIGHTS
      settings = bound.settings
      offset = bound.light_index * 24
      fields[offset, 16] = settings.shader_transform.to_a
      fields[offset + 16, 4] = rect.to_a
      fields[offset + 20, 4] = [settings.bias, settings.strength, settings.shader_mode, 0_f32]
    end

    private def outline_3d(image : Texture, mask : Texture, target : RenderTarget, style : Outline3D, *, scratch : Bool = false) : Texture
      with_pass_hint("outline") do
        width, height = target.width.to_f32, target.height.to_f32
        stencil = Drawing.record { |canvas| canvas.draw_image(TextureRegion.new(mask), width, height) }
        soft = Drawing.record do |canvas|
          canvas.effects(EffectChain.new([style.blur] of ImageEffect)) { canvas.draw(stencil) }
        end
        result = Drawing.record do |canvas|
          canvas.draw_image(TextureRegion.new(image), width, height)
          canvas.layer(mask: stencil, mask_mode: MaskMode::Luminance, inverted: true) do
            canvas.layer(mask: soft, mask_mode: MaskMode::Luminance) do
              canvas.scale(width, height)
              canvas.draw_mesh(Drawing::QUAD, Material.new(TextureRegion.new(Drawing.white), tint: style.color))
            end
          end
        end
        render_content(result, target, 1, scratch)
      end
    end

    private def resolve_draws_3d(draws : Enumerable(Draw3D)) : Enumerable(Draw3D)
      # Nothing to render to a surface first: pass the list (a frame, usually)
      # on directly. Morph targets are evaluated on the GPU in `mesh3dVertex`.
      return draws if draws.none?(&.surface)
      draws.map do |draw|
        if surface = draw.surface
          texture = render_content(surface.drawing, surface.target, 2, true)
          Draw3D.new(draw.mesh, draw.transform, material: draw.material.with_texture(texture),
            skin: draw.skin, highlighted: draw.highlighted?, previous_transform: draw.previous_transform,
            morph_weights: draw.morph_weights)
        else
          draw
        end
      end
    end

    @__render_storage_depth = 0
    @__profile_frame_depth = 0
    @__frame_profiler : FrameProfiler?
    @__pass_hint : String?

    # Per-frame pass metrics and optional `GARNET_RENDER_DUMP` JSON writer.
    def frame_profiler : FrameProfiler
      @__frame_profiler ||= FrameProfiler.new(renderer_backend_name)
    end

    # Begins an explicit multi-pass profile frame. Must be paired with
    # `#end_profile_frame` on the renderer thread.
    def begin_profile_frame : Bool
      outermost = @__profile_frame_depth == 0
      profiler = frame_profiler
      profiling = outermost && profiler.active?
      if profiling
        gpu_timings.try { |timings| timings.enabled = true } if profiler.dump_path
        profiler.begin_frame
      end
      @__profile_frame_depth += 1
      profiling
    end

    # Estimated resident GPU video memory in bytes (textures, buffers, and
    # transient render targets), or 0 when the backend does not report it.
    def vram_bytes : Int64
      0_i64
    end

    # Finishes an explicit profile frame started by `#begin_profile_frame`.
    def end_profile_frame(profiling : Bool) : Nil
      @__profile_frame_depth -= 1 if @__profile_frame_depth > 0
      if @__profile_frame_depth == 0
        end_gpu_timing_frame
        if profiling
          frame_profiler.vram_bytes = vram_bytes
          frame_profiler.end_frame(gpu_timings)
        end
      end
    end

    # Groups multiple top-level render calls (such as offscreen 3D viewport
    # rendering plus editor UI compositing) into a single `FrameProfiler` and
    # `GPUTimings` frame so all passes stay together in one snapshot.
    def profile_frame(&)
      profiling = begin_profile_frame
      begin
        yield
      ensure
        end_profile_frame(profiling)
      end
    end

    private def end_gpu_timing_frame : Nil
    end

    # Short backend name recorded in `FrameDump` (e.g. `"gl"`, `"metal"`, `"vulkan"`, `"d3d12"`).
    def renderer_backend_name : String
      name = self.class.name.downcase
      return "d3d12" if name.includes?("d3d12")
      return "vulkan" if name.includes?("vulkan")
      return "metal" if name.includes?("metal")
      return "gl" if name.includes?("gl")
      self.class.name
    end

    def with_pass_hint(hint : String, &)
      previous = @__pass_hint
      @__pass_hint = hint
      begin
        yield
      ensure
        @__pass_hint = previous
      end
    end

    private def profile_3d_pass(frame : Frame3D, &)
      profiler = @__frame_profiler
      return yield unless profiler && profiler.recording?
      name = FrameProfiler.pass_name_for_3d(frame, @__pass_hint)
      draws, instances, triangles, materials = profiler.stats_3d_detailed(frame)
      started = Time.instant
      alloc_start = profiler.push_pass_alloc
      alloc_self = 0_i64
      result = begin
        yield
      ensure
        alloc_self = profiler.pop_pass_alloc(alloc_start)
      end
      elapsed_ms = (Time.instant - started).total_milliseconds
      profiler.record_pass(RenderPassDump.new(name, frame.target.width, frame.target.height, frame.msaa,
        FrameProfiler.format_name(frame.target.format), draws, instances, triangles, elapsed_ms,
        materials: materials, allocated_bytes: alloc_self))
      result
    end

    private def profile_2d_pass(name : String, target : RenderTarget, draws : Enumerable(Draw), &)
      profiler = @__frame_profiler
      return yield unless profiler && profiler.recording?
      draw_count, instances, triangles = FrameProfiler.stats_for_2d(draws)
      started = Time.instant
      alloc_start = profiler.push_pass_alloc
      alloc_self = 0_i64
      result = begin
        yield
      ensure
        alloc_self = profiler.pop_pass_alloc(alloc_start)
      end
      elapsed_ms = (Time.instant - started).total_milliseconds
      profiler.record_pass(RenderPassDump.new(name, target.width, target.height, target.msaa,
        FrameProfiler.format_name(target.format), draw_count, instances, triangles, elapsed_ms,
        allocated_bytes: alloc_self))
      result
    end

    private def render_storage_active? : Bool
      @__render_storage_depth > 0
    end

    private def maintain_render_storage : Nil
    end

    private def release_ephemeral_mesh(mesh : Mesh) : Nil
    end

    private def render_scope(&)
      outermost = @__render_storage_depth == 0 && @__profile_frame_depth == 0
      profiler = frame_profiler
      profiling = outermost && profiler.active?
      if profiling
        gpu_timings.try { |timings| timings.enabled = true } if profiler.dump_path
        profiler.begin_frame
      end
      @__render_storage_depth += 1
      begin
        yield
      ensure
        @__render_storage_depth -= 1
        maintain_render_storage unless render_storage_active?
        if outermost
          end_gpu_timing_frame
          profiler.end_frame(gpu_timings) if profiling
        end
      end
    end

    private def transient_targets : TransientTargets
      @__transient_targets ||= TransientTargets.new(->(texture : Texture) { destroy_transient(texture) })
    end

    def transient_allocations : UInt64
      transient_targets.allocations
    end

    def transient_active_bytes : Int64
      transient_targets.active_bytes
    end

    def transient_peak_active_bytes : Int64
      transient_targets.peak_active_bytes
    end

    def transient_reuses : UInt64
      transient_targets.reuses
    end

    def transient_active_limit : Int64
      transient_targets.active_limit
    end

    def transient_idle_bytes : Int64
      transient_targets.idle_bytes
    end

    def transient_idle_budget : Int64
      transient_targets.idle_budget
    end

    def transient_idle_budget=(bytes : Int64)
      check
      transient_targets.idle_budget = bytes
    end

    def transient_active_limit=(bytes : Int64)
      check
      transient_targets.active_limit = bytes
    end

    private def clear_transient_targets
      @__transient_targets.try(&.clear)
    end

    private def render_transient(draws : Enumerable(Draw), target : RenderTarget) : Texture
      created = false
      output = transient_targets.acquire(target) do
        created = true
        render_into(draws, target, nil)
      end
      render_into(draws, target, output) unless created
      output
    end

    def render(drawing : Drawing, target : RenderTarget, samples : Int32 = 2) : Texture
      check
      render_scope { render_content(drawing, target, samples, false) }
    end

    # Renders *drawing* directly into an existing *destination* texture of the
    # same extent and format, updating it in place so callers holding a
    # reference to *destination* sample the new frame without reallocation.
    def render_into_texture(drawing : Drawing, destination : Texture, samples : Int32 = 1) : Texture
      check
      raise ArgumentError.new("Drawing samples must be 1 or 2") unless samples == 1 || samples == 2
      info = destination.resource.info
      target = RenderTarget.new(info.width, info.height, format: info.format)
      render_scope do
        mark = transient_targets.checkpoint
        begin
          effective_samples = effective_drawing_samples(target, samples)
          internal = RenderTarget.new(target.width * effective_samples, target.height * effective_samples, format: target.format)
          projection = Garnet::Math::Mat4.identity.translate(-1_f32, 1_f32).scale(2_f32 / target.width, -2_f32 / target.height)
          if effective_samples == 1
            draws = acquire_draw_list
            begin
              append_drawing(drawing, internal, projection, draws, 1_f32, mark)
              profile_2d_pass(@__pass_hint || "2d", target, draws) do
                render_into(draws, target, destination)
              end
            ensure
              release_draw_list(draws)
            end
          else
            result = render_drawing_pass(drawing, internal, projection, effective_samples.to_f32, true)
            render_into([surface_draw(result)], target, destination)
          end
          destination
        ensure
          transient_targets.release_since(mark)
        end
      end
    end

    # Flattens a 2D *drawing* that uses only primitives, pictures, and
    # scissor-eligible rectangle clips into a reusable `Array(Draw)` at
    # `width`x`height` (1x samples). Returns nil if the drawing requires
    # offscreen layers, effects, 3D views, surfaces, patterns, or non-scissor
    # clips, so callers can fall back to `#render`.
    def flatten_simple_2d?(drawing : Drawing, width : Int32, height : Int32) : Array(Draw)?
      return unless supports_drawing_scissor? && width > 0 && height > 0
      target = RenderTarget.new(width, height)
      projection = Garnet::Math::Mat4.identity.translate(-1_f32, 1_f32).scale(2_f32 / width, -2_f32 / height)
      draws = [] of Draw
      return unless flatten_simple_ops(drawing, target, projection, draws, nil)
      draws
    end

    private def flatten_simple_ops(drawing : Drawing, target : RenderTarget, projection : Garnet::Math::Mat4,
                                   draws : Array(Draw), clip : DrawingScissor?) : Bool
      drawing.each do |operation|
        case operation
        when PrimitiveOp
          start_len = draws.size
          append_primitive(operation, target, projection, draws, 1_f32, 0)
          if clip
            idx = start_len
            while idx < draws.size
              draw = draws.unsafe_fetch(idx)
              return false unless draw.blend.source_over?
              intersected = draw.drawing_scissor.try(&.intersect(clip)) || clip
              if intersected.empty?
                draws.delete_at(idx)
              else
                draw.drawing_scissor = intersected
                draws[idx] = draw
                idx += 1
              end
            end
          else
            idx = start_len
            while idx < draws.size
              return false unless draws.unsafe_fetch(idx).blend.source_over?
              idx += 1
            end
          end
        when PictureOp
          return false unless flatten_simple_ops(operation.content, target, projection * operation.transform, draws, clip)
        when RectangleClipOp
          scissor = DrawingScissor.from_rectangle(operation.rectangle, projection * operation.transform, target)
          return false unless scissor
          next_clip = clip ? clip.intersect(scissor) : scissor
          next if next_clip.empty?
          return false unless flatten_simple_ops(operation.content, target, projection, draws, next_clip)
        when LayerOp
          next if operation.opacity == 0_f32
          return false unless operation.opacity == 1_f32 && operation.mask.nil?
          return false unless flatten_simple_ops(operation.content, target, projection, draws, clip)
        when BlendOp
          return false unless operation.mode.normal?
          return false unless flatten_simple_ops(operation.content, target, projection, draws, clip)
        else
          return false
        end
      end
      true
    end

    # Drops 2x supersampling back to 1x when the supersampled HDR working set
    # (up to 4 full-size RGBA16F scratch targets for 3D + post-processing chains)
    # would exceed the active transient budget — e.g. maximized HiDPI / 4K / 5K
    # windows where the framebuffer is already native high-DPI.
    private def effective_drawing_samples(target : RenderTarget, samples : Int32) : Int32
      return samples if samples <= 1
      supersampled_w = target.width.to_i64 * samples
      supersampled_h = target.height.to_i64 * samples
      hdr_surface_bytes = supersampled_w * supersampled_h * ColorFormat::RGBA16F.bytes_per_pixel
      if transient_targets.active_bytes + hdr_surface_bytes * 4_i64 > transient_targets.active_limit
        1
      else
        samples
      end
    end

    private def render_content(drawing : Drawing, target : RenderTarget, samples : Int32, scratch : Bool) : Texture
      raise ArgumentError.new("Drawing samples must be 1 or 2") unless samples == 1 || samples == 2
      mark = transient_targets.checkpoint
      output = nil.as(Texture?)
      begin
        effective_samples = effective_drawing_samples(target, samples)
        internal = RenderTarget.new(target.width * effective_samples, target.height * effective_samples, format: target.format)
        projection = Garnet::Math::Mat4.identity.translate(-1_f32, 1_f32).scale(2_f32 / target.width, -2_f32 / target.height)
        result = render_drawing_pass(drawing, internal, projection, effective_samples.to_f32, scratch || effective_samples > 1)
        output = if effective_samples == 1
                   result
                 elsif scratch
                   render_transient([surface_draw(result)], target)
                 else
                   render([surface_draw(result)], target)
                 end
        output
      ensure
        transient_targets.release_since(mark, keep: scratch ? output : nil)
      end
    end

    private def surface_draw(texture : Texture, opacity = 1_f32, mask : CoverageMask? = nil) : Draw
      material = Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear), Garnet::Color.new(1_f32, 1_f32, 1_f32, opacity), mask)
      Draw.new(Drawing::QUAD, material, SURFACE_DRAW_TRANSFORM)
    end

    private def effect_draw(texture : Texture, effect : ImageEffect) : Draw
      draw = surface_draw(texture)
      draw.material = Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear), effect: effect)
      draw
    end

    @__draw_lists : Array(Array(Draw))?
    @__backdrop_draw_stack : Array(Array(Draw))?

    private def acquire_draw_list : Array(Draw)
      list = (@__draw_lists ||= [] of Array(Draw)).pop? || [] of Draw
      list.clear
      list
    end

    private def release_draw_list(list : Array(Draw)) : Nil
      list.clear
      (@__draw_lists ||= [] of Array(Draw)) << list
    end

    private def render_drawing_pass(drawing : Drawing, target : RenderTarget, projection : Garnet::Math::Mat4, pixel_scale : Float32 = 1_f32, scratch = true) : Texture
      mark = transient_targets.checkpoint
      output = nil.as(Texture?)
      draws = acquire_draw_list
      batched_scratch = acquire_draw_list
      ephemeral = (@__ephemeral_batch_meshes ||= [] of Mesh)
      ephemeral_mark = ephemeral.size
      profiler = @__frame_profiler
      profiler = nil unless profiler.try(&.recording?)
      pass_started = profiler ? Time.instant : nil
      pass_alloc_start = profiler.try(&.push_pass_alloc) || 0_i64
      pass_alloc_popped = false
      begin
        append_drawing(drawing, target, projection, draws, pixel_scale, mark)
        if scratch && (passthrough = passthrough_surface_texture(draws, target))
          output = passthrough
        else
          batched = DrawBatcher2D.batch(draws, ephemeral, batched_scratch)
          if profiler && pass_started
            pass_name = @__pass_hint || "2d"
            draw_count, instances, triangles = FrameProfiler.stats_for_2d(batched)
            output = scratch ? render_transient(batched, target) : render(batched, target)
            alloc_self = profiler.pop_pass_alloc(pass_alloc_start)
            pass_alloc_popped = true
            elapsed_ms = (Time.instant - pass_started).total_milliseconds
            profiler.record_pass(RenderPassDump.new(pass_name, target.width, target.height, target.msaa,
              FrameProfiler.format_name(target.format), draw_count, instances, triangles, elapsed_ms,
              allocated_bytes: alloc_self))
          else
            output = scratch ? render_transient(batched, target) : render(batched, target)
          end
        end
        output
      ensure
        while ephemeral.size > ephemeral_mark
          release_ephemeral_mesh(ephemeral.pop)
        end
        if profiler && !pass_alloc_popped
          profiler.pop_pass_alloc(pass_alloc_start)
        end
        release_draw_list(batched_scratch)
        release_draw_list(draws)
        transient_targets.release_since(mark, keep: scratch ? output : nil)
      end
    end

    private SURFACE_DRAW_TRANSFORM = Garnet::Math::Mat4.identity.translate(-1_f32, 1_f32).scale(2_f32, -2_f32)

    private def passthrough_surface_texture(draws : Array(Draw), target : RenderTarget) : Texture?
      return unless draws.size == 1
      draw = draws.unsafe_fetch(0)
      return unless draw.mesh.positions.same?(Drawing::QUAD.positions) && draw.blend.source_over? && draw.drawing_scissor.nil?
      return unless draw.transform == SURFACE_DRAW_TRANSFORM
      mat = draw.material
      return unless mat.effect.nil? && mat.mask.nil? && mat.gradient.nil? && mat.tint == Garnet::Color::WHITE
      region = mat.region
      tex = region.texture
      return unless tex.width == target.width && tex.height == target.height &&
                    tex.resource.info.format == target.format &&
                    region.x == 0_f32 && region.y == 0_f32 &&
                    region.width == tex.width.to_f32 && region.height == tex.height.to_f32
      tex
    end

    private def collapse_segment(draws : Array(Draw), target : RenderTarget, mark : Int32)
      ephemeral = (@__ephemeral_batch_meshes ||= [] of Mesh)
      ephemeral_mark = ephemeral.size
      batched_scratch = acquire_draw_list
      begin
        batched = DrawBatcher2D.batch(draws, ephemeral, batched_scratch)
        result = render_transient(batched, target)
        transient_targets.release_since(mark, keep: result)
        draws.clear
        draws << surface_draw(result)
      ensure
        release_draw_list(batched_scratch)
        while ephemeral.size > ephemeral_mark
          release_ephemeral_mesh(ephemeral.pop)
        end
      end
    end

    private def displacement_uv(vector : DisplacementVector, drawing_units : Bool, projection : Garnet::Math::Mat4, target : RenderTarget, pixel_scale : Float32) : DisplacementVector
      if drawing_units
        origin = projection.transform(0_f32, 0_f32)
        point = projection.transform(vector.x, vector.y)
        DisplacementVector.new((point[0] - origin[0]) * 0.5_f32, (origin[1] - point[1]) * 0.5_f32)
      else
        DisplacementVector.new(vector.x * (pixel_scale / target.width), vector.y * (pixel_scale / target.height))
      end
    end

    protected def gpu_scope(name : String, *, count_fragments : Bool = true, &)
      yield
    end

    protected def with_shadow_atlas_scope(&)
      yield
    end

    private def supports_drawing_scissor? : Bool
      false
    end

    private def append_rectangle_clip(operation : RectangleClipOp, target : RenderTarget, projection : Garnet::Math::Mat4,
                                      draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      scissor = if supports_drawing_scissor?
                  DrawingScissor.from_rectangle(operation.rectangle, projection * operation.transform, target)
                end
      unless scissor
        content = render_drawing_pass(operation.content, target, projection, pixel_scale)
        mask = CoverageMask.new(render_drawing_pass(operation.mask, target, projection, pixel_scale))
        draws << surface_draw(content, mask: mask)
        collapse_segment(draws, target, mark)
        return
      end
      return if scissor.empty?

      # Process the subtree in its own isolated draw list so any nested
      # `LayerOp` / `BlendOp` / `EffectsOp` collapse only sees the clipped
      # subtree (transparent backdrop) and never absorbs or unclips draws
      # emitted before this `RectangleClipOp`.
      local = acquire_draw_list
      local_mark = transient_targets.checkpoint
      backdrop_stack = (@__backdrop_draw_stack ||= [] of Array(Draw))
      backdrop_stack << draws
      begin
        append_drawing(operation.content, target, projection, local, pixel_scale, local_mark)
        has_special_blend = false
        i = 0
        while i < local.size
          unless local[i].blend.source_over?
            has_special_blend = true
            break
          end
          i += 1
        end
        if has_special_blend
          collapse_segment(local, target, local_mark)
        end
        local.each do |draw|
          clip = draw.drawing_scissor.try(&.intersect(scissor)) || scissor
          unless clip.empty?
            draw.drawing_scissor = clip
            draws << draw
          end
        end
      ensure
        backdrop_stack.pop
        release_draw_list(local)
      end

      # A scissored child can leave a full-size mask result referenced by
      # its parent until the entire frame is submitted. Fold siblings into
      # one surface under pressure, after applying their individual clips.
      # Never consume draws or textures belonging to an enclosing pass.
      pool = transient_targets
      if pool.checkpoint - mark >= 2 && pool.active_bytes >= pool.active_limit // 3
        bytes = target.width.to_i64 * target.height * target.format.bytes_per_pixel
        collapse_segment(draws, target, mark) if bytes <= pool.active_limit - pool.active_bytes
      end
    end

    # Each operation kind with temporaries of its own is appended out of line:
    # inlined, they all shared this method's stack frame (about 40 KB), and
    # nested clips and pictures recurse through it, which overflowed the
    # editor's render thread (512 KB of stack on macOS).
    private def append_drawing(drawing : Drawing, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32)
      drawing.each do |operation|
        case operation
        when PrimitiveOp
          append_primitive(operation, target, projection, draws, pixel_scale, mark)
        when PatternOp
          append_pattern(operation, target, projection, draws, pixel_scale, mark)
        when PictureOp
          append_drawing(operation.content, target, projection * operation.transform, draws, pixel_scale, mark)
        when RectangleClipOp
          append_rectangle_clip(operation, target, projection, draws, pixel_scale, mark)
        when SurfaceOp
          append_surface(operation, target, projection, draws, pixel_scale, mark)
        when View3DOp
          append_view3d(operation, target, projection, draws, pixel_scale, mark)
        when BlendOp
          append_blend(operation, target, projection, draws, pixel_scale, mark)
        when DisplacementOp
          append_displacement(operation, target, projection, draws, pixel_scale, mark)
        when EffectsOp
          append_effects(operation, target, projection, draws, pixel_scale, mark)
        when BackdropBlurOp
          append_backdrop_blur(operation, target, projection, draws, pixel_scale, mark)
        when ProgressiveBlurOp
          append_progressive_blur(operation, target, projection, draws, pixel_scale, mark)
        when LayerOp
          append_layer(operation, target, projection, draws, pixel_scale, mark)
        else
          raise ArgumentError.new("Unsupported drawing operation #{operation.class}")
        end
      end
    end

    @[NoInline]
    private def append_primitive(operation : PrimitiveOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      matrix = projection * operation.transform
      origin = matrix.transform(0_f32, 0_f32)
      xaxis = matrix.transform(1_f32, 0_f32)
      yaxis = matrix.transform(0_f32, 1_f32)
      scale = {((xaxis[0] - origin[0])*target.width/2).abs + ((xaxis[1] - origin[1])*target.height/2).abs,
               ((yaxis[0] - origin[0])*target.width/2).abs + ((yaxis[1] - origin[1])*target.height/2).abs, 0.0001_f32}.max
      pixels = Garnet::Math::Mat4.identity.scale(target.width.to_f32/(2*pixel_scale), -target.height.to_f32/(2*pixel_scale)).translate(1_f32, -1_f32) * matrix
      operation.primitive.each_draw(0.25 / scale, pixels) do |draw|
        draw.transform = projection * operation.transform * draw.transform
        draws << draw
      end
    end

    @[NoInline]
    private def append_pattern(operation : PatternOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      texture = render_content(operation.content, operation.target, 2, true)
      pattern = ImagePattern.new(TextureRegion.new(texture), operation.mapping)
      painted = PatternPrimitive.new(operation.primitive, pattern)
      append_drawing(Drawing.new([PrimitiveOp.new(painted, operation.transform).as(DrawingOp)]), target, projection, draws, pixel_scale, mark)
      collapse_segment(draws, target, mark)
    end

    @[NoInline]
    private def append_surface(operation : SurfaceOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      texture = render_content(operation.content, operation.target, 2, true)
      draws << Draw.new(operation.mesh, Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear)), projection * operation.transform)
      collapse_segment(draws, target, mark)
    end

    @[NoInline]
    private def append_view3d(operation : View3DOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      frame = operation.frame
      previous_shadows = @__shared_shadow_inputs
      with_shadow_atlas_scope do
        if (refl = frame.planar_reflection) && frame.any?(&.material.receives_planar_reflection?)
          # Share one shadow atlas between the reflection pass and the main
          # pass instead of rendering every shadow cascade twice per frame.
          if frame.shadow || !frame.shadows.empty?
            shared = shadow_inputs_3d(frame)
            @__shared_shadow_inputs = {frame.shadow, frame.shadows, shared}
          end
          refl_count = 0
          frame.each { |d| refl_count += 1 unless d.material.receives_planar_reflection? || d.material.alpha.translucent? }
          refl_draws = Array(Draw3D).new(refl_count)
          frame.each { |d| refl_draws << d unless d.material.receives_planar_reflection? || d.material.alpha.translucent? }
          refl_target = RenderTarget.new(refl.width, refl.height, format: frame.target.format, msaa: frame.target.msaa)
          refl_frame = frame.reflection(refl.plane, refl_target, draws: refl_draws, clear: refl.clear || frame.clear)
          refl_tex = with_pass_hint("reflection") { render_transient_3d(refl_frame) }
          frame = frame.with_reflection_texture(refl_tex)
        end
        texture = render_transient_3d(frame)
        draws << Draw.new(operation.mesh, Material.new(TextureRegion.new(texture), Sampler.new(Filter::Linear)), projection * operation.transform)
        collapse_segment(draws, target, mark)
      ensure
        @__shared_shadow_inputs = previous_shadows
      end
    end

    @[NoInline]
    private def append_blend(operation : BlendOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      content = render_drawing_pass(operation.content, target, projection, pixel_scale)
      if operation.mode.normal?
        draws << surface_draw(content)
        collapse_segment(draws, target, mark)
      else
        backdrop = render_transient(draws, target)
        combined = render_transient([effect_draw(content, BlendPass.new(backdrop, operation.mode))], target)
        transient_targets.release_since(mark, keep: combined)
        draws.clear
        draws << surface_draw(combined)
      end
    end

    @[NoInline]
    private def append_displacement(operation : DisplacementOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      map = render_drawing_pass(operation.map, target, projection, pixel_scale)
      backdrop = render_transient(draws, target)
      red = displacement_uv(operation.red, operation.drawing_units?, projection, target, pixel_scale)
      green = displacement_uv(operation.green, operation.drawing_units?, projection, target, pixel_scale)
      pass = DisplacementPass.new(backdrop, red, green)
      combined = render_transient([effect_draw(map, pass)], target)
      transient_targets.release_since(mark, keep: combined)
      draws.clear
      draws << surface_draw(combined)
    end

    @[NoInline]
    private def append_effects(operation : EffectsOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      effect_mark = transient_targets.checkpoint
      effects = operation.chain.effects
      work_target = if target.format.hdr? || (effects.any? { |e| e.is_a?(Bloom) || e.is_a?(ToneMap) || e.is_a?(DepthOfField) || e.is_a?(DepthOfField3D) || (e.is_a?(ColorGrade) && e.tone_map) } && drawing_uses_hdr?(operation.content))
                      RenderTarget.new(target.width, target.height, format: ColorFormat::RGBA16F)
                    else
                      target
                    end
      content = render_drawing_pass(operation.content, work_target, projection, pixel_scale)
      # Wide blurs run on a smaller copy (see `blur_reduction`); what
      # follows in the chain stays at that size, and the result is
      # stretched back over the target when it's laid down.
      reduction = 1
      index = 0
      fuse = operation.chain.fuse_color_grade?
      while index < effects.size
        effect, index = fuse ? next_effect(effects, index) : {effects[index], index + 1}
        case effect
        when GaussianBlur
          with_pass_hint("post.blur") do
            sigma_x, sigma_y = blur_pixels(effect, projection, work_target, pixel_scale)
            wanted = blur_reduction({sigma_x, sigma_y}.min, work_target)
            while reduction < wanted
              reduction *= 2
              content = render_transient([surface_draw(content)], reduced(work_target, reduction))
            end
            small = reduced(work_target, reduction)
            if sigma_x > 0
              content = render_transient([effect_draw(content, BlurPass.new(sigma_x / reduction, true))], small)
            end
            if sigma_y > 0
              content = render_transient([effect_draw(content, BlurPass.new(sigma_y / reduction, false))], small)
            end
          end
        when ColorMatrix
          with_pass_hint("post.grade") do
            gpu_scope("post.grade", count_fragments: false) do
              content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
            end
          end
        when Bloom
          if fuse && effect.intensity > 0_f32 && index < effects.size &&
             (graded = bloom_grade(*next_effect(effects, index)))
            # The bloom's composite happens in the grade after it.
            grade, index = graded
            accum, levels = with_pass_hint("post.bloom") do
              gpu_scope("post.bloom", count_fragments: false) do
                bloom_pyramid(content, reduced(work_target, reduction), effect)
              end
            end
            fused = ColorGrade.new(tone_map: grade.tone_map, vignette: grade.vignette, bloom: accum,
              bloom_intensity: effect.intensity / levels)
            work_target = RenderTarget.new(work_target.width, work_target.height, format: ColorFormat::RGBA8) if fused.tone_map
            with_pass_hint("post.grade") do
              gpu_scope("post.grade", count_fragments: false) do
                content = render_transient([effect_draw(content, fused)], reduced(work_target, reduction))
              end
            end
          else
            with_pass_hint("post.bloom") do
              gpu_scope("post.bloom", count_fragments: false) do
                content = apply_bloom(content, reduced(work_target, reduction), effect)
              end
            end
          end
        when DepthOfField
          with_pass_hint("post.dof") do
            gpu_scope("post.dof", count_fragments: false) do
              content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
            end
          end
        when DepthOfField3D
          depth_target = if work_target.width >= 640 && work_target.height >= 480
                           RenderTarget.new(work_target.width // 2, work_target.height // 2)
                         else
                           RenderTarget.new(work_target.width, work_target.height)
                         end
          depth_tex = render_transient_3d(effect.frame.depth_frame(depth_target))
          resolved = DepthOfField.new(depth_tex, focus_distance: effect.focus_distance,
            focus_range: effect.focus_range, near: effect.near, far: effect.far,
            near_radius: effect.near_radius, far_radius: effect.far_radius,
            orthographic: effect.orthographic?)
          with_pass_hint("post.dof") do
            gpu_scope("post.dof", count_fragments: false) do
              content = render_transient([effect_draw(content, resolved)], reduced(work_target, reduction))
            end
          end
        when Vignette
          if effect.intensity > 0_f32
            with_pass_hint("post.grade") do
              gpu_scope("post.grade", count_fragments: false) do
                content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
              end
            end
          end
        when ToneMap
          sdr_target = RenderTarget.new(work_target.width, work_target.height, format: ColorFormat::RGBA8)
          with_pass_hint("post.grade") do
            gpu_scope("post.grade", count_fragments: false) do
              content = render_transient([effect_draw(content, effect)], reduced(sdr_target, reduction))
            end
          end
          work_target = sdr_target
        when ColorGrade
          work_target = RenderTarget.new(work_target.width, work_target.height, format: ColorFormat::RGBA8) if effect.tone_map
          with_pass_hint("post.grade") do
            gpu_scope("post.grade", count_fragments: false) do
              content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
            end
          end
        when Antialias
          with_pass_hint("post.aa") do
            gpu_scope("post.aa", count_fragments: false) do
              content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
            end
          end
        when ColorLUT
          if effect.intensity > 0_f32
            with_pass_hint("post.grade") do
              gpu_scope("post.grade", count_fragments: false) do
                content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
              end
            end
          end
        when SSRPass, TAAPass, MotionBlurPass, UpscalerPass, Lighting2DPass, CanvasShaderPass, MsdfTextEffect
          content = render_transient([effect_draw(content, effect)], reduced(work_target, reduction))
        else
          raise ArgumentError.new("Unsupported image effect #{effect.class}")
        end
        transient_targets.release_since(effect_mark, keep: content)
      end
      if draws.empty? && content.width == target.width && content.height == target.height && content.resource.info.format == target.format
        transient_targets.release_since(mark, keep: content)
        draws << surface_draw(content)
      else
        draws << surface_draw(content)
        collapse_segment(draws, target, mark)
      end
    end

    # The effect at *index* in *effects* and the index after it, fusing a
    # run of `ToneMap`, `ColorLUT` and `Vignette` in that order (skipping
    # zero-intensity LUTs and vignettes, which change nothing) into one
    # `ColorGrade`. A run of one step stays that step's own effect.
    private def next_effect(effects : Array(ImageEffect), index : Int32) : {ImageEffect, Int32}
      effect = effects[index]
      return {effect, index + 1} unless grade_rank(effect)
      tone_map = nil.as(ToneMap?)
      lut = nil.as(ColorLUT?)
      vignette = nil.as(Vignette?)
      rank = -1
      steps = 0
      while index < effects.size
        step = effects[index]
        step_rank = grade_rank(step)
        break unless step_rank
        unless grade_noop?(step)
          break if step_rank <= rank
          rank = step_rank
          steps += 1
          case step
          when ToneMap  then tone_map = step
          when ColorLUT then lut = step
          when Vignette then vignette = step
          end
        end
        index += 1
      end
      return {effect, index} if steps == 0
      return {tone_map || lut || vignette || effect, index} if steps == 1
      {ColorGrade.new(tone_map: tone_map, lut: lut, vignette: vignette), index}
    end

    # The grade (and the index after it) a bloom's composite can fuse into:
    # a tone map, a vignette that changes something, or a grade of those,
    # but not a LUT, which needs the secondary texture the bloom takes.
    private def bloom_grade(effect : ImageEffect, after : Int32) : {ColorGrade, Int32}?
      case effect
      when ToneMap  then {ColorGrade.new(tone_map: effect), after}
      when Vignette then {ColorGrade.new(vignette: effect), after} if effect.intensity > 0_f32
      when ColorGrade
        {effect, after} unless effect.lut || effect.bloom
      end
    end

    # A grade step's place in a fused `ColorGrade`, or nil for other effects.
    private def grade_rank(effect : ImageEffect) : Int32?
      case effect
      when ToneMap  then 0
      when ColorLUT then 1
      when Vignette then 2
      end
    end

    private def grade_noop?(effect : ImageEffect) : Bool
      case effect
      when ColorLUT then effect.intensity <= 0_f32
      when Vignette then effect.intensity <= 0_f32
      else               false
      end
    end

    @[NoInline]
    private def append_layer(operation : LayerOp, target : RenderTarget, projection : Garnet::Math::Mat4, draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      return if operation.opacity == 0
      if operation.opacity == 1 && operation.mask.nil?
        append_drawing(operation.content, target, projection, draws, pixel_scale, mark)
      else
        content = render_drawing_pass(operation.content, target, projection, pixel_scale)
        mask = operation.mask.try { |source| CoverageMask.new(render_drawing_pass(source, target, projection, pixel_scale), operation.mask_mode, operation.inverted?) }
        draws << surface_draw(content, operation.opacity, mask)
        collapse_segment(draws, target, mark)
      end
    end

    private record BlurSubregion,
      fx0 : Float32, fy0 : Float32, fx1 : Float32, fy1 : Float32,
      rw : Int32, rh : Int32,
      pad_l : Int32, pad_t : Int32,
      cw : Int32, ch : Int32,
      tx0 : Float32, ty0 : Float32, tw : Float32, th : Float32,
      sigma_px : Float32,
      crop_mat : Garnet::Math::Mat4

    private def compute_blur_subregion(blur : BackdropBlur, width : Float32, height : Float32,
                                       transform : Garnet::Math::Mat4, projection : Garnet::Math::Mat4,
                                       target : RenderTarget, pixel_scale : Float32) : BlurSubregion?
      return if width <= 0_f32 || height <= 0_f32
      mat = projection * transform
      o = mat.transform(0_f32, 0_f32)
      rx = mat.transform(width, 0_f32)
      by = mat.transform(0_f32, height)
      fx0 = (o[0] + 1_f32) * target.width * 0.5_f32
      fy0 = (1_f32 - o[1]) * target.height * 0.5_f32
      fx1 = (rx[0] + 1_f32) * target.width * 0.5_f32
      fy0_r = (1_f32 - rx[1]) * target.height * 0.5_f32
      fx0_b = (by[0] + 1_f32) * target.width * 0.5_f32
      fy1 = (1_f32 - by[1]) * target.height * 0.5_f32

      return unless (fy0_r - fy0).abs < 0.75_f32 && (fx0_b - fx0).abs < 0.75_f32
      span_x = fx1 - fx0
      span_y = fy1 - fy0
      return unless span_x >= 1.5_f32 && span_y >= 1.5_f32

      rw = span_x.round.to_i.clamp(1, target.width)
      rh = span_y.round.to_i.clamp(1, target.height)
      sigma_px = if blur.space.output_pixels?
                   blur.sigma * pixel_scale
                 else
                   blur.sigma * (span_x / width)
                 end
      pad = {(sigma_px * 2.5_f32).ceil.to_i, 4}.max.clamp(4, 32)
      pad_l = pad
      pad_r = pad + ((rw + 2 * pad).odd? ? 1 : 0)
      pad_t = pad
      pad_b = pad + ((rh + 2 * pad).odd? ? 1 : 0)
      cw = rw + pad_l + pad_r
      ch = rh + pad_t + pad_b

      px_per_x = span_x / rw
      px_per_y = span_y / rh
      tx0 = fx0 - pad_l * px_per_x
      tx1 = fx1 + pad_r * px_per_x
      ty0 = fy0 - pad_t * px_per_y
      ty1 = fy1 + pad_b * px_per_y
      tw = tx1 - tx0
      th = ty1 - ty0
      return unless tw > 0_f32 && th > 0_f32

      crop_sx = target.width.to_f32 / tw
      crop_tx = (target.width.to_f32 - tx0 - tx1) / tw
      crop_sy = target.height.to_f32 / th
      crop_ty = (ty0 + ty1 - target.height.to_f32) / th
      crop_mat = Garnet::Math::Mat4.identity.translate(crop_tx, crop_ty).scale(crop_sx, crop_sy)

      BlurSubregion.new(fx0, fy0, fx1, fy1, rw, rh, pad_l, pad_t, cw, ch, tx0, ty0, tw, th, sigma_px, crop_mat)
    end

    private def blur_texture_single(source : Texture, sub_target : RenderTarget, sigma : Float32) : Texture
      return source if sigma <= 0.1_f32
      step_mark = transient_targets.checkpoint
      content = source
      wanted = blur_reduction(sigma, sub_target)
      reduction = 1
      while reduction < wanted
        reduction *= 2
        content = render_transient([surface_draw(content)], reduced(sub_target, reduction))
      end
      small = reduced(sub_target, reduction)
      eff_sigma = sigma / reduction
      content = render_transient([effect_draw(content, BlurPass.new(eff_sigma, true))], small)
      content = render_transient([effect_draw(content, BlurPass.new(eff_sigma, false))], small)
      transient_targets.release_since(step_mark, keep: content)
      content
    end

    private def tent_stops(index : Int32, total_steps : Int32) : Array(GradientStop)
      n = total_steps.to_f32
      c0 = Garnet::Color.new(1_f32, 1_f32, 1_f32, 0_f32)
      c1 = Garnet::Color.new(1_f32, 1_f32, 1_f32, 1_f32)
      if index == 0
        [GradientStop.new(0_f32, c1), GradientStop.new(1_f32 / n, c0)]
      elsif index == total_steps
        [GradientStop.new((total_steps - 1) / n, c0), GradientStop.new(1_f32, c1)]
      else
        [
          GradientStop.new((index - 1) / n, c0),
          GradientStop.new(index / n, c1),
          GradientStop.new((index + 1) / n, c0),
        ]
      end
    end

    private def build_progressive_blur_texture(src : Texture, sub_target : RenderTarget, blur : BackdropBlur,
                                               region : BlurSubregion, width : Float32, height : Float32) : Texture
      sigma_px = region.sigma_px
      if !blur.progressive? || blur.steps <= 1
        eff = sigma_px * blur.start_strength
        blurred = blur_texture_single(src, sub_target, eff)
        if blurred.width != sub_target.width || blurred.height != sub_target.height
          blurred = render_transient([surface_draw(blurred)], sub_target)
        end
        return blurred
      end

      steps = blur.steps.clamp(2, 4)
      fractions = case steps
                  when 2 then {0.38_f32, 1.0_f32}
                  when 3 then {0.22_f32, 0.52_f32, 1.0_f32}
                  else        {0.16_f32, 0.36_f32, 0.64_f32, 1.0_f32}
                  end

      levels = Array(Texture).new(steps + 1)
      levels << src
      prev_tex = src
      prev_sigma = 0_f32
      fractions.each do |frac|
        target_s = frac * sigma_px
        delta_s = ::Math.sqrt({(target_s * target_s - prev_sigma * prev_sigma).to_f64, 0.0}.max).to_f32
        band = if prev_tex.width == sub_target.width && prev_tex.height == sub_target.height
                 blur_texture_single(prev_tex, sub_target, delta_s)
               else
                 blur_texture_single(src, sub_target, target_s)
               end
        levels << band
        prev_tex = band
        prev_sigma = target_s
      end

      lx0 = blur.normalized? ? blur.x0 * width : blur.x0
      ly0 = blur.normalized? ? blur.y0 * height : blur.y0
      lx1 = blur.normalized? ? blur.x1 * width : blur.x1
      ly1 = blur.normalized? ? blur.y1 * height : blur.y1

      qx0 = (region.pad_l + lx0 * (region.rw.to_f32 / width)) / region.cw.to_f32
      qy0 = (region.pad_t + ly0 * (region.rh.to_f32 / height)) / region.ch.to_f32
      qx1 = (region.pad_l + lx1 * (region.rw.to_f32 / width)) / region.cw.to_f32
      qy1 = (region.pad_t + ly1 * (region.rh.to_f32 / height)) / region.ch.to_f32

      if blur.start_strength >= blur.end_strength
        sx, sy = qx1, qy1
        bx, by = qx0, qy0
        lo_s, hi_s = blur.end_strength, blur.start_strength
      else
        sx, sy = qx0, qy0
        bx, by = qx1, qy1
        lo_s, hi_s = blur.start_strength, blur.end_strength
      end

      delta_s = hi_s - lo_s
      dx = bx - sx
      dy = by - sy
      p0x = sx - dx * (lo_s / delta_s)
      p0y = sy - dy * (lo_s / delta_s)
      p1x = sx + dx * ((1_f32 - lo_s) / delta_s)
      p1y = sy + dy * ((1_f32 - lo_s) / delta_s)
      if (p1x - p0x).abs < 1e-5_f32 && (p1y - p0y).abs < 1e-5_f32
        last = levels.last
        return last.width == sub_target.width && last.height == sub_target.height ? last : render_transient([surface_draw(last)], sub_target)
      end

      comp_draws = Array(Draw).new(levels.size)
      levels.each_with_index do |tex, idx|
        grad = LinearGradient.new(p0x, p0y, p1x, p1y, tent_stops(idx, steps))
        mat = Material.new(TextureRegion.new(tex), Sampler.new(Filter::Linear), gradient: grad)
        comp_draws << Draw.new(Drawing::QUAD, mat, SURFACE_DRAW_TRANSFORM, DirectBlend::Additive)
      end

      render_transient(comp_draws, sub_target)
    end

    private def emit_blur_composite(result : Texture, region : BlurSubregion, width : Float32, height : Float32,
                                    mesh : Mesh?, transform : Garnet::Math::Mat4, projection : Garnet::Math::Mat4,
                                    draws : Array(Draw)) : Nil
      tex_region = TextureRegion.new(result, region.pad_l, region.pad_t, region.rw, region.rh)
      mat = Material.new(tex_region, Sampler.new(Filter::Linear))
      if m = mesh
        draws << Draw.new(m, mat, projection * transform)
      else
        draws << Draw.new(Drawing::QUAD, mat, projection * transform * Garnet::Math::Mat4.identity.scale(width, height))
      end
    end

    private def collect_remapped_backdrop(source_draws : Array(Draw), region : BlurSubregion, output : Array(Draw)) : Nil
      min_x = region.tx0.floor.to_i
      min_y = region.ty0.floor.to_i
      max_x = (region.tx0 + region.tw).ceil.to_i
      max_y = (region.ty0 + region.th).ceil.to_i
      scale_x = region.cw.to_f32 / region.tw
      scale_y = region.ch.to_f32 / region.th

      source_draws.each do |draw|
        copied = draw
        if sc = draw.drawing_scissor
          next if sc.right <= min_x || sc.left >= max_x || sc.bottom <= min_y || sc.top >= max_y
          sl = ((sc.left - region.tx0) * scale_x).floor.to_i.clamp(0, region.cw)
          st = ((sc.top - region.ty0) * scale_y).floor.to_i.clamp(0, region.ch)
          sr = ((sc.right - region.tx0) * scale_x).ceil.to_i.clamp(0, region.cw)
          sb = ((sc.bottom - region.ty0) * scale_y).ceil.to_i.clamp(0, region.ch)
          next if sl >= sr || st >= sb
          copied.drawing_scissor = DrawingScissor.new(sl, st, sr, sb)
        end
        copied.transform = region.crop_mat * draw.transform
        output << copied
      end
    end

    @[NoInline]
    private def append_backdrop_blur(operation : BackdropBlurOp, target : RenderTarget, projection : Garnet::Math::Mat4,
                                     draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      region = compute_blur_subregion(operation.blur, operation.width, operation.height, operation.transform, projection, target, pixel_scale)
      return unless region && region.sigma_px > 0.1_f32

      remapped = acquire_draw_list
      blur_mark = transient_targets.checkpoint
      result = nil.as(Texture?)
      begin
        if stack = @__backdrop_draw_stack
          stack.each { |outer| collect_remapped_backdrop(outer, region, remapped) }
        end
        collect_remapped_backdrop(draws, region, remapped)
        return if remapped.empty?

        sub_target = RenderTarget.new(region.cw, region.ch, format: target.format)
        with_pass_hint("post.backdrop_blur") do
          batched = DrawBatcher2D.batch(remapped)
          src = render_transient(batched, sub_target)
          result = build_progressive_blur_texture(src, sub_target, operation.blur, region, operation.width, operation.height)
        end
      ensure
        release_draw_list(remapped)
        transient_targets.release_since(blur_mark, keep: result)
      end

      if tex = result
        emit_blur_composite(tex, region, operation.width, operation.height, operation.mesh, operation.transform, projection, draws)
      end
    end

    @[NoInline]
    private def append_progressive_blur(operation : ProgressiveBlurOp, target : RenderTarget, projection : Garnet::Math::Mat4,
                                        draws : Array(Draw), pixel_scale : Float32, mark : Int32) : Nil
      region = compute_blur_subregion(operation.blur, operation.width, operation.height, operation.transform, projection, target, pixel_scale)
      unless region && region.sigma_px > 0.1_f32
        append_drawing(operation.content, target, projection, draws, pixel_scale, mark)
        return
      end

      blur_mark = transient_targets.checkpoint
      result = nil.as(Texture?)
      begin
        sub_target = RenderTarget.new(region.cw, region.ch, format: target.format)
        sub_projection = region.crop_mat * projection
        with_pass_hint("post.progressive_blur") do
          src = render_drawing_pass(operation.content, sub_target, sub_projection, pixel_scale)
          result = build_progressive_blur_texture(src, sub_target, operation.blur, region, operation.width, operation.height)
        end
      ensure
        transient_targets.release_since(blur_mark, keep: result)
      end

      if tex = result
        emit_blur_composite(tex, region, operation.width, operation.height, operation.mesh, operation.transform, projection, draws)
      end
    end

    private def drawing_uses_hdr?(drawing : Drawing) : Bool
      drawing.any? do |operation|
        case operation
        when View3DOp          then operation.frame.target.format.hdr?
        when PrimitiveOp       then operation.primitive.hdr_source?
        when PictureOp         then drawing_uses_hdr?(operation.content)
        when LayerOp           then drawing_uses_hdr?(operation.content)
        when RectangleClipOp   then drawing_uses_hdr?(operation.content)
        when BlendOp           then drawing_uses_hdr?(operation.content)
        when EffectsOp         then drawing_uses_hdr?(operation.content)
        when ProgressiveBlurOp then drawing_uses_hdr?(operation.content)
        else                        false
        end
      end
    end

    private def apply_bloom(content : Texture, target : RenderTarget, bloom : Bloom) : Texture
      return content if bloom.intensity == 0_f32
      bloom_mark = transient_targets.checkpoint
      result = content
      begin
        accum, levels = bloom_pyramid(content, target, bloom)
        result = render_transient([effect_draw(content, BloomCombinePass.new(accum, bloom.intensity / levels))], target)
        result
      ensure
        transient_targets.release_since(bloom_mark, keep: result)
      end
    end

    # Builds *bloom*'s blurred pyramid of *content*'s highlights and returns
    # it recombined (not yet added to *content*) with its number of levels.
    #
    # Each level is half the size of the one before. The first thresholds
    # while downsampling, which equals thresholding at full size (so small
    # highlights aren't diluted first) and then downsampling. The other
    # levels downsample in their horizontal blur, whose taps sit an output
    # texel apart and average a 2x2 block of the level before. So each level
    # takes two passes, plus the threshold, instead of a downsample and two
    # blurs.
    private def bloom_pyramid(content : Texture, target : RenderTarget, bloom : Bloom) : {Texture, Int32}
      mips = [] of Texture
      current = content
      mip_w, mip_h = target.width, target.height
      bloom.levels.times do |level|
        next_w = {mip_w // 2, 1}.max
        next_h = {mip_h // 2, 1}.max
        break if level > 0 && next_w == mip_w && next_h == mip_h
        mip_w, mip_h = next_w, next_h
        mip_target = RenderTarget.new(mip_w, mip_h, format: target.format)
        horiz = if level == 0
                  bright = render_transient([effect_draw(content, BloomExtractPass.new(bloom.threshold, bloom.knee, downsample: true))], mip_target)
                  render_transient([effect_draw(bright, BlurPass.new(bloom.radius, true))], mip_target)
                else
                  render_transient([effect_draw(current, BlurPass.new(bloom.radius, true, 1_f32 / mip_w))], mip_target)
                end
        blurred = render_transient([effect_draw(horiz, BlurPass.new(bloom.radius, false))], mip_target)
        mips << blurred
        current = blurred
      end
      accum = mips.last
      (mips.size - 2).downto(0) do |i|
        level_tex = mips[i]
        level_target = RenderTarget.new(level_tex.width, level_tex.height, format: target.format)
        accum = render_transient([effect_draw(level_tex, BloomCombinePass.new(accum, 1_f32))], level_target)
      end
      {accum, mips.size}
    end

    # Blurs wider than this many pixels run at reduced resolution: a wide
    # Gaussian has nothing fine left in it, and its cost grows with both the
    # pixels and the taps per pixel.
    REDUCE_BLUR_ABOVE = 8_f32

    # How many times smaller (a power of two, up to 8) to run a blur of
    # `sigma` pixels: it keeps at least 4 pixels of sigma at that size.
    private def blur_reduction(sigma : Float32, target : RenderTarget) : Int32
      return 1 unless sigma > REDUCE_BLUR_ABOVE
      factor = 1
      while factor < 8 && sigma / (factor * 2) >= 4 && target.width >= factor * 4 && target.height >= factor * 4
        factor *= 2
      end
      factor
    end

    # `target` made `factor` times smaller (halving each time keeps every
    # step a proper 2x2 average under linear filtering).
    private def reduced(target : RenderTarget, factor : Int32) : RenderTarget
      return target if factor == 1
      RenderTarget.new((target.width + factor - 1) // factor, (target.height + factor - 1) // factor, format: target.format)
    end

    private def blur_pixels(effect : GaussianBlur, projection, target, pixel_scale) : Tuple(Float32, Float32)
      return {effect.sigma_x * pixel_scale, effect.sigma_y * pixel_scale} if effect.space.output_pixels?
      origin = projection.transform(0_f32, 0_f32)
      xaxis = projection.transform(1_f32, 0_f32)
      yaxis = projection.transform(0_f32, 1_f32)
      vx = {(xaxis[0] - origin[0])*target.width/2, (xaxis[1] - origin[1])*target.height/2}
      vy = {(yaxis[0] - origin[0])*target.width/2, (yaxis[1] - origin[1])*target.height/2}
      epsilon = 1e-5
      if vx[1].abs <= epsilon && vy[0].abs <= epsilon
        return {(effect.sigma_x*vx[0].abs).to_f32, (effect.sigma_y*vy[1].abs).to_f32}
      end
      length_x = ::Math.hypot(vx[0], vx[1])
      length_y = ::Math.hypot(vy[0], vy[1])
      dot = vx[0]*vy[0] + vx[1]*vy[1]
      if (effect.sigma_x - effect.sigma_y).abs <= epsilon && dot.abs <= epsilon && (length_x - length_y).abs <= epsilon
        sigma = (effect.sigma_x*length_x).to_f32
        return {sigma, sigma}
      end
      raise ArgumentError.new("Drawing-unit blur cannot represent a rotated anisotropic kernel")
    end
  end
end
