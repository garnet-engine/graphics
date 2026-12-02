module Garnet::Graphics
  # A CPU decoder for ASTC LDR blocks (2D, any block footprint), for
  # devices that cannot sample ASTC (`TextureData#decoded`).
  #
  # It follows the Khronos Data Format specification's ASTC chapter and
  # decodes to 8 bits per channel the way the `decode_unorm8` mode does:
  # endpoints are expanded to 16 bits (sRGB ones as `c << 8 | 0x80`),
  # interpolated by the 0 to 64 weight and truncated to their top 8 bits.
  # Blocks that are malformed, reserved or use HDR endpoint modes decode
  # to the error color, opaque magenta.
  module ASTC
    ERROR_COLOR = StaticArray[255_u8, 0_u8, 255_u8, 255_u8]

    # Decodes a *width* by *height* level of *block_width* by *block_height*
    # blocks to tightly packed RGBA8. *srgb* selects the sRGB endpoint
    # expansion that `ASTC_*_SRGB_BLOCK` formats use.
    def self.decode(data : Bytes, width : Int32, height : Int32, block_width : Int32, block_height : Int32, srgb : Bool) : Bytes
      blocks_x = (width + block_width - 1) // block_width
      blocks_y = (height + block_height - 1) // block_height
      raise ArgumentError.new("ASTC level size mismatch") unless data.size == blocks_x * blocks_y * 16
      output = Bytes.new(width * height * 4)
      texels = Bytes.new(block_width * block_height * 4)
      decoder = BlockDecoder.new(block_width, block_height, srgb)
      blocks_y.times do |block_y|
        blocks_x.times do |block_x|
          decoder.decode(data[(block_y * blocks_x + block_x) * 16, 16], texels)
          rows = {block_height, height - block_y * block_height}.min
          columns = {block_width, width - block_x * block_width}.min
          rows.times do |row|
            target = ((block_y * block_height + row) * width + block_x * block_width) * 4
            output[target, columns * 4].copy_from(texels[row * block_width * 4, columns * 4])
          end
        end
      end
      output
    end

    # Quantization levels of the integer sequence encoding, by quant mode:
    # {trits, quints, bits}.
    private ENCODINGS = StaticArray[
      {0, 0, 1}, {1, 0, 0}, {0, 0, 2}, {0, 1, 0}, {1, 0, 1}, {0, 0, 3}, {0, 1, 1},
      {1, 0, 2}, {0, 0, 4}, {0, 1, 2}, {1, 0, 3}, {0, 0, 5}, {0, 1, 3}, {1, 0, 4},
      {0, 0, 6}, {0, 1, 4}, {1, 0, 5}, {0, 0, 7}, {0, 1, 5}, {1, 0, 6}, {0, 0, 8},
    ]

    # The number of bits *count* values take in quant mode *mode*.
    def self.sequence_bits(count : Int32, mode : Int32) : Int32
      trits, quints, bits = ENCODINGS[mode]
      total = count * bits
      total += (8 * count + 4) // 5 if trits > 0
      total += (7 * count + 2) // 3 if quints > 0
      total
    end

    # Decodes *count* integer-sequence-encoded values in quant *mode* from
    # *bits*, starting at bit *start*. Bits past the sequence read as zero.
    def self.decode_sequence(bits : UInt128, start : Int32, count : Int32, mode : Int32) : Array(Int32)
      trits, quints, width = ENCODINGS[mode]
      limit = start + sequence_bits(count, mode)
      reader = SequenceReader.new(bits, start, limit)
      values = Array(Int32).new(count, 0)
      if trits > 0
        (0...count).step(5) do |first|
          low = StaticArray(Int32, 5).new(0)
          packed = 0
          {2, 2, 1, 2, 1}.each_with_index do |trit_bits, index|
            low[index] = reader.read(width)
            packed |= reader.read(trit_bits) << {0, 2, 4, 5, 7}[index]
          end
          decoded = unpack_trits(packed)
          5.times { |index| values[first + index] = (decoded[index] << width) | low[index] if first + index < count }
        end
      elsif quints > 0
        (0...count).step(3) do |first|
          low = StaticArray(Int32, 3).new(0)
          packed = 0
          {3, 2, 2}.each_with_index do |quint_bits, index|
            low[index] = reader.read(width)
            packed |= reader.read(quint_bits) << {0, 3, 5}[index]
          end
          decoded = unpack_quints(packed)
          3.times { |index| values[first + index] = (decoded[index] << width) | low[index] if first + index < count }
        end
      else
        count.times { |index| values[index] = reader.read(width) }
      end
      values
    end

    private def self.bit(value : Int32, index : Int32) : Int32
      (value >> index) & 1
    end

    private def self.field(value : Int32, high : Int32, low : Int32) : Int32
      (value >> low) & ((1 << (high - low + 1)) - 1)
    end

    # The five trits packed in the 8 bits *packed*.
    private def self.unpack_trits(packed : Int32) : StaticArray(Int32, 5)
      if field(packed, 4, 2) == 7
        c = (field(packed, 7, 5) << 2) | field(packed, 1, 0)
        t4 = t3 = 2
      else
        c = field(packed, 4, 0)
        if field(packed, 6, 5) == 3
          t4 = 2
          t3 = bit(packed, 7)
        else
          t4 = bit(packed, 7)
          t3 = field(packed, 6, 5)
        end
      end
      if field(c, 1, 0) == 3
        t2 = 2
        t1 = bit(c, 4)
        t0 = (bit(c, 3) << 1) | (bit(c, 2) & (1 - bit(c, 3)))
      elsif field(c, 3, 2) == 3
        t2 = t1 = 2
        t0 = field(c, 1, 0)
      else
        t2 = bit(c, 4)
        t1 = field(c, 3, 2)
        t0 = (bit(c, 1) << 1) | (bit(c, 0) & (1 - bit(c, 1)))
      end
      StaticArray[t0, t1, t2, t3, t4]
    end

    # The three quints packed in the 7 bits *packed*.
    private def self.unpack_quints(packed : Int32) : StaticArray(Int32, 3)
      if field(packed, 2, 1) == 3 && field(packed, 6, 5) == 0
        q2 = (bit(packed, 0) << 2) | ((bit(packed, 4) & (1 - bit(packed, 0))) << 1) | (bit(packed, 3) & (1 - bit(packed, 0)))
        q1 = q0 = 4
      else
        if field(packed, 2, 1) == 3
          q2 = 4
          c = (field(packed, 4, 3) << 3) | ((3 - field(packed, 6, 5)) << 1) | bit(packed, 0)
        else
          q2 = field(packed, 6, 5)
          c = field(packed, 4, 0)
        end
        if field(c, 2, 0) == 5
          q1 = 4
          q0 = field(c, 4, 3)
        else
          q1 = field(c, 4, 3)
          q0 = field(c, 2, 0)
        end
      end
      StaticArray[q0, q1, q2]
    end

    # Unquantization terms by trit/quint bit count: the B bit pattern and C.
    private COLOR_TRITS   = StaticArray[{"", 0}, {"000000000", 204}, {"b000b0bb0", 93}, {"cb000cbcb", 44}, {"dcb000dcb", 22}, {"edcb000ed", 11}, {"fedcb000f", 5}]
    private COLOR_QUINTS  = StaticArray[{"", 0}, {"000000000", 113}, {"b0000bb00", 54}, {"cb0000cbc", 26}, {"dcb0000dc", 13}, {"edcb0000e", 6}]
    private WEIGHT_TRITS  = StaticArray[{"", 0}, {"0000000", 50}, {"b000b0b", 23}, {"cb000cb", 11}]
    private WEIGHT_QUINTS = StaticArray[{"", 0}, {"0000000", 28}, {"b0000b0", 13}]

    # Unquantizes color endpoint value *value* of quant *mode* to 0..255.
    def self.unquantize_color(value : Int32, mode : Int32) : Int32
      trits, quints, bits = ENCODINGS[mode]
      return replicate(value, bits, 8) if trits == 0 && quints == 0
      pattern, c = trits > 0 ? COLOR_TRITS[bits] : COLOR_QUINTS[bits]
      m = value & ((1 << bits) - 1)
      a = m.odd? ? 0x1FF : 0
      t = ((value >> bits) * c + expand_pattern(pattern, m)) ^ a
      (a & 0x80) | (t >> 2)
    end

    # Unquantizes weight *value* of quant *mode* (0 to 11) to 0..64.
    def self.unquantize_weight(value : Int32, mode : Int32) : Int32
      trits, quints, bits = ENCODINGS[mode]
      if bits == 0
        return trits > 0 ? value * 32 : value * 16
      end
      result = if trits == 0 && quints == 0
                 replicate(value, bits, 6)
               else
                 pattern, c = trits > 0 ? WEIGHT_TRITS[bits] : WEIGHT_QUINTS[bits]
                 m = value & ((1 << bits) - 1)
                 a = m.odd? ? 0x7F : 0
                 t = ((value >> bits) * c + expand_pattern(pattern, m)) ^ a
                 (a & 0x20) | (t >> 2)
               end
      result > 32 ? result + 1 : result
    end

    # Builds the B term of unquantization from a pattern of `0` and the
    # letters b to f, which stand for bits 1 to 5 of *m*, most significant
    # character first.
    private def self.expand_pattern(pattern : String, m : Int32) : Int32
      result = 0
      pattern.each_char do |char|
        result <<= 1
        result |= (m >> (char.ord - 'a'.ord)) & 1 unless char == '0'
      end
      result
    end

    # *value* of *bits* bits widened to *target* bits by repeating its bits.
    private def self.replicate(value : Int32, bits : Int32, target : Int32) : Int32
      return 0 if bits == 0
      result = 0
      filled = 0
      while filled < target
        result = (result << bits) | value
        filled += bits
      end
      result >> (filled - target)
    end

    # Reads bits [start, limit) of a block, zero past the limit.
    private struct SequenceReader
      def initialize(@bits : UInt128, @position : Int32, @limit : Int32)
      end

      def read(count : Int32) : Int32
        value = 0
        count.times do |index|
          if @position < @limit && @position < 128
            value |= ((@bits >> @position) & 1).to_i32 << index
          end
          @position += 1
        end
        value
      end
    end

    # The partition (0 to *count* - 1) texel (*x*, *y*) of a block belongs
    # to, from the specification's partition hash.
    def self.select_partition(seed : Int32, x : Int32, y : Int32, count : Int32, small : Bool) : Int32
      return 0 if count == 1
      if small
        x <<= 1
        y <<= 1
      end
      seed += (count - 1) * 1024
      rnum = hash52(seed.to_u32)
      seeds = partition_seeds(rnum, seed, count)
      r = rnum.to_i64
      a = ((r >> 14) + seeds[0] * x + seeds[1] * y) & 0x3F
      b = ((r >> 10) + seeds[2] * x + seeds[3] * y) & 0x3F
      c = count < 3 ? 0_i64 : ((r >> 6) + seeds[4] * x + seeds[5] * y) & 0x3F
      d = count < 4 ? 0_i64 : ((r >> 2) + seeds[6] * x + seeds[7] * y) & 0x3F
      largest(a, b, c, d)
    end

    # The eight squared and shifted 4-bit seeds the partition hash weighs
    # x and y by (the 2D decoder never needs the z seeds).
    private def self.partition_seeds(rnum : UInt32, seed : Int32, count : Int32) : StaticArray(Int32, 8)
      if seed & 1 == 1
        sh1 = seed & 2 != 0 ? 4 : 5
        sh2 = count == 3 ? 6 : 5
      else
        sh1 = count == 3 ? 6 : 5
        sh2 = seed & 2 != 0 ? 4 : 5
      end
      StaticArray(Int32, 8).new do |index|
        nibble = ((rnum >> (index * 4)) & 0xF).to_i32
        (nibble * nibble) >> (index.even? ? sh1 : sh2)
      end
    end

    # The index of the largest of four values, the first on ties.
    private def self.largest(a : Int64, b : Int64, c : Int64, d : Int64) : Int32
      return 0 if a >= b && a >= c && a >= d
      return 1 if b >= c && b >= d
      c >= d ? 2 : 3
    end

    private def self.hash52(input : UInt32) : UInt32
      value = input
      value ^= value >> 15
      value = value &* 0xEEDE0891_u32
      value ^= value >> 5
      value = value &+ (value << 16)
      value ^= value >> 7
      value ^= value >> 3
      value ^= value << 6
      value ^= value >> 17
      value
    end

    # The decoded weight grid and endpoint layout of one block mode.
    private record BlockMode, grid_width : Int32, grid_height : Int32, dual_plane : Bool, quant : Int32, weight_bits : Int32

    # Decodes the 11-bit block mode, or nil for reserved and invalid modes.
    def self.block_mode(mode : Int32) : BlockMode?
      high = (mode >> 9) & 1
      dual = (mode >> 10) & 1
      if mode & 3 != 0
        quant = ((mode >> 4) & 1) | ((mode & 3) << 1)
        width, height = grid_with_low_quant_bits(mode)
      else
        quant = ((mode >> 4) & 1) | (((mode >> 2) & 3) << 1)
        return if (mode >> 2) & 3 == 0
        width, height = grid_with_high_quant_bits(mode) || return
        dual = high = 0 if (mode >> 7) & 3 == 2
      end
      count = width * height * (dual + 1)
      quant_mode = quant - 2 + 6 * high
      bits = sequence_bits(count, quant_mode)
      return unless count <= 64 && 24 <= bits <= 96
      BlockMode.new(width, height, dual == 1, quant_mode, bits)
    end

    # The weight grid of a block mode whose low two bits hold quant bits.
    private def self.grid_with_low_quant_bits(mode : Int32) : Tuple(Int32, Int32)
      a = (mode >> 5) & 3
      b = (mode >> 7) & 3
      case (mode >> 2) & 3
      when 0 then {b + 4, a + 2}
      when 1 then {b + 8, a + 2}
      when 2 then {a + 2, b + 8}
      else        mode & 0x100 != 0 ? {(b & 1) + 2, a + 2} : {a + 2, (b & 1) + 6}
      end
    end

    # The weight grid of a block mode whose bits 2 and 3 hold quant bits,
    # or nil for the reserved layouts.
    private def self.grid_with_high_quant_bits(mode : Int32) : Tuple(Int32, Int32)?
      a = (mode >> 5) & 3
      case (mode >> 7) & 3
      when 0 then {12, a + 2}
      when 1 then {a + 2, 12}
      when 2 then {a + 6, ((mode >> 9) & 3) + 6}
      else
        return {6, 10} if a == 0
        a == 1 ? {10, 6} : nil
      end
    end

    # Decodes single blocks of one footprint.
    class BlockDecoder
      @texel_count : Int32
      @weights = Array(Int32).new(64, 0)
      @plane0 = Array(Int32).new(144, 0)
      @plane1 = Array(Int32).new(144, 0)

      def initialize(@block_width : Int32, @block_height : Int32, @srgb : Bool)
        raise ArgumentError.new("Unsupported ASTC block #{block_width}x#{block_height}") unless TextureFormat.astc?(block_width, block_height)
        @texel_count = block_width * block_height
      end

      # Decodes the 16-byte *block* into RGBA8 *texels*, row by row.
      def decode(block : Bytes, texels : Bytes) : Nil
        bits = 0_u128
        16.times { |index| bits |= block[index].to_u128 << (index * 8) }
        decode_bits(bits, texels) || fill_error(texels)
      end

      private def fill_error(texels : Bytes) : Nil
        @texel_count.times { |index| texels[index * 4, 4].copy_from(ERROR_COLOR.to_slice) }
      end

      private def decode_bits(bits : UInt128, texels : Bytes) : Bool
        mode_bits = (bits & 0x7FF).to_i32
        return void_extent(bits, texels) if mode_bits & 0x1FF == 0x1FC
        mode = ASTC.block_mode(mode_bits) || return false
        return false if mode.grid_width > @block_width || mode.grid_height > @block_height
        partitions = ((bits >> 11) & 3).to_i32 + 1
        return false if mode.dual_plane && partitions == 4
        formats, extra_bits = color_formats(bits, partitions, 128 - mode.weight_bits)
        below_weights = 128 - mode.weight_bits - extra_bits
        endpoints = decode_endpoints(bits, mode, partitions, formats, extra_bits) || return false
        plane_channel = mode.dual_plane ? ((bits >> (below_weights - 2)) & 3).to_i32 : -1
        decode_weights(bits, mode)
        seed = partitions == 1 ? 0 : ((bits >> 13) & 0x3FF).to_i32
        small = @texel_count < 31
        @block_height.times do |y|
          @block_width.times do |x|
            texel = y * @block_width + x
            pair = endpoints[ASTC.select_partition(seed, x, y, partitions, small)]
            4.times do |channel|
              weight = channel == plane_channel ? @plane1[texel] : @plane0[texel]
              texels[texel * 4 + channel] = interpolate(pair[channel], pair[channel + 4], weight)
            end
          end
        end
        true
      end

      # Each partition's color endpoint mode and the number of mode bits
      # stored below the weights.
      private def color_formats(bits : UInt128, partitions : Int32, below_weights : Int32) : Tuple(StaticArray(Int32, 4), Int32)
        formats = StaticArray(Int32, 4).new(0)
        if partitions == 1
          formats[0] = ((bits >> 13) & 0xF).to_i32
          return {formats, 0}
        end
        extra_bits = 3 * partitions - 4
        high = ((bits >> (below_weights - extra_bits)) & ((1_u128 << extra_bits) - 1)).to_i32
        encoded = ((bits >> 23) & 0x3F).to_i32 | (high << 6)
        base = encoded & 3
        if base == 0
          partitions.times { |index| formats[index] = (encoded >> 2) & 0xF }
          return {formats, 0}
        end
        partitions.times do |index|
          formats[index] = ((((encoded >> (2 + index)) & 1) + base - 1) << 2) |
                           ((encoded >> (2 + partitions + index * 2)) & 3)
        end
        {formats, extra_bits}
      end

      # Reads, unquantizes and decodes every partition's endpoint pair, or
      # nil when the block's color data is invalid or HDR.
      private def decode_endpoints(bits : UInt128, mode : BlockMode, partitions : Int32,
                                   formats : StaticArray(Int32, 4), extra_bits : Int32) : Array(StaticArray(Int32, 8))?
        integers = (0...partitions).sum { |index| ((formats[index] >> 2) + 1) * 2 }
        return if integers > 18
        color_bits = (partitions == 1 ? 111 : 99) - mode.weight_bits - extra_bits - (mode.dual_plane ? 2 : 0)
        color_quant = (4..20).reverse_each.find { |quant| ASTC.sequence_bits(integers, quant) <= color_bits } || return
        values = ASTC.decode_sequence(bits, partitions == 1 ? 17 : 29, integers, color_quant)
        values.map! { |value| ASTC.unquantize_color(value, color_quant) }
        offset = 0
        Array(StaticArray(Int32, 8)).new(partitions) do |index|
          pair = Endpoints.decode(formats[index], values, offset) || return
          offset += ((formats[index] >> 2) + 1) * 2
          pair
        end
      end

      private def interpolate(low : Int32, high : Int32, weight : Int32) : UInt8
        if @srgb
          low = (low << 8) | 0x80
          high = (high << 8) | 0x80
        else
          low = (low << 8) | low
          high = (high << 8) | high
        end
        ((low * (64 - weight) + high * weight + 32) >> 6 >> 8).to_u8
      end

      # Reads the weight grid (stored bit-reversed from the top of the
      # block), unquantizes it and infills it to one weight per texel.
      private def decode_weights(bits : UInt128, mode : BlockMode) : Nil
        reversed = reverse(bits)
        planes = mode.dual_plane ? 2 : 1
        count = mode.grid_width * mode.grid_height * planes
        raw = ASTC.decode_sequence(reversed, 0, count, mode.quant)
        count.times { |index| @weights[index] = ASTC.unquantize_weight(raw[index], mode.quant) }
        infill(mode, planes, 0, @plane0)
        infill(mode, planes, 1, @plane1) if mode.dual_plane
      end

      private def infill(mode : BlockMode, planes : Int32, plane : Int32, output : Array(Int32)) : Nil
        grid_width, grid_height = mode.grid_width, mode.grid_height
        ds = (1024 + @block_width // 2) // (@block_width - 1)
        dt = (1024 + @block_height // 2) // (@block_height - 1)
        @block_height.times do |row|
          @block_width.times do |column|
            gs = (ds * column * (grid_width - 1) + 32) >> 6
            gt = (dt * row * (grid_height - 1) + 32) >> 6
            js, fs = gs >> 4, gs & 0xF
            jt, ft = gt >> 4, gt & 0xF
            w11 = (fs * ft + 8) >> 4
            w10 = ft - w11
            w01 = fs - w11
            w00 = 16 - fs - ft + w11
            v0 = js + jt * grid_width
            p00 = grid_weight(v0, planes, plane, grid_width, grid_height)
            p01 = grid_weight(v0 + 1, planes, plane, grid_width, grid_height)
            p10 = grid_weight(v0 + grid_width, planes, plane, grid_width, grid_height)
            p11 = grid_weight(v0 + grid_width + 1, planes, plane, grid_width, grid_height)
            output[row * @block_width + column] = (p00 * w00 + p01 * w01 + p10 * w10 + p11 * w11 + 8) >> 4
          end
        end
      end

      private def grid_weight(index : Int32, planes : Int32, plane : Int32, grid_width : Int32, grid_height : Int32) : Int32
        return 0 if index >= grid_width * grid_height
        @weights[index * planes + plane]
      end

      private def reverse(bits : UInt128) : UInt128
        result = 0_u128
        value = bits
        128.times do
          result = (result << 1) | (value & 1)
          value >>= 1
        end
        result
      end

      # A void-extent block: one constant color for every texel.
      private def void_extent(bits : UInt128, texels : Bytes) : Bool
        return false if (bits >> 9) & 1 == 1 # HDR constant color
        color = StaticArray(UInt8, 4).new { |channel| ((bits >> (64 + channel * 16 + 8)) & 0xFF).to_u8 }
        @texel_count.times { |index| texels[index * 4, 4].copy_from(color.to_slice) }
        true
      end
    end

    # Color endpoint decoding for the LDR endpoint modes.
    module Endpoints
      # Decodes the endpoint pair of LDR *format* from unquantized *values*
      # starting at *offset*: low RGBA, then high RGBA, each 0 to 255. Nil
      # for the HDR formats (2, 3, 7, 11, 14 and 15).
      def self.decode(format : Int32, values : Array(Int32), offset : Int32) : StaticArray(Int32, 8)?
        v = values[offset, {8, values.size - offset}.min]
        pair = case format
               when 0 then {v[0], v[0], v[0], 255, v[1], v[1], v[1], 255}
               when 1
                 low = (v[0] >> 2) | (v[1] & 0xC0)
                 high = {low + (v[1] & 0x3F), 255}.min
                 {low, low, low, 255, high, high, high, 255}
               when 4 then {v[0], v[0], v[0], v[2], v[1], v[1], v[1], v[3]}
               when 5
                 b0, a0 = transfer(v[1], v[0])
                 b2, a2 = transfer(v[3], v[2])
                 {a0, a0, a0, a2, a0 + b0, a0 + b0, a0 + b0, a2 + b2}
               when 6
                 {(v[0] * v[3]) >> 8, (v[1] * v[3]) >> 8, (v[2] * v[3]) >> 8, 255, v[0], v[1], v[2], 255}
               when 8, 12 then direct(v, format == 12)
               when 9, 13 then offset_rgb(v, format == 13)
               when 10
                 {(v[0] * v[3]) >> 8, (v[1] * v[3]) >> 8, (v[2] * v[3]) >> 8, v[4], v[0], v[1], v[2], v[5]}
               else return
               end
        StaticArray(Int32, 8).new { |index| pair[index].clamp(0, 255) }
      end

      private alias Pair = Tuple(Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32)

      private def self.direct(v : Array(Int32), alpha : Bool) : Pair
        a0 = alpha ? v[6] : 255
        a1 = alpha ? v[7] : 255
        if v[1] + v[3] + v[5] >= v[0] + v[2] + v[4]
          {v[0], v[2], v[4], a0, v[1], v[3], v[5], a1}
        else
          join(contract(v[1], v[3], v[5], a1), contract(v[0], v[2], v[4], a0))
        end
      end

      private def self.offset_rgb(v : Array(Int32), alpha : Bool) : Pair
        b0, a0 = transfer(v[1], v[0])
        b1, a1 = transfer(v[3], v[2])
        b2, a2 = transfer(v[5], v[4])
        b3, a3 = alpha ? transfer(v[7], v[6]) : {0, 255}
        if b0 + b1 + b2 >= 0
          {a0, a1, a2, a3, a0 + b0, a1 + b1, a2 + b2, a3 + b3}
        else
          join(contract(a0 + b0, a1 + b1, a2 + b2, a3 + b3), contract(a0, a1, a2, a3))
        end
      end

      # The specification's bit_transfer_signed: moves the top bit of *a*
      # into *b* and makes *a* a signed 6-bit offset. Returns {a, b}.
      private def self.transfer(a : Int32, b : Int32) : Tuple(Int32, Int32)
        b = (b >> 1) | (a & 0x80)
        a = (a >> 1) & 0x3F
        a -= 0x40 if a & 0x20 != 0
        {a, b}
      end

      # The specification's blue_contract.
      private def self.contract(red : Int32, green : Int32, blue : Int32, alpha : Int32) : Tuple(Int32, Int32, Int32, Int32)
        {(red + blue) >> 1, (green + blue) >> 1, blue, alpha}
      end

      private def self.join(low : Tuple(Int32, Int32, Int32, Int32), high : Tuple(Int32, Int32, Int32, Int32)) : Pair
        {low[0], low[1], low[2], low[3], high[0], high[1], high[2], high[3]}
      end
    end
  end
end
