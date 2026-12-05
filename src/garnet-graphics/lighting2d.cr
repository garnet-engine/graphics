require "garnet-math"
require "garnet-color"
require "./texture"

module Garnet::Graphics
  # Kind of 2D light source.
  enum Light2DKind
    Point
    Directional
    Spot
  end

  # A 2D dynamic light (point, directional, or spot) with height for normal-mapped 2D sprites
  # and optional shadow casting against `Occluder2D` polygons.
  struct Light2D
    getter kind : Light2DKind
    getter position : Garnet::Math::Vec2
    getter direction : Garnet::Math::Vec2
    getter color : Garnet::Color
    getter intensity : Float32
    getter radius : Float32
    getter height : Float32
    getter inner_cos : Float32
    getter outer_cos : Float32
    getter? casts_shadows : Bool

    def initialize(
      @kind : Light2DKind,
      @position : Garnet::Math::Vec2 = Garnet::Math::Vec2.zero,
      @direction : Garnet::Math::Vec2 = Garnet::Math::Vec2.new(0_f32, 1_f32),
      @color : Garnet::Color = Garnet::Color::WHITE,
      @intensity : Float32 = 1_f32,
      @radius : Float32 = 100_f32,
      @height : Float32 = 32_f32,
      @inner_cos : Float32 = 0.85_f32,
      @outer_cos : Float32 = 0.7_f32,
      @casts_shadows : Bool = false,
    )
      raise ArgumentError.new("Light2D intensity must be nonnegative") unless @intensity.finite? && @intensity >= 0_f32
      raise ArgumentError.new("Light2D radius must be positive") unless @radius.finite? && @radius > 0_f32
    end

    def self.point(position : Garnet::Math::Vec2, radius : Float32,
                   color : Garnet::Color = Garnet::Color::WHITE,
                   intensity : Float32 = 1_f32, *, height : Float32 = 32_f32,
                   casts_shadows : Bool = false) : self
      new(Light2DKind::Point, position: position, color: color, intensity: intensity,
        radius: radius, height: height, casts_shadows: casts_shadows)
    end

    def self.directional(direction : Garnet::Math::Vec2,
                         color : Garnet::Color = Garnet::Color::WHITE,
                         intensity : Float32 = 1_f32, *, height : Float32 = 1_f32) : self
      new(Light2DKind::Directional, direction: direction.normalized, color: color,
        intensity: intensity, radius: 1_f32, height: height)
    end

    def self.spot(position : Garnet::Math::Vec2, direction : Garnet::Math::Vec2, radius : Float32,
                  *, inner_angle : Float32, outer_angle : Float32,
                  color : Garnet::Color = Garnet::Color::WHITE, intensity : Float32 = 1_f32,
                  height : Float32 = 32_f32, casts_shadows : Bool = false) : self
      new(Light2DKind::Spot, position: position, direction: direction.normalized, color: color,
        intensity: intensity, radius: radius, height: height,
        inner_cos: ::Math.cos(inner_angle).to_f32, outer_cos: ::Math.cos(outer_angle).to_f32,
        casts_shadows: casts_shadows)
    end
  end

  # Closed polygon or open polyline segment wall casting 2D shadows for `Light2D`.
  struct Occluder2D
    getter points : Array(Garnet::Math::Vec2)
    getter? closed : Bool

    def initialize(points : Indexable(Garnet::Math::Vec2), @closed : Bool = true)
      raise ArgumentError.new("Occluder2D requires at least 2 points") if points.size < 2
      @points = points.to_a
    end

    # Yields each blocking segment `(a, b)` of this occluder.
    def each_segment(& : Garnet::Math::Vec2, Garnet::Math::Vec2 ->) : Nil
      limit = @closed ? @points.size : @points.size - 1
      limit.times do |idx|
        yield @points[idx], @points[(idx + 1) % @points.size]
      end
    end

    # Returns true if the line segment `(origin -> target)` is strictly blocked by any edge.
    def blocks?(origin : Garnet::Math::Vec2, target : Garnet::Math::Vec2) : Bool
      each_segment do |seg_a, seg_b|
        return true if Occluder2D.segments_intersect?(origin, target, seg_a, seg_b)
      end
      false
    end

    def self.segments_intersect?(a : Garnet::Math::Vec2, b : Garnet::Math::Vec2,
                                 c : Garnet::Math::Vec2, d : Garnet::Math::Vec2) : Bool
      ab = b - a
      cd = d - c
      denom = ab.x * cd.y - ab.y * cd.x
      return false if denom.abs < 1e-6_f32
      ac = c - a
      t = (ac.x * cd.y - ac.y * cd.x) / denom
      u = (ac.x * ab.y - ac.y * ab.x) / denom
      t > 1e-4_f32 && t < 1_f32 - 1e-4_f32 && u >= 0_f32 && u <= 1_f32
    end
  end

  # Secondary normal/specular maps and shading controls for lit 2D sprites.
  struct Material2D
    getter normal_map : Texture?
    getter specular_map : Texture?
    getter normal_scale : Float32
    getter shininess : Float32
    getter? receives_lighting : Bool

    def initialize(
      @normal_map : Texture? = nil,
      @specular_map : Texture? = nil,
      @normal_scale : Float32 = 1_f32,
      @shininess : Float32 = 16_f32,
      @receives_lighting : Bool = true,
    )
    end
  end

  # Custom 2D canvas fragment shader hook with typed uniform parameters.
  struct CanvasShader2D
    getter name : String
    getter glsl : String
    getter essl : String
    getter metal : String
    getter metal_ios : String
    getter metal_function : String
    getter hlsl : String
    getter spirv : Bytes
    getter parameters : Hash(String, Float32)
    getter parameter_order : Array(String)

    def initialize(
      @name : String,
      @glsl : String = "",
      @metal : String = "",
      @hlsl : String = "",
      @parameters : Hash(String, Float32) = {} of String => Float32,
      *,
      @spirv : Bytes = Bytes.empty,
      @essl : String = "",
      @metal_ios : String = "",
      @metal_function : String = "",
      parameter_order : Array(String)? = nil,
    )
      @parameter_order = parameter_order || @parameters.keys.sort!
    end

    def with_param(key : String, value : Float32) : self
      updated = @parameters.dup
      updated[key] = value
      order = @parameter_order.includes?(key) ? @parameter_order.dup : (@parameter_order + [key])
      self.class.new(@name, @glsl, @metal, @hlsl, updated,
        spirv: @spirv, essl: @essl, metal_ios: @metal_ios,
        metal_function: @metal_function, parameter_order: order)
    end

    # Packs `#parameters` in `#parameter_order` into a 16-byte-aligned std140
    # float buffer (matching `ConstantBuffer` binding 4).
    def pack_parameters : Bytes
      return Bytes.empty if @parameter_order.empty?
      size = ((@parameter_order.size * 4 + 15) // 16) * 16
      bytes = Bytes.new(size)
      @parameter_order.each_with_index do |key, index|
        IO::ByteFormat::LittleEndian.encode(@parameters[key]? || 0_f32, bytes[index * 4, 4])
      end
      bytes
    end

    # Converts this canvas shader into a `Fragment2D` accepted by all 4 renderers.
    def to_fragment : Fragment2D
      fields = @parameter_order.map_with_index do |key, index|
        ShaderField.new(key, "float", index * 4, nil, {} of String => Array(Float64 | String))
      end
      size = @parameter_order.empty? ? 0 : ((@parameter_order.size * 4 + 15) // 16) * 16
      Fragment2D.custom(@name, spirv: @spirv, metal: @metal, metal_ios: @metal_ios,
        metal_function: @metal_function, glsl: @glsl, essl: @essl, hlsl: @hlsl,
        parameter_size: size, parameter_fields: fields)
    end

    # Builds a `CanvasShaderPass` ready for `Material` or `EffectChain`.
    def pass(*, secondary : Texture? = nil, aux : Texture? = nil) : CanvasShaderPass
      CanvasShaderPass.new(self, secondary: secondary, aux: aux)
    end
  end

  # Evaluates 2D dynamic lighting with normal maps and `Occluder2D` shadow visibility.
  class Lighting2D
    getter ambient : Garnet::Color
    getter lights = [] of Light2D
    getter occluders = [] of Occluder2D

    def initialize(@ambient : Garnet::Color = Garnet::Color.new(0.15_f32, 0.15_f32, 0.2_f32, 1_f32))
    end

    def add_light(light : Light2D) : self
      @lights << light
      self
    end

    def add_occluder(occluder : Occluder2D) : self
      @occluders << occluder
      self
    end

    # Evaluates linear RGB lighting at 2D world point *pos* with tangent-space *normal*
    # (default `(0, 0, 1)` facing the camera).
    def evaluate(pos : Garnet::Math::Vec2,
                 normal : Garnet::Math::Vec3 = Garnet::Math::Vec3.new(0_f32, 0_f32, 1_f32)) : Tuple(Float32, Float32, Float32)
      n = normal.normalized
      r = @ambient.red
      g = @ambient.green
      b = @ambient.blue

      @lights.each do |light|
        lr, lg, lb = contribute(light, pos, n)
        r += lr
        g += lg
        b += lb
      end
      {r, g, b}
    end

    private def contribute(light : Light2D, pos : Garnet::Math::Vec2,
                           normal : Garnet::Math::Vec3) : Tuple(Float32, Float32, Float32)
      case light.kind
      in .directional?
        dir3 = Garnet::Math::Vec3.new(-light.direction.x, -light.direction.y, light.height).normalized
        ndl = {normal.dot(dir3), 0_f32}.max
        scale = light.intensity * ndl
        {light.color.red * scale, light.color.green * scale, light.color.blue * scale}
      in .point?, .spot?
        delta = light.position - pos
        dist = delta.length
        return {0_f32, 0_f32, 0_f32} if dist >= light.radius
        return {0_f32, 0_f32, 0_f32} if light.casts_shadows? && shadowed?(light.position, pos)
        atten = (1_f32 - dist / light.radius)
        atten = atten * atten
        if light.kind.spot? && dist > 1e-4_f32
          to_pixel = (pos - light.position) * (1_f32 / dist)
          cos_ang = to_pixel.dot(light.direction)
          spot_t = ((cos_ang - light.outer_cos) / {light.inner_cos - light.outer_cos, 1e-4_f32}.max).clamp(0_f32, 1_f32)
          atten *= spot_t * spot_t * (3_f32 - 2_f32 * spot_t)
        end
        dir3 = Garnet::Math::Vec3.new(delta.x, delta.y, light.height).normalized
        ndl = {normal.dot(dir3), 0_f32}.max
        scale = light.intensity * atten * ndl
        {light.color.red * scale, light.color.green * scale, light.color.blue * scale}
      end
    end

    private def shadowed?(light_pos : Garnet::Math::Vec2, pos : Garnet::Math::Vec2) : Bool
      @occluders.any?(&.blocks?(light_pos, pos))
    end
  end
end
