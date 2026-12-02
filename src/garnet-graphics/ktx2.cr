require "compress/zlib"
require "./texture_data"

module Garnet::Graphics
  # Reads and writes KTX 2.0 textures (the Khronos container for GPU
  # texture data) holding one 2D image with its mip levels.
  #
  # Supported formats are the `TextureFormat`s: the Vulkan formats
  # `R8G8B8A8_UNORM/SRGB`, `R16G16B16A16_SFLOAT` (`R32G32B32A32_SFLOAT` is
  # read and narrowed to it), `BC1_RGBA`, `BC3`, `BC4`, `BC5`, `BC7` and
  # every 2D `ASTC_*` LDR block, each in its UNORM and sRGB variant where
  # one exists. Levels may be stored plain or with ZLIB supercompression
  # (scheme 3), which `.write` applies by default. Zstandard (scheme 2) and
  # Basis Universal payloads (BasisLZ, UASTC) raise `IO::Error`: import
  # them through the texture importer, which writes plain BCn or ASTC.
  #
  # ```
  # data = TextureData.new(TextureFormat::RGBA8, 1, 1, [Bytes[255, 0, 0, 255]])
  # io = IO::Memory.new
  # KTX2.write(io, data)
  # KTX2.read(io.rewind).format # => TextureFormat::RGBA8
  # ```
  module KTX2
    IDENTIFIER = Bytes[0xAB, 0x4B, 0x54, 0x58, 0x20, 0x32, 0x30, 0xBB, 0x0D, 0x0A, 0x1A, 0x0A]

    # The supercompression applied to each mip level.
    enum Supercompression
      None = 0
      Zlib = 3
    end

    private LE = IO::ByteFormat::LittleEndian

    # Vulkan format numbers: {format, UNORM/linear variant, sRGB variant}.
    private VK_FORMATS = [
      {TextureFormat::RGBA8, 37, 43},
      {TextureFormat::RGBA16F, 97, 97},
      {TextureFormat::BC1, 133, 134},
      {TextureFormat::BC3, 137, 138},
      {TextureFormat::BC4, 139, 139},
      {TextureFormat::BC5, 141, 141},
      {TextureFormat::BC7, 145, 146},
    ] + Array.new(Graphics::ASTC_BLOCKS.size) do |index|
      {TextureFormat.from_value(TextureFormat::ASTC4x4.value + index), 157 + index * 2, 158 + index * 2}
    end

    private VK_RGBA32F = 109

    # Whether *bytes* start with the KTX 2.0 identifier.
    def self.match?(bytes : Bytes) : Bool
      bytes.size >= IDENTIFIER.size && bytes[0, IDENTIFIER.size] == IDENTIFIER
    end

    # The Vulkan format number of *format* in *color_space*.
    def self.vk_format(format : TextureFormat, color_space : ColorSpace) : Int32
      entry = VK_FORMATS.find(&.[0].==(format)) || raise ArgumentError.new("No KTX2 format for #{format}")
      color_space.srgb? ? entry[2] : entry[1]
    end

    # The header of a KTX2 stream: what `Texture.load` records without
    # reading the levels.
    record Header, width : Int32, height : Int32, layout : TextureLayout, color_space : ColorSpace, alpha_mode : AlphaMode

    # Reads the header of the KTX2 texture in *io*.
    def self.header(io : IO) : Header
      parse(read_all(io), levels: false)[0]
    end

    # Reads the KTX2 texture in *io*. Raises `IO::Error` for malformed
    # files, unsupported formats, supercompression, arrays, cube maps and
    # 3D textures.
    def self.read(io : IO) : TextureData
      _, data = parse(read_all(io), levels: true)
      data || raise IO::Error.new("KTX2 levels missing")
    end

    # Writes *data* as a KTX2 texture to *io*, its levels compressed with
    # *supercompression*.
    def self.write(io : IO, data : TextureData, supercompression : Supercompression = Supercompression::Zlib) : Nil
      levels = data.levels.map { |level| supercompression.zlib? ? deflate(level) : level }
      dfd = descriptor(data, supercompression)
      kvd = key_values
      level_count = levels.size
      index_end = 80 + level_count * 24
      dfd_offset = index_end
      kvd_offset = dfd_offset + dfd.size
      cursor = kvd_offset + kvd.size
      alignment = supercompression.none? ? lcm(data.format.block_bytes, 4) : 1
      offsets = Array(Int64).new(level_count, 0_i64)
      # Levels are stored smallest first.
      (level_count - 1).downto(0) do |level|
        cursor = align(cursor, alignment)
        offsets[level] = cursor.to_i64
        cursor += levels[level].size
      end
      header = IO::Memory.new
      header.write(IDENTIFIER)
      {vk_format(data.format, data.color_space), data.format.hdr? ? 2 : 1, data.width, data.height, 0, 0, 1, level_count,
       supercompression.value, dfd_offset, dfd.size, kvd_offset, kvd.size}.each { |value| header.write_bytes(value.to_u32, LE) }
      header.write_bytes(0_u64, LE)
      header.write_bytes(0_u64, LE)
      level_count.times do |level|
        header.write_bytes(offsets[level].to_u64, LE)
        header.write_bytes(levels[level].size.to_u64, LE)
        header.write_bytes(data.levels[level].size.to_u64, LE)
      end
      header.write(dfd)
      header.write(kvd)
      io.write(header.to_slice)
      written = header.size
      (level_count - 1).downto(0) do |level|
        while written < offsets[level]
          io.write_byte(0_u8)
          written += 1
        end
        io.write(levels[level])
        written += levels[level].size
      end
    end

    private def self.parse(bytes : Bytes, *, levels : Bool) : Tuple(Header, TextureData?)
      raise IO::Error.new("Not a KTX2 file") unless match?(bytes) && bytes.size >= 80
      field = ->(offset : Int32) { LE.decode(UInt32, bytes[offset, 4]).to_i64 }
      check_shape(field)
      width, height, scheme = field.call(20).to_i32, field.call(24).to_i32, field.call(44)
      check_supercompression(field.call(12), scheme)
      format, color_space, widen = decode_format(field.call(12).to_i32)
      level_count = {field.call(40).to_i32, 1}.max
      raise IO::Error.new("KTX2 has too many mip levels") if level_count > Graphics.mip_levels(width, height)
      raise IO::Error.new("KTX2 level index truncated") if bytes.size < 80 + level_count * 24
      alpha = premultiplied?(bytes, field.call(48), field.call(52)) ? AlphaMode::Premultiplied : AlphaMode::Straight
      header = Header.new(width, height, TextureLayout.new(format, level_count), color_space, alpha)
      return {header, nil} unless levels
      data = Array(Bytes).new(level_count) { |level| read_level(bytes, level, scheme == 3, widen) }
      {header, TextureData.new(format, width, height, data, color_space: color_space, alpha_mode: alpha)}
    rescue error : ArgumentError
      raise IO::Error.new("Invalid KTX2 levels: #{error.message}")
    end

    private def self.check_shape(field : Proc(Int32, Int64)) : Nil
      unless field.call(28) <= 1 && field.call(32) <= 1 && field.call(36) == 1
        raise IO::Error.new("KTX2 arrays, cube maps and 3D textures are not supported")
      end
      unless 0 < field.call(20) <= 65536 && 0 < field.call(24) <= 65536
        raise IO::Error.new("KTX2 texture dimensions must be positive and 2D")
      end
    end

    private def self.check_supercompression(vk : Int64, scheme : Int64) : Nil
      if vk == 0
        raise IO::Error.new("Basis Universal KTX2 payloads (BasisLZ/UASTC) need transcoding; import the source image with a compression setting instead")
      end
      case scheme
      when 0, 3
      when 2 then raise IO::Error.new("Zstandard-supercompressed KTX2 is not supported; write it with zlib or no supercompression")
      else        raise IO::Error.new("Unsupported KTX2 supercompression scheme #{scheme}")
      end
    end

    private def self.read_level(bytes : Bytes, level : Int32, zlib : Bool, widen : Bool) : Bytes
      base = 80 + level * 24
      offset = LE.decode(UInt64, bytes[base, 8])
      length = LE.decode(UInt64, bytes[base + 8, 8])
      raise IO::Error.new("KTX2 level #{level} lies outside the file") if offset + length > bytes.size
      stored = bytes[offset, length]
      stored = inflate(stored) if zlib
      widen ? narrow_rgba32f(stored) : stored
    end

    # {format, color space, whether texels are RGBA32F to narrow to half}.
    private def self.decode_format(vk : Int32) : Tuple(TextureFormat, ColorSpace, Bool)
      return {TextureFormat::RGBA16F, ColorSpace::Linear, true} if vk == VK_RGBA32F
      VK_FORMATS.each do |format, linear, srgb|
        next unless vk == linear || vk == srgb
        space = vk == srgb && srgb != linear ? ColorSpace::SRGB : ColorSpace::Linear
        return {format, space, false}
      end
      raise IO::Error.new("Unsupported KTX2 Vulkan format #{vk}")
    end

    private def self.narrow_rgba32f(bytes : Bytes) : Bytes
      raise IO::Error.new("Truncated RGBA32F level") unless bytes.size % 16 == 0
      HalfFloat.pack(Array(Float32).new(bytes.size // 4) { |index| LE.decode(Float32, bytes[index * 4, 4]) })
    end

    private def self.premultiplied?(bytes : Bytes, offset : Int64, length : Int64) : Bool
      return false if length < 16 || offset + length > bytes.size
      # dfdTotalSize, then the basic block: vendor/type, version/size, then
      # colorModel, primaries, transfer, flags.
      bytes[offset + 15] & 1 == 1
    end

    private def self.read_all(io : IO) : Bytes
      io.getb_to_end
    end

    private def self.inflate(bytes : Bytes) : Bytes
      Compress::Zlib::Reader.open(IO::Memory.new(bytes), &.getb_to_end)
    rescue error : Compress::Deflate::Error | Compress::Zlib::Error
      raise IO::Error.new("Corrupt zlib KTX2 level: #{error.message}")
    end

    private def self.deflate(bytes : Bytes) : Bytes
      output = IO::Memory.new
      Compress::Zlib::Writer.open(output, Compress::Deflate::BEST_COMPRESSION) { |writer| writer.write(bytes) }
      output.to_slice
    end

    private def self.align(value : Int32, alignment : Int32) : Int32
      (value + alignment - 1) // alignment * alignment
    end

    private def self.lcm(a : Int32, b : Int32) : Int32
      a // a.gcd(b) * b
    end

    private def self.key_values : Bytes
      io = IO::Memory.new
      entry = "KTXwriter\0Garnet\0".to_slice
      io.write_bytes(entry.size.to_u32, LE)
      io.write(entry)
      (-io.size % 4).times { io.write_byte(0_u8) }
      io.to_slice
    end

    # Khronos Data Format model numbers and channel ids.
    private MODEL_RGBSDA =   1_u8
    private MODEL_BC1A   = 128_u8
    private MODEL_BC3    = 130_u8
    private MODEL_BC4    = 131_u8
    private MODEL_BC5    = 132_u8
    private MODEL_BC7    = 134_u8
    private MODEL_ASTC   = 162_u8
    private ALPHA        =  15_u8

    # The data format descriptor color model and samples ({bit offset, bit
    # length, channel, float}) of *format*.
    private def self.samples(format : TextureFormat) : Tuple(UInt8, Array(Tuple(Int32, Int32, UInt8, Bool)))
      case format
      when .rgba8?    then {MODEL_RGBSDA, (0..3).map { |channel| {channel * 8, 8, channel == 3 ? ALPHA : channel.to_u8, false} }}
      when .rgba16_f? then {MODEL_RGBSDA, (0..3).map { |channel| {channel * 16, 16, channel == 3 ? ALPHA : channel.to_u8, true} }}
      when .bc1?      then {MODEL_BC1A, [{0, 64, 0_u8, false}]}
      when .bc3?      then {MODEL_BC3, [{0, 64, ALPHA, false}, {64, 64, 0_u8, false}]}
      when .bc4?      then {MODEL_BC4, [{0, 64, 0_u8, false}]}
      when .bc5?      then {MODEL_BC5, [{0, 64, 0_u8, false}, {64, 64, 1_u8, false}]}
      when .bc7?      then {MODEL_BC7, [{0, 128, 0_u8, false}]}
      else                 {MODEL_ASTC, [{0, 128, 0_u8, false}]}
      end
    end

    # A basic data format descriptor for *data*.
    private def self.descriptor(data : TextureData, supercompression : Supercompression) : Bytes
      format = data.format
      model, samples = samples(format)
      block_size = 24 + samples.size * 16
      io = IO::Memory.new
      io.write_bytes((4 + block_size).to_u32, LE)
      io.write_bytes(0_u32, LE) # Khronos vendor, basic descriptor type
      io.write_bytes(2_u16, LE) # version 1.3
      io.write_bytes(block_size.to_u16, LE)
      io.write(Bytes[model, 1_u8, data.color_space.srgb? ? 2_u8 : 1_u8, data.alpha_mode.premultiplied? ? 1_u8 : 0_u8,
        (format.block_width - 1).to_u8, (format.block_height - 1).to_u8, 0_u8, 0_u8])
      io.write_byte(supercompression.none? ? format.block_bytes.to_u8 : 0_u8) # bytesPlane0
      7.times { io.write_byte(0_u8) }
      samples.each { |sample| write_sample(io, *sample) }
      io.to_slice
    end

    private def self.write_sample(io : IO, offset : Int32, length : Int32, channel : UInt8, float : Bool) : Nil
      io.write_bytes(offset.to_u16, LE)
      io.write_byte((length - 1).to_u8)
      io.write_byte(float ? channel | 0xC0_u8 : channel) # float and signed flags
      io.write_bytes(0_u32, LE)                          # sample position
      if float
        io.write_bytes(0xBF800000_u32, LE) # -1.0
        io.write_bytes(0x3F800000_u32, LE) # 1.0
      else
        io.write_bytes(0_u32, LE)
        io.write_bytes(length >= 32 ? UInt32::MAX : ((1_u64 << length) - 1).to_u32, LE)
      end
    end
  end

  # Reads DirectX DDS files with a DX10 header or a legacy FourCC (DXT1,
  # DXT5, ATI1, ATI2) into `TextureData`: BC1, BC3, BC4, BC5, BC7 and
  # RGBA8 2D textures with their mip levels. The texture importer converts
  # `basisu`'s BCn output with it.
  module DDS
    MAGIC = "DDS ".to_slice

    private LE = IO::ByteFormat::LittleEndian

    # DXGI format numbers: {format, UNORM, sRGB}.
    private DXGI = [
      {TextureFormat::RGBA8, 28, 29},
      {TextureFormat::BC1, 71, 72},
      {TextureFormat::BC3, 77, 78},
      {TextureFormat::BC4, 80, 80},
      {TextureFormat::BC5, 83, 83},
      {TextureFormat::BC7, 98, 99},
    ]

    # Reads the DDS texture in *io*. Raises `IO::Error` for other formats,
    # arrays, cube maps and volume textures.
    def self.read(io : IO) : TextureData
      bytes = io.getb_to_end
      raise IO::Error.new("Not a DDS file") unless bytes.size >= 128 && bytes[0, 4] == MAGIC
      field = ->(offset : Int32) { LE.decode(UInt32, bytes[offset, 4]) }
      height, width = field.call(12).to_i32, field.call(16).to_i32
      levels = {field.call(28).to_i32, 1}.max
      caps2 = field.call(112)
      raise IO::Error.new("DDS cube maps and volumes are not supported") unless caps2 & 0x200E00 == 0
      format, color_space, offset = pixel_format(bytes, field)
      data = Array(Bytes).new(levels) do |level|
        size = format.level_bytes({width >> level, 1}.max, {height >> level, 1}.max)
        raise IO::Error.new("Truncated DDS level #{level}") if offset + size > bytes.size
        slice = bytes[offset, size]
        offset += size
        slice
      end
      TextureData.new(format, width, height, data, color_space: color_space)
    rescue error : ArgumentError
      raise IO::Error.new("Invalid DDS texture: #{error.message}")
    end

    # {format, color space, offset of the first level}.
    private def self.pixel_format(bytes : Bytes, field : Proc(Int32, UInt32)) : Tuple(TextureFormat, ColorSpace, Int32)
      four_cc = String.new(bytes[84, 4])
      case four_cc
      when "DX10"
        raise IO::Error.new("Truncated DDS DX10 header") if bytes.size < 148
        raise IO::Error.new("DDS arrays are not supported") if field.call(140) > 1
        format, space = dxgi(field.call(128).to_i32)
        {format, space, 148}
      when "DXT1"         then {TextureFormat::BC1, ColorSpace::SRGB, 128}
      when "DXT5"         then {TextureFormat::BC3, ColorSpace::SRGB, 128}
      when "ATI1", "BC4U" then {TextureFormat::BC4, ColorSpace::Linear, 128}
      when "ATI2", "BC5U" then {TextureFormat::BC5, ColorSpace::Linear, 128}
      else                     raise IO::Error.new("Unsupported DDS pixel format #{four_cc.inspect}")
      end
    end

    private def self.dxgi(value : Int32) : Tuple(TextureFormat, ColorSpace)
      DXGI.each do |format, unorm, srgb|
        next unless value == unorm || value == srgb
        return {format, value == srgb && srgb != unorm ? ColorSpace::SRGB : ColorSpace::Linear}
      end
      raise IO::Error.new("Unsupported DDS DXGI format #{value}")
    end
  end
end
