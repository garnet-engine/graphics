module Garnet::Graphics
  # First profile: XY positions, local UV pairs and UInt32 triangle indices.
  struct Mesh
    getter positions : Stream(Float32)
    getter uvs : Stream(Float32)
    getter indices : Stream(UInt32)
    getter vertex_tint : VertexTint?

    def initialize(@positions : Stream(Float32), @uvs : Stream(Float32), @indices : Stream(UInt32), @vertex_tint : VertexTint? = nil)
      unless positions.size > 0 && positions.size.even? && positions.size == uvs.size
        raise ArgumentError.new("Mesh requires matching nonempty XY and UV pairs")
      end
      unless indices.size > 0 && indices.size % 3 == 0 && indices.all? { |i| i < vertex_count }
        raise ArgumentError.new("Mesh requires complete triangles with valid indices")
      end
      unless positions.all?(&.finite?) && uvs.all?(&.finite?)
        raise ArgumentError.new("Mesh attributes must be finite")
      end
      if tint = vertex_tint
        raise ArgumentError.new("Mesh vertex tint count must match positions") unless tint.light.size == vertex_count
      end
    end

    def vertex_count : Int32
      positions.size // 2
    end

    def index_count : Int32
      indices.size
    end

    def with_positions(positions : Stream(Float32)) : Mesh
      Mesh.new(positions, uvs, indices, vertex_tint)
    end
  end
end
