module Garnet::Graphics
  enum ColorFormat
    RGBA8
    RGBA16F

    def hdr? : Bool
      self == RGBA16F
    end

    def bytes_per_pixel : Int32
      hdr? ? 8 : 4
    end
  end

  # Linear, premultiplied output. Each render produces a distinct version.
  struct RenderTarget
    getter width : Int32
    getter height : Int32
    getter format : ColorFormat

    def initialize(@width : Int32, @height : Int32, *, @format = ColorFormat::RGBA8)
      unless width > 0 && height > 0 && width.to_i64 * height <= Int32::MAX // format.bytes_per_pixel
        raise ArgumentError.new("Invalid or oversized render target")
      end
    end
  end
end
