require "./drawing"

module Garnet::Graphics
  # A finite snapshot of drawing content used to paint a primitive. Resolution is
  # explicit; mapping controls the tile's independent size in local coordinates.
  class PatternOp < DrawingOp
    getter content : Drawing
    getter target : RenderTarget
    getter primitive : Primitive
    getter mapping : PatternMapping
    getter transform : Garnet::Math::Mat4

    def initialize(@content, @target, @primitive, mapping : PatternMapping? = nil, @transform = Garnet::Math::Mat4.identity)
      @mapping = mapping || PatternMapping.new(target.width, target.height)
    end
  end

  # Retains geometry and modulation, replacing only its source texture/mapping.
  private class PatternPrimitive < Primitive
    def initialize(@source : Primitive, @pattern : ImagePattern)
    end

    def each_draw(&block : Draw ->)
      each_draw(0.1, &block)
    end

    def each_draw(tolerance : Float64, &block : Draw ->)
      @source.each_draw(tolerance) do |draw|
        original = draw.material
        draw.material = Material.new(@pattern, tint: original.tint, mask: original.mask, gradient: original.gradient)
        block.call(draw)
      end
    end

    def each_draw(tolerance : Float64, local_to_pixels : Garnet::Math::Mat4, &block : Draw ->)
      @source.each_draw(tolerance, local_to_pixels) do |draw|
        original = draw.material
        draw.material = Material.new(@pattern, tint: original.tint, mask: original.mask, gradient: original.gradient)
        block.call(draw)
      end
    end
  end
end
