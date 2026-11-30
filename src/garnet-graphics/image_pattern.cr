module Garnet::Graphics
  enum PatternExtend
    Pad
    Repeat
    Reflect
    Transparent
  end

  # Tile placement is independent of its raster resolution or content source.
  struct PatternMapping
    getter width : Float32, height : Float32
    getter transform : PaintTransform
    getter extend_x : PatternExtend, extend_y : PatternExtend
    getter sampler : Sampler

    def initialize(width : Number, height : Number, @transform = PaintTransform.new,
                   @extend_x = PatternExtend::Repeat, @extend_y = PatternExtend::Repeat, @sampler = Sampler.new)
      @width, @height = width.to_f32, height.to_f32
      raise ArgumentError.new("Pattern tile extent must be finite and positive") unless @width.finite? && @height.finite? && @width > 0 && @height > 0
    end
  end

  # One immutable image tile. Atlas trim leaves transparent space inside the
  # original extent. Native texture sources stay GPU-resident.
  struct ImagePattern
    getter region : TextureRegion
    getter mapping : PatternMapping
    delegate width, height, transform, extend_x, extend_y, sampler, to: @mapping

    def initialize(@region : TextureRegion, width : Number? = nil, height : Number? = nil,
                   transform : PaintTransform = PaintTransform.new, extend_x : PatternExtend = PatternExtend::Repeat,
                   extend_y : PatternExtend = PatternExtend::Repeat, sampler : Sampler = Sampler.new)
      @mapping = PatternMapping.new(width || region.original_width, height || region.original_height,
        transform, extend_x, extend_y, sampler)
    end

    def initialize(@region : TextureRegion, @mapping : PatternMapping)
    end
  end
end
