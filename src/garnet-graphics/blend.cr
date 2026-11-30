require "./drawing"
require "./effects"

module Garnet::Graphics
  enum BlendMode
    Normal
    Multiply
    Screen
    Overlay
    Darken
    Lighten
    ColorDodge
    ColorBurn
    HardLight
    SoftLight
    Difference
    Exclusion
    Hue
    Saturation
    Color
    Luminosity
    # Saturating addition of premultiplied color and alpha (Porter-Duff plus).
    Additive
  end

  # An isolated group's source-over blend with the preceding sibling output.
  class BlendOp < DrawingOp
    getter content : Drawing, mode : BlendMode

    def initialize(@content, @mode = BlendMode::Normal)
    end
  end

  # Native lowering of a group blend. The backdrop is an immutable GPU texture.
  class BlendPass < ImageEffect
    getter backdrop : Texture, mode : BlendMode

    def initialize(@backdrop, @mode)
    end
  end

  class Recorder
    def blend(mode : BlendMode, &)
      content = group { yield }
      @operations << BlendOp.new(content, mode)
    end
  end
end
