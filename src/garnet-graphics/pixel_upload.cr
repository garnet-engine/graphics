module Garnet::Graphics
  # :nodoc:
  struct PixelUpload
    getter row : Int32, stride : Int32
    getter pixels : Bytes

    # The *rect* of tightly packed whole-image *image_pixels* (an image
    # described by *info*), as an upload of that rectangle.
    def self.region(info : ImageInfo, image_pixels : Bytes, rect : PixelRect) : self
      bpp = info.format.bytes_per_pixel.to_i64
      start = rect.y.to_i64 * info.row_stride + rect.x.to_i64 * bpp
      raise ArgumentError.new("Invalid texture update bounds or pixel stride") unless 0 <= start <= image_pixels.size
      new(info, image_pixels[start, image_pixels.size - start], rect.x, rect.y, rect.width, rect.height, info.row_stride)
    end

    def initialize(info : ImageInfo, @pixels : Bytes, x : Int32, y : Int32, width : Int32, @height : Int32, stride : Int32?)
      bpp = info.format.bytes_per_pixel.to_i64
      row = width.to_i64 * bpp
      pitch = stride.try(&.to_i64) || row
      unless width > 0 && @height > 0 && x >= 0 && y >= 0 &&
             x.to_i64 + width <= info.width && y.to_i64 + @height <= info.height &&
             pitch >= row && @pixels.size >= pitch * (@height - 1) + row
        raise ArgumentError.new("Invalid texture update bounds or pixel stride")
      end
      @row = row.to_i32
      @stride = pitch.to_i32
    end

    def packed : Bytes
      return @pixels[0, row * @height] if stride == row
      output = Bytes.new(row * @height)
      @height.times { |i| output[i * row, row].copy_from(@pixels[i * stride, row]) }
      output
    end
  end
end
