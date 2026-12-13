require "garnet-math"
require "./mesh3d"

module Garnet::Graphics
  # Result of Quadric Error Metric (QEM) mesh simplification.
  record SimplifiedMesh, mesh : Mesh3D, error : Float32, ratio : Float32

  # Options controlling Quadric Error Metric (QEM) mesh simplification.
  record SimplifyOptions,
    preserve_seams : Bool = true,
    lock_boundaries : Bool = false,
    max_error : Float32 = Float32::INFINITY

  # Automatic mesh LOD generator using Garland–Heckbert Quadric Error Metric (QEM)
  # iterative edge collapse while preserving open boundaries, UV/attribute seams,
  # normals, UVs, colors and orthonormal tangents.
  module MeshSimplifier
    # Symmetric 4×4 error quadric stored in 10 upper-triangular Float64 entries.
    private struct Quadric
      getter a00 : Float64, a01 : Float64, a02 : Float64, a03 : Float64
      getter a11 : Float64, a12 : Float64, a13 : Float64
      getter a22 : Float64, a23 : Float64
      getter a33 : Float64

      def initialize(@a00 = 0.0, @a01 = 0.0, @a02 = 0.0, @a03 = 0.0,
                     @a11 = 0.0, @a12 = 0.0, @a13 = 0.0,
                     @a22 = 0.0, @a23 = 0.0, @a33 = 0.0)
      end

      def self.from_plane(nx : Float64, ny : Float64, nz : Float64, d : Float64, weight : Float64 = 1.0) : self
        new(
          nx * nx * weight, nx * ny * weight, nx * nz * weight, nx * d * weight,
          ny * ny * weight, ny * nz * weight, ny * d * weight,
          nz * nz * weight, nz * d * weight,
          d * d * weight
        )
      end

      def +(other : Quadric) : self
        Quadric.new(
          @a00 + other.a00, @a01 + other.a01, @a02 + other.a02, @a03 + other.a03,
          @a11 + other.a11, @a12 + other.a12, @a13 + other.a13,
          @a22 + other.a22, @a23 + other.a23, @a33 + other.a33
        )
      end

      def evaluate(x : Float64, y : Float64, z : Float64) : Float64
        val = @a00 * x * x + 2.0 * @a01 * x * y + 2.0 * @a02 * x * z + 2.0 * @a03 * x +
              @a11 * y * y + 2.0 * @a12 * y * z + 2.0 * @a13 * y +
              @a22 * z * z + 2.0 * @a23 * z + @a33
        val > 0.0 ? val : 0.0
      end

      def optimal_point(p0 : Garnet::Math::Vec3, p1 : Garnet::Math::Vec3) : Tuple(Garnet::Math::Vec3, Float64, Float32)
        det = det3(@a00, @a01, @a02, @a01, @a11, @a12, @a02, @a12, @a22)
        if det.abs > 1e-10
          inv = -1.0 / det
          ox = det3(@a03, @a01, @a02, @a13, @a11, @a12, @a23, @a12, @a22) * inv
          oy = det3(@a00, @a03, @a02, @a01, @a13, @a12, @a02, @a23, @a22) * inv
          oz = det3(@a00, @a01, @a03, @a01, @a11, @a13, @a02, @a12, @a23) * inv
          if ox.finite? && oy.finite? && oz.finite?
            cand = Garnet::Math::Vec3.new(ox.to_f32, oy.to_f32, oz.to_f32)
            edge = p1 - p0
            edge_sq = edge.dot(edge)
            mid = (p0 + p1) * 0.5_f32
            if (cand - mid).dot(cand - mid) <= edge_sq * 4.0_f32 + 1e-6_f32
              t = edge_sq > 1e-12_f32 ? ((cand - p0).dot(edge) / edge_sq).clamp(0_f32, 1_f32) : 0.5_f32
              return {cand, evaluate(ox, oy, oz), t}
            end
          end
        end
        fallback_point(p0, p1)
      end

      private def fallback_point(p0 : Garnet::Math::Vec3, p1 : Garnet::Math::Vec3) : Tuple(Garnet::Math::Vec3, Float64, Float32)
        mid = (p0 + p1) * 0.5_f32
        c0 = evaluate(p0.x.to_f64, p0.y.to_f64, p0.z.to_f64)
        c1 = evaluate(p1.x.to_f64, p1.y.to_f64, p1.z.to_f64)
        cm = evaluate(mid.x.to_f64, mid.y.to_f64, mid.z.to_f64)
        if cm <= c0 && cm <= c1
          {mid, cm, 0.5_f32}
        elsif c0 <= c1
          {p0, c0, 0_f32}
        else
          {p1, c1, 1_f32}
        end
      end

      private def det3(m00 : Float64, m01 : Float64, m02 : Float64,
                       m10 : Float64, m11 : Float64, m12 : Float64,
                       m20 : Float64, m21 : Float64, m22 : Float64) : Float64
        m00 * (m11 * m22 - m12 * m21) -
          m01 * (m10 * m22 - m12 * m20) +
          m02 * (m10 * m21 - m11 * m20)
      end
    end

    # Collapse candidate keeping `dst` alive and collapsing `src` into `dst`
    # (or, when `synced` is true, synchronously collapsing every twin vertex pair
    # between `pos_id(dst)` and `pos_id(src)` to `pos` so UV seams stay watertight).
    private record Candidate,
      cost : Float64,
      dst : Int32,
      src : Int32,
      rev_dst : Int32,
      rev_src : Int32,
      pos : Garnet::Math::Vec3,
      blend : Float32,
      synced : Bool = false

    private class MinHeap
      @items = [] of Candidate

      def empty? : Bool
        @items.empty?
      end

      def push(item : Candidate) : Nil
        @items << item
        sift_up(@items.size - 1)
      end

      def pop : Candidate
        top = @items[0]
        last = @items.pop
        unless @items.empty?
          @items[0] = last
          sift_down(0)
        end
        top
      end

      private def less?(first : Candidate, second : Candidate) : Bool
        return first.cost < second.cost if first.cost != second.cost
        return first.dst < second.dst if first.dst != second.dst
        first.src < second.src
      end

      private def sift_up(idx : Int32) : Nil
        while idx > 0
          parent = (idx - 1) >> 1
          break unless less?(@items[idx], @items[parent])
          @items[idx], @items[parent] = @items[parent], @items[idx]
          idx = parent
        end
      end

      private def sift_down(idx : Int32) : Nil
        size = @items.size
        loop do
          left = (idx << 1) + 1
          break if left >= size
          smallest = left
          right = left + 1
          smallest = right if right < size && less?(@items[right], @items[left])
          break unless less?(@items[smallest], @items[idx])
          @items[idx], @items[smallest] = @items[smallest], @items[idx]
          idx = smallest
        end
      end
    end

    private class QemContext
      BOUNDARY_WEIGHT = 100.0
      SEAM_WEIGHT     =  25.0

      getter live_tris : Int32
      getter max_cost : Float64 = 0.0
      getter max_collapse_dist : Float64 = 0.0

      @pos : Array(Garnet::Math::Vec3)
      @quadrics : Array(Quadric)
      @pos_id : Array(Int32)
      @pos_verts : Array(Array(Int32))
      @pos_quadrics : Array(Quadric)
      @pos_boundary : Array(Bool)
      @pos_seam : Array(Bool)
      @pos_locked : Array(Bool)
      @rev : Array(Int32)
      @alive : Array(Bool)
      @v_tris : Array(Array(Int32))
      @uv : Array(Float32)?
      @norm : Array(Float32)?
      @color : Array(Float32)?
      @tangent : Array(Float32)?
      @extra_uvs : Array(Array(Float32))
      @tri_a : Array(Int32)
      @tri_b : Array(Int32)
      @tri_c : Array(Int32)
      @tri_alive : Array(Bool)
      @heap : MinHeap
      @preserve_seams : Bool
      @lock_boundaries : Bool

      def initialize(mesh : Mesh3D, options : SimplifyOptions = SimplifyOptions.new)
        vcount = mesh.vertex_count
        tcount = mesh.indices.size // 3
        @live_tris = tcount
        @preserve_seams = options.preserve_seams
        @lock_boundaries = options.lock_boundaries
        pos_arr = mesh.positions.to_a
        @pos = Array(Garnet::Math::Vec3).new(vcount) do |v_idx|
          Garnet::Math::Vec3.new(pos_arr[v_idx * 3], pos_arr[v_idx * 3 + 1], pos_arr[v_idx * 3 + 2])
        end
        @quadrics = Array(Quadric).new(vcount) { Quadric.new }
        @pos_id = Array(Int32).new(vcount, 0)
        @pos_verts = [] of Array(Int32)
        @pos_quadrics = [] of Quadric
        @pos_boundary = [] of Bool
        @pos_seam = [] of Bool
        @pos_locked = [] of Bool
        @rev = Array(Int32).new(vcount, 0)
        @alive = Array(Bool).new(vcount, true)
        @v_tris = Array(Array(Int32)).new(vcount) { [] of Int32 }
        @uv = mesh.uvs.try(&.to_a)
        @norm = mesh.normals.try(&.to_a)
        @color = mesh.colors.try(&.to_a)
        @tangent = mesh.tangents.try(&.to_a)
        @extra_uvs = mesh.extra_uvs.map(&.to_a)
        @tri_a = Array(Int32).new(tcount, 0)
        @tri_b = Array(Int32).new(tcount, 0)
        @tri_c = Array(Int32).new(tcount, 0)
        @tri_alive = Array(Bool).new(tcount, true)
        @heap = MinHeap.new

        init_position_clusters(mesh.bounds)
        init_topology(mesh.indices, tcount)
      end

      def decimate(target_triangles : Int32, max_error : Float32 = Float32::INFINITY) : Nil
        max_cost_sq = max_error.finite? ? max_error.to_f64 * max_error.to_f64 : Float64::INFINITY
        while @live_tris > target_triangles && !@heap.empty?
          cand = @heap.pop
          break if cand.cost > max_cost_sq
          next unless valid_candidate?(cand)
          if cand.synced
            apply_synced_collapse(cand)
          else
            next if flips_normal?(cand.dst, cand.src, cand.pos)
            apply_single_collapse(cand)
          end
        end
      end

      def current_error : Float32
        qem_err = ::Math.sqrt(@max_cost)
        edge_err = @max_collapse_dist * 0.1
        (qem_err > edge_err ? qem_err : edge_err).to_f32
      end

      def build_mesh(fallback : Mesh3D) : Mesh3D
        remap = Array(Int32).new(@pos.size, -1)
        out_pos = [] of Float32
        out_uv = @uv ? [] of Float32 : nil
        out_norm = @norm ? [] of Float32 : nil
        out_color = @color ? [] of Float32 : nil
        out_tangent = @tangent ? [] of Float32 : nil
        out_extra = @extra_uvs.map { [] of Float32 }
        out_indices = [] of UInt32

        @tri_alive.each_with_index do |is_alive, t_idx|
          next unless is_alive
          va, vb, vc = @tri_a[t_idx], @tri_b[t_idx], @tri_c[t_idx]
          next if va == vb || vb == vc || vc == va
          {va, vb, vc}.each do |v_idx|
            mapped = remap[v_idx]
            if mapped < 0
              mapped = out_pos.size // 3
              remap[v_idx] = mapped
              emit_vertex(v_idx, out_pos, out_uv, out_norm, out_color, out_tangent, out_extra)
            end
            out_indices << mapped.to_u32
          end
        end
        return fallback if out_indices.empty?

        Mesh3D.new(
          Stream(Float32).new(out_pos),
          Stream(UInt32).new(out_indices),
          uvs: out_uv.try { |arr| Stream(Float32).new(arr) },
          normals: out_norm.try { |arr| Stream(Float32).new(arr) },
          colors: out_color.try { |arr| Stream(Float32).new(arr) },
          extra_uvs: out_extra.map { |arr| Stream(Float32).new(arr) },
          tangents: out_tangent.try { |arr| Stream(Float32).new(arr) }
        )
      end

      private def init_position_clusters(bounds : Garnet::Math::Bounds3D) : Nil
        diag = (bounds.maximum - bounds.minimum).length
        eps = {diag * 1e-5_f32, 1e-6_f32}.max.to_f64
        inv_eps = 1.0 / eps
        buckets = {} of Tuple(Int64, Int64, Int64) => Int32

        @pos.each_with_index do |point, v_idx|
          key = {(point.x.to_f64 * inv_eps).round.to_i64,
                 (point.y.to_f64 * inv_eps).round.to_i64,
                 (point.z.to_f64 * inv_eps).round.to_i64}
          pid = buckets[key]?
          unless pid
            pid = @pos_verts.size
            buckets[key] = pid
            @pos_verts << [] of Int32
            @pos_quadrics << Quadric.new
            @pos_boundary << false
            @pos_seam << false
            @pos_locked << false
          end
          @pos_id[v_idx] = pid
          @pos_verts[pid] << v_idx
        end

        @pos_verts.each_with_index do |verts, pid|
          if verts.size > 1
            @pos_seam[pid] = true
            @pos_locked[pid] = true if verts.size > 2
          end
        end
      end

      private def init_topology(indices : Stream(UInt32), tcount : Int32) : Nil
        edge_counts = {} of Tuple(Int32, Int32) => Int32
        edge_tri = {} of Tuple(Int32, Int32) => Int32
        pos_edge_counts = {} of Tuple(Int32, Int32) => Int32
        pos_edge_tri = {} of Tuple(Int32, Int32) => Int32

        idx_arr = indices.to_a
        tcount.times do |t_idx|
          va = idx_arr[t_idx * 3].to_i
          vb = idx_arr[t_idx * 3 + 1].to_i
          vc = idx_arr[t_idx * 3 + 2].to_i
          @tri_a[t_idx], @tri_b[t_idx], @tri_c[t_idx] = va, vb, vc
          if va == vb || vb == vc || vc == va
            @tri_alive[t_idx] = false
            @live_tris -= 1
            next
          end
          @v_tris[va] << t_idx
          @v_tris[vb] << t_idx
          @v_tris[vc] << t_idx
          add_triangle_quadric(va, vb, vc)
          record_edge(va, vb, t_idx, edge_counts, edge_tri)
          record_edge(vb, vc, t_idx, edge_counts, edge_tri)
          record_edge(vc, va, t_idx, edge_counts, edge_tri)
          record_pos_edge(va, vb, t_idx, pos_edge_counts, pos_edge_tri)
          record_pos_edge(vb, vc, t_idx, pos_edge_counts, pos_edge_tri)
          record_pos_edge(vc, va, t_idx, pos_edge_counts, pos_edge_tri)
        end

        classify_boundaries_and_seams(edge_counts, edge_tri, pos_edge_counts, pos_edge_tri)
        edge_counts.each_key { |(u, v)| push_edge(u, v) }
      end

      private def add_triangle_quadric(va : Int32, vb : Int32, vc : Int32) : Nil
        p0, p1, p2 = @pos[va], @pos[vb], @pos[vc]
        cross = (p1 - p0).cross(p2 - p0)
        len = ::Math.sqrt(cross.dot(cross).to_f64)
        return if len <= 1e-12
        nx, ny, nz = cross.x / len, cross.y / len, cross.z / len
        d = -(nx * p0.x + ny * p0.y + nz * p0.z)
        q = Quadric.from_plane(nx, ny, nz, d)
        @quadrics[va] = @quadrics[va] + q
        @quadrics[vb] = @quadrics[vb] + q
        @quadrics[vc] = @quadrics[vc] + q
        pa, pb, pc = @pos_id[va], @pos_id[vb], @pos_id[vc]
        @pos_quadrics[pa] = @pos_quadrics[pa] + q
        @pos_quadrics[pb] = @pos_quadrics[pb] + q if pb != pa
        @pos_quadrics[pc] = @pos_quadrics[pc] + q if pc != pa && pc != pb
      end

      private def record_edge(u : Int32, v : Int32, t_idx : Int32,
                              counts : Hash(Tuple(Int32, Int32), Int32),
                              tri_map : Hash(Tuple(Int32, Int32), Int32)) : Nil
        key = u < v ? {u, v} : {v, u}
        counts[key] = (counts[key]? || 0) + 1
        tri_map[key] = t_idx
      end

      private def record_pos_edge(u : Int32, v : Int32, t_idx : Int32,
                                  counts : Hash(Tuple(Int32, Int32), Int32),
                                  tri_map : Hash(Tuple(Int32, Int32), Int32)) : Nil
        pa, pb = @pos_id[u], @pos_id[v]
        return if pa == pb
        key = pa < pb ? {pa, pb} : {pb, pa}
        counts[key] = (counts[key]? || 0) + 1
        tri_map[key] = t_idx
      end

      private def classify_boundaries_and_seams(edge_counts : Hash(Tuple(Int32, Int32), Int32),
                                                edge_tri : Hash(Tuple(Int32, Int32), Int32),
                                                pos_edge_counts : Hash(Tuple(Int32, Int32), Int32),
                                                pos_edge_tri : Hash(Tuple(Int32, Int32), Int32)) : Nil
        boundary_degree = mark_open_boundaries(pos_edge_counts, pos_edge_tri)
        seam_degree = @preserve_seams ? mark_attribute_seams(edge_counts, edge_tri, pos_edge_counts) : Array(Int32).new(@pos_verts.size, 0)
        lock_junctions(boundary_degree, seam_degree)
      end

      private def mark_open_boundaries(pos_edge_counts : Hash(Tuple(Int32, Int32), Int32),
                                       pos_edge_tri : Hash(Tuple(Int32, Int32), Int32)) : Array(Int32)
        degree = Array(Int32).new(@pos_verts.size, 0)
        pos_edge_counts.each do |(pa, pb), pcount|
          next unless pcount == 1
          @pos_boundary[pa] = true
          @pos_boundary[pb] = true
          degree[pa] += 1
          degree[pb] += 1
          add_edge_penalty(pa, pb, pos_edge_tri[{pa, pb}], BOUNDARY_WEIGHT)
        end
        degree
      end

      private def mark_attribute_seams(edge_counts : Hash(Tuple(Int32, Int32), Int32),
                                       edge_tri : Hash(Tuple(Int32, Int32), Int32),
                                       pos_edge_counts : Hash(Tuple(Int32, Int32), Int32)) : Array(Int32)
        degree = Array(Int32).new(@pos_verts.size, 0)
        seam_pos_edges = Set(Tuple(Int32, Int32)).new
        edge_counts.each do |(u, v), vcount|
          pa, pb = @pos_id[u], @pos_id[v]
          next if pa == pb
          pkey = pa < pb ? {pa, pb} : {pb, pa}
          next if pos_edge_counts[pkey] == 1
          next unless vcount == 1 || tangent_handedness_mismatch?(u, v)
          @pos_seam[pa] = true
          @pos_seam[pb] = true
          if seam_pos_edges.add?(pkey)
            degree[pa] += 1
            degree[pb] += 1
            add_edge_penalty(pa, pb, edge_tri[{u, v}], SEAM_WEIGHT)
          end
        end
        degree
      end

      private def lock_junctions(boundary_degree : Array(Int32), seam_degree : Array(Int32)) : Nil
        @pos_verts.size.times do |pid|
          bdeg = boundary_degree[pid]
          sdeg = seam_degree[pid]
          @pos_locked[pid] = true if bdeg > 2 || sdeg > 2 || (bdeg > 0 && sdeg > 0)
        end
      end

      private def add_edge_penalty(pa : Int32, pb : Int32, t_idx : Int32, weight : Float64) : Nil
        p0, p1, p2 = @pos[@tri_a[t_idx]], @pos[@tri_b[t_idx]], @pos[@tri_c[t_idx]]
        tri_n = (p1 - p0).cross(p2 - p0)
        va = @pos_verts[pa].first
        vb = @pos_verts[pb].first
        edge = @pos[vb] - @pos[va]
        bn = edge.cross(tri_n)
        len = ::Math.sqrt(bn.dot(bn).to_f64)
        return if len <= 1e-12
        nx, ny, nz = bn.x / len, bn.y / len, bn.z / len
        d = -(nx * @pos[va].x + ny * @pos[va].y + nz * @pos[va].z)
        q = Quadric.from_plane(nx, ny, nz, d, weight)
        @pos_quadrics[pa] = @pos_quadrics[pa] + q
        @pos_quadrics[pb] = @pos_quadrics[pb] + q
        @pos_verts[pa].each { |v| @quadrics[v] = @quadrics[v] + q }
        @pos_verts[pb].each { |v| @quadrics[v] = @quadrics[v] + q }
      end

      private def tangent_handedness_mismatch?(u : Int32, v : Int32) : Bool
        tan = @tangent || return false
        (tan[u * 4 + 3] * tan[v * 4 + 3]) < 0_f32
      end

      private def constrained_pos?(pid : Int32) : Bool
        @pos_boundary[pid] || (@preserve_seams && @pos_seam[pid])
      end

      private def push_edge(u : Int32, v : Int32) : Nil
        return unless collapsible_edge?(u, v)
        pa, pb = @pos_id[u], @pos_id[v]
        c0 = constrained_pos?(pa)
        c1 = constrained_pos?(pb)
        if !c0 && !c1
          push_interior_edge(u, v)
        elsif c0 && !c1
          push_pinned_edge(u, v, pa, pb)
        elsif !c0 && c1
          push_pinned_edge(v, u, pb, pa)
        else
          push_both_constrained_edge(u, v, pa, pb)
        end
      end

      private def collapsible_edge?(u : Int32, v : Int32) : Bool
        return false if u == v || !@alive[u] || !@alive[v]
        return false if @pos_id[u] == @pos_id[v]
        !(@preserve_seams && tangent_handedness_mismatch?(u, v))
      end

      private def push_interior_edge(u : Int32, v : Int32) : Nil
        dst, src = u < v ? {u, v} : {v, u}
        q = @pos_quadrics[@pos_id[dst]] + @pos_quadrics[@pos_id[src]]
        pos, cost, blend = q.optimal_point(@pos[dst], @pos[src])
        @heap.push(Candidate.new(cost, dst, src, @rev[dst], @rev[src], pos, blend, synced: false))
      end

      private def push_pinned_edge(dst : Int32, src : Int32, dst_pid : Int32, src_pid : Int32) : Nil
        pos = @pos[dst]
        q = @pos_quadrics[dst_pid] + @pos_quadrics[src_pid]
        cost = q.evaluate(pos.x.to_f64, pos.y.to_f64, pos.z.to_f64)
        @heap.push(Candidate.new(cost, dst, src, @rev[dst], @rev[src], pos, 0_f32, synced: false))
      end

      private def push_both_constrained_edge(u : Int32, v : Int32, pa : Int32, pb : Int32) : Nil
        return if @lock_boundaries && (@pos_boundary[pa] || @pos_boundary[pb])
        return if @pos_boundary[pa] != @pos_boundary[pb]
        push_constrained_edge(u, v, pa, pb)
      end

      private def push_constrained_edge(u : Int32, v : Int32, pa : Int32, pb : Int32) : Nil
        locked_a = @pos_locked[pa]
        locked_b = @pos_locked[pb]
        return if locked_a && locked_b

        if locked_a
          dst, src = u, v
          return unless build_twin_pairs(@pos_id[dst], @pos_id[src], allow_extra_dst: true)
          pos = @pos[dst]
          q = @pos_quadrics[pa] + @pos_quadrics[pb]
          cost = q.evaluate(pos.x.to_f64, pos.y.to_f64, pos.z.to_f64)
          @heap.push(Candidate.new(cost, dst, src, @rev[dst], @rev[src], pos, 0_f32, synced: true))
        elsif locked_b
          dst, src = v, u
          return unless build_twin_pairs(@pos_id[dst], @pos_id[src], allow_extra_dst: true)
          pos = @pos[dst]
          q = @pos_quadrics[pa] + @pos_quadrics[pb]
          cost = q.evaluate(pos.x.to_f64, pos.y.to_f64, pos.z.to_f64)
          @heap.push(Candidate.new(cost, dst, src, @rev[dst], @rev[src], pos, 0_f32, synced: true))
        else
          dst, src = u < v ? {u, v} : {v, u}
          return unless build_twin_pairs(@pos_id[dst], @pos_id[src], allow_extra_dst: false)
          q = @pos_quadrics[@pos_id[dst]] + @pos_quadrics[@pos_id[src]]
          pos, cost, blend = q.optimal_point(@pos[dst], @pos[src])
          @heap.push(Candidate.new(cost, dst, src, @rev[dst], @rev[src], pos, blend, synced: true))
        end
      end

      # Pairs every alive vertex at `src_pid` with its unique adjacent vertex at `dst_pid`
      # so a seam/boundary edge collapses synchronously across all UV chart sides.
      private def build_twin_pairs(dst_pid : Int32, src_pid : Int32, *, allow_extra_dst : Bool) : Array(Tuple(Int32, Int32))?
        dst_alive = @pos_verts[dst_pid].select { |vert| @alive[vert] }
        src_alive = @pos_verts[src_pid].select { |vert| @alive[vert] }
        return unless twin_counts_valid?(dst_alive.size, src_alive.size, allow_extra_dst)

        pairs = Array(Tuple(Int32, Int32)).new(src_alive.size)
        used_dst = Set(Int32).new
        src_alive.each do |src_vert|
          match = find_unique_adjacent(src_vert, dst_alive)
          return if match < 0 || !used_dst.add?(match)
          pairs << {match, src_vert}
        end
        pairs
      end

      private def twin_counts_valid?(dst_count : Int32, src_count : Int32, allow_extra_dst : Bool) : Bool
        return false if src_count == 0 || dst_count == 0
        allow_extra_dst ? dst_count >= src_count : dst_count == src_count
      end

      private def find_unique_adjacent(src_vert : Int32, dst_alive : Array(Int32)) : Int32
        match = -1
        dst_alive.each do |dst_vert|
          next unless vertices_adjacent?(dst_vert, src_vert)
          return -1 if match >= 0
          return -1 if @preserve_seams && tangent_handedness_mismatch?(dst_vert, src_vert)
          match = dst_vert
        end
        match
      end

      private def vertices_adjacent?(u : Int32, v : Int32) : Bool
        @v_tris[v].any? do |t_idx|
          @tri_alive[t_idx] && (@tri_a[t_idx] == u || @tri_b[t_idx] == u || @tri_c[t_idx] == u)
        end
      end

      private def valid_candidate?(cand : Candidate) : Bool
        @alive[cand.dst] && @alive[cand.src] &&
          @rev[cand.dst] == cand.rev_dst && @rev[cand.src] == cand.rev_src &&
          @pos_id[cand.dst] != @pos_id[cand.src]
      end

      private def flips_normal?(v0 : Int32, v1 : Int32, new_pos : Garnet::Math::Vec3) : Bool
        check_vertex_flip(v0, v1, new_pos) || check_vertex_flip(v1, v0, new_pos)
      end

      private def check_vertex_flip(moving : Int32, other : Int32, new_pos : Garnet::Math::Vec3) : Bool
        @v_tris[moving].each do |t_idx|
          next unless @tri_alive[t_idx]
          va, vb, vc = @tri_a[t_idx], @tri_b[t_idx], @tri_c[t_idx]
          next if va == other || vb == other || vc == other
          old_n = (@pos[vb] - @pos[va]).cross(@pos[vc] - @pos[va])
          pa = va == moving ? new_pos : @pos[va]
          pb = vb == moving ? new_pos : @pos[vb]
          pc = vc == moving ? new_pos : @pos[vc]
          new_n = (pb - pa).cross(pc - pa)
          old_len_sq = old_n.dot(old_n)
          new_len_sq = new_n.dot(new_n)
          next if old_len_sq <= 1e-12_f32 || new_len_sq <= 1e-12_f32
          return true if old_n.dot(new_n) < 0_f32
        end
        false
      end

      private def apply_single_collapse(cand : Candidate) : Nil
        dst, src = cand.dst, cand.src
        dst_pid, src_pid = @pos_id[dst], @pos_id[src]
        record_collapse_error(cand.cost, @pos[dst], @pos[src], cand.pos)

        @pos[dst] = cand.pos
        blend_attributes(dst, src, cand.blend) if cand.blend > 0_f32
        @quadrics[dst] = @quadrics[dst] + @quadrics[src]
        @pos_quadrics[dst_pid] = @pos_quadrics[dst_pid] + @pos_quadrics[src_pid]
        @alive[src] = false
        @rev[dst] += 1

        redirect_triangles(dst, src)
        neighbors = compact_vertex_triangles(dst)
        neighbors.each { |neighbor| push_edge(dst, neighbor) }
      end

      private def apply_synced_collapse(cand : Candidate) : Nil
        dst_pid = @pos_id[cand.dst]
        src_pid = @pos_id[cand.src]
        return if @pos_locked[dst_pid] && @pos_locked[src_pid]
        allow_extra_dst = @pos_locked[dst_pid]
        pairs = build_twin_pairs(dst_pid, src_pid, allow_extra_dst: allow_extra_dst)
        return unless pairs

        # Check normal flip across every UV chart side before modifying anything
        pairs.each do |(dv, sv)|
          return if flips_normal?(dv, sv, cand.pos)
        end

        record_collapse_error(cand.cost, @pos[cand.dst], @pos[cand.src], cand.pos)
        @pos_quadrics[dst_pid] = @pos_quadrics[dst_pid] + @pos_quadrics[src_pid]
        @pos_boundary[dst_pid] = @pos_boundary[dst_pid] || @pos_boundary[src_pid]
        @pos_seam[dst_pid] = @pos_seam[dst_pid] || @pos_seam[src_pid]
        @pos_locked[dst_pid] = @pos_locked[dst_pid] || @pos_locked[src_pid]

        all_neighbors = [] of Tuple(Int32, Int32)
        pairs.each do |(dv, sv)|
          @pos[dv] = cand.pos
          blend_attributes(dv, sv, cand.blend) if cand.blend > 0_f32
          @quadrics[dv] = @quadrics[dv] + @quadrics[sv]
          @alive[sv] = false
          @rev[dv] += 1
          redirect_triangles(dv, sv)
          neighbors = compact_vertex_triangles(dv)
          neighbors.each { |neighbor| all_neighbors << {dv, neighbor} }
        end

        # Keep any extra vertices at a locked corner strictly synced at `cand.pos`
        @pos_verts[dst_pid].each do |v|
          next unless @alive[v]
          @pos[v] = cand.pos
        end

        all_neighbors.each { |(dv, nb)| push_edge(dv, nb) }
      end

      private def record_collapse_error(cost : Float64, p0 : Garnet::Math::Vec3, p1 : Garnet::Math::Vec3,
                                        new_pos : Garnet::Math::Vec3) : Nil
        @max_cost = cost if cost > @max_cost
        d0 = (p0 - new_pos).length.to_f64
        d1 = (p1 - new_pos).length.to_f64
        dist = d0 > d1 ? d0 : d1
        @max_collapse_dist = dist if dist > @max_collapse_dist
      end

      private def redirect_triangles(v0 : Int32, v1 : Int32) : Nil
        @v_tris[v1].each do |t_idx|
          next unless @tri_alive[t_idx]
          @tri_a[t_idx] = v0 if @tri_a[t_idx] == v1
          @tri_b[t_idx] = v0 if @tri_b[t_idx] == v1
          @tri_c[t_idx] = v0 if @tri_c[t_idx] == v1
          if degenerate_tri?(t_idx)
            @tri_alive[t_idx] = false
            @live_tris -= 1
          else
            @v_tris[v0] << t_idx
          end
        end
        @v_tris[v1].clear
      end

      private def compact_vertex_triangles(v0 : Int32) : Set(Int32)
        neighbors = Set(Int32).new
        kept = [] of Int32
        @v_tris[v0].each do |t_idx|
          next unless @tri_alive[t_idx]
          if degenerate_tri?(t_idx)
            @tri_alive[t_idx] = false
            @live_tris -= 1
            next
          end
          kept << t_idx
          va, vb, vc = @tri_a[t_idx], @tri_b[t_idx], @tri_c[t_idx]
          neighbors << va if va != v0
          neighbors << vb if vb != v0
          neighbors << vc if vc != v0
        end
        @v_tris[v0] = kept
        neighbors
      end

      private def degenerate_tri?(t_idx : Int32) : Bool
        va, vb, vc = @tri_a[t_idx], @tri_b[t_idx], @tri_c[t_idx]
        va == vb || vb == vc || vc == va
      end

      private def blend_attributes(v0 : Int32, v1 : Int32, t : Float32) : Nil
        inv = 1_f32 - t
        if uv_arr = @uv
          lerp_slice(uv_arr, v0 * 2, v1 * 2, 2, inv, t)
        end
        @extra_uvs.each { |extra_arr| lerp_slice(extra_arr, v0 * 2, v1 * 2, 2, inv, t) }
        if col_arr = @color
          lerp_slice(col_arr, v0 * 4, v1 * 4, 4, inv, t)
        end
        if norm_arr = @norm
          lerp_slice(norm_arr, v0 * 3, v1 * 3, 3, inv, t)
          normalize_vec3(norm_arr, v0 * 3)
        end
        if tan_arr = @tangent
          w = t < 0.5_f32 ? tan_arr[v0 * 4 + 3] : tan_arr[v1 * 4 + 3]
          lerp_slice(tan_arr, v0 * 4, v1 * 4, 3, inv, t)
          orthogonalize_tangent(tan_arr, v0 * 4, @norm, v0 * 3)
          tan_arr[v0 * 4 + 3] = w < 0_f32 ? -1_f32 : 1_f32
        end
      end

      private def lerp_slice(arr : Array(Float32), dst : Int32, src : Int32, count : Int32,
                             inv : Float32, t : Float32) : Nil
        count.times { |idx| arr[dst + idx] = arr[dst + idx] * inv + arr[src + idx] * t }
      end

      private def normalize_vec3(arr : Array(Float32), base : Int32) : Nil
        nx, ny, nz = arr[base], arr[base + 1], arr[base + 2]
        len = ::Math.sqrt((nx * nx + ny * ny + nz * nz).to_f64).to_f32
        if len > 1e-6_f32
          inv = 1_f32 / len
          arr[base] = nx * inv
          arr[base + 1] = ny * inv
          arr[base + 2] = nz * inv
        end
      end

      # Gram-Schmidt re-orthogonalizes tangent XYZ against normal N (when present)
      # and normalizes it, falling back to an arbitrary unit tangent perpendicular to N.
      private def orthogonalize_tangent(tan_arr : Array(Float32), tbase : Int32,
                                        norm_arr : Array(Float32)?, nbase : Int32) : Nil
        tx, ty, tz = tan_arr[tbase], tan_arr[tbase + 1], tan_arr[tbase + 2]
        if n_arr = norm_arr
          nx, ny, nz = n_arr[nbase], n_arr[nbase + 1], n_arr[nbase + 2]
          dot = tx * nx + ty * ny + tz * nz
          tx -= nx * dot
          ty -= ny * dot
          tz -= nz * dot
          len = ::Math.sqrt((tx * tx + ty * ty + tz * tz).to_f64).to_f32
          if len > 1e-6_f32
            inv = 1_f32 / len
            tan_arr[tbase] = tx * inv
            tan_arr[tbase + 1] = ty * inv
            tan_arr[tbase + 2] = tz * inv
            return
          end
          # Degenerate tangent parallel to normal: synthesize an orthonormal basis vector
          ax, ay, az = nx.abs < 0.9_f32 ? {1_f32, 0_f32, 0_f32} : {0_f32, 1_f32, 0_f32}
          cx = ay * nz - az * ny
          cy = az * nx - ax * nz
          cz = ax * ny - ay * nx
          clen = ::Math.sqrt((cx * cx + cy * cy + cz * cz).to_f64).to_f32
          if clen > 1e-6_f32
            inv = 1_f32 / clen
            tan_arr[tbase] = cx * inv
            tan_arr[tbase + 1] = cy * inv
            tan_arr[tbase + 2] = cz * inv
            return
          end
        end
        normalize_vec3(tan_arr, tbase)
      end

      private def emit_vertex(v_idx : Int32, out_pos : Array(Float32), out_uv : Array(Float32)?,
                              out_norm : Array(Float32)?, out_color : Array(Float32)?,
                              out_tangent : Array(Float32)?, out_extra : Array(Array(Float32))) : Nil
        p = @pos[v_idx]
        out_pos << p.x << p.y << p.z
        if (dst = out_uv) && (uv_src = @uv)
          dst << uv_src[v_idx * 2] << uv_src[v_idx * 2 + 1]
        end
        if (dst = out_norm) && (norm_src = @norm)
          dst << norm_src[v_idx * 3] << norm_src[v_idx * 3 + 1] << norm_src[v_idx * 3 + 2]
        end
        if (dst = out_color) && (col_src = @color)
          dst << col_src[v_idx * 4] << col_src[v_idx * 4 + 1] << col_src[v_idx * 4 + 2] << col_src[v_idx * 4 + 3]
        end
        if (dst = out_tangent) && (tan_src = @tangent)
          dst << tan_src[v_idx * 4] << tan_src[v_idx * 4 + 1] << tan_src[v_idx * 4 + 2] << tan_src[v_idx * 4 + 3]
        end
        @extra_uvs.each_with_index do |extra_src, set_idx|
          out_extra[set_idx] << extra_src[v_idx * 2] << extra_src[v_idx * 2 + 1]
        end
      end
    end

    # Generates a simplified `Mesh3D` targeting `target_triangles` (clamped to >= 1)
    # via Garland–Heckbert Quadric Error Metric (QEM) iterative edge collapse.
    #
    # Preserves UV chart seams (synchronized twin-edge collapse + pinned interior-to-seam
    # half-edge collapse), open geometric boundaries, normals, and Gram-Schmidt
    # re-orthogonalized tangents by default.
    def self.simplify(mesh : Mesh3D, target_triangles : Int32, *,
                      preserve_seams : Bool = true,
                      lock_boundaries : Bool = false,
                      max_error : Float32 = Float32::INFINITY) : SimplifiedMesh
      orig_tris = mesh.indices.size // 3
      raise ArgumentError.new("target_triangles must be positive") unless target_triangles > 0
      return SimplifiedMesh.new(mesh, 0_f32, 1_f32) if target_triangles >= orig_tris

      options = SimplifyOptions.new(preserve_seams: preserve_seams, lock_boundaries: lock_boundaries, max_error: max_error)
      ctx = QemContext.new(mesh, options)
      ctx.decimate(target_triangles, max_error)
      result = ctx.build_mesh(mesh)
      ratio = (result.indices.size // 3).to_f32 / orig_tris.to_f32
      SimplifiedMesh.new(result, ctx.current_error, ratio)
    end

    # Generates a full LOD chain at the given triangle ratios (e.g. `[1.0, 0.5, 0.25]`).
    #
    # When *ratios* are non-increasing, decimates progressively in a single QEM pass
    # for faster build times and monotonic LOD error progression.
    def self.build_lod_chain(mesh : Mesh3D, ratios : Indexable(Float32) = [1_f32, 0.5_f32, 0.25_f32], *,
                             preserve_seams : Bool = true,
                             lock_boundaries : Bool = false,
                             max_error : Float32 = Float32::INFINITY) : Array(SimplifiedMesh)
      orig_tris = mesh.indices.size // 3
      return [] of SimplifiedMesh if ratios.empty?

      non_increasing = (1...ratios.size).all? { |i| ratios[i] <= ratios[i - 1] }
      if non_increasing
        options = SimplifyOptions.new(preserve_seams: preserve_seams, lock_boundaries: lock_boundaries, max_error: max_error)
        ctx : QemContext? = nil
        ratios.map do |ratio|
          target = {(orig_tris * ratio).round.to_i, 1}.max
          if target >= orig_tris && ctx.nil?
            SimplifiedMesh.new(mesh, 0_f32, 1_f32)
          else
            context = ctx ||= QemContext.new(mesh, options)
            context.decimate(target, max_error)
            result = context.build_mesh(mesh)
            actual_ratio = (result.indices.size // 3).to_f32 / orig_tris.to_f32
            SimplifiedMesh.new(result, context.current_error, actual_ratio)
          end
        end
      else
        ratios.map do |ratio|
          target = {(orig_tris * ratio).round.to_i, 1}.max
          simplify(mesh, target, preserve_seams: preserve_seams, lock_boundaries: lock_boundaries, max_error: max_error)
        end
      end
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
