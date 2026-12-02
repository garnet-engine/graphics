require "./texture_data"

module Garnet::Graphics
  # Reads Radiance RGBE (`.hdr`, `.pic`) images, the common format for
  # HDR environment maps, into linear `TextureFormat::RGBA16F` texels with
  # an alpha of 1.
  #
  # Flat and run-length encoded scanlines (old and new style) are
  # supported, in the standard `-Y height +X width` orientation and the
  # bottom-up `+Y height +X width` one. Values above the half-float range
  # clamp to its maximum.
  module Radiance
    # Whether *bytes* start like a Radiance file (`#?RADIANCE` or `#?RGBE`).
    def self.match?(bytes : Bytes) : Bool
      bytes.size >= 2 && bytes[0] == '#'.ord && bytes[1] == '?'.ord
    end

    # Reads the width and height from the header in *io*.
    def self.size(io : IO) : Tuple(Int32, Int32)
      width, height, _ = header(io)
      {width, height}
    end

    # Reads the image in *io*. Raises `IO::Error` for malformed files and
    # formats other than `32-bit_rle_rgbe`.
    def self.read(io : IO) : TextureData
      width, height, bottom_up = header(io)
      bytes = io.getb_to_end
      texels = Array(Float32).new(width.to_i64 * height * 4) { 0_f32 }
      reader = Scanlines.new(bytes, width)
      scanline = Bytes.new(width * 4)
      height.times do |row|
        reader.read(scanline)
        y = bottom_up ? height - 1 - row : row
        width.times do |x|
          base = (y * width + x) * 4
          rgbe_to_float(scanline, x * 4, texels, base)
        end
      end
      TextureData.new(TextureFormat::RGBA16F, width, height, [HalfFloat.pack(texels)], color_space: ColorSpace::Linear)
    rescue error : IndexError | ArgumentError
      raise IO::Error.new("Invalid Radiance image: #{error.message}")
    end

    private def self.rgbe_to_float(scanline : Bytes, at : Int32, texels : Array(Float32), base : Int32) : Nil
      exponent = scanline[at + 3]
      if exponent == 0
        texels[base] = texels[base + 1] = texels[base + 2] = 0_f32
      else
        scale = ::Math.ldexp(1.0, exponent.to_i32 - (128 + 8))
        3.times { |channel| texels[base + channel] = {(scanline[at + channel] * scale).to_f32, HalfFloat::MAX}.min }
      end
      texels[base + 3] = 1_f32
    end

    # {width, height, bottom_up}
    private def self.header(io : IO) : Tuple(Int32, Int32, Bool)
      magic = io.gets(chomp: true) || raise IO::Error.new("Empty Radiance file")
      raise IO::Error.new("Not a Radiance file") unless magic.starts_with?("#?")
      loop do
        line = io.gets(chomp: true) || raise IO::Error.new("Truncated Radiance header")
        break if line.empty?
        if line.starts_with?("FORMAT=") && line != "FORMAT=32-bit_rle_rgbe"
          raise IO::Error.new("Unsupported Radiance #{line}")
        end
      end
      resolution(io.gets(chomp: true) || raise IO::Error.new("Missing Radiance resolution"))
    end

    # {width, height, bottom_up} from a resolution line such as `-Y 512 +X 1024`.
    private def self.resolution(resolution : String) : Tuple(Int32, Int32, Bool)
      parts = resolution.split
      unless parts.size == 4 && parts[2] == "+X" && {"-Y", "+Y"}.includes?(parts[0])
        raise IO::Error.new("Unsupported Radiance orientation #{resolution.inspect}")
      end
      height, width = parts[1].to_i?, parts[3].to_i?
      unless height && width && 0 < width <= 65536 && 0 < height <= 65536
        raise IO::Error.new("Invalid Radiance resolution #{resolution.inspect}")
      end
      {width, height, parts[0] == "+Y"}
    end

    # Decodes successive RGBE scanlines in any of the three encodings.
    private class Scanlines
      @position = 0

      def initialize(@bytes : Bytes, @width : Int32)
      end

      def read(scanline : Bytes) : Nil
        if @width >= 8 && @width < 32768 && @bytes[@position] == 2 && @bytes[@position + 1] == 2 && @bytes[@position + 2] & 0x80 == 0
          length = (@bytes[@position + 2].to_i32 << 8) | @bytes[@position + 3]
          raise IO::Error.new("Radiance scanline width mismatch") unless length == @width
          @position += 4
          4.times { |channel| read_channel(scanline, channel) }
        else
          read_flat(scanline)
        end
      end

      private def read_channel(scanline : Bytes, channel : Int32) : Nil
        x = 0
        while x < @width
          count = next_byte.to_i32
          if count > 128
            count -= 128
            raise IO::Error.new("Radiance run overflows its scanline") if x + count > @width
            value = next_byte
            count.times { scanline[x * 4 + channel] = value; x += 1 }
          else
            raise IO::Error.new("Radiance literal overflows its scanline") if count == 0 || x + count > @width
            count.times { scanline[x * 4 + channel] = next_byte; x += 1 }
          end
        end
      end

      # Flat pixels, with old-style runs (1, 1, 1, n repeats the previous
      # pixel n << shift times).
      private def read_flat(scanline : Bytes) : Nil
        x = 0
        shift = 0
        while x < @width
          pixel = @bytes[@position, 4]
          @position += 4
          if pixel[0] == 1 && pixel[1] == 1 && pixel[2] == 1
            raise IO::Error.new("Radiance run without a previous pixel") if x == 0
            count = pixel[3].to_i32 << shift
            raise IO::Error.new("Radiance run overflows its scanline") if x + count > @width
            count.times { scanline[x * 4, 4].copy_from(scanline[(x - 1) * 4, 4]); x += 1 }
            shift += 8
          else
            scanline[x * 4, 4].copy_from(pixel)
            x += 1
            shift = 0
          end
        end
      end

      private def next_byte : UInt8
        value = @bytes[@position]
        @position += 1
        value
      end
    end
  end
end
