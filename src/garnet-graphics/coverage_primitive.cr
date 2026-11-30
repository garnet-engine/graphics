require "./drawing"

module Garnet::Graphics
  # Geometric clipping uses opaque coverage, independent of source paint/alpha.
  class CoveragePrimitive < Primitive
    def initialize(@source : Primitive)
    end

    def each_draw(&block : Draw ->)
      each_draw(0.1, &block)
    end

    def each_draw(tolerance : Float64, &block : Draw ->)
      @source.each_draw(tolerance) do |draw|
        block.call(Draw.new(coverage_mesh(draw.mesh), Material.new(TextureRegion.new(Drawing.white)), draw.transform))
      end
    end

    def each_draw(tolerance : Float64, local_to_pixels : Garnet::Math::Mat4, &block : Draw ->)
      @source.each_draw(tolerance, local_to_pixels) do |draw|
        block.call(Draw.new(coverage_mesh(draw.mesh), Material.new(TextureRegion.new(Drawing.white)), draw.transform))
      end
    end

    private def coverage_mesh(mesh : Mesh) : Mesh
      return mesh unless mesh.vertex_tint
      Mesh.new(mesh.positions, mesh.uvs, mesh.indices)
    end
  end
end
