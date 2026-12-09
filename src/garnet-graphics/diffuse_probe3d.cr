module Garnet::Graphics
  # Cosine-filtered irradiance in six axis directions, divided by pi.
  # The shader blends faces with the squared components of its normal.
  struct DiffuseProbe3D
    getter faces : StaticArray(Garnet::Color, 6)

    def initialize(@faces)
      unless faces.all? { |color| {color.red, color.green, color.blue}.all? { |value| value.finite? && value >= 0 } }
        raise ArgumentError.new("Probe faces require finite nonnegative radiance")
      end
    end

    # +Y is the north pole and +X starts the longitude seam.
    def self.from_equirectangular(image : Image, *, intensity = 1_f32) : self
      unless image.width >= 4 && image.height >= 2 && intensity.finite? && intensity >= 0
        raise ArgumentError.new("Expected an environment image at least 4×2 and finite nonnegative intensity")
      end
      accumulators = StaticArray(StaticArray(Float64, 4), 6).new { StaticArray(Float64, 4).new(0.0) }
      table = Array(Float64).new(256) do |value|
        sample = value / 255.0
        if image.color_space.srgb?
          sample <= 0.04045 ? sample / 12.92 : ((sample + 0.055) / 1.055) ** 2.4
        else
          sample
        end
      end
      longitude = Array(Tuple(Float64, Float64)).new(image.width) do |x|
        angle = (x + 0.5) * (2 * ::Math::PI / image.width)
        {::Math.cos(angle), ::Math.sin(angle)}
      end
      image.height.times do |y|
        theta = (y + 0.5) * (::Math::PI / image.height)
        area = ::Math.sin(theta)
        elevation = ::Math.cos(theta)
        longitude.each_with_index do |(cosine, sine), x|
          offset = y * image.row_stride + x * 4
          rgb = StaticArray(Float64, 3).new { |channel| table[image.pixels[offset + channel]] }
          {area * cosine, elevation, area * sine}.each_with_index do |axis, index|
            face = index * 2 + (axis < 0 ? 1 : 0)
            weight = axis.abs * area
            accumulated = accumulators[face]
            3.times { |channel| accumulated[channel] += rgb[channel] * weight }
            accumulated[3] += weight
            accumulators[face] = accumulated
          end
        end
      end
      new(StaticArray(Garnet::Color, 6).new do |face|
        rgb = accumulators[face]
        scale = intensity / rgb[3]
        Garnet::Color.new((rgb[0] * scale).to_f32, (rgb[1] * scale).to_f32, (rgb[2] * scale).to_f32, 1_f32)
      end)
    end

    # Builds a 6-axis hemisphere irradiance probe from *sky* (+Y), *horizon*
    # (+X/-X/+Z/-Z) and *ground* (-Y) bounce colors scaled by *intensity*.
    def self.hemisphere(sky : Garnet::Color, horizon : Garnet::Color, ground : Garnet::Color, *,
                        intensity : Number = 1_f32) : self
      scale = intensity.to_f32
      raise ArgumentError.new("Probe intensity must be finite and nonnegative") unless scale.finite? && scale >= 0
      h = Garnet::Color.new(horizon.red * scale, horizon.green * scale, horizon.blue * scale, 1_f32)
      s = Garnet::Color.new(sky.red * scale, sky.green * scale, sky.blue * scale, 1_f32)
      g = Garnet::Color.new(ground.red * scale, ground.green * scale, ground.blue * scale, 1_f32)
      new(StaticArray[h, h, s, g, h, h])
    end

    # Returns a copy whose face radiances are multiplied by *tint* and *scale*.
    def tinted(tint : Garnet::Color, scale : Number = 1_f32) : self
      factor = scale.to_f32
      raise ArgumentError.new("Probe scale must be finite and nonnegative") unless factor.finite? && factor >= 0
      DiffuseProbe3D.new(StaticArray(Garnet::Color, 6).new do |i|
        c = @faces[i]
        Garnet::Color.new(
          {c.red * tint.red * factor, 0_f32}.max,
          {c.green * tint.green * factor, 0_f32}.max,
          {c.blue * tint.blue * factor, 0_f32}.max,
          1_f32,
        )
      end)
    end

    # Decodes an equirectangular `Texture` (downscaling oversized images for speed)
    # and integrates its six-axis irradiance, or returns `nil` if the texture is
    # GPU-only (not backed by a `Content::Source` and `ImageDecoder`).
    def self.from_texture(texture : Texture, *, intensity : Number = 1_f32) : self?
      source = texture.resource.source.as?(Content::Source)
      decoder = texture.resource.decoder
      return nil unless source && decoder
      image = source.open { |io| decoder.decode(io) }
      sampled = (image.width > 128 || image.height > 64) ? image.downscale(128) : image
      from_equirectangular(sampled, intensity: intensity.to_f32)
    end
  end
end
