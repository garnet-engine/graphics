module Garnet::Graphics
  enum GradientSpread
    Pad
    Repeat
    Reflect
  end

  enum GradientInterpolation
    PremultipliedLinear
    LinearRGB
    SRGB
  end

  struct GradientStop
    getter offset : Float32
    getter color : Garnet::Color

    def initialize(offset : Number, @color)
      @offset = offset.to_f32
      raise ArgumentError.new("Stop offset must be finite and between zero and one") unless @offset.finite? && 0 <= @offset <= 1
      raise ArgumentError.new("Stop color must be finite and normalized") unless [color.red, color.green, color.blue, color.alpha].all? { |v| v.finite? && 0 <= v <= 1 }
    end
  end

  # Immutable paint description. Colors are always stored as straight linear RGBA.
  # Interpolation defaults to premultiplied linear; straight linear/sRGB are optional.
  # Equal offsets form hard transitions; at the offset the last stop wins.
  # Before/after the stop range the first/last color is used.
  abstract class Gradient
    @stops : Array(GradientStop)
    getter interpolation : GradientInterpolation
    getter spread : GradientSpread
    getter transform : PaintTransform

    def initialize(stops : Enumerable(GradientStop), @spread = GradientSpread::Pad, @transform = PaintTransform.new, @interpolation = GradientInterpolation::PremultipliedLinear)
      @stops = stops.to_a.dup
      raise ArgumentError.new("A gradient needs at least one stop") if @stops.empty?
      raise ArgumentError.new("Gradient stops must be ordered") unless @stops.each_cons(2).all? { |pair| pair[0].offset <= pair[1].offset }
    end

    def stops : Array(GradientStop)
      @stops.dup
    end

    def stop_count : Int32
      @stops.size
    end

    def each_stop(& : GradientStop, Int32 -> Nil) : Nil
      @stops.each_with_index { |stop, index| yield stop, index }
    end
  end

  class LinearGradient < Gradient
    getter x0 : Float32, y0 : Float32, x1 : Float32, y1 : Float32

    def_equals_and_hash @x0, @y0, @x1, @y1, @stops, @spread, @transform, @interpolation

    def initialize(x0 : Number, y0 : Number, x1 : Number, y1 : Number, stops : Enumerable(GradientStop), spread = GradientSpread::Pad, transform = PaintTransform.new, interpolation : GradientInterpolation = GradientInterpolation::PremultipliedLinear)
      @x0, @y0, @x1, @y1 = x0.to_f32, y0.to_f32, x1.to_f32, y1.to_f32
      raise ArgumentError.new("Linear gradient endpoints must be finite and distinct") unless [@x0, @y0, @x1, @y1].all?(&.finite?) && (@x0 != @x1 || @y0 != @y1)
      super(stops, spread, transform, interpolation)
    end
  end

  # Conical gradient swept between two circles. Outside the cone is transparent.
  # Where two nonnegative-radius circles cover a point, the larger t wins.
  class TwoCircleGradient < Gradient
    getter x0 : Float32, y0 : Float32, radius0 : Float32
    getter x1 : Float32, y1 : Float32, radius1 : Float32

    def_equals_and_hash @x0, @y0, @radius0, @x1, @y1, @radius1, @stops, @spread, @transform, @interpolation

    def initialize(x0 : Number, y0 : Number, radius0 : Number, x1 : Number, y1 : Number, radius1 : Number, stops : Enumerable(GradientStop), spread = GradientSpread::Pad, transform = PaintTransform.new, interpolation : GradientInterpolation = GradientInterpolation::PremultipliedLinear)
      @x0, @y0, @radius0 = x0.to_f32, y0.to_f32, radius0.to_f32
      @x1, @y1, @radius1 = x1.to_f32, y1.to_f32, radius1.to_f32
      raise ArgumentError.new("Gradient requires finite distinct circles with nonnegative radii") unless {@x0, @y0, @radius0, @x1, @y1, @radius1}.all?(&.finite?) && @radius0 >= 0 && @radius1 >= 0 && {@x0, @y0, @radius0} != {@x1, @y1, @radius1}
      super(stops, spread, transform, interpolation)
    end
  end

  # Convenience description for a centered radial gradient.
  class RadialGradient < Gradient
    getter x : Float32, y : Float32, radius : Float32

    def_equals_and_hash @x, @y, @radius, @stops, @spread, @transform, @interpolation

    def initialize(x : Number, y : Number, radius : Number, stops : Enumerable(GradientStop), spread = GradientSpread::Pad, transform = PaintTransform.new, interpolation : GradientInterpolation = GradientInterpolation::PremultipliedLinear)
      @x, @y, @radius = x.to_f32, y.to_f32, radius.to_f32
      raise ArgumentError.new("Radial gradient requires finite center and positive radius") unless [@x, @y, @radius].all?(&.finite?) && @radius > 0
      super(stops, spread, transform, interpolation)
    end
  end
end
