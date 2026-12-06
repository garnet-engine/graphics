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
    # Merges contiguous tiles sharing a texture per layer into batched meshes.
    def drawing(*, columns : Range(Int32, Int32) = 0...width, rows : Range(Int32, Int32) = 0...height,
                sampler : Sampler = Sampler.new(filter: :nearest)) : Drawing
      left, right = clamp_range(columns, width)
      top, bottom = clamp_range(rows, height)
      Drawing.record do |canvas|
        @layers.each do |layer|
          emit_batched_layer(canvas, layer, left, right, top, bottom, sampler)
        end
      end
    end

    private def emit_batched_layer(canvas : Recorder, layer : Array(Int32),
                                   left : Int32, right : Int32, top : Int32, bottom : Int32,
                                   sampler : Sampler) : Nil
      current_texture : Texture? = nil
      positions = [] of Float32
      uvs = [] of Float32
      indices = [] of UInt32

      (top...bottom).each do |row|
        (left...right).each do |col|
          id = layer[row * width + col]
          next if id == 0
          region = @palette[id].region
          if current_texture && !current_texture.resource.same?(region.texture.resource)
            flush_tile_batch(canvas, current_texture, positions, uvs, indices, sampler)
            current_texture = nil
          end
          current_texture ||= region.texture
          append_tile_quad(positions, uvs, indices, (col * tile_width).to_f32, (row * tile_height).to_f32,
            tile_width.to_f32, tile_height.to_f32, region)
        end
      end

      flush_tile_batch(canvas, current_texture, positions, uvs, indices, sampler) if current_texture
    end

    private def append_tile_quad(positions : Array(Float32), uvs : Array(Float32), indices : Array(UInt32),
                                 px : Float32, py : Float32, tw : Float32, th : Float32, region : TextureRegion) : Nil
      base = (positions.size // 2).to_u32
      positions << px << py << px << (py + th) << (px + tw) << py << (px + tw) << (py + th)
      u0, v0 = region.uv(0_f32, 0_f32)
      u1, v1 = region.uv(0_f32, 1_f32)
      u2, v2 = region.uv(1_f32, 0_f32)
      u3, v3 = region.uv(1_f32, 1_f32)
      uvs << u0 << v0 << u1 << v1 << u2 << v2 << u3 << v3
      indices << base << (base + 1_u32) << (base + 2_u32) << (base + 2_u32) << (base + 1_u32) << (base + 3_u32)
    end

    private def flush_tile_batch(canvas : Recorder, texture : Texture,
                                 positions : Array(Float32), uvs : Array(Float32), indices : Array(UInt32),
                                 sampler : Sampler) : Nil
      return if indices.empty?
      mesh = Mesh.new(Stream(Float32).new(positions.dup), Stream(Float32).new(uvs.dup), Stream(UInt32).new(indices.dup))
      canvas.draw_mesh(mesh, Material.new(TextureRegion.new(texture), sampler))
      positions.clear
      uvs.clear
      indices.clear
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
