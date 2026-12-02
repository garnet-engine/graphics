require "./open_exr"

module Garnet::Graphics
  module OpenEXR
    # Decompresses OpenEXR `PIZ` chunks: a value-range bitmap and lookup
    # table, a 16-bit canonical Huffman code with run lengths, and a 2D Haar
    # wavelet per channel. Ported from the OpenEXR reference decoder (via
    # tinyexr, BSD-3-Clause, Copyright Industrial Light & Magic).
    module PIZ
      private USHORT_RANGE = 1 << 16
      private BITMAP_SIZE  = USHORT_RANGE >> 3
      private ENCODE_SIZE  = USHORT_RANGE + 1
      private FAST_BITS    = 14
      private SHORT_RUN    = 59
      private LONG_RUN     = 63
      private SHORTEST_RUN = 2 + LONG_RUN - SHORT_RUN

      # Decompresses one chunk of *lines* scanlines to *expected* bytes.
      # *channels* lists each channel's {16-bit words per pixel, width}.
      def self.decompress(data : Bytes, expected : Int32, channels : Array(Tuple(Int32, Int32)), lines : Int32) : Bytes
        raise IO::Error.new("Truncated EXR PIZ chunk") if data.size < 4
        min_nonzero = IO::ByteFormat::LittleEndian.decode(UInt16, data[0, 2]).to_i32
        max_nonzero = IO::ByteFormat::LittleEndian.decode(UInt16, data[2, 2]).to_i32
        raise IO::Error.new("Invalid EXR PIZ bitmap range") if max_nonzero >= BITMAP_SIZE
        bitmap = Bytes.new(BITMAP_SIZE)
        position = 4
        if min_nonzero <= max_nonzero
          size = max_nonzero - min_nonzero + 1
          bitmap[min_nonzero, size].copy_from(data[position, size])
          position += size
        elsif !(min_nonzero == BITMAP_SIZE - 1 && max_nonzero == 0)
          raise IO::Error.new("Invalid EXR PIZ bitmap range")
        end
        lut, max_value = reverse_lut(bitmap)
        length = IO::ByteFormat::LittleEndian.decode(Int32, data[position, 4])
        position += 4
        raise IO::Error.new("Truncated EXR PIZ Huffman data") if length < 0 || position + length > data.size
        words = huffman_decode(data[position, length], expected // 2)
        start = 0
        channels.each do |(size, width)|
          size.times { |word| wavelet_decode(words, start + word, width, size, lines, width * size, max_value) }
          start += width * lines * size
        end
        words.map! { |word| lut[word] }
        output = Bytes.new(expected)
        cursors = [] of Int32
        start = 0
        channels.each do |(size, width)|
          cursors << start
          start += width * lines * size
        end
        target = 0
        lines.times do
          channels.each_with_index do |(size, width), index|
            (width * size).times do |offset|
              IO::ByteFormat::LittleEndian.encode(words[cursors[index] + offset], output[target, 2])
              target += 2
            end
            cursors[index] += width * size
          end
        end
        output
      end

      # The table from compacted values back to the original 16-bit values,
      # and the largest compacted value.
      private def self.reverse_lut(bitmap : Bytes) : Tuple(Array(UInt16), Int32)
        lut = Array(UInt16).new(USHORT_RANGE, 0_u16)
        k = 0
        USHORT_RANGE.times do |value|
          if value == 0 || bitmap[value >> 3] & (1 << (value & 7)) != 0
            lut[k] = value.to_u16
            k += 1
          end
        end
        {lut, k - 1}
      end

      # Reads bits most significant first; zeros past the end.
      private class BitReader
        getter position = 0_i64

        def initialize(@data : Bytes)
        end

        def peek(count : Int32) : Int64
          value = 0_i64
          count.times do |index|
            bit = @position + index
            byte = bit >> 3
            value = (value << 1) | (byte < @data.size ? (@data[byte] >> (7 - (bit & 7))) & 1 : 0)
          end
          value
        end

        def read(count : Int32) : Int32
          value = peek(count).to_i32
          @position += count
          value
        end

        def bytes_used : Int32
          ((@position + 7) >> 3).to_i32
        end
      end

      private def self.huffman_decode(data : Bytes, count : Int32) : Array(UInt16)
        raise IO::Error.new("Truncated EXR PIZ Huffman header") if data.size < 20
        min_index = IO::ByteFormat::LittleEndian.decode(UInt32, data[0, 4]).to_i64
        max_index = IO::ByteFormat::LittleEndian.decode(UInt32, data[4, 4]).to_i64
        bit_count = IO::ByteFormat::LittleEndian.decode(UInt32, data[12, 4]).to_i64
        raise IO::Error.new("Invalid EXR PIZ Huffman range") unless min_index < ENCODE_SIZE && max_index < ENCODE_SIZE
        table = BitReader.new(data[20, data.size - 20])
        lengths = unpack_lengths(table, min_index.to_i32, max_index.to_i32)
        payload = data[20 + table.bytes_used, data.size - 20 - table.bytes_used]
        raise IO::Error.new("Truncated EXR PIZ Huffman payload") if bit_count > payload.size.to_i64 * 8
        Decoder.new(lengths, max_index.to_i32).decode(payload, bit_count, count)
      end

      # Code lengths per symbol, with zero-length runs expanded.
      private def self.unpack_lengths(reader : BitReader, min_index : Int32, max_index : Int32) : Array(Int32)
        lengths = Array(Int32).new(ENCODE_SIZE, 0)
        symbol = min_index
        while symbol <= max_index
          length = reader.read(6)
          if length >= SHORT_RUN
            run = length == LONG_RUN ? reader.read(8) + SHORTEST_RUN : length - SHORT_RUN + 2
            raise IO::Error.new("Invalid EXR PIZ code table") if symbol + run > max_index + 1
            symbol += run
          else
            lengths[symbol] = length
            symbol += 1
          end
        end
        lengths
      end

      # A canonical Huffman decoder: a lookup table for codes of up to
      # `FAST_BITS` bits and per-length code ranges for longer ones.
      private class Decoder
        @fast = Array(Int32).new(1 << FAST_BITS, -1)
        @first = Array(Int64).new(59, 0_i64)
        @counts = Array(Int32).new(59, 0)
        @symbols = Array(Array(Int32)).new(59) { [] of Int32 }

        def initialize(lengths : Array(Int32), @run_code : Int32)
          next_code = Array(Int64).new(59, 0_i64)
          lengths.each { |length| next_code[length] += 1 if length > 0 }
          code = 0_i64
          58.downto(1) do |length|
            following = (code + next_code[length]) >> 1
            next_code[length] = code
            code = following
          end
          @first = next_code.dup
          lengths.each_with_index do |length, symbol|
            next if length == 0
            assigned = next_code[length]
            next_code[length] += 1
            @counts[length] += 1
            @symbols[length] << symbol
            raise IO::Error.new("Invalid EXR PIZ code") if assigned >> length != 0
            if length <= FAST_BITS
              base = (assigned << (FAST_BITS - length)).to_i32
              (1 << (FAST_BITS - length)).times { |offset| @fast[base + offset] = (symbol << 6) | length }
            end
          end
        end

        def decode(payload : Bytes, bit_count : Int64, count : Int32) : Array(UInt16)
          reader = BitReader.new(payload)
          output = Array(UInt16).new(count, 0_u16)
          written = 0
          while reader.position < bit_count
            symbol = next_symbol(reader, bit_count)
            if symbol == @run_code
              raise IO::Error.new("EXR PIZ run without a previous value") if written == 0
              run = reader.read(8)
              raise IO::Error.new("EXR PIZ run overflows its chunk") if written + run > count
              run.times { output[written] = output[written - 1]; written += 1 }
            else
              raise IO::Error.new("EXR PIZ data overflows its chunk") if written >= count
              output[written] = symbol.to_u16
              written += 1
            end
          end
          raise IO::Error.new("EXR PIZ chunk holds #{written} values, expected #{count}") unless written == count
          output
        end

        private def next_symbol(reader : BitReader, bit_count : Int64) : Int32
          entry = @fast[reader.peek(FAST_BITS)]
          if entry >= 0
            reader.read(entry & 63)
            return entry >> 6
          end
          length = FAST_BITS
          while length < 58
            length += 1
            code = reader.peek(length)
            offset = code - @first[length]
            if @counts[length] > 0 && 0 <= offset < @counts[length]
              reader.read(length)
              return @symbols[length][offset]
            end
          end
          raise IO::Error.new("Invalid EXR PIZ code at bit #{reader.position} of #{bit_count}")
        end
      end

      # Inverts the 2D Haar wavelet applied to one channel word in place.
      private def self.wavelet_decode(buffer : Array(UInt16), base : Int32, nx : Int32, ox : Int32, ny : Int32, oy : Int32, max_value : Int32) : Nil
        narrow = max_value < (1 << 14)
        n = {nx, ny}.min
        p = 1
        while p <= n
          p <<= 1
        end
        p >>= 1
        p2 = p
        p >>= 1
        while p >= 1
          py = base
          ey = base + oy * (ny - p2)
          oy1, oy2, ox1, ox2 = oy * p, oy * p2, ox * p, ox * p2
          while py <= ey
            px = py
            ex = py + ox * (nx - p2)
            while px <= ex
              p01, p10 = px + ox1, px + oy1
              p11 = p10 + ox1
              i00, i10 = pair(buffer[px], buffer[p10], narrow)
              i01, i11 = pair(buffer[p01], buffer[p11], narrow)
              buffer[px], buffer[p01] = pair(i00, i01, narrow)
              buffer[p10], buffer[p11] = pair(i10, i11, narrow)
              px += ox2
            end
            if nx & p != 0
              p10 = px + oy1
              buffer[px], buffer[p10] = pair(buffer[px], buffer[p10], narrow)
            end
            py += oy2
          end
          if ny & p != 0
            px = py
            ex = py + ox * (nx - p2)
            while px <= ex
              p01 = px + ox1
              buffer[px], buffer[p01] = pair(buffer[px], buffer[p01], narrow)
              px += ox2
            end
          end
          p2 = p
          p >>= 1
        end
      end

      # One inverse wavelet step: the low and high values back to a pair.
      private def self.pair(low : UInt16, high : UInt16, narrow : Bool) : Tuple(UInt16, UInt16)
        if narrow
          l = low.to_i16!.to_i32
          h = high.to_i16!.to_i32
          a = l + (h & 1) + (h >> 1)
          {a.to_u16!, (a - h).to_u16!}
        else
          m = low.to_i32
          d = high.to_i32
          b = (m - (d >> 1)) & 0xFFFF
          a = (d + b - 0x8000) & 0xFFFF
          {a.to_u16, b.to_u16}
        end
      end
    end
  end
end
