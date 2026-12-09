require "./texture"

module Garnet::Graphics
  # Builds a mip chain on the CPU, for backends that cannot generate one on
  # the GPU (Vulkan devices without linear blits from RGBA8).
  #
  # Each level box-filters 2x2 texels of the previous one (an odd last row or
  # column folds into its neighbour). sRGB colour channels are averaged in
  # linear light and re-encoded, as GPU mip generation does for sRGB
  # formats; alpha and every channel of a linear image are averaged as
  # stored.
  module MipChain
    # Returns levels 1 and below of the tightly packed RGBA8 *pixels*.
    # When *normal_map* is true, tangent-space RGB vectors are decoded to
    # `[-1, 1]`, averaged, re-normalized, and re-encoded to `[0, 255]`.
    def self.generate(pixels : Bytes, width : Int32, height : Int32, srgb : Bool, *,
                      normal_map : Bool = false) : Array(Bytes)
      raise ArgumentError.new("Pixel extent mismatch") unless pixels.size.to_i64 == width.to_i64 * height * 4
      levels = [] of Bytes
      source, w, h = pixels, width, height
      (Graphics.mip_levels(width, height) - 1).times do
        nw, nh = {w // 2, 1}.max, {h // 2, 1}.max
        level = Bytes.new(nw * nh * 4)
        nh.times do |y|
          y0 = {y * 2, h - 1}.min
          y1 = {y * 2 + 1, h - 1}.min
          nw.times do |x|
            x0 = {x * 2, w - 1}.min
            x1 = {x * 2 + 1, w - 1}.min
            a, b, c, d = (y0 * w + x0) * 4, (y0 * w + x1) * 4, (y1 * w + x0) * 4, (y1 * w + x1) * 4
            at = (y * nw + x) * 4
            if normal_map
              nx = (source[a].to_f32 + source[b] + source[c] + source[d]) * (0.25_f32 / 127.5_f32) - 1_f32
              ny = (source[a + 1].to_f32 + source[b + 1] + source[c + 1] + source[d + 1]) * (0.25_f32 / 127.5_f32) - 1_f32
              nz = (source[a + 2].to_f32 + source[b + 2] + source[c + 2] + source[d + 2]) * (0.25_f32 / 127.5_f32) - 1_f32
              len = ::Math.sqrt((nx * nx + ny * ny + nz * nz).to_f64).to_f32
              if len > 1e-6_f32
                inv = 1_f32 / len
                nx *= inv
                ny *= inv
                nz *= inv
              else
                nx, ny, nz = 0_f32, 0_f32, 1_f32
              end
              level[at] = ((nx * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
              level[at + 1] = ((ny * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
              level[at + 2] = ((nz * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
              sum_a = source[a + 3].to_i32 + source[b + 3] + source[c + 3] + source[d + 3]
              level[at + 3] = ((sum_a + 2) // 4).to_u8
            else
              4.times do |channel|
                if srgb && channel < 3
                  sum = DECODE[source[a + channel]] + DECODE[source[b + channel]] + DECODE[source[c + channel]] + DECODE[source[d + channel]]
                  level[at + channel] = encode(sum * 0.25_f32)
                else
                  sum = source[a + channel].to_i32 + source[b + channel] + source[c + channel] + source[d + channel]
                  level[at + channel] = ((sum + 2) // 4).to_u8
                end
              end
            end
          end
        end
        levels << level
        source, w, h = level, nw, nh
      end
      levels
    end

    # :nodoc:
    def self.decode_srgb(byte : UInt8) : Float32
      DECODE[byte]
    end

    # :nodoc:
    def self.encode_srgb(linear : Float32) : UInt8
      encode(linear)
    end

    private DECODE = StaticArray(Float32, 256).new do |i|
      c = i / 255.0
      (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4).to_f32
    end

    private def self.encode(linear : Float32) : UInt8
      c = linear.clamp(0_f32, 1_f32).to_f64
      s = c <= 0.0031308 ? c * 12.92 : 1.055 * c ** (1 / 2.4) - 0.055
      (s * 255 + 0.5).floor.clamp(0, 255).to_u8
    end
  end
end
