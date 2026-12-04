require "./shaders/mesh3d"
require "./frame3d"

module Garnet::Graphics
  # Packs the per-draw `Shaders::Mesh3D::Draw3D` uniform block that every
  # renderer uploads for each 3D batch. Set the frame's values once with
  # `#frame`, then call `#draw` for each batch and upload the bytes it
  # returns before the next call.
  class Mesh3DUniforms
    getter block = Shaders::Mesh3D::Draw3D.new
    @shadow_bottom_up = false
    @debug_view = DebugView3D::Lit

    # Sets the values shared by every draw of a frame. *shadow_bottom_up*
    # says the renderer stores the shadow atlas with its rows bottom-up;
    # *debug_view* is the frame's `Frame3D#debug_view`.
    def frame(*, view_projection : Garnet::Math::Mat4, environment : Indexable(Float32), probe : Indexable(Float32),
              spots : Indexable(Float32), bound_shadows : Indexable(Float32), cascade_shadows : Indexable(Float32),
              scene_env : Indexable(Float32), shadow_view : Garnet::Math::Mat4, shadow : Indexable(Float32),
              clip_plane : Indexable(Float32), inverse_view_projection : Garnet::Math::Mat4, shadow_bottom_up : Bool,
              debug_view : DebugView3D = DebugView3D::Lit) : self
      block.view_projection = view_projection
      vectors(environment, 23) { |index, vector| block.set_environment(index, vector) }
      vectors(probe, 6) { |index, vector| block.set_diffuse_probe(index, vector) }
      vectors(spots, 8) { |index, vector| block.set_spot_cones(index, vector) }
      vectors(bound_shadows, 48) { |index, vector| block.set_bound_shadow(index, vector) }
      vectors(cascade_shadows, 15) { |index, vector| block.set_cascade_shadow(index, vector) }
      vectors(scene_env, 2) { |index, vector| block.set_scene_env(index, vector) }
      block.shadow_view = shadow_view
      block.shadow = shadow
      block.clip_plane = clip_plane
      block.inverse_view_projection = inverse_view_projection
      @shadow_bottom_up = shadow_bottom_up
      @debug_view = debug_view
      self
    end

    # Packs *batch*'s values and returns the block's bytes, which stay valid
    # until the next call. *map_flags* holds one value per physical map:
    # 0 absent, 1 stored top-down, -1 stored bottom-up; the block scales each
    # by 1 + the map's UV set. *outline* is the
    # width in target pixels, one pixel in NDC (x, y) and the thinning
    # distance; *scene_depth_params* is 1 / target size, the soft depth
    # distance and the NDC y sign of window coordinates. *uv_sets* is how
    # many UV sets the renderer bound (vertex inputs 1 and 6-8); by default
    # one when *uvs*, otherwise none. *lightmap_bottom_up* says the renderer
    # stores the material's lightmap with its rows bottom-up.
    def draw(batch : DrawBatch3D, *, uvs : Bool, uv_sets : Int32? = nil, normals : Bool, colors : Bool, premultiplied : Bool,
             base_bottom_up : Bool, map_flags : Indexable(Float32), outline : Indexable(Float32),
             scene_depth_params : Indexable(Float32), lightmap_bottom_up : Bool = false) : Bytes
      draw = batch.draw
      material = draw.material
      batch.each_transform { |matrix, index| block.set_models(index, matrix) }
      tint = material.tint
      block.tint = StaticArray[tint.red, tint.green, tint.blue, tint.alpha]
      block.material = StaticArray[material.alpha.value.to_f32, material.cutoff, material.unlit? ? 1_f32 : 0_f32, material.uv_set.to_f32]
      skin = draw.skin
      sets = uv_sets || (uvs ? 1 : 0)
      raise ArgumentError.new("Expected 0 to #{Mesh3D::MAX_UV_SETS} UV sets, not #{sets}") unless 0 <= sets <= Mesh3D::MAX_UV_SETS
      block.attributes = StaticArray[sets.to_f32, flag(normals), flag(premultiplied), flag(!skin.nil?)]
      uv = material.uv_transform
      block.uv_u = StaticArray[uv[0], uv[1], uv[2], uv[3]]
      block.uv_v = StaticArray[uv[4], uv[5], uv[6], uv[7]]
      block.options = StaticArray[flag(colors), flag(base_bottom_up), flag(@shadow_bottom_up), @debug_view.uniform]
      physical = material.physical_uniforms
      block.physical = StaticArray[physical[0], physical[1], physical[2], physical[3]]
      block.emission = StaticArray[physical[4], physical[5], physical[6], physical[7]]
      # Each present map's flag also carries its UV set: +-(1 + set).
      map_sets = material.physical_uv_sets
      block.map_flags = StaticArray(Float32, 4).new { |index| map_flags[index] * (1_f32 + map_sets[index]) }
      if lightmap = material.lightmap
        block.lightmap = StaticArray[(lightmap_bottom_up ? -1_f32 : 1_f32) * (1 + lightmap.uv_set), lightmap.intensity, 0_f32, 0_f32]
        block.lightmap_rect = lightmap.scale_offset
      else
        block.lightmap = StaticArray(Float32, 4).new(0_f32)
        block.lightmap_rect = StaticArray[1_f32, 1_f32, 0_f32, 0_f32]
      end
      block.outline = outline
      block.scene_depth_params = scene_depth_params
      skin.try &.each_matrix { |matrix, index| block.set_joints(index, matrix) }
      block.bytes
    end

    private def flag(value : Bool) : Float32
      value ? 1_f32 : 0_f32
    end

    private def vectors(values : Indexable(Float32), count : Int32, & : Int32, StaticArray(Float32, 4) ->) : Nil
      raise ArgumentError.new("Expected #{count * 4} uniform values, not #{values.size}") unless values.size == count * 4
      count.times do |index|
        offset = index * 4
        yield index, StaticArray[values[offset], values[offset + 1], values[offset + 2], values[offset + 3]]
      end
    end
  end
end
