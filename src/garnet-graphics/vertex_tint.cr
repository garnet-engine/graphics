module Garnet::Graphics
  # Packed linear RGBA colors, indexed by vertex. The top half of the data
  # texture stores light colors and the bottom half stores dark colors.
  class VertexTint
    getter light : Stream(UInt32)
    getter dark : Stream(UInt32)?
    getter texture : Texture

    def initialize(light : Enumerable(UInt32), dark : Enumerable(UInt32)? = nil)
      @light = Stream(UInt32).new(light)
      @dark = dark.try { |values| Stream(UInt32).new(values) }
      count = @light.size
      raise ArgumentError.new("Invalid vertex tint extent") unless 0 < count <= 2_097_152 && (@dark.nil? || @dark.not_nil!.size == count)
      width = {count, 256}.min
      rows = (count + width - 1) // width
      bytes = Bytes.new(width * rows * 8)
      write_colors(bytes, @light, 0)
      if colors = @dark
        write_colors(bytes, colors, width * rows * 4)
      end
      @texture = Texture.new(Image.new(width, rows * 2, bytes, color_space: ColorSpace::Linear))
    end

    private def write_colors(bytes : Bytes, colors : Stream(UInt32), offset : Int32)
      colors.each_with_index do |color, index|
        4.times { |channel| bytes[offset + index * 4 + channel] = ((color >> (24 - channel * 8)) & 255).to_u8 }
      end
    end
  end
end
