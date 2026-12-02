require "./texture"
require "./ktx2"
require "./radiance"
require "./open_exr"

module Garnet::Graphics
  # Decodes precomputed textures, whose levels renderers upload as stored
  # (`ImageDecoder#texture_data`). `#decode` still returns an RGBA8 image
  # (decoded on the CPU) for tools such as thumbnails.
  abstract class TextureDataDecoder < ImageDecoder
    # Reads the header of the texture in *io*.
    abstract def header(io : IO) : KTX2::Header
    # Reads every level of the texture in *io*.
    abstract def read(io : IO) : TextureData

    def info(io : IO) : ImageInfo
      describe(io)[0]
    end

    def describe(io : IO) : Tuple(ImageInfo, TextureLayout?)
      header = header(io)
      format = header.layout.format.hdr? ? ColorFormat::RGBA16F : ColorFormat::RGBA8
      info = ImageInfo.new(header.width, header.height, nil, header.color_space, header.alpha_mode, format: format)
      {info, header.layout}
    end

    def decode(io : IO) : Image
      read(io).to_image
    end

    def texture_data(io : IO) : TextureData?
      read(io)
    end
  end

  # Decodes KTX 2.0 textures (see `KTX2`): block-compressed BCn and ASTC,
  # RGBA8 and half-float levels, as the texture importer writes them.
  #
  # ```
  # texture = Texture.load(Content::FileSource.new("rock.ktx2"), KTX2Decoder.new)
  # texture.format # => TextureFormat::BC7
  # ```
  class KTX2Decoder < TextureDataDecoder
    def header(io : IO) : KTX2::Header
      KTX2.header(io)
    end

    def read(io : IO) : TextureData
      KTX2.read(io)
    end
  end

  # Decodes Radiance `.hdr` images (see `Radiance`) to linear half-float
  # textures, for environment maps.
  class RadianceDecoder < TextureDataDecoder
    def header(io : IO) : KTX2::Header
      width, height = Radiance.size(io)
      KTX2::Header.new(width, height, TextureLayout.new(TextureFormat::RGBA16F, 1), ColorSpace::Linear, AlphaMode::Straight)
    end

    def read(io : IO) : TextureData
      Radiance.read(io)
    end
  end

  # Decodes OpenEXR `.exr` images (see `OpenEXR`) to linear half-float
  # textures, for environment maps.
  class OpenEXRDecoder < TextureDataDecoder
    def header(io : IO) : KTX2::Header
      width, height = OpenEXR.size(io)
      KTX2::Header.new(width, height, TextureLayout.new(TextureFormat::RGBA16F, 1), ColorSpace::Linear, AlphaMode::Straight)
    end

    def read(io : IO) : TextureData
      OpenEXR.read(io)
    end
  end

  # The decoder for a precomputed texture whose encoded bytes start with
  # *prefix* (at least 12 bytes for KTX2), or nil for other images.
  # Image decoders such as `STBDecoder` call this to read KTX2, `.hdr` and
  # `.exr` files under any name.
  def self.texture_decoder?(prefix : Bytes) : TextureDataDecoder?
    if KTX2.match?(prefix)
      KTX2Decoder.new
    elsif OpenEXR.match?(prefix)
      OpenEXRDecoder.new
    elsif Radiance.match?(prefix)
      RadianceDecoder.new
    end
  end
end
