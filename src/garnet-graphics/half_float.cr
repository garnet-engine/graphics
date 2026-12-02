module Garnet::Graphics
  # IEEE 754 half-precision (binary16) conversions, for `TextureFormat::RGBA16F`
  # texels.
  module HalfFloat
    # The largest finite half float.
    MAX = 65504_f32

    # *value* rounded to the nearest half float, as its bits. Values beyond
    # `MAX` become infinity; NaN stays NaN.
    def self.encode(value : Float32) : UInt16
      bits = value.unsafe_as(UInt32)
      sign = ((bits >> 16) & 0x8000_u32).to_u16
      exponent = ((bits >> 23) & 0xFF).to_i32
      mantissa = bits & 0x7FFFFF_u32
      return sign | 0x7C00_u16 | (mantissa != 0 ? 0x200_u16 : 0_u16) if exponent == 255
      exponent = exponent - 127 + 15
      return sign | 0x7C00_u16 if exponent >= 31
      if exponent <= 0
        return sign if exponent < -10
        mantissa |= 0x800000_u32
        shift = 14 - exponent
        half = mantissa >> shift
        remainder = mantissa & ((1_u32 << shift) - 1)
        halfway = 1_u32 << (shift - 1)
        half += 1 if remainder > halfway || (remainder == halfway && half.odd?)
        return sign | half.to_u16
      end
      half = (exponent.to_u32 << 10) | (mantissa >> 13)
      remainder = mantissa & 0x1FFF_u32
      half += 1 if remainder > 0x1000 || (remainder == 0x1000 && half.odd?)
      sign | half.to_u16
    end

    # The value of the half float with *bits*.
    def self.decode(bits : UInt16) : Float32
      sign = (bits.to_u32 & 0x8000_u32) << 16
      exponent = ((bits >> 10) & 0x1F).to_i32
      mantissa = bits.to_u32 & 0x3FF_u32
      result = if exponent == 0
                 return (mantissa.to_f32 * 2_f32 ** -24) * (sign == 0 ? 1 : -1) if mantissa != 0
                 sign
               elsif exponent == 31
                 sign | 0x7F800000_u32 | (mantissa << 13)
               else
                 sign | ((exponent - 15 + 127).to_u32 << 23) | (mantissa << 13)
               end
      result.unsafe_as(Float32)
    end

    # Packs *values* (RGBA floats) into little-endian half floats.
    def self.pack(values : Indexable(Float32)) : Bytes
      bytes = Bytes.new(values.size * 2)
      values.each_with_index { |value, index| IO::ByteFormat::LittleEndian.encode(encode(value), bytes[index * 2, 2]) }
      bytes
    end

    # Unpacks little-endian half floats from *bytes*.
    def self.unpack(bytes : Bytes) : Array(Float32)
      Array(Float32).new(bytes.size // 2) { |index| decode(IO::ByteFormat::LittleEndian.decode(UInt16, bytes[index * 2, 2])) }
    end

    # Box-filters tightly packed RGBA half-float *pixels* into levels 1 and
    # below, averaging each 2×2 footprint (an odd last row or column folds
    # into its neighbour) in the linear values stored.
    def self.mip_chain(pixels : Bytes, width : Int32, height : Int32) : Array(Bytes)
      raise ArgumentError.new("Pixel extent mismatch") unless pixels.size.to_i64 == width.to_i64 * height * 8
      levels = [] of Bytes
      source, w, h = unpack(pixels), width, height
      (Graphics.mip_levels(width, height) - 1).times do
        nw, nh = {w // 2, 1}.max, {h // 2, 1}.max
        level = Array(Float32).new(nw * nh * 4, 0_f32)
        nh.times do |y|
          y0, y1 = {y * 2, h - 1}.min, {y * 2 + 1, h - 1}.min
          nw.times do |x|
            x0, x1 = {x * 2, w - 1}.min, {x * 2 + 1, w - 1}.min
            4.times do |channel|
              sum = source[(y0 * w + x0) * 4 + channel] + source[(y0 * w + x1) * 4 + channel] +
                    source[(y1 * w + x0) * 4 + channel] + source[(y1 * w + x1) * 4 + channel]
              level[(y * nw + x) * 4 + channel] = sum * 0.25_f32
            end
          end
        end
        levels << pack(level)
        source, w, h = level, nw, nh
      end
      levels
    end
  end
end
