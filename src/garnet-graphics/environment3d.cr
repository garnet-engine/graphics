require "./diffuse_probe3d"

module Garnet::Graphics
  struct Light3D
    alias V = Garnet::Math::Vec3

    getter vector : V, color : Garnet::Color, intensity : Float32, range : Float32
    getter beam : V?
    getter cone : Tuple(Float32, Float32)?
    protected setter vector : V, beam : V?

    private def initialize(@vector, @color, @intensity, @range, @beam = nil, @cone = nil)
      unless vector.all?(&.finite?) && intensity.finite? && intensity >= 0 &&
             {color.red, color.green, color.blue}.all?(&.finite?) && range.finite?
        raise ArgumentError.new("Expected finite light settings and nonnegative intensity")
      end
    end

    def self.directional(towards_light : V, color : Garnet::Color = Garnet::Color::WHITE, intensity : Number = 1_f32) : self
      direction = towards_light.normalized? || raise ArgumentError.new("Expected a finite nonzero light direction")
      new(direction, color, intensity.to_f32, 0_f32)
    end

    def self.point(position : V, range : Number, color : Garnet::Color = Garnet::Color::WHITE, intensity : Number = 1_f32) : self
      range, intensity = range.to_f32, intensity.to_f32
      raise ArgumentError.new("Expected a positive point light range") unless range.finite? && range > 0
      new(position, color, intensity, range)
    end

    # Cone half angles in radians. The direction points outward from the light.
    def self.spot(position : V, direction : V, range : Number, *, inner : Number, outer : Number,
                  color : Garnet::Color = Garnet::Color::WHITE, intensity : Number = 1_f32) : self
      range, inner, outer, intensity = range.to_f32, inner.to_f32, outer.to_f32, intensity.to_f32
      unless direction.all?(&.finite?) && direction.dot(direction) > 0 &&
             range.finite? && range > 0 && 0 <= inner < outer < ::Math::PI / 2
        raise ArgumentError.new("Expected nonzero spot direction, positive range and 0 <= inner < outer < pi/2")
      end
      inner_cos, outer_cos = ::Math.cos(inner), ::Math.cos(outer)
      raise ArgumentError.new("Spot cone angles must be distinguishable") unless inner_cos > outer_cos
      new(position, color, intensity, range, direction.normalized, {inner_cos, outer_cos})
    end

    def directional? : Bool
      range == 0_f32
    end

    def spot? : Bool
      range > 0_f32 && !beam.nil?
    end

    def point? : Bool
      range > 0_f32 && beam.nil?
    end

    def transformed(matrix : Garnet::Math::Mat4) : self
      x, y, z, _ = matrix.transform(vector.x, vector.y, vector.z, range > 0 ? 1_f32 : 0_f32)
      position = V.new(x, y, z)
      if axis = beam
        a, b, c, _ = matrix.transform(axis.x, axis.y, axis.z, 0_f32)
        result = self
        result.vector = position
        result.beam = V.new(a, b, c).normalized
        result
      elsif range > 0
        self.class.point(position, range, color, intensity)
      else
        self.class.directional(position, color, intensity)
      end
    end
  end

  # Fog: `color` is the air's own colour, laid over what's behind it by
  # `density` (and thinning above `height` by `falloff`). `scatter` lights
  # the air with the first directional light, the sun, the way haze is:
  # sunlight scattered toward the eye by the air in front of whatever is
  # seen, so the more air and the closer the view is to the sun, the more
  # of the sun's colour it carries. `anisotropy` (the Henyey-Greenstein g,
  # 0 to below 1) is how much that light keeps heading the sun's way: high,
  # it gathers into a bright glow round the sun. `toward` is where the sun
  # is, when that isn't the light's direction (a sun placed in shot while
  # the scene is lit from overhead); the light's colour is used either way.
  # Distance fog only: ground fog ignores all three.
  struct Fog3D
    getter color : Garnet::Color, density : Float32, height : Float32, falloff : Float32
    getter scatter : Float32, anisotropy : Float32, toward : Garnet::Math::Vec3?

    def initialize(@color, @density, @height = 0_f32, @falloff = 0_f32, *, @scatter = 0_f32, @anisotropy = 0.7_f32, toward : Garnet::Math::Vec3? = nil)
      unless {color.red, color.green, color.blue, density, height, falloff, scatter, anisotropy}.all?(&.finite?) &&
             density >= 0 && falloff >= 0 && scatter >= 0 && 0 <= anisotropy < 1
        raise ArgumentError.new("Expected finite fog settings, nonnegative density, falloff and scatter, and anisotropy in 0...1")
      end
      @toward = toward.try { |t| t.normalized? || raise ArgumentError.new("Expected a finite nonzero scatter direction") }
    end
  end

  struct SpecularEnvironment3D
    getter texture : Texture, intensity : Float32

    def initialize(@texture, @intensity = 1_f32)
      unless texture.width >= 4 && texture.height >= 2 && intensity.finite? && intensity >= 0
        raise ArgumentError.new("Expected an equirectangular map and finite nonnegative intensity")
      end
    end
  end

  class Environment3D
    UNIFORM_MAX_LIGHTS =   8
    MAX_LIGHTS         = 256
    DEFAULT            = new(lights: [Light3D.directional(Garnet::Math::Vec3.new(-0.4_f32, 0.8_f32, 0.6_f32), intensity: 0.55_f32)])

    getter ambient : Garnet::Color
    getter fog : Fog3D?
    getter ground_fog : Fog3D?
    getter diffuse_probe : DiffuseProbe3D?
    getter specular_environment : SpecularEnvironment3D?
    getter time : Float32
    protected setter previous_time : Float32?
    getter wind_direction : Garnet::Math::Vec3
    getter wind_strength : Float32
    getter interactor : Garnet::Math::Vec3
    getter interactor_radius : Float32
    @lights : Array(Light3D)

    def initialize(@ambient = Garnet::Color.new(0.45_f32, 0.45_f32, 0.45_f32, 1_f32),
                   lights : Enumerable(Light3D) = [] of Light3D, @fog = nil, @ground_fog = nil, *,
                   @diffuse_probe = nil, @specular_environment = nil,
                   time : Number = 0_f32,
                   @wind_direction : Garnet::Math::Vec3 = Garnet::Math::Vec3.new(1_f32, 0_f32, 0_f32),
                   wind_strength : Number = 0_f32,
                   @interactor : Garnet::Math::Vec3 = Garnet::Math::Vec3.new,
                   interactor_radius : Number = 0_f32)
      @lights = lights.to_a.dup
      @time = time.to_f32
      @wind_strength = wind_strength.to_f32
      @interactor_radius = interactor_radius.to_f32
      unless {ambient.red, ambient.green, ambient.blue, @time, @wind_strength, @interactor_radius}.all?(&.finite?) &&
             @wind_direction.all?(&.finite?) && @interactor.all?(&.finite?) &&
             @wind_strength >= 0 && @interactor_radius >= 0 && @lights.size <= MAX_LIGHTS
        raise ArgumentError.new("Expected finite ambient/scene environment values and at most #{MAX_LIGHTS} lights")
      end
    end

    # Packed 2x vec4 per-frame scene animation & interaction uniforms:
    # `[0] = (time, wind.x, wind.z, wind_strength)`, `[1] = (interactor.x, interactor.y, interactor.z, interactor_radius)`.
    def scene_uniforms : StaticArray(Float32, 8)
      StaticArray[@time, @wind_direction.x, @wind_direction.z, @wind_strength,
        @interactor.x, @interactor.y, @interactor.z, @interactor_radius]
    end

    EMPTY_PROBE = Array(Float32).new(24, 0_f32)

    def lights : Array(Light3D)
      @lights.dup
    end

    def each_light(& : Light3D ->) : Nil
      @lights.each { |light| yield light }
    end

    def light_count : Int32
      @lights.size
    end

    # Number of lights beyond the 8 uniform-block light slots (up to 248).
    def extra_light_count : Int32
      count = @lights.size - UNIFORM_MAX_LIGHTS
      count > 0 ? count : 0
    end

    # Packs lights `UNIFORM_MAX_LIGHTS...light_count` (up to 248 extra lights)
    # into a `3 x extra_light_count` linear `RGBA16F` texture read by the 3D
    # Forward+ shader (`clusterDataImage` at binding 12):
    # - col 0: `(vector.xyz, range)`
    # - col 1: `(color.rgb * intensity, inner_cos)`
    # - col 2: `(spot_axis.xyz, outer_cos)`
    def extra_lights_texture_data : TextureData?
      extra = extra_light_count
      return if extra == 0
      floats = Array(Float32).new(extra * 3 * 4, 0_f32)
      extra.times do |row|
        light = @lights[UNIFORM_MAX_LIGHTS + row]
        base = row * 12
        floats[base] = light.vector.x
        floats[base + 1] = light.vector.y
        floats[base + 2] = light.vector.z
        floats[base + 3] = light.range
        floats[base + 4] = light.color.red * light.intensity
        floats[base + 5] = light.color.green * light.intensity
        floats[base + 6] = light.color.blue * light.intensity
        cone = light.cone
        floats[base + 7] = cone ? cone[0] : 0_f32
        if beam = light.beam
          floats[base + 8] = beam.x
          floats[base + 9] = beam.y
          floats[base + 10] = beam.z
          floats[base + 11] = cone ? cone[1] : 0_f32
        end
      end
      TextureData.new(TextureFormat::RGBA16F, 3, extra, [HalfFloat.pack(floats)], color_space: ColorSpace::Linear)
    end

    @extra_lights_texture : Texture? = nil

    # Cached GPU texture carrying extra lights beyond `UNIFORM_MAX_LIGHTS`,
    # or `nil` when `light_count <= UNIFORM_MAX_LIGHTS`.
    def extra_lights_texture : Texture?
      return if extra_light_count == 0
      @extra_lights_texture ||= extra_lights_texture_data.try { |data| Texture.new(data) }
    end

    def diffuse_probe_uniforms : Array(Float32)
      if probe = diffuse_probe
        values = Array(Float32).new(24, 0_f32)
        probe.faces.each_with_index do |color, i|
          base = i * 4
          values[base] = color.red
          values[base + 1] = color.green
          values[base + 2] = color.blue
        end
        values
      else
        EMPTY_PROBE
      end
    end

    def spot_uniforms : Array(Float32)
      values = Array(Float32).new(UNIFORM_MAX_LIGHTS * 4, 0_f32)
      limit = {@lights.size, UNIFORM_MAX_LIGHTS}.min
      limit.times do |index|
        light = @lights[index]
        if beam = light.beam
          start = index * 4
          values[start] = beam.x
          values[start + 1] = beam.y
          values[start + 2] = beam.z
          values[start + 3] = light.cone.not_nil![1]
        end
      end
      values
    end

    # Give a velocity pass its own clock sample without mutating the color
    # frame's environment or copying its immutable light list.
    def with_previous_time(value : Float32) : self
      raise ArgumentError.new("Expected finite previous scene time") unless value.finite?
      copy = dup
      copy.previous_time = value
      copy
    end

    # Shared float4 layout for the native backends.
    def uniforms(eye : Garnet::Math::Vec3) : Array(Float32)
      fog = @fog
      coefficients = Array(Float32).new(92, 0_f32)
      uniform_count = {@lights.size, UNIFORM_MAX_LIGHTS}.min
      coefficients[0] = ambient.red
      coefficients[1] = ambient.green
      coefficients[2] = ambient.blue
      coefficients[3] = uniform_count.to_f32
      if fog
        coefficients[4] = fog.color.red
        coefficients[5] = fog.color.green
        coefficients[6] = fog.color.blue
        coefficients[7] = fog.density
        coefficients[11] = fog.falloff
        coefficients[12] = fog.height
        coefficients[13] = fog.scatter
        coefficients[14] = fog.anisotropy
      end
      coefficients[8] = eye.x
      coefficients[9] = eye.y
      coefficients[10] = eye.z
      uniform_count.times do |i|
        light = @lights[i]
        base = 16 + i * 8
        coefficients[base] = light.vector.x
        coefficients[base + 1] = light.vector.y
        coefficients[base + 2] = light.vector.z
        coefficients[base + 3] = light.range
        coefficients[base + 4] = light.color.red * light.intensity
        coefficients[base + 5] = light.color.green * light.intensity
        coefficients[base + 6] = light.color.blue * light.intensity
        coefficients[base + 7] = light.cone.try(&.[0]) || 0_f32
      end
      if floor = ground_fog
        coefficients[80] = floor.color.red
        coefficients[81] = floor.color.green
        coefficients[82] = floor.color.blue
        coefficients[83] = floor.density
        coefficients[84] = floor.height
        coefficients[85] = floor.falloff
      end
      coefficients[86] = specular_environment.try(&.intensity) || 0_f32
      if toward = fog.try(&.toward)
        coefficients[88] = toward.x
        coefficients[89] = toward.y
        coefficients[90] = toward.z
      end
      # environment[22].xyz carries the fog direction. Its spare w lane
      # keeps the prior animation sample without changing the mesh ABI.
      coefficients[91] = @previous_time || time
      coefficients
    end
  end
end
