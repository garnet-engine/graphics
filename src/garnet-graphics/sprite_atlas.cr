module Garnet::Graphics
  class SpriteAtlas
    getter image : Image
    getter texture : Texture
    @regions : Hash(String, TextureRegion)

    private def initialize(@image, rectangles : Hash(String, Tuple(Int32, Int32, Int32, Int32)))
      @texture = Texture.new(image)
      @regions = rectangles.transform_values do |(x, y, w, h)|
        TextureRegion.new(texture, x, y, width: w, height: h)
      end
    end

    def [](name : String) : TextureRegion
      @regions[name]
    end

    # Deterministic shelf packing with edge extrusion for linear sampling.
    def self.pack(images : Hash(String, Image), *, width : Int32, max_height : Int32, padding : Int32 = 1) : self
      first = images.first_value? || raise ArgumentError.new("Atlas requires at least one image")
      unless width > 0 && max_height > 0 && padding >= 0 && width.to_i64 * max_height <= Int32::MAX // 4
        raise ArgumentError.new("Invalid atlas dimensions or padding")
      end

      x = y = row = 0_i64
      rectangles = {} of String => Tuple(Int32, Int32, Int32, Int32)
      images.to_a.sort_by { |name, image| {-image.height, -image.width, name} }.each do |name, image|
        unless image.color_space == first.color_space && image.alpha_mode == first.alpha_mode
          raise ArgumentError.new("Atlas images must share color space and alpha mode")
        end
        w = image.width.to_i64 + padding.to_i64 * 2
        h = image.height.to_i64 + padding.to_i64 * 2
        raise ArgumentError.new("Atlas image #{name} exceeds the page width") if w > width
        if x + w > width
          x = 0_i64
          y += row
          row = 0_i64
        end
        raise ArgumentError.new("Atlas image #{name} exceeds the page height") if y + h > max_height
        rectangles[name] = {(x + padding).to_i32, (y + padding).to_i32, image.width, image.height}
        x += w
        row = {row, h}.max
      end

      height = (y + row).to_i32
      pixels = Bytes.new(width * height * 4)
      rectangles.each do |name, (left, top, w, h)|
        image = images[name]
        (-padding...h + padding).each do |py|
          source_row = py.clamp(0, h - 1) * image.row_stride
          target_row = (top + py) * width * 4
          (-padding...w + padding).each do |px|
            source = source_row + px.clamp(0, w - 1) * 4
            target = target_row + (left + px) * 4
            4.times { |channel| pixels[target + channel] = image.pixels[source + channel] }
          end
        end
      end
      new(Image.new(width, height, pixels, color_space: first.color_space, alpha_mode: first.alpha_mode), rectangles)
    end
  end
end
