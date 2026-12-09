module Garnet::Graphics
  struct ImageInfo
    getter width : Int32
    getter height : Int32
    getter row_stride : Int32
    getter color_space : ColorSpace
    getter alpha_mode : AlphaMode
    getter format : ColorFormat

    def initialize(@width : Int32, @height : Int32, row_stride : Int32? = nil,
                   @color_space = ColorSpace::SRGB, @alpha_mode = AlphaMode::Straight, *, @format = ColorFormat::RGBA8)
      minimum = width.to_i64 * format.bytes_per_pixel
      stride = row_stride.try(&.to_i64) || minimum
      unless width > 0 && height > 0 && stride >= minimum &&
             stride <= Int32::MAX && stride * height <= Int32::MAX
        raise ArgumentError.new("Invalid image extent")
      end
      @row_stride = stride.to_i32
    end
  end

  # Reads image metadata and pixels from a borrowed input stream.
  #
  # Each operation receives a fresh cursor when used with `Texture.load`.
  # Implementations may consume the stream. The caller closes it.
  abstract class ImageDecoder
    abstract def info(io : IO) : ImageInfo
    abstract def decode(io : IO) : Image

    # The image's metadata and, for a decoder that hands renderers
    # ready-made levels (see `#texture_data`), their `TextureLayout`.
    # `Texture.load` calls this; the default is `#info` and no layout.
    def describe(io : IO) : Tuple(ImageInfo, TextureLayout?)
      {info(io), nil}
    end

    # The texels as stored, for decoders of precomputed textures (KTX2,
    # HDR): renderers upload these levels instead of `#decode`'s RGBA8
    # image when `#describe` gave a layout. Nil by default.
    def texture_data(io : IO) : TextureData?
      nil
    end

    @@default : ImageDecoder?

    # The process-wide decoder for encoded images, set by a format shard
    # when it is required (`garnet-graphics-stb` installs `STBDecoder`).
    # Loaders that find images inside other files, such as glTF models, use
    # it when no decoder is passed. Nil when no format shard is linked.
    def self.default? : ImageDecoder?
      @@default
    end

    def self.default=(decoder : ImageDecoder?) : ImageDecoder?
      @@default = decoder
    end
  end

  class RGBA8Decoder < ImageDecoder
    def initialize(@info : ImageInfo)
    end

    def info(io : IO) : ImageInfo
      @info
    end

    def decode(io : IO) : Image
      bytes = Bytes.new(@info.row_stride * @info.height)
      io.read_fully(bytes)
      raise IO::Error.new("Excess RGBA8 content") unless io.read_byte.nil?
      Image.new(@info.width, @info.height, bytes, @info.row_stride, @info.color_space, @info.alpha_mode)
    end
  end

  # Serves in-memory precomputed `TextureData` (such as `RGBA16F` probe atlases
  # or Forward+ light data) through the standard `TextureResource#layout` upload path.
  class MemoryTextureDataDecoder < ImageDecoder
    def initialize(@data : TextureData)
    end

    def info(io : IO) : ImageInfo
      format = @data.format.hdr? ? ColorFormat::RGBA16F : ColorFormat::RGBA8
      ImageInfo.new(@data.width, @data.height, nil, @data.color_space, @data.alpha_mode, format: format)
    end

    def describe(io : IO) : Tuple(ImageInfo, TextureLayout?)
      {info(io), @data.layout}
    end

    def decode(io : IO) : Image
      @data.to_image
    end

    def texture_data(io : IO) : TextureData?
      @data
    end
  end

  abstract class NativeTextureSource
  end

  # Returns the number of levels in a full mip chain for a *width* by
  # *height* texture: `floor(log2(max(width, height))) + 1`.
  def self.mip_levels(width : Int32, height : Int32) : Int32
    raise ArgumentError.new("Texture dimensions must be positive") unless width > 0 && height > 0
    32 - {width, height}.max.leading_zeros_count
  end

  # Returns the RGBA8 bytes of *levels* mip levels of a *width* by *height*
  # texture, each level halving both dimensions down to 1.
  def self.mip_chain_bytes(width : Int32, height : Int32, levels : Int32 = mip_levels(width, height)) : Int64
    total = 0_i64
    levels.times do |level|
      total += {width >> level, 1}.max.to_i64 * {height >> level, 1}.max * 4
    end
    total
  end

  class TextureResource
    getter info : ImageInfo
    getter source : Content::Source | NativeTextureSource
    getter decoder : ImageDecoder?
    # Whether renderers allocate and generate a full mip chain for this
    # texture. See `Texture.new`.
    getter? mipmaps : Bool
    # The stored format and levels of a precomputed texture (a KTX2 or HDR
    # file), whose decoder's `ImageDecoder#texture_data` renderers upload;
    # nil for images decoded to RGBA8.
    getter layout : TextureLayout?

    def initialize(@info : ImageInfo, @source : Content::Source, @decoder : ImageDecoder, *, @mipmaps = false,
                   @layout : TextureLayout? = nil)
      raise ArgumentError.new("Byte sources decode RGBA8 images") unless info.format.rgba8? || layout.try(&.format.hdr?)
    end

    def initialize(@info : ImageInfo, @source : NativeTextureSource, *, @mipmaps = false)
      @decoder = nil
    end

    # The number of mip levels renderers allocate: a precomputed texture's
    # stored levels (or the full chain when it stores one uncompressed
    # level and `mipmaps?` asks for more), the full chain with `mipmaps?`,
    # otherwise 1.
    def mip_levels : Int32
      full = Graphics.mip_levels(info.width, info.height)
      if stored = layout
        return stored.levels if stored.levels > 1 || stored.format.compressed?
      end
      mipmaps? ? full : 1
    end

    # The format renderers receive texels in: the stored format of a
    # precomputed texture, otherwise RGBA8.
    def format : TextureFormat
      layout.try(&.format) || TextureFormat::RGBA8
    end

    # Bytes of GPU memory the texture's levels occupy in their stored
    # format (a quarter of RGBA8 for BC1, an eighth for ASTC 8×8), about 4/3
    # of the full-size level with mipmaps. Residency budgets count this.
    def gpu_bytes : Int64
      format.chain_bytes(info.width, info.height, mip_levels)
    end
  end

  # The levels a renderer uploads for *resource*, a texture with a
  # `TextureResource#layout`: its decoder's `ImageDecoder#texture_data`,
  # completed to `TextureResource#mip_levels` for uncompressed formats and,
  # when `supported` rejects the stored format, decoded to RGBA8 on the CPU
  # (`TextureData#decoded`). Raises `Content::ChangedSource` when the data
  # no longer matches the resource's metadata.
  def self.upload_data(resource : TextureResource, & : TextureFormat -> Bool) : TextureData
    source = resource.source.as?(Content::Source) || raise ArgumentError.new("Precomputed textures read a content source")
    decoder = resource.decoder || raise ArgumentError.new("Byte content requires an image decoder")
    layout = resource.layout || raise ArgumentError.new("Texture has no precomputed layout")
    data = source.open { |io| decoder.texture_data(io) } || raise ArgumentError.new("Decoder returned no texture data")
    unless data.width == resource.info.width && data.height == resource.info.height && data.layout == layout
      raise Content::ChangedSource.new("Texture data changed since it was loaded")
    end
    data = data.with_mip_chain(resource.mip_levels)
    yield(data.format) ? data : data.decoded
  end

  struct Texture
    getter resource : TextureResource

    def initialize(@resource : TextureResource)
    end

    # Explicit retained-memory convenience; file-backed loading uses .load.
    #
    # With *mipmaps*, renderers allocate a full mip chain
    # (`Graphics.mip_levels` levels) and generate it on upload, filtering in
    # the image's color space: linear images are averaged as stored and sRGB
    # images in linear light. Sample it with a mip filter
    # (`Sampler3D.trilinear` or `Sampler.trilinear`) so a texture drawn much
    # smaller than its size averages its texels instead of aliasing. The
    # chain adds about a third to the texture's GPU memory.
    def initialize(image : Image, *, mipmaps : Bool = false)
      info = ImageInfo.new(image.width, image.height, image.row_stride, image.color_space, image.alpha_mode)
      values = image.pixels.to_a
      bytes = Bytes.new(values.size) { |i| values[i] }
      @resource = TextureResource.new(info, Content::MemorySource.new(bytes), RGBA8Decoder.new(info), mipmaps: mipmaps)
    end

    # Wraps precomputed texel levels (`TextureData`, e.g. `RGBA16F` or compressed)
    # as an in-memory `Texture` uploaded through `Graphics.upload_data`.
    def initialize(data : TextureData, *, mipmaps : Bool = false)
      decoder = MemoryTextureDataDecoder.new(data)
      format = data.format.hdr? ? ColorFormat::RGBA16F : ColorFormat::RGBA8
      info = ImageInfo.new(data.width, data.height, nil, data.color_space, data.alpha_mode, format: format)
      @resource = TextureResource.new(info, Content::MemorySource.new(Bytes.empty), decoder,
        mipmaps: mipmaps, layout: data.layout)
    end

    # Reads metadata from *source* and retains it with *decoder* for later decoding.
    #
    # This call opens a reader for metadata. Subsequent decoding opens a new
    # reader, so *source* must reproduce the same image revision. *mipmaps*
    # works as in `.new`.
    #
    # Decoders of precomputed textures (`KTX2Decoder`, `RadianceDecoder`,
    # `OpenEXRDecoder`, and `STBDecoder` for those files) describe a
    # `TextureLayout`: renderers then upload the stored levels, block
    # compressed or half float, and *mipmaps* only adds a chain to a
    # texture that stores a single uncompressed level.
    def self.load(source : Content::Source, decoder : ImageDecoder, *, mipmaps : Bool = false) : Texture
      info, layout = source.open { |io| decoder.describe(io) }
      new(TextureResource.new(info, source, decoder, mipmaps: mipmaps, layout: layout))
    end

    # The stored format: RGBA8 unless the texture was loaded from a
    # precomputed (KTX2 or HDR) file.
    def format : TextureFormat
      resource.format
    end

    def width : Int32
      resource.info.width
    end

    def height : Int32
      resource.info.height
    end

    # Whether renderers generate a mip chain for this texture.
    def mipmaps? : Bool
      resource.mipmaps?
    end

    # Returns a texture referencing the same source with full mipmap generation
    # enabled (useful when binding an equirectangular skybox as a roughness-aware
    # `SpecularEnvironment3D`). Returns `self` when mipmaps are already enabled
    # or when backed by a GPU-only native texture source.
    def with_mipmaps : Texture
      return self if resource.mipmaps?
      source = resource.source.as?(Content::Source)
      decoder = resource.decoder
      return self unless source && decoder
      Texture.new(TextureResource.new(resource.info, source, decoder, mipmaps: true, layout: resource.layout))
    end

    def to_gpu(renderer)
      renderer.prepare(self)
    end
  end
end
