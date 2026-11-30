module Garnet::Graphics
  class SurfaceOp < DrawingOp
    getter content : Drawing
    getter target : RenderTarget
    getter mesh : Mesh
    getter transform : Garnet::Math::Mat4

    def initialize(@content, @target, @mesh, @transform)
    end
  end
end
