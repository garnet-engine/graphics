require "garnet-math"
require "./mesh3d"
require "./mesh_lod_occlusion"

module Garnet::Graphics
  # Bounded triangle cluster (meshlet) with bounding sphere, normal cone for
  # backface cluster culling, and DAG LOD error bounds.
  struct Meshlet
    getter vertex_offset : Int32
    getter vertex_count : Int32
    getter triangle_offset : Int32
    getter triangle_count : Int32
    getter bounds_center : Garnet::Math::Vec3
    getter bounds_radius : Float32
    getter cone_axis : Garnet::Math::Vec3
    getter cone_cutoff : Float32
    getter lod_level : Int32
    getter error : Float32
    getter parent_error : Float32

    def initialize(
      @vertex_offset : Int32,
      @vertex_count : Int32,
      @triangle_offset : Int32,
      @triangle_count : Int32,
      @bounds_center : Garnet::Math::Vec3,
      @bounds_radius : Float32,
      @cone_axis : Garnet::Math::Vec3,
      @cone_cutoff : Float32,
      @lod_level : Int32 = 0,
      @error : Float32 = 0_f32,
      @parent_error : Float32 = Float32::INFINITY,
    )
    end
  end

  # Virtualized geometry representation (`garnet-meshlet-v1`): multi-level LOD cluster
  # meshlets with local vertex/primitive index buffers ready for mesh shaders or
  # compute-driven visibility selection.
  class MeshletMesh
    SCHEMA = "garnet-meshlet-v1"

    getter lod_meshes : Array(Mesh3D)
    getter meshlets : Array(Meshlet)
    getter vertex_indices : Array(UInt32)
    getter primitive_indices : Array(UInt8)

    def initialize(@lod_meshes : Array(Mesh3D), @meshlets : Array(Meshlet),
                   @vertex_indices : Array(UInt32), @primitive_indices : Array(UInt8))
    end

    def lod_levels : Int32
      @lod_meshes.size
    end

    def meshlet_count : Int32
      @meshlets.size
    end
  end

  # Partitions a `Mesh3D` and its simplified LOD chain into bounded meshlets
  # (`<= max_verts` vertices and `<= max_tris` triangles per cluster).
  module MeshletBuilder
    MAX_VERTS =  64
    MAX_TRIS  = 128

    def self.build(mesh : Mesh3D, *, max_verts : Int32 = MAX_VERTS, max_tris : Int32 = MAX_TRIS,
                   lod_ratios : Indexable(Float32) = [1_f32, 0.5_f32, 0.25_f32]) : MeshletMesh
      raise ArgumentError.new("max_verts must be in 3..255") unless (3..255).includes?(max_verts)
      raise ArgumentError.new("max_tris must be positive") unless max_tris > 0

      chain = MeshSimplifier.build_lod_chain(mesh, lod_ratios)
      lod_meshes = chain.map(&.mesh)
      meshlets = [] of Meshlet
      vertex_indices = [] of UInt32
      primitive_indices = [] of UInt8

      chain.each_with_index do |entry, level|
        parent_err = level + 1 < chain.size ? chain[level + 1].error : Float32::INFINITY
        partition_level(entry.mesh, level, entry.error, parent_err, max_verts, max_tris,
          meshlets, vertex_indices, primitive_indices)
      end

      MeshletMesh.new(lod_meshes, meshlets, vertex_indices, primitive_indices)
    end

    private def self.partition_level(mesh : Mesh3D, level : Int32, error : Float32, parent_error : Float32,
                                     max_verts : Int32, max_tris : Int32,
                                     meshlets : Array(Meshlet), vertex_indices : Array(UInt32),
                                     primitive_indices : Array(UInt8)) : Nil
      indices = mesh.indices
      tri_count = indices.size // 3
      cur_verts = [] of UInt32
      cur_vert_map = {} of UInt32 => UInt8
      cur_tris = [] of UInt8

      tri_count.times do |tri|
        i0 = indices[tri * 3]
        i1 = indices[tri * 3 + 1]
        i2 = indices[tri * 3 + 2]
        needed = (cur_vert_map.has_key?(i0) ? 0 : 1) +
                 (cur_vert_map.has_key?(i1) ? 0 : 1) +
                 (cur_vert_map.has_key?(i2) ? 0 : 1)
        if !cur_tris.empty? && (cur_verts.size + needed > max_verts || cur_tris.size // 3 >= max_tris)
          flush_meshlet(mesh, level, error, parent_error, cur_verts, cur_tris,
            meshlets, vertex_indices, primitive_indices)
          cur_verts.clear
          cur_vert_map.clear
          cur_tris.clear
        end
        {i0, i1, i2}.each do |vert|
          local = cur_vert_map[vert]?
          unless local
            local = cur_verts.size.to_u8
            cur_vert_map[vert] = local
            cur_verts << vert
          end
          cur_tris << local
        end
      end

      unless cur_tris.empty?
        flush_meshlet(mesh, level, error, parent_error, cur_verts, cur_tris,
          meshlets, vertex_indices, primitive_indices)
      end
    end

    private def self.flush_meshlet(mesh : Mesh3D, level : Int32, error : Float32, parent_error : Float32,
                                   verts : Array(UInt32), tris : Array(UInt8),
                                   meshlets : Array(Meshlet), vertex_indices : Array(UInt32),
                                   primitive_indices : Array(UInt8)) : Nil
      v_off = vertex_indices.size
      t_off = primitive_indices.size
      vertex_indices.concat(verts)
      primitive_indices.concat(tris)

      center, radius = compute_sphere(mesh.positions, verts)
      axis, cutoff = compute_normal_cone(mesh.positions, verts, tris)
      meshlets << Meshlet.new(
        v_off, verts.size, t_off, tris.size // 3,
        center, radius, axis, cutoff, level, error, parent_error
      )
    end

    private def self.compute_sphere(positions : Stream(Float32), verts : Array(UInt32)) : Tuple(Garnet::Math::Vec3, Float32)
      sx = 0_f32
      sy = 0_f32
      sz = 0_f32
      verts.each do |vert|
        base = vert.to_i * 3
        sx += positions[base]
        sy += positions[base + 1]
        sz += positions[base + 2]
      end
      inv = 1_f32 / verts.size
      center = Garnet::Math::Vec3.new(sx * inv, sy * inv, sz * inv)
      max_r2 = 0_f32
      verts.each do |vert|
        base = vert.to_i * 3
        dx = positions[base] - center.x
        dy = positions[base + 1] - center.y
        dz = positions[base + 2] - center.z
        r2 = dx * dx + dy * dy + dz * dz
        max_r2 = r2 if r2 > max_r2
      end
      {center, ::Math.sqrt(max_r2.to_f64).to_f32}
    end

    private def self.compute_normal_cone(positions : Stream(Float32), verts : Array(UInt32),
                                         tris : Array(UInt8)) : Tuple(Garnet::Math::Vec3, Float32)
      normals = [] of Garnet::Math::Vec3
      sum = Garnet::Math::Vec3.zero
      (tris.size // 3).times do |tri|
        p0 = read_pos(positions, verts[tris[tri * 3].to_i].to_i)
        p1 = read_pos(positions, verts[tris[tri * 3 + 1].to_i].to_i)
        p2 = read_pos(positions, verts[tris[tri * 3 + 2].to_i].to_i)
        cross = (p1 - p0).cross(p2 - p0)
        next if cross.length <= 1e-6_f32
        norm = cross.normalized
        normals << norm
        sum = sum + norm
      end
      return {Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), 1_f32} if normals.empty? || sum.length <= 1e-6_f32
      axis = sum.normalized
      min_dot = 1_f32
      normals.each do |norm|
        dot = axis.dot(norm)
        min_dot = dot if dot < min_dot
      end
      # Cone cutoff sin(half_angle); >= 1 disables backface culling for wide clusters
      cutoff = min_dot <= 0.1_f32 ? 1_f32 : ::Math.sqrt({0_f32, 1_f32 - min_dot * min_dot}.max.to_f64).to_f32
      {axis, cutoff}
    end

    private def self.read_pos(positions : Stream(Float32), vertex : Int32) : Garnet::Math::Vec3
      Garnet::Math::Vec3.new(positions[vertex * 3], positions[vertex * 3 + 1], positions[vertex * 3 + 2])
    end
  end

  # Selects visible meshlets for a frame using DAG LOD screen-space error,
  # frustum culling, normal-cone backface culling, and optional Hi-Z occlusion culling.
  module ClusterCuller
    def self.select(
      mesh : MeshletMesh,
      model : Garnet::Math::Mat4,
      view_projection : Garnet::Math::Mat4,
      eye : Garnet::Math::Vec3,
      screen_height : Int32,
      *,
      error_threshold_px : Float32 = 1.5_f32,
      occlusion : OcclusionCuller3D? = nil,
    ) : Array(Int32)
      mvp = view_projection * model
      selected = [] of Int32
      mesh.meshlets.each_with_index do |cluster, idx|
        wx, wy, wz, _ = model.transform(cluster.bounds_center.x, cluster.bounds_center.y, cluster.bounds_center.z, 1_f32)
        world_center = Garnet::Math::Vec3.new(wx, wy, wz)
        dist = {(world_center - eye).length, 0.01_f32}.max
        proj_scale = screen_height.to_f32 * 0.5_f32 / dist

        # LOD DAG cut: self error <= threshold < parent error
        next unless cluster.error * proj_scale <= error_threshold_px && cluster.parent_error * proj_scale > error_threshold_px

        bounds = sphere_bounds(cluster.bounds_center, cluster.bounds_radius)
        next unless bounds.intersects_clip?(mvp)
        next if backfacing?(cluster, model, world_center, eye)
        next if occlusion && !occlusion.visible?(bounds, mvp)
        selected << idx
      end
      selected
    end

    private def self.sphere_bounds(center : Garnet::Math::Vec3, radius : Float32) : Garnet::Math::Bounds3D
      ext = Garnet::Math::Vec3.new(radius, radius, radius)
      Garnet::Math::Bounds3D.new(center - ext, center + ext)
    end

    private def self.backfacing?(cluster : Meshlet, model : Garnet::Math::Mat4,
                                 world_center : Garnet::Math::Vec3, eye : Garnet::Math::Vec3) : Bool
      return false if cluster.cone_cutoff >= 1_f32
      ax, ay, az, _ = model.transform(cluster.cone_axis.x, cluster.cone_axis.y, cluster.cone_axis.z, 0_f32)
      axis = Garnet::Math::Vec3.new(ax, ay, az)
      return false if axis.length <= 1e-6_f32
      view_vec = (world_center - eye)
      dist = view_vec.length
      return false if dist <= cluster.bounds_radius
      (view_vec * (1_f32 / dist)).dot(axis.normalized) >= cluster.cone_cutoff + cluster.bounds_radius / dist
    end
  end
end
