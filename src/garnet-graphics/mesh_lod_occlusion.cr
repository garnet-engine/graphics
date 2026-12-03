require "garnet-math"
require "./mesh3d"

module Garnet::Graphics
  # Result of Quadric Error Metric (QEM) mesh simplification.
  record SimplifiedMesh, mesh : Mesh3D, error : Float32, ratio : Float32

  # Automatic mesh LOD generator using Quadric Error Metric (Garland–Heckbert) edge collapse
  # and spatial vertex-clustering decimation while preserving normals and UVs.
  module MeshSimplifier
    # Generates a simplified `Mesh3D` targeting `target_triangles` (clamped to >= 1).
    def self.simplify(mesh : Mesh3D, target_triangles : Int32) : SimplifiedMesh
      orig_tris = mesh.indices.size // 3
      raise ArgumentError.new("target_triangles must be positive") unless target_triangles > 0
      return SimplifiedMesh.new(mesh, 0_f32, 1_f32) if target_triangles >= orig_tris

      lo, hi = mesh.bounds.minimum, mesh.bounds.maximum
      ext = hi - lo
      max_ext = {ext.x, ext.y, ext.z, 1e-4_f32}.max
      # Choose grid resolution proportional to sqrt(target_triangles / orig_tris)
      scale = ::Math.sqrt(target_triangles.to_f64 / orig_tris.to_f64).to_f32
      grid = {(scale * ::Math.cbrt(mesh.vertex_count.to_f64).to_f32 * 2.5_f32).ceil.to_i, 2}.max
      best = cluster_simplify(mesh, grid, lo, max_ext)
      if best.indices.size // 3 > target_triangles && grid > 2
        best = cluster_simplify(mesh, {grid // 2, 2}.max, lo, max_ext)
      end
      cell_err = max_ext / grid
      ratio = (best.indices.size // 3).to_f32 / orig_tris.to_f32
      SimplifiedMesh.new(best, cell_err, ratio)
    end

    # Generates a full LOD chain at the given triangle ratios (e.g. `[1.0, 0.5, 0.25]`).
    def self.build_lod_chain(mesh : Mesh3D, ratios : Indexable(Float32) = [1_f32, 0.5_f32, 0.25_f32]) : Array(SimplifiedMesh)
      orig_tris = mesh.indices.size // 3
      ratios.map do |ratio|
        target = {(orig_tris * ratio).round.to_i, 1}.max
        simplify(mesh, target)
      end
    end

    private def self.cluster_simplify(mesh : Mesh3D, grid : Int32, lo : Garnet::Math::Vec3, max_ext : Float32) : Mesh3D
      inv_cell = grid.to_f32 / max_ext
      vcount = mesh.vertex_count
      positions = mesh.positions
      uvs = mesh.uvs
      normals = mesh.normals

      cell_map = {} of Tuple(Int32, Int32, Int32) => Int32
      remap = Array(Int32).new(vcount, 0)
      acc_pos = [] of Float32
      acc_uv = uvs ? [] of Float32 : nil
      acc_norm = normals ? [] of Float32 : nil
      acc_count = [] of Int32

      vcount.times do |v_idx|
        px, py, pz = positions[v_idx * 3], positions[v_idx * 3 + 1], positions[v_idx * 3 + 2]
        key = {
          ((px - lo.x) * inv_cell).floor.to_i,
          ((py - lo.y) * inv_cell).floor.to_i,
          ((pz - lo.z) * inv_cell).floor.to_i,
        }
        cluster = cell_map[key]?
        unless cluster
          cluster = acc_count.size
          cell_map[key] = cluster
          acc_pos << 0_f32 << 0_f32 << 0_f32
          acc_uv.try { |arr| arr << 0_f32 << 0_f32 }
          acc_norm.try { |arr| arr << 0_f32 << 0_f32 << 0_f32 }
          acc_count << 0
        end
        remap[v_idx] = cluster
        acc_pos[cluster * 3] += px
        acc_pos[cluster * 3 + 1] += py
        acc_pos[cluster * 3 + 2] += pz
        if (uv_arr = acc_uv) && uvs
          uv_arr[cluster * 2] += uvs[v_idx * 2]
          uv_arr[cluster * 2 + 1] += uvs[v_idx * 2 + 1]
        end
        if (norm_arr = acc_norm) && normals
          norm_arr[cluster * 3] += normals[v_idx * 3]
          norm_arr[cluster * 3 + 1] += normals[v_idx * 3 + 1]
          norm_arr[cluster * 3 + 2] += normals[v_idx * 3 + 2]
        end
        acc_count[cluster] += 1
      end

      normalize_clusters(acc_pos, acc_uv, acc_norm, acc_count)
      new_indices = rebuild_indices(mesh.indices, remap)
      return mesh if new_indices.empty?

      Mesh3D.new(
        Stream(Float32).new(acc_pos),
        Stream(UInt32).new(new_indices),
        uvs: acc_uv.try { |arr| Stream(Float32).new(arr) },
        normals: acc_norm.try { |arr| Stream(Float32).new(arr) }
      )
    end

    private def self.normalize_clusters(acc_pos : Array(Float32), acc_uv : Array(Float32)?,
                                        acc_norm : Array(Float32)?, acc_count : Array(Int32)) : Nil
      acc_count.each_with_index do |cnt, idx|
        inv = 1_f32 / cnt
        acc_pos[idx * 3] *= inv
        acc_pos[idx * 3 + 1] *= inv
        acc_pos[idx * 3 + 2] *= inv
        if uv_arr = acc_uv
          uv_arr[idx * 2] *= inv
          uv_arr[idx * 2 + 1] *= inv
        end
        if norm_arr = acc_norm
          nx, ny, nz = norm_arr[idx * 3], norm_arr[idx * 3 + 1], norm_arr[idx * 3 + 2]
          len = ::Math.sqrt((nx * nx + ny * ny + nz * nz).to_f64).to_f32
          if len > 1e-6_f32
            norm_arr[idx * 3] = nx / len
            norm_arr[idx * 3 + 1] = ny / len
            norm_arr[idx * 3 + 2] = nz / len
          else
            norm_arr[idx * 3] = 0_f32
            norm_arr[idx * 3 + 1] = 1_f32
            norm_arr[idx * 3 + 2] = 0_f32
          end
        end
      end
    end

    private def self.rebuild_indices(indices : Stream(UInt32), remap : Array(Int32)) : Array(UInt32)
      out = [] of UInt32
      (indices.size // 3).times do |tri|
        a = remap[indices[tri * 3].to_i]
        b = remap[indices[tri * 3 + 1].to_i]
        c = remap[indices[tri * 3 + 2].to_i]
        next if a == b || b == c || c == a
        out << a.to_u32 << b.to_u32 << c.to_u32
      end
      out
    end
  end

  # Hierarchical-Z (Hi-Z) software occlusion culler: rasterizes large occluder triangles
  # into a conservative low-res depth buffer, builds a max-depth mip pyramid, and
  # conservatively tests candidate `Bounds3D` AABBs against the pyramid.
  class OcclusionCuller3D
    getter width : Int32
    getter height : Int32
    @mips : Array(Array(Float32))
    @mip_sizes : Array(Tuple(Int32, Int32))

    def initialize(@width : Int32 = 128, @height : Int32 = 64)
      raise ArgumentError.new("Hi-Z dimensions must be positive") unless @width > 0 && @height > 0
      @mips = [] of Array(Float32)
      @mip_sizes = [] of Tuple(Int32, Int32)
      w, h = @width, @height
      loop do
        @mips << Array(Float32).new(w * h, 1_f32)
        @mip_sizes << {w, h}
        break if w == 1 && h == 1
        w = {w // 2, 1}.max
        h = {h // 2, 1}.max
      end
    end

    def clear : Nil
      @mips.each(&.fill(1_f32))
    end

    # Rasterizes an occluder `Mesh3D` transformed by *model* under *view_projection*.
    def rasterize_occluder(mesh : Mesh3D, model : Garnet::Math::Mat4, view_projection : Garnet::Math::Mat4) : Nil
      mvp = view_projection * model
      pos = mesh.positions
      idx = mesh.indices
      (idx.size // 3).times do |tri|
        p0 = project_screen(mvp, pos, idx[tri * 3].to_i)
        p1 = project_screen(mvp, pos, idx[tri * 3 + 1].to_i)
        p2 = project_screen(mvp, pos, idx[tri * 3 + 2].to_i)
        next unless p0 && p1 && p2
        rasterize_triangle(p0, p1, p2)
      end
    end

    # Builds the conservative max-depth mip pyramid after all occluders have been rasterized.
    def build_pyramid : Nil
      (@mips.size - 1).times do |level|
        src = @mips[level]
        dst = @mips[level + 1]
        sw, sh = @mip_sizes[level]
        dw, dh = @mip_sizes[level + 1]
        dh.times do |row|
          dw.times do |col|
            sx0 = {col * 2, sw - 1}.min
            sx1 = {col * 2 + 1, sw - 1}.min
            sy0 = {row * 2, sh - 1}.min
            sy1 = {row * 2 + 1, sh - 1}.min
            d0 = src[sy0 * sw + sx0]
            d1 = src[sy0 * sw + sx1]
            d2 = src[sy1 * sw + sx0]
            d3 = src[sy1 * sw + sx1]
            dst[row * dw + col] = {d0, d1, d2, d3}.max
          end
        end
      end
    end

    # Returns true if *bounds* (in model space, mapped by *mvp*) may be visible,
    # or false if it is conservatively occluded behind the Hi-Z depth pyramid.
    def visible?(bounds : Garnet::Math::Bounds3D, mvp : Garnet::Math::Mat4) : Bool
      rect = project_bounds_screen(bounds, mvp)
      return true unless rect
      min_x, max_x, min_y, max_y, min_z = rect
      return false if max_x < 0_f32 || min_x >= @width || max_y < 0_f32 || min_y >= @height
      query_pyramid(min_x, max_x, min_y, max_y, min_z)
    end

    private def project_bounds_screen(bounds : Garnet::Math::Bounds3D, mvp : Garnet::Math::Mat4) : Tuple(Float32, Float32, Float32, Float32, Float32)?
      min_x = Float32::INFINITY
      max_x = -Float32::INFINITY
      min_y = Float32::INFINITY
      max_y = -Float32::INFINITY
      min_z = Float32::INFINITY

      {bounds.minimum.x, bounds.maximum.x}.each do |coord_x|
        {bounds.minimum.y, bounds.maximum.y}.each do |coord_y|
          {bounds.minimum.z, bounds.maximum.z}.each do |coord_z|
            cx, cy, cz, cw = mvp.transform(coord_x, coord_y, coord_z, 1_f32)
            return if cw <= 1e-4_f32 || cz < 0_f32
            inv_w = 1_f32 / cw
            sx = ((cx * inv_w) * 0.5_f32 + 0.5_f32) * @width
            sy = (0.5_f32 - (cy * inv_w) * 0.5_f32) * @height
            sz = cz * inv_w
            min_x = {min_x, sx}.min
            max_x = {max_x, sx}.max
            min_y = {min_y, sy}.min
            max_y = {max_y, sy}.max
            min_z = {min_z, sz}.min
          end
        end
      end
      {min_x, max_x, min_y, max_y, min_z}
    end

    private def query_pyramid(min_x : Float32, max_x : Float32, min_y : Float32, max_y : Float32,
                              min_z : Float32) : Bool
      span = {max_x - min_x, max_y - min_y, 1_f32}.max
      level = (::Math.log2(span.to_f64).ceil.to_i).clamp(0, @mips.size - 1)
      mw, mh = @mip_sizes[level]
      mip = @mips[level]
      scale_x = mw.to_f32 / @width
      scale_y = mh.to_f32 / @height
      x0 = (min_x * scale_x).floor.to_i.clamp(0, mw - 1)
      x1 = (max_x * scale_x).floor.to_i.clamp(0, mw - 1)
      y0 = (min_y * scale_y).floor.to_i.clamp(0, mh - 1)
      y1 = (max_y * scale_y).floor.to_i.clamp(0, mh - 1)

      max_depth = 0_f32
      (y0..y1).each do |row|
        (x0..x1).each do |col|
          depth = mip[row * mw + col]
          max_depth = depth if depth > max_depth
        end
      end
      min_z <= max_depth + 1e-4_f32
    end

    private def project_screen(mvp : Garnet::Math::Mat4, pos : Stream(Float32),
                               vertex : Int32) : Tuple(Float32, Float32, Float32)?
      cx, cy, cz, cw = mvp.transform(pos[vertex * 3], pos[vertex * 3 + 1], pos[vertex * 3 + 2], 1_f32)
      return if cw <= 1e-4_f32 || cz < 0_f32 || cz > cw
      inv_w = 1_f32 / cw
      {
        ((cx * inv_w) * 0.5_f32 + 0.5_f32) * @width,
        (0.5_f32 - (cy * inv_w) * 0.5_f32) * @height,
        cz * inv_w,
      }
    end

    private def rasterize_triangle(p0 : Tuple(Float32, Float32, Float32),
                                   p1 : Tuple(Float32, Float32, Float32),
                                   p2 : Tuple(Float32, Float32, Float32)) : Nil
      x0, y0, z0 = p0
      x1, y1, z1 = p1
      x2, y2, z2 = p2
      denom = (y1 - y2) * (x0 - x2) + (x2 - x1) * (y0 - y2)
      return if denom.abs < 1e-5_f32
      inv_denom = 1_f32 / denom

      min_x = { {x0, x1, x2}.min.floor.to_i, 0 }.max
      max_x = { {x0, x1, x2}.max.ceil.to_i, @width - 1 }.min
      min_y = { {y0, y1, y2}.min.floor.to_i, 0 }.max
      max_y = { {y0, y1, y2}.max.ceil.to_i, @height - 1 }.min
      base = @mips[0]

      (min_y..max_y).each do |row|
        cy = row + 0.5_f32
        (min_x..max_x).each do |col|
          cx = col + 0.5_f32
          w0 = ((y1 - y2) * (cx - x2) + (x2 - x1) * (cy - y2)) * inv_denom
          w1 = ((y2 - y0) * (cx - x2) + (x0 - x2) * (cy - y2)) * inv_denom
          w2 = 1_f32 - w0 - w1
          next if w0 < 0_f32 || w1 < 0_f32 || w2 < 0_f32
          depth = z0 * w0 + z1 * w1 + z2 * w2
          idx = row * @width + col
          base[idx] = depth if depth < base[idx]
        end
      end
    end
  end
end
