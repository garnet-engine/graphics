module Garnet::Graphics
  enum ColorFormat
    RGBA8
    RGBA16F
    R8
    RG8
    RG16F
    R11G11B10F

    def hdr? : Bool
      self == RGBA16F || self == RG16F || self == R11G11B10F
    end

    def channels : Int32
      case self
      when R8         then 1
      when RG8, RG16F then 2
      when R11G11B10F then 3
      else                 4
      end
    end

    def bytes_per_pixel : Int32
      case self
      when R8                       then 1
      when RG8                      then 2
      when RGBA8, RG16F, R11G11B10F then 4
      else                               8
      end
    end
  end

  # Linear, premultiplied output. Each render produces a distinct version.
  #
  # *msaa* is the multisample count a 3D frame (`Frame3D`) rasterizes this
  # target with: 1 (the default) renders single-sampled, while 2, 4 or 8
  # render into multisampled color and depth attachments that the renderer
  # resolves into the single-sampled texture it returns. A renderer lowers
  # the count to the largest one its device supports. 2D drawing ignores it.
  #
  # ```
  # target = RenderTarget.new(1280, 720, msaa: 4)
  # ```
  struct RenderTarget
    MSAA_COUNTS = {1, 2, 4, 8}

    getter width : Int32
    getter height : Int32
    getter format : ColorFormat
    getter msaa : Int32

    def initialize(@width : Int32, @height : Int32, *, @format = ColorFormat::RGBA8, @msaa : Int32 = 1)
      unless width > 0 && height > 0 && width.to_i64 * height <= Int32::MAX // format.bytes_per_pixel
        raise ArgumentError.new("Invalid or oversized render target")
      end
      raise ArgumentError.new("MSAA sample count must be 1, 2, 4 or 8") unless MSAA_COUNTS.includes?(msaa)
    end

    # True when 3D frames rasterize this target with more than one sample.
    def multisampled? : Bool
      msaa > 1
    end

    # The largest supported count no greater than *requested*, where
    # *supported* says whether a device can render a count. Renderers use it
    # to lower a target's `#msaa` to what their device offers; 1 is always
    # supported.
    def self.supported_msaa(requested : Int32, & : Int32 -> Bool) : Int32
      MSAA_COUNTS.reverse_each do |count|
        return count if count <= requested && (count == 1 || yield count)
      end
      1
    end

    # A copy of this target with *msaa* samples.
    def with_msaa(msaa : Int32) : RenderTarget
      RenderTarget.new(width, height, format: format, msaa: msaa)
    end
  end
end
