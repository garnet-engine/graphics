require "json"

module Garnet::Graphics
  record Tile, region : TextureRegion, solid : Bool = false

  # Finite ordered tile layers. Zero is empty. Collision and rendering share the palette.
  class TileMap
    getter width : Int32, height : Int32, tile_width : Int32, tile_height : Int32
    @layers : Array(Array(Int32))

    def initialize(@width, @height, @tile_width, @tile_height, layers : Enumerable(Array(Int32)), palette : Hash(Int32, Tile))
      unless {width, height, tile_width, tile_height}.all? { |value| value > 0 } &&
             {width.to_i64 * height, width.to_i64 * tile_width, height.to_i64 * tile_height}.all? { |extent| extent <= Int32::MAX }
        raise ArgumentError.new("Invalid tile map dimensions")
      end
      @palette = palette.dup
      @layers = layers.map do |layer|
        unless layer.size == width * height && layer.all? { |id| id == 0 || @palette.has_key?(id) }
          raise ArgumentError.new("Tile layer has invalid extent or a missing palette entry")
        end
        layer.dup
      end.to_a
    end

    def self.from_json(input : IO | String, palette : Hash(Int32, Tile)) : self
      data = JSON.parse(input)
      layers = data["layers"].as_a.map(&.as_a.map(&.as_i))
      new(data["width"].as_i, data["height"].as_i, data["tile_width"].as_i, data["tile_height"].as_i, layers, palette)
    end

    # Reads a tile map JSON document from *source*, resolving tile IDs through *palette*.
    #
    # The document has the shape that `.from_json` parses.
    def self.load(source : Content::Source, palette : Hash(Int32, Tile)) : self
      source.open { |io| from_json(io, palette) }
    end

    # A caller may restrict extraction to visible columns and rows.
    def drawing(*, columns : Range(Int32, Int32) = 0...width, rows : Range(Int32, Int32) = 0...height,
                sampler : Sampler = Sampler.new(filter: :nearest)) : Drawing
      left, right = clamp_range(columns, width)
      top, bottom = clamp_range(rows, height)
      Drawing.record do |canvas|
        @layers.each do |layer|
          (top...bottom).each do |y|
            (left...right).each do |x|
              id = layer[y * width + x]
              next if id == 0
              canvas.save do
                canvas.translate((x * tile_width).to_f32, (y * tile_height).to_f32)
                canvas.scale(tile_width.to_f32, tile_height.to_f32)
                canvas.draw_mesh(Drawing::QUAD, Material.new(@palette[id].region, sampler))
              end
            end
          end
        end
      end
    end

    # Tile-space collision metadata as pixel rectangles, with adjacent cells merged.
    def solid_bounds : Array(Tuple(Int32, Int32, Int32, Int32))
      result = [] of Tuple(Int32, Int32, Int32, Int32)
      height.times do |y|
        start = nil.as(Int32?)
        (0..width).each do |x|
          if x < width && @layers.any? { |layer| solid?(layer[y * width + x]) }
            start ||= x
          elsif first = start
            result << {first * tile_width, y * tile_height, (x - first) * tile_width, tile_height}
            start = nil
          end
        end
      end
      result
    end

    # Like `#solid_bounds`, but returns `Garnet::Math::Rect` values whose
    # `x`/`y` are the top-left corner in map pixels (Y down).
    def solid_rects : Array(Garnet::Math::Rect)
      solid_bounds.map { |x, y, w, h| Garnet::Math::Rect.new(x.to_f32, y.to_f32, w.to_f32, h.to_f32) }
    end

    private def clamp_range(range, limit) : Tuple(Int32, Int32)
      finish = range.end.to_i64 + (range.excludes_end? ? 0 : 1)
      {range.begin.clamp(0, limit), finish.clamp(0_i64, limit.to_i64).to_i32}
    end

    private def solid?(id : Int32) : Bool
      id != 0 && @palette[id].solid
    end
  end
end
