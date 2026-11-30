module Garnet::Graphics
  enum ColorSpace
    Linear
    SRGB
  end

  enum AlphaMode
    Straight
    Premultiplied
  end

  # RGBA8, rows stored top-to-bottom. Wider format support is deliberately absent
  # rather than silently converted by a backend.
  class Image
    getter width : Int32
    getter height : Int32
    getter row_stride : Int32
    getter pixels : Stream(UInt8)
    getter color_space : ColorSpace
    getter alpha_mode : AlphaMode

    def initialize(@width : Int32, @height : Int32, pixels : Enumerable(UInt8),
                   row_stride : Int32? = nil, @color_space = ColorSpace::SRGB,
                   @alpha_mode = AlphaMode::Straight)
      raise ArgumentError.new("Image dimensions must be positive") unless width > 0 && height > 0
      minimum = width.to_i64 * 4
      stride = row_stride.try(&.to_i64) || minimum
      unless stride >= minimum && stride <= Int32::MAX
        raise ArgumentError.new("Invalid or oversized RGBA8 storage")
      end
      extent = stride * height
      raise ArgumentError.new("Image storage exceeds supported extent") if extent > Int32::MAX
      @row_stride = stride.to_i32
      @pixels = Stream(UInt8).new(pixels)
      raise ArgumentError.new("Image byte extent must match stride * height") unless @pixels.size == extent
    end

    # Copies the top-down RGBA8 rows, including any row padding, into a byte slice.
    def bytes : Bytes
      buffer = Bytes.new(@pixels.size)
      @pixels.source.open { |io| io.read_fully(buffer) }
      buffer
    end
  end

  struct TextureRegion
    getter texture : Texture
    getter x : Int32
    getter y : Int32
    getter width : Int32
    getter height : Int32
    getter rotated : Bool
    getter original_width : Int32
    getter original_height : Int32
    getter trim_x : Int32
    getter trim_y : Int32

    def initialize(@texture : Texture, @x = 0, @y = 0,
                   width : Int32? = nil, height : Int32? = nil, @rotated = false,
                   original_width : Int32? = nil, original_height : Int32? = nil,
                   @trim_x = 0, @trim_y = 0)
      @width = width || texture.width
      @height = height || texture.height
      unless x >= 0 && y >= 0 && @width > 0 && @height > 0 &&
             x.to_i64 + @width <= texture.width && y.to_i64 + @height <= texture.height
        raise ArgumentError.new("Texture region lies outside its image")
      end
      content_width = rotated ? @height : @width
      content_height = rotated ? @width : @height
      @original_width = original_width || content_width
      @original_height = original_height || content_height
      unless trim_x >= 0 && trim_y >= 0 &&
             trim_x.to_i64 + content_width <= @original_width &&
             trim_y.to_i64 + content_height <= @original_height
        raise ArgumentError.new("Trimmed content lies outside original extent")
      end
    end

    # Input is local top-left-origin UV. Rotated means packed clockwise.
    def uv(u : Number, v : Number) : Tuple(Float32, Float32)
      u, v = u.to_f32, v.to_f32
      u, v = 1_f32 - v, u if rotated
      {(x + u * width) / texture.width, (y + v * height) / texture.height}
    end
  end
end
