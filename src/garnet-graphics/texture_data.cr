require "./texture_format"
require "./half_float"
require "./image"
require "./mip_chain"

module Garnet::Graphics
  # A texture's texels as stored: a `TextureFormat`, its size and every mip
  # level, largest first, each tightly packed in that format.
  #
  # Decoders that read precomputed textures (`KTX2Decoder`, the HDR
  # decoders) return one from `ImageDecoder#texture_data`, and renderers
  # upload its levels as they are when the device supports the format.
  # `#decoded` turns block-compressed levels into RGBA8 on the CPU for
  # devices that don't.
  #
  # ```
  # data = Graphics::KTX2.read(File.open("rock.ktx2"))
  # data.format      # => TextureFormat::BC7
  # data.levels.size # => 9
  # data.decoded     # RGBA8 levels, decoded on the CPU
  # ```
  class TextureData
    getter format : TextureFormat
    getter width : Int32
    getter height : Int32
    getter color_space : ColorSpace
    getter alpha_mode : AlphaMode
    getter levels : Array(Bytes)

    # Raises `ArgumentError` unless there are 1 to `Graphics.mip_levels`
    # levels, each exactly the size its extent takes in *format*.
    def initialize(@format : TextureFormat, @width : Int32, @height : Int32, levels : Enumerable(Bytes), *,
                   @color_space : ColorSpace = ColorSpace::SRGB, @alpha_mode : AlphaMode = AlphaMode::Straight)
      raise ArgumentError.new("Texture dimensions must be positive") unless width > 0 && height > 0
      @levels = levels.to_a
      unless 0 < @levels.size <= Graphics.mip_levels(width, height)
        raise ArgumentError.new("Expected 1 to #{Graphics.mip_levels(width, height)} mip levels")
      end
      @levels.each_with_index do |level, index|
        expected = format.level_bytes(level_width(index), level_height(index))
        raise ArgumentError.new("Mip level #{index} holds #{level.size} bytes, expected #{expected}") unless level.size == expected
      end
    end

    # The width of mip level *index*.
    def level_width(index : Int32) : Int32
      {width >> index, 1}.max
    end

    # The height of mip level *index*.
    def level_height(index : Int32) : Int32
      {height >> index, 1}.max
    end

    # The format and level count, as `Texture` resources record them.
    def layout : TextureLayout
      TextureLayout.new(format, levels.size)
    end

    # Bytes the levels take on the GPU in their own format.
    def byte_size : Int64
      levels.sum(0_i64, &.size)
    end

    # This texture with every level in RGBA8, decoding compressed blocks on
    # the CPU; itself when already RGBA8. Half-float texels are clamped to
    # 0 to 1 and, for an sRGB color space, encoded to sRGB.
    def decoded : TextureData
      return self if format.rgba8?
      decoded_levels = levels.map_with_index { |level, index| decode_level(level, level_width(index), level_height(index)) }
      TextureData.new(TextureFormat::RGBA8, width, height, decoded_levels, color_space: color_space, alpha_mode: alpha_mode)
    end

    # This texture with *count* levels: itself when it has them or its
    # format is block compressed (compressed chains are made at import),
    # otherwise with the missing levels box-filtered on the CPU (in linear
    # light for sRGB RGBA8).
    def with_mip_chain(count : Int32) : TextureData
      return self if levels.size >= count || format.compressed?
      generated = case format
                  when .rgba8? then MipChain.generate(levels[0], width, height, color_space.srgb?)
                  else              HalfFloat.mip_chain(levels[0], width, height)
                  end
      TextureData.new(format, width, height, [levels[0]] + generated[0, count - 1],
        color_space: color_space, alpha_mode: alpha_mode)
    end

    # The top level as an RGBA8 `Image`, decoded on the CPU like `#decoded`.
    def to_image : Image
      Image.new(width, height, decode_level(levels[0], width, height), nil, color_space, alpha_mode)
    end

    private def decode_level(level : Bytes, width : Int32, height : Int32) : Bytes
      case format
      when .rgba8?    then level
      when .rgba16_f? then HalfFloat.to_rgba8(level, color_space.srgb?)
      when .astc?     then ASTC.decode(level, width, height, format.block_width, format.block_height, color_space.srgb?)
      else                 BCn.decode(format, level, width, height)
      end
    end
  end

  module HalfFloat
    # Converts RGBA half floats to RGBA8: clamped to 0 to 1, color channels
    # sRGB-encoded when *srgb* (as `MipChain` encodes them).
    def self.to_rgba8(level : Bytes, srgb : Bool) : Bytes
      values = unpack(level)
      Bytes.new(values.size) do |index|
        value = values[index]
        value = 0_f32 unless value.finite? || value > 0
        value = value.clamp(0_f32, 1_f32)
        if srgb && index % 4 != 3
          value = (value <= 0.0031308_f32 ? value * 12.92_f32 : 1.055_f32 * value ** (1_f32 / 2.4_f32) - 0.055_f32)
        end
        (value * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
      end
    end
  end
end
