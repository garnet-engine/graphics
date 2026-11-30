module Garnet::Graphics
  # Maps geometry-local XY into paint coordinates for gradients and patterns.
  # x' = a*x + c*y + e; y' = b*x + d*y + f.
  struct PaintTransform
    getter a : Float32, b : Float32, c : Float32, d : Float32, e : Float32, f : Float32

    def initialize(@a = 1_f32, @b = 0_f32, @c = 0_f32, @d = 1_f32, @e = 0_f32, @f = 0_f32)
      raise ArgumentError.new("Paint transform must be finite") unless [a, b, c, d, e, f].all?(&.finite?)
    end
  end
end
