require "json"
require "./effects"

module Garnet::Graphics
  class ColorLUT
    # Parsed representation of an Adobe `.cube` 3D lookup table.
    struct CubeData
      getter title : String?
      getter size : Int32
      getter domain_min : Tuple(Float32, Float32, Float32)
      getter domain_max : Tuple(Float32, Float32, Float32)
      # Entries in standard `.cube` order: red fastest, then green, then blue.
      getter entries : Array(Tuple(Float32, Float32, Float32))

      def initialize(@size : Int32, @entries : Array(Tuple(Float32, Float32, Float32)), *,
                     @title : String? = nil,
                     @domain_min : Tuple(Float32, Float32, Float32) = {0_f32, 0_f32, 0_f32},
                     @domain_max : Tuple(Float32, Float32, Float32) = {1_f32, 1_f32, 1_f32})
        unless 2 <= @size <= 64
          raise ArgumentError.new("3D LUT size must be between 2 and 64, got #{@size}")
        end
        expected = @size * @size * @size
        unless @entries.size == expected
          raise ArgumentError.new("Expected #{expected} RGB entries for #{@size}^3 LUT, got #{@entries.size}")
        end
      end

      # Converts this 3D LUT into Garnet's `(N*N) x N` horizontal-strip `Image`
      # layout (blue slices left-to-right, red left-to-right within each slice,
      # green top-to-bottom).
      def to_image(*, color_space : ColorSpace = ColorSpace::SRGB) : Image
        size = @size
        width = size * size
        bytes = Bytes.new(width * size * 4)
        idx = 0
        size.times do |blue_idx|
          size.times do |green_idx|
            size.times do |red_idx|
              red, green, blue = @entries.unsafe_fetch(idx)
              idx += 1
              offset = (green_idx * width + blue_idx * size + red_idx) * 4
              bytes[offset] = (red.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
              bytes[offset + 1] = (green.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
              bytes[offset + 2] = (blue.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
              bytes[offset + 3] = 255_u8
            end
          end
        end
        Image.new(width, size, bytes, color_space: color_space)
      end

      # Formats this 3D LUT in canonical Adobe `.cube` text format.
      def to_cube : String
        String.build do |io|
          if heading = @title
            io << "TITLE \"" << heading.gsub('"', '\'') << "\"\n"
          end
          io << "LUT_3D_SIZE " << @size << '\n'
          if @domain_min != {0_f32, 0_f32, 0_f32}
            io << "DOMAIN_MIN " << @domain_min[0] << ' ' << @domain_min[1] << ' ' << @domain_min[2] << '\n'
          end
          if @domain_max != {1_f32, 1_f32, 1_f32}
            io << "DOMAIN_MAX " << @domain_max[0] << ' ' << @domain_max[1] << ' ' << @domain_max[2] << '\n'
          end
          @entries.each do |entry|
            io.printf("%.6f %.6f %.6f\n", entry[0], entry[1], entry[2])
          end
        end
      end
    end

    # Parses an Adobe `.cube` 3D LUT document.
    def self.parse_cube(text : String) : CubeData
      title : String? = nil
      size : Int32? = nil
      domain_min = {0_f32, 0_f32, 0_f32}
      domain_max = {1_f32, 1_f32, 1_f32}
      entries = [] of Tuple(Float32, Float32, Float32)

      text.each_line do |raw_line|
        line = raw_line.strip
        next if line.empty? || line.starts_with?('#')
        if line.starts_with?("TITLE")
          title = parse_cube_title(line)
        elsif line.starts_with?("LUT_3D_SIZE")
          size = parse_cube_size(line)
        elsif line.starts_with?("LUT_1D_SIZE")
          raise ArgumentError.new("1D .cube LUTs are not supported; expected LUT_3D_SIZE")
        elsif line.starts_with?("DOMAIN_MIN")
          domain_min = parse_cube_triplet(line.sub(/\ADOMAIN_MIN\s+/, ""))
        elsif line.starts_with?("DOMAIN_MAX")
          domain_max = parse_cube_triplet(line.sub(/\ADOMAIN_MAX\s+/, ""))
        else
          entries << parse_cube_triplet(line)
        end
      end

      lut_size = size || raise ArgumentError.new("Missing LUT_3D_SIZE header in .cube file")
      validate_cube_domain(domain_min, domain_max)
      CubeData.new(lut_size, entries, title: title, domain_min: domain_min, domain_max: domain_max)
    end

    # Parses an Adobe `.cube` 3D LUT directly into a horizontal-strip `Image`.
    def self.from_cube(text : String, *, color_space : ColorSpace = ColorSpace::SRGB) : Image
      parse_cube(text).to_image(color_space: color_space)
    end

    # Reads and parses a `.cube` file from disk into a horizontal-strip `Image`.
    def self.from_cube_file(path : String, *, color_space : ColorSpace = ColorSpace::SRGB) : Image
      from_cube(File.read(path), color_space: color_space)
    end

    # Validates that *image* is a well-formed `(N*N) x N` horizontal-strip 3D LUT.
    def self.from_strip_image(image : Image) : Image
      size = image.height
      unless 2 <= size <= 64 && image.width == size * size
        raise ArgumentError.new("Horizontal LUT strip must be (N*N)xN with N in 2..64, got #{image.width}x#{image.height}")
      end
      image
    end

    # Exports a horizontal-strip `(N*N) x N` LUT *image* to Adobe `.cube` text.
    def self.to_cube(image : Image, *, title : String? = nil) : String
      from_strip_image(image)
      size = image.height
      width = image.width
      bytes = image.bytes
      entries = Array(Tuple(Float32, Float32, Float32)).new(size * size * size)
      size.times do |blue_idx|
        size.times do |green_idx|
          size.times do |red_idx|
            offset = (green_idx * width + blue_idx * size + red_idx) * 4
            entries << {bytes[offset] / 255_f32, bytes[offset + 1] / 255_f32, bytes[offset + 2] / 255_f32}
          end
        end
      end
      CubeData.new(size, entries, title: title).to_cube
    end

    # Performs CPU trilinear interpolation on a horizontal-strip LUT *image*,
    # matching the GPU `ColorLUT` grading pass for deterministic verification.
    def self.sample(image : Image, red : Number, green : Number, blue : Number, *,
                    intensity : Number = 1_f32) : Tuple(Float32, Float32, Float32)
      from_strip_image(image)
      size = image.height
      max_idx = (size - 1).to_f32
      src_r = red.to_f32.clamp(0_f32, 1_f32)
      src_g = green.to_f32.clamp(0_f32, 1_f32)
      src_b = blue.to_f32.clamp(0_f32, 1_f32)
      rx = src_r * max_idx
      gy = src_g * max_idx
      bz = src_b * max_idx

      r0 = rx.floor.to_i.clamp(0, size - 1)
      g0 = gy.floor.to_i.clamp(0, size - 1)
      b0 = bz.floor.to_i.clamp(0, size - 1)
      r1 = (r0 + 1).clamp(0, size - 1)
      g1 = (g0 + 1).clamp(0, size - 1)
      b1 = (b0 + 1).clamp(0, size - 1)

      fr = rx - r0
      fg = gy - g0
      fb = bz - b0

      c000 = fetch_lut_texel(image, size, r0, g0, b0)
      c100 = fetch_lut_texel(image, size, r1, g0, b0)
      c010 = fetch_lut_texel(image, size, r0, g1, b0)
      c110 = fetch_lut_texel(image, size, r1, g1, b0)
      c001 = fetch_lut_texel(image, size, r0, g0, b1)
      c101 = fetch_lut_texel(image, size, r1, g0, b1)
      c011 = fetch_lut_texel(image, size, r0, g1, b1)
      c111 = fetch_lut_texel(image, size, r1, g1, b1)

      c00 = lerp_rgb(c000, c100, fr)
      c10 = lerp_rgb(c010, c110, fr)
      c01 = lerp_rgb(c001, c101, fr)
      c11 = lerp_rgb(c011, c111, fr)
      graded = lerp_rgb(lerp_rgb(c00, c10, fg), lerp_rgb(c01, c11, fg), fb)
      weight = intensity.to_f32.clamp(0_f32, 1_f32)
      lerp_rgb({src_r, src_g, src_b}, graded, weight)
    end

    private def self.fetch_lut_texel(image : Image, size : Int32, red_idx : Int32, green_idx : Int32,
                                     blue_idx : Int32) : Tuple(Float32, Float32, Float32)
      offset = (green_idx * image.width + blue_idx * size + red_idx) * 4
      bytes = image.bytes
      {bytes[offset] / 255_f32, bytes[offset + 1] / 255_f32, bytes[offset + 2] / 255_f32}
    end

    private def self.lerp_rgb(first : Tuple(Float32, Float32, Float32),
                              second : Tuple(Float32, Float32, Float32),
                              weight : Float32) : Tuple(Float32, Float32, Float32)
      {
        first[0] + (second[0] - first[0]) * weight,
        first[1] + (second[1] - first[1]) * weight,
        first[2] + (second[2] - first[2]) * weight,
      }
    end

    private def self.parse_cube_title(line : String) : String
      rest = line.sub(/\ATITLE\s*/, "").strip
      if rest.size >= 2 && rest.starts_with?('"') && rest.ends_with?('"')
        rest[1..-2]
      else
        rest
      end
    end

    private def self.parse_cube_size(line : String) : Int32
      parts = line.split
      raise ArgumentError.new("Invalid LUT_3D_SIZE directive: #{line}") unless parts.size == 2
      parsed = parts[1].to_i? || raise ArgumentError.new("Invalid LUT_3D_SIZE integer: #{parts[1]}")
      raise ArgumentError.new("LUT_3D_SIZE must be in 2..64, got #{parsed}") unless 2 <= parsed <= 64
      parsed
    end

    private def self.parse_cube_triplet(line : String) : Tuple(Float32, Float32, Float32)
      parts = line.split
      raise ArgumentError.new("Expected 3 float values in .cube line: #{line}") unless parts.size == 3
      red = parts[0].to_f32?
      green = parts[1].to_f32?
      blue = parts[2].to_f32?
      if red.nil? || green.nil? || blue.nil? || !red.finite? || !green.finite? || !blue.finite?
        raise ArgumentError.new("Invalid float triplet in .cube line: #{line}")
      end
      {red, green, blue}
    end

    private def self.validate_cube_domain(domain_min : Tuple(Float32, Float32, Float32),
                                          domain_max : Tuple(Float32, Float32, Float32)) : Nil
      3.times do |axis|
        if domain_min[axis] >= domain_max[axis]
          raise ArgumentError.new("DOMAIN_MIN must be strictly less than DOMAIN_MAX on every channel")
        end
      end
    end
  end

  # Versioned color-grading LUT asset descriptor (`garnet-lut-v1`, `.lut.json`).
  struct ColorLUTAsset
    SCHEMA = "garnet-lut-v1"

    enum Format
      Cube
      Strip

      def to_wire : String
        cube? ? "cube" : "strip"
      end

      def self.from_wire(value : String) : self
        case value.downcase
        when "cube"  then Cube
        when "strip" then Strip
        else              raise ArgumentError.new("Unknown LUT format #{value.inspect}; expected 'cube' or 'strip'")
        end
      end
    end

    getter title : String
    getter source : String
    getter format : Format
    getter size : Int32
    getter intensity : Float32
    getter color_space : ColorSpace

    def initialize(@source : String, *, @title : String = "", @format : Format = Format::Cube,
                   @size : Int32 = 33, intensity : Number = 1_f32,
                   @color_space : ColorSpace = ColorSpace::SRGB)
      @intensity = intensity.to_f32
      validate!
    end

    def validate! : Nil
      raise ArgumentError.new("LUT source path must not be empty") if @source.strip.empty?
      raise ArgumentError.new("LUT size must be in 2..64, got #{@size}") unless 2 <= @size <= 64
      unless @intensity.finite? && 0_f32 <= @intensity <= 1_f32
        raise ArgumentError.new("LUT intensity must be in 0..1, got #{@intensity}")
      end
    end

    # Loads the referenced `.cube` file relative to *base_dir* and builds a
    # horizontal-strip `Image`. For `Format::Strip`, pass the decoded `Image`
    # to `ColorLUT.from_strip_image`.
    def load_cube_image(base_dir : String = ".") : Image
      raise ArgumentError.new("Asset format is #{@format}, not Cube") unless @format.cube?
      path = File.expand_path(@source, base_dir)
      image = ColorLUT.from_cube_file(path, color_space: @color_space)
      if image.height != @size
        raise ArgumentError.new("LUT #{@source} has size #{image.height}, descriptor declared #{@size}")
      end
      image
    end

    def to_json : String
      JSON.build(indent: 2) do |json|
        json.object do
          json.field "schema", SCHEMA
          json.field "version", 1
          json.field "title", @title unless @title.empty?
          json.field "source", @source
          json.field "format", @format.to_wire
          json.field "size", @size
          json.field "intensity", @intensity
          json.field "color_space", @color_space.srgb? ? "srgb" : "linear"
        end
      end
    end

    def self.from_json(text : String) : self
      data = JSON.parse(text).as_h? || raise ArgumentError.new("LUT descriptor must be a JSON object")
      validate_schema(data)
      source = data["source"]?.try(&.as_s?) || raise ArgumentError.new("Missing 'source' in LUT descriptor")
      title = data["title"]?.try(&.as_s?) || ""
      default_format = source.downcase.ends_with?(".cube") ? "cube" : "strip"
      format = Format.from_wire(data["format"]?.try(&.as_s?) || default_format)
      size = data["size"]?.try(&.as_i?) || 33
      intensity = data["intensity"]?.try(&.as_f?.try(&.to_f32)) || 1_f32
      color_space = parse_color_space(data["color_space"]?.try(&.as_s?) || "srgb")
      new(source, title: title, format: format, size: size, intensity: intensity, color_space: color_space)
    end

    private def self.validate_schema(data : Hash(String, JSON::Any)) : Nil
      schema = data["schema"]?.try(&.as_s?)
      if schema && schema != SCHEMA
        raise ArgumentError.new("Unsupported LUT schema #{schema.inspect}; expected #{SCHEMA.inspect}")
      end
    end

    private def self.parse_color_space(raw : String) : ColorSpace
      case raw.downcase
      when "srgb"   then ColorSpace::SRGB
      when "linear" then ColorSpace::Linear
      else               raise ArgumentError.new("Unknown color_space #{raw.inspect}")
      end
    end
  end
end
