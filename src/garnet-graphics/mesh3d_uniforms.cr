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
    @probe_grid : StaticArray(Float32, 3) = StaticArray[0_f32, 0_f32, 0_f32]

    # Sets the values shared by every draw of a frame. *shadow_bottom_up*
    # says the renderer stores the shadow atlas with its rows bottom-up;
    # *debug_view* is the frame's `Frame3D#debug_view`.
    def frame(*, view_projection : Garnet::Math::Mat4, environment : Indexable(Float32), probe : Indexable(Float32),
              spots : Indexable(Float32), bound_shadows : Indexable(Float32), cascade_shadows : Indexable(Float32),
              scene_env : Indexable(Float32), shadow_view : Garnet::Math::Mat4, shadow : Indexable(Float32),
              clip_plane : Indexable(Float32), inverse_view_projection : Garnet::Math::Mat4, shadow_bottom_up : Bool,
              debug_view : DebugView3D = DebugView3D::Lit,
              previous_view_projection : Garnet::Math::Mat4? = nil,
              probe_volume : ProbeVolume3D? = nil, probe_bottom_up : Bool = false,
              extra_light_count : Int32 = 0, extra_lights_bottom_up : Bool = false,
              reflection_probe : ReflectionProbe3D? = nil, reflection_probe_bottom_up : Bool = false,
              morph_bottom_up : Bool = false,
              cluster_grid : ClusterGrid3D? = nil, cluster_grid_bottom_up : Bool = false) : self
      block.view_projection = view_projection
      block.previous_view_projection = previous_view_projection || view_projection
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
      if volume = probe_volume
        lo = volume.bounds.minimum
        hi = volume.bounds.maximum
        block.probe_bounds_min = vec4(lo.x, lo.y, lo.z, 1_f32)
        block.probe_bounds_max = vec4(hi.x, hi.y, hi.z, volume.nx.to_f32)
        @probe_grid = vec3(volume.ny.to_f32, volume.nz.to_f32, flag(probe_bottom_up))
      else
        block.probe_bounds_min = StaticArray(Float32, 4).new(0_f32)
        block.probe_bounds_max = StaticArray(Float32, 4).new(0_f32)
        @probe_grid = StaticArray(Float32, 3).new(0_f32)
      end
      block.probe_grid = StaticArray[@probe_grid[0], @probe_grid[1], @probe_grid[2], 0_f32]
      if refl = reflection_probe
        rlo = refl.bounds.minimum
        rhi = refl.bounds.maximum
        rorig = refl.origin
        block.reflection_bounds_min = vec4(rlo.x, rlo.y, rlo.z, flag(refl.box_projection?))
        block.reflection_bounds_max = vec4(rhi.x, rhi.y, rhi.z, refl.blend_distance)
        block.reflection_origin = vec4(rorig.x, rorig.y, rorig.z, refl.environment ? refl.intensity : 0_f32)
        refl_cube = refl.cubemap_atlas?
      else
        block.reflection_bounds_min = StaticArray(Float32, 4).new(0_f32)
        block.reflection_bounds_max = StaticArray(Float32, 4).new(0_f32)
        block.reflection_origin = StaticArray(Float32, 4).new(0_f32)
        refl_cube = false
      end
      block.cluster_params = StaticArray[extra_light_count.clamp(0, 248).to_f32, flag(extra_lights_bottom_up),
        flag(refl_cube), flag(morph_bottom_up)]
      pack_cluster_grid(cluster_grid, extra_light_count, cluster_grid_bottom_up, reflection_probe_bottom_up)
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
    # stores the material's lightmap with its rows bottom-up. *tangents* says
    # the mesh provides a vertex tangent stream (location 9).
    def draw(batch : DrawBatch3D, *, uvs : Bool, uv_sets : Int32? = nil, normals : Bool, colors : Bool, premultiplied : Bool,
             base_bottom_up : Bool, map_flags : Indexable(Float32), outline : Indexable(Float32),
             scene_depth_params : Indexable(Float32), lightmap_bottom_up : Bool = false,
             tangents : Bool = false, previous_model : Garnet::Math::Mat4? = nil,
             instance_buffer : Bool = false) : Bytes
      draw = batch.draw
      material = draw.material
      unless instance_buffer
        batch.each_transform { |matrix, index| block.set_models(index, matrix) if index < DrawBatch3D::MAX_INSTANCES }
      end
      block.instance_params = vec4(flag(instance_buffer), 0_f32, 0_f32, 0_f32)
      block.previous_model = previous_model || draw.previous_transform || draw.transform
      block.probe_grid = StaticArray[@probe_grid[0], @probe_grid[1], @probe_grid[2], flag(tangents)]
      tint = material.tint
      rgb = @debug_view.shader_complexity? ? ShaderComplexity3D.color(material.fragment_instructions) : tint
      block.tint = StaticArray[rgb.red, rgb.green, rgb.blue, tint.alpha]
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
      pack_morphs(draw)
      block.bytes
    end

    private def pack_cluster_grid(grid : ClusterGrid3D?, extra_light_count : Int32,
                                  grid_bottom_up : Bool, reflection_probe_bottom_up : Bool) : Nil
      if grid && extra_light_count > 0 && grid.light_count > 0
        block.cluster_grid_params = vec4(grid.tiles_x.to_f32, grid.tiles_y.to_f32, grid.slices_z.to_f32, 1_f32)
        block.cluster_depth_params = vec4(grid.near, grid.inv_log_ratio, flag(grid_bottom_up), flag(reflection_probe_bottom_up))
        block.cluster_view_z = grid.view_z_row
      else
        block.cluster_grid_params = StaticArray(Float32, 4).new(0_f32)
        block.cluster_depth_params = vec4(0_f32, 0_f32, 0_f32, flag(reflection_probe_bottom_up))
        block.cluster_view_z = StaticArray(Float32, 4).new(0_f32)
      end
    end

    private def pack_morphs(draw : Draw3D) : Nil
      if (weights = draw.morph_weights) && !draw.mesh.morph_targets.empty?
        count = {weights.size, draw.mesh.morph_targets.size, Mesh3D::MAX_MORPH_TARGETS}.min
        w0 = StaticArray(Float32, 4).new { |idx| idx < count ? weights[idx] : 0_f32 }
        w1 = StaticArray(Float32, 4).new { |idx| (idx + 4) < count ? weights[idx + 4] : 0_f32 }
        atlas_w, rows_per, total_rows = draw.mesh.morph_atlas_dimensions
        block.set_morph_weights(0, w0)
        block.set_morph_weights(1, w1)
        block.morph_params = vec4(count.to_f32, atlas_w.to_f32, rows_per.to_f32, total_rows.to_f32)
      else
        block.set_morph_weights(0, StaticArray(Float32, 4).new(0_f32))
        block.set_morph_weights(1, StaticArray(Float32, 4).new(0_f32))
        block.morph_params = StaticArray(Float32, 4).new(0_f32)
      end
    end

    private def flag(value : Bool) : Float32
      value ? 1_f32 : 0_f32
    end

    private def vec3(x : Float32, y : Float32, z : Float32) : StaticArray(Float32, 3)
      StaticArray[x, y, z]
    end

    private def vec4(x : Float32, y : Float32, z : Float32, w : Float32) : StaticArray(Float32, 4)
      StaticArray[x, y, z, w]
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
