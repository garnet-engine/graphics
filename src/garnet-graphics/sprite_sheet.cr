module Garnet::Graphics
  struct TextureRegion
    # Slices this region into a grid of equally sized frames, in row-major
    # order (left to right, then top to bottom).
    #
    # *margin* is the border around the whole grid and *spacing* the gap
    # between frames, both in pixels. *columns* and *rows* default to as many
    # whole frames as fit; *count* keeps only the first frames.
    #
    # ```
    # frames = TextureRegion.new(texture).grid(16, 16)
    # run = frames[8, 6] # frames 8..13
    # ```
    def grid(frame_width : Int, frame_height : Int, *, columns : Int? = nil, rows : Int? = nil,
             margin : Int = 0, spacing : Int = 0, count : Int? = nil) : Array(TextureRegion)
      raise ArgumentError.new("Sprite sheet frames require positive size") unless frame_width > 0 && frame_height > 0
      raise ArgumentError.new("Sprite sheet margin and spacing must be nonnegative") unless margin >= 0 && spacing >= 0
      raise ArgumentError.new("Cannot slice a rotated region") if rotated
      fit_x = (width - 2 * margin + spacing) // (frame_width + spacing)
      fit_y = (height - 2 * margin + spacing) // (frame_height + spacing)
      columns = (columns || fit_x).to_i32
      rows = (rows || fit_y).to_i32
      if columns < 1 || rows < 1 || columns > fit_x || rows > fit_y
        raise ArgumentError.new("Sprite sheet grid does not fit inside the region")
      end
      total = rows * columns
      limit = count ? count.to_i32 : total
      raise ArgumentError.new("Sprite sheet count exceeds the grid") unless 0 <= limit <= total
      Array(TextureRegion).new(limit) do |index|
        column, row = index % columns, index // columns
        TextureRegion.new(texture, x + margin + column * (frame_width + spacing), y + margin + row * (frame_height + spacing),
          width: frame_width.to_i32, height: frame_height.to_i32)
      end
    end
  end

  class SpriteAtlas
    # Returns the regions whose names start with *prefix*, sorted by name.
    # Useful for animation frames named `run_0`, `run_1`, ...
    def frames(prefix : String) : Array(TextureRegion)
      @regions.keys.select(&.starts_with?(prefix)).sort_by! { |name| {name.size, name} }.map { |name| @regions[name] }
    end

    # Reports whether a region named *name* exists.
    def has?(name : String) : Bool
      @regions.has_key?(name)
    end
  end
end
