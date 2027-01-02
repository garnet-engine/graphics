module Garnet::Graphics
  # Merges consecutive compatible simple 2D `Draw` calls into shared vertex/index
  # buffers so sprite-heavy and tile-heavy scenes render in minimal GPU draw calls
  # across every renderer backend (OpenGL, Metal, Vulkan, D3D12).
  module DrawBatcher2D
    MAX_DRAW_VERTICES  =     64
    MAX_BATCH_VERTICES = 16_384

    # Returns a compacted draw list with adjacent compatible simple 2D draws
    # merged into single `Draw` entries using full-texture UVs and identity
    # clip-space transforms. When *ephemeral* is provided, newly synthesized
    # merged meshes are appended to it so renderers can release their GPU
    # buffers deterministically once the pass finishes.
    def self.batch(
      draws : Array(Draw),
      ephemeral : Array(Mesh)? = nil,
      output : Array(Draw)? = nil,
    ) : Array(Draw)
      return draws if draws.size < 2
      dest = if buf = output
               buf.clear
               buf
             else
               Array(Draw).new(draws.size)
             end
      index = 0
      while index < draws.size
        first = draws.unsafe_fetch(index)
        unless batchable?(first)
          dest << first
          index += 1
          next
        end
        run_end, total_verts, total_indices = measure_run(draws, index, first)
        if run_end - index == 1
          dest << first
        else
          dest << merge_run(draws, index, run_end, total_verts, total_indices, first, ephemeral)
        end
        index = run_end
      end
      dest
    end

    private def self.batchable?(draw : Draw) : Bool
      material = draw.material
      return false unless material.mask.nil? && material.gradient.nil? &&
                          material.effect.nil? && material.pattern.nil?
      return false unless draw.mesh.vertex_tint.nil?
      return false unless draw.mesh.vertex_count <= MAX_DRAW_VERTICES
      affine_2d?(draw.transform)
    end

    private def self.affine_2d?(matrix : Garnet::Math::Mat4) : Bool
      matrix[2, 0] == 0_f32 && matrix[2, 1] == 0_f32 && matrix[2, 3] == 0_f32 &&
        matrix[3, 0] == 0_f32 && matrix[3, 1] == 0_f32 && matrix[3, 2] == 0_f32 &&
        matrix[3, 3] == 1_f32
    end

    private def self.compatible?(first : Draw, candidate : Draw) : Bool
      return false unless batchable?(candidate)
      return false unless first.blend == candidate.blend && first.drawing_scissor == candidate.drawing_scissor
      mat_a = first.material
      mat_b = candidate.material
      mat_a.region.texture.resource.same?(mat_b.region.texture.resource) &&
        mat_a.sampler == mat_b.sampler &&
        mat_a.tint == mat_b.tint
    end

    private def self.measure_run(draws : Array(Draw), start : Int32, first : Draw) : Tuple(Int32, Int32, Int32)
      verts = first.mesh.vertex_count
      indices = first.mesh.index_count
      cursor = start + 1
      while cursor < draws.size
        candidate = draws.unsafe_fetch(cursor)
        break unless compatible?(first, candidate)
        next_verts = verts + candidate.mesh.vertex_count
        break if next_verts > MAX_BATCH_VERTICES
        verts = next_verts
        indices += candidate.mesh.index_count
        cursor += 1
      end
      {cursor, verts, indices}
    end

    private def self.merge_run(draws : Array(Draw), start : Int32, finish : Int32,
                               total_verts : Int32, total_indices : Int32, first : Draw,
                               ephemeral : Array(Mesh)? = nil) : Draw
      positions = Array(Float32).new(total_verts * 2)
      uvs = Array(Float32).new(total_verts * 2)
      indices = Array(UInt32).new(total_indices)
      base_vertex = 0_u32

      idx = start
      while idx < finish
        draw = draws.unsafe_fetch(idx)
        append_draw(draw, positions, uvs, indices, base_vertex)
        base_vertex += draw.mesh.vertex_count.to_u32
        idx += 1
      end

      mesh = Mesh.new(Stream(Float32).new(positions), Stream(Float32).new(uvs), Stream(UInt32).new(indices))
      ephemeral << mesh if ephemeral
      material = Material.new(TextureRegion.new(first.material.region.texture), first.material.sampler, first.material.tint)
      result = Draw.new(mesh, material, Garnet::Math::Mat4.identity, first.blend, transient: true)
      result.drawing_scissor = first.drawing_scissor
      result
    end

    private def self.append_draw(draw : Draw, positions : Array(Float32), uvs : Array(Float32),
                                 indices : Array(UInt32), base_vertex : UInt32) : Nil
      mesh = draw.mesh
      # Bulk-read position/UV streams once: indexing `Stream(T)#[]` re-reads from
      # byte 0 on every access ($O(N^2)$ per mesh).
      src_pos = mesh.positions.to_a
      src_uv = mesh.uvs.to_a
      region = draw.material.region
      matrix = draw.transform

      vertex_count = mesh.vertex_count
      vertex = 0
      while vertex < vertex_count
        offset = vertex * 2
        px, py = matrix.transform(src_pos.unsafe_fetch(offset), src_pos.unsafe_fetch(offset + 1))
        positions << px << py
        u, v = region.uv(src_uv.unsafe_fetch(offset), src_uv.unsafe_fetch(offset + 1))
        uvs << u << v
        vertex += 1
      end

      mesh.indices.to_a.each { |index| indices << (base_vertex + index) }
    end
  end
end
