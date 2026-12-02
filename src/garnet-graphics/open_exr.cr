require "compress/zlib"
require "./texture_data"

module Garnet::Graphics
  # Reads single-part scanline OpenEXR (`.exr`) images into linear
  # `TextureFormat::RGBA16F` texels, for HDR environment maps.
  #
  # Supported: `HALF`, `FLOAT` and `UINT` channels; `NONE`, `RLE`, `ZIPS`,
  # `ZIP` and `PIZ` compression; the `R`, `G`, `B` and `A` channels of the
  # default layer (or of the first named layer, as in `diffuse.R`), or a
  # luminance `Y` channel copied to R, G and B. Missing alpha is 1. Pixels
  # outside the data window's intersection with the display window are
  # dropped; the image is the data window. Tiled, deep and multi-part files
  # and the lossy `PXR24`, `B44` and `DWA` codecs raise `IO::Error`.
  module OpenEXR
    MAGIC = Bytes[0x76, 0x2F, 0x31, 0x01]

    private LE = IO::ByteFormat::LittleEndian

    # Compression codes and the scanlines each chunk holds.
    private LINES_PER_CHUNK = {0 => 1, 1 => 1, 2 => 1, 3 => 16, 4 => 32}
    private NAMES           = {5 => "PXR24", 6 => "B44", 7 => "B44A", 8 => "DWAA", 9 => "DWAB"}

    # Whether *bytes* start with the OpenEXR magic number.
    def self.match?(bytes : Bytes) : Bool
      bytes.size >= 4 && bytes[0, 4] == MAGIC
    end

    # One channel of the channel list.
    private record Channel, name : String, type : Int32, x_sampling : Int32, y_sampling : Int32 do
      def bytes : Int32
        type == 1 ? 2 : 4
      end
    end

    # The parsed header: data window, channels and compression.
    private record Header, x_min : Int32, y_min : Int32, width : Int32, height : Int32,
      channels : Array(Channel), compression : Int32, table_offset : Int32

    # Reads the width and height of the image in *io*.
    def self.size(io : IO) : Tuple(Int32, Int32)
      header = parse_header(io.getb_to_end)
      {header.width, header.height}
    end

    # Reads the image in *io*. Raises `IO::Error` for malformed or
    # unsupported files.
    def self.read(io : IO) : TextureData
      bytes = io.getb_to_end
      header = parse_header(bytes)
      texels = Array(Float32).new(header.width.to_i64 * header.height * 4) { |index| index % 4 == 3 ? 1_f32 : 0_f32 }
      targets = channel_targets(header.channels)
      lines = LINES_PER_CHUNK[header.compression]
      chunks = (header.height + lines - 1) // lines
      chunks.times do |chunk|
        offset = LE.decode(UInt64, bytes[header.table_offset + chunk * 8, 8])
        raise IO::Error.new("EXR chunk #{chunk} lies outside the file") if offset + 8 > bytes.size
        y = LE.decode(Int32, bytes[offset, 4]) - header.y_min
        size = LE.decode(Int32, bytes[offset + 4, 4])
        raise IO::Error.new("EXR chunk #{chunk} is malformed") if size < 0 || offset + 8 + size > bytes.size || y < 0 || y >= header.height
        count = {lines, header.height - y}.min
        expected = count * header.width * header.channels.sum(&.bytes)
        raw = decompress(header, bytes[offset + 8, size], expected, count)
        scatter(header, raw, y, count, targets, texels)
      end
      TextureData.new(TextureFormat::RGBA16F, header.width, header.height, [HalfFloat.pack(texels)], color_space: ColorSpace::Linear)
    rescue error : IndexError | ArgumentError | OverflowError
      raise IO::Error.new("Invalid OpenEXR image: #{error.message}")
    end

    private def self.parse_header(bytes : Bytes) : Header
      raise IO::Error.new("Not an OpenEXR file") unless match?(bytes) && bytes.size >= 8
      flags = LE.decode(UInt32, bytes[4, 4])
      check_flags(flags)
      attributes, table_offset = read_attributes(bytes)
      channels = attributes["channels"]?.try { |(_, value)| parse_channels(value) } || [] of Channel
      compression = attributes["compression"]?.try { |(_, value)| value[0].to_i32 } || -1
      x_min, y_min, width, height = data_window(attributes["dataWindow"]?)
      raise IO::Error.new("EXR header lacks channels") if channels.empty?
      if channels.any? { |channel| channel.x_sampling != 1 || channel.y_sampling != 1 }
        raise IO::Error.new("Subsampled EXR channels are not supported")
      end
      unless LINES_PER_CHUNK.has_key?(compression)
        raise IO::Error.new("Unsupported EXR compression #{NAMES[compression]? || compression}; save it with ZIP, PIZ, RLE or no compression")
      end
      Header.new(x_min, y_min, width, height, channels, compression, table_offset)
    end

    private def self.check_flags(flags : UInt32) : Nil
      raise IO::Error.new("Unsupported OpenEXR version #{flags & 0xFF}") unless flags & 0xFF == 2
      raise IO::Error.new("Tiled OpenEXR images are not supported") if flags & 0x200 != 0
      raise IO::Error.new("Deep and multi-part OpenEXR images are not supported") if flags & 0x1800 != 0
    end

    # The header attributes by name ({type, value}) and the offset after
    # them, where the chunk offset table starts.
    private def self.read_attributes(bytes : Bytes) : Tuple(Hash(String, Tuple(String, Bytes)), Int32)
      attributes = {} of String => Tuple(String, Bytes)
      position = 8
      loop do
        name, position = read_string(bytes, position)
        return {attributes, position} if name.empty?
        type, position = read_string(bytes, position)
        size = LE.decode(Int32, bytes[position, 4])
        attributes[name] = {type, bytes[position + 4, size]}
        position += 4 + size
      end
    end

    # {x_min, y_min, width, height} of the `box2i` data window.
    private def self.data_window(attribute : Tuple(String, Bytes)?) : Tuple(Int32, Int32, Int32, Int32)
      type, value = attribute || raise IO::Error.new("EXR header lacks a dataWindow")
      raise IO::Error.new("EXR dataWindow must be a box2i") unless type == "box2i"
      x_min, y_min = LE.decode(Int32, value[0, 4]), LE.decode(Int32, value[4, 4])
      width = LE.decode(Int32, value[8, 4]) - x_min + 1
      height = LE.decode(Int32, value[12, 4]) - y_min + 1
      raise IO::Error.new("Invalid EXR data window") unless 0 < width <= 65536 && 0 < height <= 65536
      {x_min, y_min, width, height}
    end

    private def self.read_string(bytes : Bytes, position : Int32) : Tuple(String, Int32)
      finish = bytes.index(0_u8, position) || raise IO::Error.new("Unterminated EXR header string")
      {String.new(bytes[position, finish - position]), finish + 1}
    end

    private def self.parse_channels(value : Bytes) : Array(Channel)
      channels = [] of Channel
      position = 0
      while position < value.size && value[position] != 0
        name, position = read_string(value, position)
        type = LE.decode(Int32, value[position, 4])
        x_sampling = LE.decode(Int32, value[position + 8, 4])
        y_sampling = LE.decode(Int32, value[position + 12, 4])
        position += 16
        raise IO::Error.new("Unknown EXR pixel type #{type}") unless 0 <= type <= 2
        channels << Channel.new(name, type, x_sampling, y_sampling)
      end
      channels
    end

    # The RGBA components each channel name fills.
    private COMPONENTS = {"R" => [0], "G" => [1], "B" => [2], "A" => [3], "Y" => [0, 1, 2]}

    # For each channel in file order, the RGBA component(s) it fills.
    private def self.channel_targets(channels : Array(Channel)) : Array(Array(Int32))
      layers = channels.map { |channel| channel.name.rpartition('.')[0] }
      layer = layers.includes?("") ? "" : layers.min? || ""
      chosen = channels.map do |channel|
        prefix, _, suffix = channel.name.rpartition('.')
        prefix == layer ? COMPONENTS.fetch(suffix.upcase) { [] of Int32 } : [] of Int32
      end
      raise IO::Error.new("EXR image has no R, G, B or Y channel") if chosen.all?(&.empty?)
      # A Y channel only stands in for missing color channels.
      if chosen.any? { |targets| targets == [0] || targets == [1] || targets == [2] }
        chosen = chosen.map { |targets| targets.size == 3 ? [] of Int32 : targets }
      end
      chosen
    end

    private def self.decompress(header : Header, data : Bytes, expected : Int32, lines : Int32) : Bytes
      return data if data.size == expected # stored uncompressed when that is smaller
      raw = case header.compression
            when 0 then data
            when 1 then predict_and_interleave(run_length(data, expected))
            when 2, 3
              inflated = Compress::Zlib::Reader.open(IO::Memory.new(data), &.getb_to_end)
              predict_and_interleave(inflated)
            else
              OpenEXR::PIZ.decompress(data, expected, header.channels.map { |channel| {channel.bytes // 2, header.width} }, lines)
            end
      raise IO::Error.new("EXR chunk decompressed to #{raw.size} bytes, expected #{expected}") unless raw.size == expected
      raw
    rescue error : Compress::Deflate::Error | Compress::Zlib::Error
      raise IO::Error.new("Corrupt EXR zlib chunk: #{error.message}")
    end

    private def self.run_length(data : Bytes, expected : Int32) : Bytes
      output = IO::Memory.new(expected)
      position = 0
      while position < data.size
        count = data[position].to_i8!.to_i32
        position += 1
        if count < 0
          output.write(data[position, -count])
          position += -count
        else
          (count + 1).times { output.write_byte(data[position]) }
          position += 1
        end
      end
      output.to_slice
    end

    # Undoes the byte delta predictor, then the split of even and odd bytes.
    private def self.predict_and_interleave(data : Bytes) : Bytes
      (1...data.size).each { |index| data[index] = data[index - 1] &+ data[index] &- 128 }
      half = (data.size + 1) // 2
      output = Bytes.new(data.size)
      data.size.times do |index|
        output[index] = index.even? ? data[index // 2] : data[half + index // 2]
      end
      output
    end

    # Converts the scanlines of one chunk (each line holding every
    # channel's row in turn) into RGBA floats.
    private def self.scatter(header : Header, raw : Bytes, y : Int32, count : Int32, targets : Array(Array(Int32)), texels : Array(Float32)) : Nil
      position = 0
      count.times do |line|
        row = y + line
        header.channels.each_with_index do |channel, index|
          header.width.times do |x|
            value = case channel.type
                    when 0 then LE.decode(UInt32, raw[position, 4]).to_f32
                    when 1 then HalfFloat.decode(LE.decode(UInt16, raw[position, 2]))
                    else        LE.decode(Float32, raw[position, 4])
                    end
            position += channel.bytes
            targets[index].each { |component| texels[(row * header.width + x) * 4 + component] = value.clamp(-HalfFloat::MAX, HalfFloat::MAX) }
          end
        end
      end
    end
  end
end
