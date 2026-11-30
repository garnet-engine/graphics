module Garnet::Graphics
  # :nodoc:
  struct PixelUpload
    getter row : Int32, stride : Int32

    def initialize(info : ImageInfo, @pixels : Bytes, x : Int32, y : Int32, width : Int32, @height : Int32, stride : Int32?)
      row = width.to_i64 * 4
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
