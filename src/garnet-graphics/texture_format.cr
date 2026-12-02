module Garnet::Graphics
  # How a texture's texels are stored, on disk and on the GPU.
  #
  # `RGBA8` and `RGBA16F` hold one texel per 4 or 8 bytes (`RGBA16F` as
  # IEEE half floats, for HDR environment maps). The others are GPU block
  # compression formats: each block of `#block_width` by `#block_height`
  # texels takes `#block_bytes` bytes.
  #
  # * `BC1` (opaque color or 1-bit alpha, 4 bits per texel), `BC3` (color
  #   and smooth alpha, 8 bpp), `BC4` (one channel, 4 bpp), `BC5` (two
  #   channels, 8 bpp) and `BC7` (color and alpha, 8 bpp) are the desktop
  #   formats (DirectX's BCn, also called S3TC, RGTC and BPTC).
  # * The `ASTC` formats (LDR profile) are the Apple and mobile formats;
  #   the block size trades quality for size, from 8 bpp at 4×4 down to
  #   0.89 bpp at 12×12.
  #
  # Whether a texture's color channels are sRGB-encoded is its
  # `ColorSpace`, not part of the format. Renderers upload a compressed
  # format natively when the device samples it (see their
  # `supports?(TextureFormat)`) and otherwise decode it to RGBA8 on the CPU
  # with `TextureData#decoded`.
  enum TextureFormat
    RGBA8
    RGBA16F
    BC1
    BC3
    BC4
    BC5
    BC7
    ASTC4x4
    ASTC5x4
    ASTC5x5
    ASTC6x5
    ASTC6x6
    ASTC8x5
    ASTC8x6
    ASTC8x8
    ASTC10x5
    ASTC10x6
    ASTC10x8
    ASTC10x10
    ASTC12x10
    ASTC12x12

    # Whether texels are stored in GPU compression blocks.
    def compressed? : Bool
      !(rgba8? || rgba16_f?)
    end

    # Whether this is one of the BCn (desktop) formats.
    def bc? : Bool
      bc1? || bc3? || bc4? || bc5? || bc7?
    end

    # Whether this is one of the ASTC formats.
    def astc? : Bool
      value >= ASTC4x4.value
    end

    # Whether texels hold values beyond 0 to 1 (half floats).
    def hdr? : Bool
      rgba16_f?
    end

    # Texels across one block: 1 for uncompressed formats.
    def block_width : Int32
      astc? ? Graphics::ASTC_BLOCKS[value - ASTC4x4.value][0] : compressed? ? 4 : 1
    end

    # Texels down one block: 1 for uncompressed formats.
    def block_height : Int32
      astc? ? Graphics::ASTC_BLOCKS[value - ASTC4x4.value][1] : compressed? ? 4 : 1
    end

    # Bytes one block (or, uncompressed, one texel) occupies.
    def block_bytes : Int32
      case self
      when .rgba8?      then 4
      when .rgba16_f?   then 8
      when .bc1?, .bc4? then 8
      else                   16
      end
    end

    # Bytes one *width* by *height* image takes in this format: whole
    # blocks, so a 1×1 mip level of a 4×4-block format still takes a block.
    def level_bytes(width : Int32, height : Int32) : Int64
      blocks_x = (width.to_i64 + block_width - 1) // block_width
      blocks_y = (height.to_i64 + block_height - 1) // block_height
      blocks_x * blocks_y * block_bytes
    end

    # Bytes of *levels* mip levels of a *width* by *height* texture.
    def chain_bytes(width : Int32, height : Int32, levels : Int32) : Int64
      (0...levels).sum(0_i64) { |level| level_bytes({width >> level, 1}.max, {height >> level, 1}.max) }
    end

    # The ASTC format with a *width* by *height* block footprint, or nil.
    def self.astc?(width : Int32, height : Int32) : TextureFormat?
      index = Graphics::ASTC_BLOCKS.index({width, height}) || return
      from_value(ASTC4x4.value + index)
    end
  end

  # The ASTC block footprints {width, height}, in `TextureFormat` order
  # from `ASTC4x4`.
  ASTC_BLOCKS = [{4, 4}, {5, 4}, {5, 5}, {6, 5}, {6, 6}, {8, 5}, {8, 6}, {8, 8},
                 {10, 5}, {10, 6}, {10, 8}, {10, 10}, {12, 10}, {12, 12}]

  # The stored shape of a texture with precomputed data, such as a KTX2
  # file: its `TextureFormat` and how many mip levels it holds.
  #
  # `Texture.load` records it from `ImageDecoder#describe` when the decoder
  # hands renderers ready-made levels (`ImageDecoder#texture_data`).
  record TextureLayout, format : TextureFormat, levels : Int32 do
    # Bytes the levels of a *width* by *height* texture occupy.
    def bytes(width : Int32, height : Int32) : Int64
      format.chain_bytes(width, height, levels)
    end
  end
end
