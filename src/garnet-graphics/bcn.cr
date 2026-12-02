module Garnet::Graphics
  # CPU decoders for the BCn block formats, for devices that cannot sample
  # them (`TextureData#decoded`). Each decodes a mip level of 4×4 blocks to
  # tightly packed RGBA8 texels, following the Direct3D 11 block
  # definitions: one-channel `BC4` decodes to (r, 0, 0, 255) and two-channel
  # `BC5` to (r, g, 0, 255), as GPUs sample them.
  module BCn
    # Decodes a *width* by *height* level of *format* blocks to RGBA8.
    def self.decode(format : TextureFormat, data : Bytes, width : Int32, height : Int32) : Bytes
      raise ArgumentError.new("#{format} is not a BCn format") unless format.bc?
      raise ArgumentError.new("BCn level size mismatch") unless data.size == format.level_bytes(width, height)
      output = Bytes.new(width * height * 4)
      texels = Bytes.new(64)
      blocks_x = (width + 3) // 4
      ((height + 3) // 4).times do |block_y|
        blocks_x.times do |block_x|
          offset = (block_y * blocks_x + block_x) * format.block_bytes
          decode_block(format, data[offset, format.block_bytes], texels)
          copy_block(texels, output, block_x * 4, block_y * 4, width, height)
        end
      end
      output
    end

    # Decodes one block of *format* into 16 RGBA8 texels (64 bytes, row by row).
    def self.decode_block(format : TextureFormat, block : Bytes, texels : Bytes) : Nil
      case format
      when .bc1? then color_block(block, texels, true)
      when .bc3?
        color_block(block[8, 8], texels, false)
        channel_block(block, texels, 3)
      when .bc4?
        16.times { |index| texels[index * 4 + 1] = 0_u8; texels[index * 4 + 2] = 0_u8; texels[index * 4 + 3] = 255_u8 }
        channel_block(block, texels, 0)
      when .bc5?
        16.times { |index| texels[index * 4 + 2] = 0_u8; texels[index * 4 + 3] = 255_u8 }
        channel_block(block, texels, 0)
        channel_block(block[8, 8], texels, 1)
      else BC7.decode_block(block, texels)
      end
    end

    private def self.copy_block(texels : Bytes, output : Bytes, x : Int32, y : Int32, width : Int32, height : Int32) : Nil
      rows = {4, height - y}.min
      columns = {4, width - x}.min
      rows.times do |row|
        output[((y + row) * width + x) * 4, columns * 4].copy_from(texels[row * 16, columns * 4])
      end
    end

    # A BC1 color block; *punch_through* enables the 3-color mode with
    # transparent black (BC1), which BC3's color half never uses.
    private def self.color_block(block : Bytes, texels : Bytes, punch_through : Bool) : Nil
      c0 = block[0].to_i32 | (block[1].to_i32 << 8)
      c1 = block[2].to_i32 | (block[3].to_i32 << 8)
      palette = StaticArray(Int32, 16).new(0)
      palette[0], palette[1], palette[2] = expand565(c0)
      palette[4], palette[5], palette[6] = expand565(c1)
      palette[3] = palette[7] = 255
      if c0 > c1 || !punch_through
        3.times do |channel|
          palette[8 + channel] = (2 * palette[channel] + palette[4 + channel]) // 3
          palette[12 + channel] = (palette[channel] + 2 * palette[4 + channel]) // 3
        end
        palette[11] = palette[15] = 255
      else
        3.times { |channel| palette[8 + channel] = (palette[channel] + palette[4 + channel]) // 2 }
        palette[11] = 255
      end
      indices = IO::ByteFormat::LittleEndian.decode(UInt32, block[4, 4])
      16.times do |index|
        entry = ((indices >> (index * 2)) & 3).to_i32 * 4
        texels[index * 4] = palette[entry].to_u8
        texels[index * 4 + 1] = palette[entry + 1].to_u8
        texels[index * 4 + 2] = palette[entry + 2].to_u8
        texels[index * 4 + 3] = palette[entry + 3].to_u8
      end
    end

    private def self.expand565(color : Int32) : Tuple(Int32, Int32, Int32)
      red, green, blue = (color >> 11) & 31, (color >> 5) & 63, color & 31
      {(red << 3) | (red >> 2), (green << 2) | (green >> 4), (blue << 3) | (blue >> 2)}
    end

    # A BC4 block (8 bytes) written to *channel* of each texel.
    private def self.channel_block(block : Bytes, texels : Bytes, channel : Int32) : Nil
      r0, r1 = block[0].to_i32, block[1].to_i32
      values = StaticArray(Int32, 8).new(0)
      values[0], values[1] = r0, r1
      if r0 > r1
        (1..6).each { |step| values[step + 1] = ((7 - step) * r0 + step * r1) // 7 }
      else
        (1..4).each { |step| values[step + 1] = ((5 - step) * r0 + step * r1) // 5 }
        values[6], values[7] = 0, 255
      end
      bits = 0_u64
      6.times { |index| bits |= block[2 + index].to_u64 << (index * 8) }
      16.times { |index| texels[index * 4 + channel] = values[(bits >> (index * 3)) & 7].to_u8 }
    end
  end

  # The BC7 decoder behind `BCn` (Direct3D 11 BC7 format, eight modes).
  module BC7
    # Per mode: subsets, partition bits, rotation bits, index-selection
    # bits, color bits, alpha bits, endpoint p-bits, shared p-bits, primary
    # and secondary index bits.
    private MODES = StaticArray[
      StaticArray[3, 4, 0, 0, 4, 0, 1, 0, 3, 0],
      StaticArray[2, 6, 0, 0, 6, 0, 0, 1, 3, 0],
      StaticArray[3, 6, 0, 0, 5, 0, 0, 0, 2, 0],
      StaticArray[2, 6, 0, 0, 7, 0, 1, 0, 2, 0],
      StaticArray[1, 0, 2, 1, 5, 6, 0, 0, 2, 3],
      StaticArray[1, 0, 2, 0, 7, 8, 0, 0, 2, 2],
      StaticArray[1, 0, 0, 0, 7, 7, 1, 0, 4, 0],
      StaticArray[2, 6, 0, 0, 5, 5, 1, 0, 2, 0],
    ]

    private WEIGHTS2 = StaticArray[0, 21, 43, 64]
    private WEIGHTS3 = StaticArray[0, 9, 18, 27, 37, 46, 55, 64]
    private WEIGHTS4 = StaticArray[0, 4, 9, 13, 17, 21, 26, 30, 34, 38, 43, 47, 51, 55, 60, 64]

    # Partition shapes and anchor texels from the BC7 specification: 2-subset
    # shapes as one bit per texel, 3-subset shapes as two.
    private PARTITIONS2 = StaticArray[
      0xCCCC_u32, 0x8888_u32, 0xEEEE_u32, 0xECC8_u32, 0xC880_u32, 0xFEEC_u32, 0xFEC8_u32, 0xEC80_u32,
      0xC800_u32, 0xFFEC_u32, 0xFE80_u32, 0xE800_u32, 0xFFE8_u32, 0xFF00_u32, 0xFFF0_u32, 0xF000_u32,
      0xF710_u32, 0x008E_u32, 0x7100_u32, 0x08CE_u32, 0x008C_u32, 0x7310_u32, 0x3100_u32, 0x8CCE_u32,
      0x088C_u32, 0x3110_u32, 0x6666_u32, 0x366C_u32, 0x17E8_u32, 0x0FF0_u32, 0x718E_u32, 0x399C_u32,
      0xAAAA_u32, 0xF0F0_u32, 0x5A5A_u32, 0x33CC_u32, 0x3C3C_u32, 0x55AA_u32, 0x9696_u32, 0xA55A_u32,
      0x73CE_u32, 0x13C8_u32, 0x324C_u32, 0x3BDC_u32, 0x6996_u32, 0xC33C_u32, 0x9966_u32, 0x0660_u32,
      0x0272_u32, 0x04E4_u32, 0x4E40_u32, 0x2720_u32, 0xC936_u32, 0x936C_u32, 0x39C6_u32, 0x639C_u32,
      0x9336_u32, 0x9CC6_u32, 0x817E_u32, 0xE718_u32, 0xCCF0_u32, 0x0FCC_u32, 0x7744_u32, 0xEE22_u32,
    ]
    private PARTITIONS3 = StaticArray[
      0xAA685050_u32, 0x6A5A5040_u32, 0x5A5A4200_u32, 0x5450A0A8_u32, 0xA5A50000_u32, 0xA0A05050_u32,
      0x5555A0A0_u32, 0x5A5A5050_u32, 0xAA550000_u32, 0xAA555500_u32, 0xAAAA5500_u32, 0x90909090_u32,
      0x94949494_u32, 0xA4A4A4A4_u32, 0xA9A59450_u32, 0x2A0A4250_u32, 0xA5945040_u32, 0x0A425054_u32,
      0xA5A5A500_u32, 0x55A0A0A0_u32, 0xA8A85454_u32, 0x6A6A4040_u32, 0xA4A45000_u32, 0x1A1A0500_u32,
      0x0050A4A4_u32, 0xAAA59090_u32, 0x14696914_u32, 0x69691400_u32, 0xA08585A0_u32, 0xAA821414_u32,
      0x50A4A450_u32, 0x6A5A0200_u32, 0xA9A58000_u32, 0x5090A0A8_u32, 0xA8A09050_u32, 0x24242424_u32,
      0x00AA5500_u32, 0x24924924_u32, 0x24499224_u32, 0x50A50A50_u32, 0x500AA550_u32, 0xAAAA4444_u32,
      0x66660000_u32, 0xA5A0A5A0_u32, 0x50A050A0_u32, 0x69286928_u32, 0x44AAAA44_u32, 0x66666600_u32,
      0xAA444444_u32, 0x54A854A8_u32, 0x95809580_u32, 0x96969600_u32, 0xA85454A8_u32, 0x80959580_u32,
      0xAA141414_u32, 0x96960000_u32, 0xAAAA1414_u32, 0xA05050A0_u32, 0xA0A5A5A0_u32, 0x96000000_u32,
      0x40804080_u32, 0xA9A8A9A8_u32, 0xAAAAAA44_u32, 0x2A4A5254_u32,
    ]
    private ANCHOR2  = StaticArray[15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 2, 8, 2, 2, 8, 8, 15, 2, 8, 2, 2, 8, 8, 2, 2, 15, 15, 6, 8, 2, 8, 15, 15, 2, 8, 2, 2, 2, 15, 15, 6, 6, 2, 6, 8, 15, 15, 2, 2, 15, 15, 15, 15, 15, 2, 2, 15]
    private ANCHOR3A = StaticArray[3, 3, 15, 15, 8, 3, 15, 15, 8, 8, 6, 6, 6, 5, 3, 3, 3, 3, 8, 15, 3, 3, 6, 10, 5, 8, 8, 6, 8, 5, 15, 15, 8, 15, 3, 5, 6, 10, 8, 15, 15, 3, 15, 5, 15, 15, 15, 15, 3, 15, 5, 5, 5, 8, 5, 10, 5, 10, 8, 13, 15, 12, 3, 3]
    private ANCHOR3B = StaticArray[15, 8, 8, 3, 15, 15, 3, 8, 15, 15, 15, 15, 15, 15, 15, 8, 15, 8, 15, 3, 15, 8, 15, 8, 3, 15, 6, 10, 15, 15, 10, 8, 15, 3, 15, 10, 10, 8, 9, 10, 6, 15, 8, 15, 3, 6, 6, 8, 15, 3, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 3, 15, 15, 8]

    # Decodes one 16-byte block into 16 RGBA8 texels. Reserved modes (a
    # zero first byte) decode to transparent black.
    def self.decode_block(block : Bytes, texels : Bytes) : Nil
      bits = 0_u128
      16.times { |index| bits |= block[index].to_u128 << (index * 8) }
      mode = (0...8).find { |index| (bits >> index) & 1 == 1 }
      unless mode
        texels.fill(0_u8)
        return
      end
      reader = Bits.new(bits, mode + 1)
      spec = MODES[mode]
      subsets = spec[0]
      partition = reader.read(spec[1])
      rotation = reader.read(spec[2])
      selection = reader.read(spec[3])
      endpoints = read_endpoints(reader, spec)
      primary, secondary = read_indices(reader, spec, partition)
      index_bits, second_bits = spec[8], spec[9]
      16.times do |texel|
        color_weight = weight(index_bits, primary[texel])
        alpha_weight = color_weight
        if second_bits > 0
          other = weight(second_bits, secondary[texel])
          selection == 1 ? (color_weight = other) : (alpha_weight = other)
        end
        low = subset(texel, subsets, partition) * 8
        4.times do |channel|
          w = channel == 3 ? alpha_weight : color_weight
          texels[texel * 4 + channel] = (((64 - w) * endpoints[low + channel] + w * endpoints[low + 4 + channel] + 32) >> 6).to_u8
        end
        rotate(texels, texel * 4, rotation)
      end
    end

    # Reads every endpoint (RGBA, up to six) with its p-bits and expands
    # them to 8 bits; endpoints without alpha are opaque.
    private def self.read_endpoints(reader : Bits, spec : StaticArray(Int32, 10)) : StaticArray(Int32, 24)
      count = spec[0] * 2
      color_bits, alpha_bits = spec[4], spec[5]
      endpoints = StaticArray(Int32, 24).new(0)
      3.times do |channel|
        count.times { |endpoint| endpoints[endpoint * 4 + channel] = reader.read(color_bits) }
      end
      count.times { |endpoint| endpoints[endpoint * 4 + 3] = reader.read(alpha_bits) }
      pbits = StaticArray(Int32, 6).new(-1)
      if spec[6] > 0
        count.times { |endpoint| pbits[endpoint] = reader.read(1) }
      elsif spec[7] > 0
        spec[0].times { |subset| pbits[subset * 2] = pbits[subset * 2 + 1] = reader.read(1) }
      end
      count.times do |endpoint|
        4.times do |channel|
          width = channel == 3 ? alpha_bits : color_bits
          at = endpoint * 4 + channel
          endpoints[at] = width == 0 ? 255 : expand(endpoints[at], width, pbits[endpoint])
        end
      end
      endpoints
    end

    # *value* of *width* bits, extended by p-bit *pbit* (unless it is -1),
    # widened to 8 bits by repeating its top bits.
    private def self.expand(value : Int32, width : Int32, pbit : Int32) : Int32
      if pbit >= 0
        value = (value << 1) | pbit
        width += 1
      end
      (value << (8 - width)) | (value >> (2 * width - 8))
    end

    # The primary and secondary index of each texel; anchor texels store
    # one bit less.
    private def self.read_indices(reader : Bits, spec : StaticArray(Int32, 10), partition : Int32) : Tuple(StaticArray(Int32, 16), StaticArray(Int32, 16))
      index_bits, second_bits = spec[8], spec[9]
      primary = StaticArray(Int32, 16).new { |texel| reader.read(anchor?(texel, spec[0], partition) ? index_bits - 1 : index_bits) }
      secondary = StaticArray(Int32, 16).new(0)
      if second_bits > 0
        16.times { |texel| secondary[texel] = reader.read(texel == 0 ? second_bits - 1 : second_bits) }
      end
      {primary, secondary}
    end

    private def self.rotate(texels : Bytes, at : Int32, rotation : Int32) : Nil
      return if rotation == 0
      other = at + rotation - 1
      texels[other], texels[at + 3] = texels[at + 3], texels[other]
    end

    private def self.weight(bits : Int32, index : Int32) : Int32
      case bits
      when 2 then WEIGHTS2[index]
      when 3 then WEIGHTS3[index]
      else        WEIGHTS4[index]
      end
    end

    private def self.subset(texel : Int32, subsets : Int32, partition : Int32) : Int32
      case subsets
      when 2 then ((PARTITIONS2[partition] >> texel) & 1).to_i32
      when 3 then ((PARTITIONS3[partition] >> (texel * 2)) & 3).to_i32
      else        0
      end
    end

    private def self.anchor?(texel : Int32, subsets : Int32, partition : Int32) : Bool
      return true if texel == 0
      case subsets
      when 2 then texel == ANCHOR2[partition]
      when 3 then texel == ANCHOR3A[partition] || texel == ANCHOR3B[partition]
      else        false
      end
    end

    # Reads little-endian bit fields from a 128-bit block.
    private class Bits
      def initialize(@bits : UInt128, @position : Int32)
      end

      def read(count : Int32) : Int32
        return 0 if count == 0
        value = ((@bits >> @position) & ((1_u128 << count) - 1)).to_i32
        @position += count
        value
      end
    end
  end
end
