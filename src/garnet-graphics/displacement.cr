require "./drawing"
require "./effects"

module Garnet::Graphics
  record DisplacementVector, x : Float32, y : Float32 do
    def finite? : Bool
      x.finite? && y.finite?
    end
  end

  # Render an RG displacement map from a drawing. Straight RG maps [0, 1]
  # to [-1, 1] on each axis; alpha controls how much of the shifted backdrop
  # replaces the original. Strength is measured in top-left output pixels.
  class DisplacementOp < DrawingOp
    getter map : Drawing
    getter red : DisplacementVector, green : DisplacementVector
    getter? drawing_units : Bool

    def initialize(map : Drawing, x : Float32, y : Float32)
      initialize(map, DisplacementVector.new(x, 0_f32), DisplacementVector.new(0_f32, y))
    end

    def initialize(@map, @red, @green, @drawing_units = false)
      unless red.finite? && green.finite?
        raise ArgumentError.new("Displacement strengths must be finite")
      end
    end
  end

  class DisplacementPass < ImageEffect
    getter backdrop : Texture
    getter red : DisplacementVector, green : DisplacementVector

    def initialize(@backdrop, @red, @green)
      unless red.finite? && green.finite?
        raise ArgumentError.new("Projected displacement must be finite")
      end
    end
  end

  class Recorder
    def displace(x : Float32, y : Float32, &)
      map = group { yield }
      @operations << DisplacementOp.new(map, x, y)
    end
  end
end
