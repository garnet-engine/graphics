require "garnet-math"
require "./environment3d"
require "./compute"
require "./shaders/cluster_cull"

module Garnet::Graphics
  # Forward+ 3D view-frustum clustered light assignment supporting up to 256
  # active directional, point and spot lights per view.
  #
  # Provides both:
  # - a deterministic **CPU-binned** assignment path (`#assign`) for the
  #   Compatibility tier (OpenGL 3.3 / WebGL2) and headless verification;
  # - a compiled Slang **compute dispatch** (`#build_compute_pass`) backed by
  #   `Shaders::ClusterCull::CLUSTER_CULL_MAIN` for Metal, Vulkan and Direct3D 12.
  class ClusterGrid3D
    DEFAULT_TILES_X   = 16
    DEFAULT_TILES_Y   =  9
    DEFAULT_SLICES_Z  = 24
    LIGHT_RECORD_SIZE = 64

    CULL_SHADER = ComputeShader.new(Shaders::ClusterCull::CLUSTER_CULL_MAIN, workgroup_size: {64, 1, 1})

    getter tiles_x : Int32
    getter tiles_y : Int32
    getter slices_z : Int32
    getter max_lights_per_cluster : Int32
    getter near : Float32 = 0.1_f32
    getter far : Float32 = 100_f32
    getter light_count : Int32 = 0
    @cluster_offsets : Array(UInt32)
    @cluster_counts : Array(UInt32)
    @light_indices : Array(UInt32)
    @packed_lights : Bytes = Bytes.empty

    def initialize(@tiles_x : Int32 = DEFAULT_TILES_X, @tiles_y : Int32 = DEFAULT_TILES_Y,
                   @slices_z : Int32 = DEFAULT_SLICES_Z, @max_lights_per_cluster : Int32 = 64)
      unless @tiles_x > 0 && @tiles_y > 0 && @slices_z > 0 && @max_lights_per_cluster > 0
        raise ArgumentError.new("ClusterGrid3D dimensions and capacity must be positive")
      end
      total = cluster_count
      @cluster_offsets = Array(UInt32).new(total, 0_u32)
      @cluster_counts = Array(UInt32).new(total, 0_u32)
      @light_indices = Array(UInt32).new(total * @max_lights_per_cluster, 0_u32)
    end

    def cluster_count : Int32
      @tiles_x * @tiles_y * @slices_z
    end

    # Performs CPU-binned Forward+ light assignment into exponential-Z frustum
    # clusters matching `shaders/cluster_cull.slang`.
    def assign(lights : Indexable(Light3D), view : Garnet::Math::Mat4, projection : Garnet::Math::Mat4, *,
               near : Number, far : Number,
               shadow_slots : Hash(Int32, Int32)? = nil) : self
      @near = near.to_f32
      @far = far.to_f32
      unless @near.finite? && @far.finite? && @near > 0 && @near < @far
        raise ArgumentError.new("Expected finite frustum near/far with 0 < near < far")
      end
      inv_proj = projection.inverse? || raise ArgumentError.new("Projection matrix must be invertible")
      @light_count = {lights.size, Environment3D::MAX_LIGHTS}.min
      view_lights = transform_lights_to_view(lights, view, @light_count)
      @packed_lights = pack_view_lights(lights, view_lights, shadow_slots)
      bin_clusters(view_lights, inv_proj)
      self
    end

    # Builds a GPU `ComputePass` that runs `shaders/cluster_cull.slang` on
    # Metal, Vulkan or Direct3D 12 to bin *lights* into this cluster grid.
    def build_compute_pass(lights : Indexable(Light3D), view : Garnet::Math::Mat4,
                           projection : Garnet::Math::Mat4, *,
                           near : Number, far : Number,
                           shadow_slots : Hash(Int32, Int32)? = nil) : Tuple(ComputePass, StorageBuffer, StorageBuffer)
      near_f = near.to_f32
      far_f = far.to_f32
      inv_proj = projection.inverse? || raise ArgumentError.new("Projection matrix must be invertible")
      count = {lights.size, Environment3D::MAX_LIGHTS}.min
      view_lights = transform_lights_to_view(lights, view, count)
      light_bytes = pack_view_lights(lights, view_lights, shadow_slots)

      params = Shaders::ClusterCull::ClusterCullParams.new
      params.inverse_projection = inv_proj
      params.grid_dimensions = StaticArray[@tiles_x.to_u32, @tiles_y.to_u32, @slices_z.to_u32, count.to_u32]
      params.depth_params = StaticArray[near_f, far_f, ::Math.log(far_f / near_f).to_f32, @max_lights_per_cluster.to_f32]

      light_buf = StorageBuffer.new(light_bytes.empty? ? Bytes.new(LIGHT_RECORD_SIZE) : light_bytes,
        stride: LIGHT_RECORD_SIZE, writable: false)
      grid_buf = StorageBuffer.empty(cluster_count, stride: 8, writable: true)
      indices_buf = StorageBuffer.empty(cluster_count * @max_lights_per_cluster, stride: 4, writable: true)

      pass = ComputePass.new(
        CULL_SHADER,
        ComputePass.groups_for(cluster_count, 64), 1, 1,
        bindings: [
          ComputeBinding.new(0, params.bytes.dup),
          ComputeBinding.new(1, light_buf),
          ComputeBinding.new(2, grid_buf),
          ComputeBinding.new(3, indices_buf),
        ],
        label: "forward_plus_cluster_cull"
      )
      {pass, grid_buf, indices_buf}
    end

    # Returns the light indices assigned to cluster `(tile_x, tile_y, slice_z)`.
    def lights_in_cluster(tile_x : Int32, tile_y : Int32, slice_z : Int32) : Array(UInt32)
      idx = cluster_index(tile_x, tile_y, slice_z)
      offset = @cluster_offsets[idx].to_i
      count = @cluster_counts[idx].to_i
      Array(UInt32).new(count) { |slot| @light_indices[offset + slot] }
    end

    # Returns the cluster index covering a right-handed view-space point
    # (`view_pos.z < 0` in front of the camera).
    def cluster_for_view_point(view_pos : Garnet::Math::Vec3, projection : Garnet::Math::Mat4) : Tuple(Int32, Int32, Int32)?
      depth = -view_pos.z
      return unless depth >= @near && depth <= @far
      cx, cy, _, cw = projection.transform(view_pos.x, view_pos.y, view_pos.z, 1_f32)
      return if cw.abs <= 1e-6_f32
      ndc_x = cx / cw
      ndc_y = cy / cw
      return unless (-1_f32..1_f32).includes?(ndc_x) && (-1_f32..1_f32).includes?(ndc_y)
      tx = ((ndc_x * 0.5_f32 + 0.5_f32) * @tiles_x).floor.to_i.clamp(0, @tiles_x - 1)
      ty = ((ndc_y * 0.5_f32 + 0.5_f32) * @tiles_y).floor.to_i.clamp(0, @tiles_y - 1)
      sz = (::Math.log(depth / @near) / ::Math.log(@far / @near) * @slices_z).floor.to_i.clamp(0, @slices_z - 1)
      {tx, ty, sz}
    end

    def packed_lights : Bytes
      @packed_lights
    end

    def packed_cluster_grid : Bytes
      bytes = Bytes.new(cluster_count * 8)
      cluster_count.times do |idx|
        IO::ByteFormat::LittleEndian.encode(@cluster_offsets[idx], bytes[idx * 8, 4])
        IO::ByteFormat::LittleEndian.encode(@cluster_counts[idx], bytes[idx * 8 + 4, 4])
      end
      bytes
    end

    def packed_light_indices : Bytes
      bytes = Bytes.new(@light_indices.size * 4)
      @light_indices.each_with_index do |val, idx|
        IO::ByteFormat::LittleEndian.encode(val, bytes[idx * 4, 4])
      end
      bytes
    end

    private record ViewLight, pos : Garnet::Math::Vec3, range : Float32, axis : Garnet::Math::Vec3

    private def cluster_index(tile_x : Int32, tile_y : Int32, slice_z : Int32) : Int32
      slice_z * (@tiles_x * @tiles_y) + tile_y * @tiles_x + tile_x
    end

    private def transform_lights_to_view(lights : Indexable(Light3D), view : Garnet::Math::Mat4,
                                         count : Int32) : Array(ViewLight)
      Array(ViewLight).new(count) do |idx|
        light = lights[idx]
        w_comp = light.range > 0_f32 ? 1_f32 : 0_f32
        vx, vy, vz, _ = view.transform(light.vector.x, light.vector.y, light.vector.z, w_comp)
        axis = if beam = light.beam
                 ax, ay, az, _ = view.transform(beam.x, beam.y, beam.z, 0_f32)
                 Garnet::Math::Vec3.new(ax, ay, az).normalized
               else
                 Garnet::Math::Vec3.zero
               end
        ViewLight.new(Garnet::Math::Vec3.new(vx, vy, vz), light.range, axis)
      end
    end

    private def pack_view_lights(lights : Indexable(Light3D), view_lights : Array(ViewLight),
                                 shadow_slots : Hash(Int32, Int32)?) : Bytes
      bytes = Bytes.new(view_lights.size * LIGHT_RECORD_SIZE)
      view_lights.each_with_index do |vlight, idx|
        light = lights[idx]
        base = idx * LIGHT_RECORD_SIZE
        kind = light.directional? ? 0_f32 : (light.spot? ? 2_f32 : 1_f32)
        inner_cos = light.cone.try(&.[0]) || 0_f32
        outer_cos = light.cone.try(&.[1]) || 0_f32
        shadow_slot = (shadow_slots.try(&.[idx]?) || -1).to_f32
        write_f4(bytes, base, vlight.pos.x, vlight.pos.y, vlight.pos.z, vlight.range)
        write_f4(bytes, base + 16, light.color.red * light.intensity, light.color.green * light.intensity,
          light.color.blue * light.intensity, kind)
        write_f4(bytes, base + 32, vlight.axis.x, vlight.axis.y, vlight.axis.z, outer_cos)
        write_f4(bytes, base + 48, inner_cos, shadow_slot, 0_f32, 0_f32)
      end
      bytes
    end

    private def write_f4(bytes : Bytes, offset : Int32, a : Float32, b : Float32, c : Float32, d : Float32) : Nil
      IO::ByteFormat::LittleEndian.encode(a, bytes[offset, 4])
      IO::ByteFormat::LittleEndian.encode(b, bytes[offset + 4, 4])
      IO::ByteFormat::LittleEndian.encode(c, bytes[offset + 8, 4])
      IO::ByteFormat::LittleEndian.encode(d, bytes[offset + 12, 4])
    end

    private def bin_clusters(view_lights : Array(ViewLight), inv_proj : Garnet::Math::Mat4) : Nil
      log_ratio = ::Math.log(@far / @near).to_f32
      @slices_z.times do |slice_z|
        z_min = (@near * ::Math.exp(log_ratio * (slice_z.to_f32 / @slices_z))).to_f32
        z_max = (@near * ::Math.exp(log_ratio * ((slice_z + 1).to_f32 / @slices_z))).to_f32
        @tiles_y.times do |tile_y|
          @tiles_x.times do |tile_x|
            box_min, box_max = cluster_aabb(tile_x, tile_y, z_min, z_max, inv_proj)
            assign_cluster(cluster_index(tile_x, tile_y, slice_z), box_min, box_max, view_lights)
          end
        end
      end
    end

    private def assign_cluster(c_idx : Int32, box_min : Garnet::Math::Vec3,
                               box_max : Garnet::Math::Vec3, view_lights : Array(ViewLight)) : Nil
      base_offset = c_idx * @max_lights_per_cluster
      visible = 0
      view_lights.each_with_index do |vlight, light_idx|
        break if visible >= @max_lights_per_cluster
        hits = vlight.range <= 0_f32 || sphere_intersects_aabb?(vlight.pos, vlight.range, box_min, box_max)
        if hits
          @light_indices[base_offset + visible] = light_idx.to_u32
          visible += 1
        end
      end
      @cluster_offsets[c_idx] = base_offset.to_u32
      @cluster_counts[c_idx] = visible.to_u32
    end

    private def cluster_aabb(tile_x : Int32, tile_y : Int32, z_min : Float32, z_max : Float32,
                             inv_proj : Garnet::Math::Mat4) : Tuple(Garnet::Math::Vec3, Garnet::Math::Vec3)
      nx0 = (tile_x.to_f32 / @tiles_x) * 2_f32 - 1_f32
      ny0 = (tile_y.to_f32 / @tiles_y) * 2_f32 - 1_f32
      nx1 = ((tile_x + 1).to_f32 / @tiles_x) * 2_f32 - 1_f32
      ny1 = ((tile_y + 1).to_f32 / @tiles_y) * 2_f32 - 1_f32
      c0 = unproject_ndc(nx0, ny0, z_min, inv_proj)
      c1 = unproject_ndc(nx1, ny1, z_min, inv_proj)
      c2 = unproject_ndc(nx0, ny0, z_max, inv_proj)
      c3 = unproject_ndc(nx1, ny1, z_max, inv_proj)
      min_v = Garnet::Math::Vec3.new(
        {c0.x, c1.x, c2.x, c3.x}.min,
        {c0.y, c1.y, c2.y, c3.y}.min,
        {c0.z, c1.z, c2.z, c3.z}.min
      )
      max_v = Garnet::Math::Vec3.new(
        {c0.x, c1.x, c2.x, c3.x}.max,
        {c0.y, c1.y, c2.y, c3.y}.max,
        {c0.z, c1.z, c2.z, c3.z}.max
      )
      {min_v, max_v}
    end

    private def unproject_ndc(ndc_x : Float32, ndc_y : Float32, z_slice : Float32,
                              inv_proj : Garnet::Math::Mat4) : Garnet::Math::Vec3
      vx, vy, vz, vw = inv_proj.transform(ndc_x, ndc_y, 0_f32, 1_f32)
      inv_w = vw.abs > 1e-6_f32 ? 1_f32 / vw : 1_f32
      px = vx * inv_w
      py = vy * inv_w
      pz = vz * inv_w
      scale = z_slice / {pz.abs, 1e-6_f32}.max
      Garnet::Math::Vec3.new(px * scale, py * scale, -z_slice)
    end

    private def sphere_intersects_aabb?(center : Garnet::Math::Vec3, radius : Float32,
                                        box_min : Garnet::Math::Vec3, box_max : Garnet::Math::Vec3) : Bool
      cx = center.x.clamp(box_min.x, box_max.x)
      cy = center.y.clamp(box_min.y, box_max.y)
      cz = center.z.clamp(box_min.z, box_max.z)
      dx = center.x - cx
      dy = center.y - cy
      dz = center.z - cz
      dx * dx + dy * dy + dz * dz <= radius * radius
    end
  end
end
