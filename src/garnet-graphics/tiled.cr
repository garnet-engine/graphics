require "base64"
require "compress/gzip"
require "compress/zlib"
require "json"
require "./tilemap"
require "./drawing"

module Garnet::Graphics
  # Pure-Crystal Tiled map (`.tmj` JSON and `.tmx` XML) and tileset
  # (`.tsj` JSON and `.tsx` XML) loader with direct conversion to `TileMap`
  # and `Drawing`.
  #
  # Supports CSV, base64 raw, base64+zlib, and base64+gzip tile layers, finite
  # and infinite chunked maps, GID flip/rotation flags, external tilesets,
  # tile animations, tile collision objects, object/image/group layers, and
  # typed custom properties without any external native XML dependency.
  module Tiled
    FLIPPED_HORIZONTALLY = 0x80000000_u32
    FLIPPED_VERTICALLY   = 0x40000000_u32
    FLIPPED_DIAGONALLY   = 0x20000000_u32
    ROTATED_HEX_120      = 0x10000000_u32
    GID_MASK             = 0x0FFFFFFF_u32

    alias PropertyValue = Bool | Int64 | Float64 | String
    alias Properties = Hash(String, PropertyValue)

    enum Orientation
      Orthogonal
      Isometric
      Staggered
      Hexagonal

      def self.parse_tiled(value : String?) : self
        case value.try(&.downcase)
        when "isometric" then Isometric
        when "staggered" then Staggered
        when "hexagonal" then Hexagonal
        else                  Orthogonal
        end
      end
    end

    enum ObjectShape
      Rectangle
      Ellipse
      Point
      Polygon
      Polyline
      Tile
    end

    # One decoded tile cell preserving Tiled's GID flip/rotation flags.
    struct Cell
      getter raw : UInt32

      def initialize(@raw : UInt32)
      end

      def gid : Int32
        (@raw & GID_MASK).to_i32
      end

      def empty? : Bool
        gid == 0
      end

      def flipped_h? : Bool
        (@raw & FLIPPED_HORIZONTALLY) != 0
      end

      def flipped_v? : Bool
        (@raw & FLIPPED_VERTICALLY) != 0
      end

      def flipped_d? : Bool
        (@raw & FLIPPED_DIAGONALLY) != 0
      end

      def rotated_hex_120? : Bool
        (@raw & ROTATED_HEX_120) != 0
      end
    end

    record AnimationFrame, tile_id : Int32, duration_ms : Int32

    record MapObject,
      id : Int32,
      name : String,
      kind : String,
      x : Float32,
      y : Float32,
      width : Float32,
      height : Float32,
      rotation : Float32,
      visible : Bool,
      shape : ObjectShape,
      gid : Cell? = nil,
      points : Array(Tuple(Float32, Float32)) = [] of Tuple(Float32, Float32),
      properties : Properties = Properties.new do
      # Axis-aligned bounding rectangle in map pixels.
      def rect : Garnet::Math::Rect
        Garnet::Math::Rect.new(x, y, width, height)
      end
    end

    record TileInfo,
      id : Int32,
      kind : String? = nil,
      image : String? = nil,
      properties : Properties = Properties.new,
      objects : Array(MapObject) = [] of MapObject,
      animation : Array(AnimationFrame) = [] of AnimationFrame

    class Tileset
      getter first_gid : Int32
      getter name : String
      getter source : String?
      getter image : String?
      getter image_width : Int32
      getter image_height : Int32
      getter tile_width : Int32
      getter tile_height : Int32
      getter tile_count : Int32
      getter columns : Int32
      getter margin : Int32
      getter spacing : Int32
      getter properties : Properties
      getter tiles : Hash(Int32, TileInfo)

      def initialize(@first_gid : Int32, @name : String, @tile_width : Int32, @tile_height : Int32,
                     @tile_count : Int32 = 0, @columns : Int32 = 0, @margin : Int32 = 0, @spacing : Int32 = 0,
                     @image : String? = nil, @image_width : Int32 = 0, @image_height : Int32 = 0,
                     @source : String? = nil, @properties : Properties = Properties.new,
                     @tiles : Hash(Int32, TileInfo) = {} of Int32 => TileInfo)
      end

      def with_first_gid(gid : Int32, source : String? = @source) : self
        self.class.new(gid, @name, @tile_width, @tile_height, @tile_count, @columns, @margin, @spacing,
          @image, @image_width, @image_height, source, @properties.dup, @tiles.dup)
      end

      def contains?(gid : Int32) : Bool
        return false if gid < @first_gid
        @tile_count <= 0 || gid < @first_gid + @tile_count
      end

      def local_id(gid : Int32) : Int32
        gid - @first_gid
      end

      def tile_info?(gid : Int32) : TileInfo?
        return unless contains?(gid)
        @tiles[local_id(gid)]?
      end

      # Computes the pixel source rect `{x, y, width, height}` for a local tile ID
      # on this tileset's spritesheet image.
      def tile_rect(local_tile_id : Int32) : Tuple(Int32, Int32, Int32, Int32)
        cols = @columns > 0 ? @columns : effective_columns
        raise ArgumentError.new("Tileset #{@name.inspect} has no grid columns") unless cols > 0
        col = local_tile_id % cols
        row = local_tile_id // cols
        {@margin + col * (@tile_width + @spacing), @margin + row * (@tile_height + @spacing), @tile_width, @tile_height}
      end

      def self.from_json(input : IO | String, first_gid : Int32 = 1) : self
        Tiled.parse_json_tileset(JSON.parse(input), first_gid)
      end

      def self.from_xml(input : IO | String, first_gid : Int32 = 1) : self
        text = input.is_a?(IO) ? input.gets_to_end : input
        node = MiniXML.parse(text)
        raise Error.new("Expected <tileset> root element") unless node.name == "tileset"
        Tiled.parse_xml_tileset(node, first_gid)
      end

      def self.parse(input : IO | String, first_gid : Int32 = 1) : self
        text = input.is_a?(IO) ? input.gets_to_end : input
        trimmed = text.lstrip
        trimmed.starts_with?('<') ? from_xml(trimmed, first_gid) : from_json(trimmed, first_gid)
      end

      def self.load(source : Content::Source, first_gid : Int32 = 1) : self
        source.open { |io| parse(io, first_gid) }
      end

      private def effective_columns : Int32
        return 0 if @image_width <= 0 || @tile_width <= 0
        (@image_width - 2 * @margin + @spacing) // (@tile_width + @spacing)
      end
    end

    record Chunk, x : Int32, y : Int32, width : Int32, height : Int32, cells : Array(Cell)

    abstract class Layer
      getter id : Int32
      getter name : String
      getter? visible : Bool
      getter opacity : Float32
      getter offset_x : Float32
      getter offset_y : Float32
      getter parallax_x : Float32
      getter parallax_y : Float32
      getter properties : Properties

      def initialize(@id : Int32, @name : String, @visible : Bool = true, @opacity : Float32 = 1_f32,
                     @offset_x : Float32 = 0_f32, @offset_y : Float32 = 0_f32,
                     @parallax_x : Float32 = 1_f32, @parallax_y : Float32 = 1_f32,
                     @properties : Properties = Properties.new)
      end
    end

    class TileLayer < Layer
      getter width : Int32
      getter height : Int32
      getter cells : Array(Cell)
      getter chunks : Array(Chunk)

      def initialize(id : Int32, name : String, @width : Int32, @height : Int32, @cells : Array(Cell),
                     @chunks : Array(Chunk) = [] of Chunk, **rest)
        super(id, name, **rest)
      end

      def cell(x : Int32, y : Int32) : Cell
        return Cell.new(0_u32) unless 0 <= x < @width && 0 <= y < @height
        index = y * @width + x
        index < @cells.size ? @cells[index] : Cell.new(0_u32)
      end

      def chunked? : Bool
        !@chunks.empty?
      end
    end

    class ObjectLayer < Layer
      getter objects : Array(MapObject)

      def initialize(id : Int32, name : String, @objects : Array(MapObject), **rest)
        super(id, name, **rest)
      end
    end

    class ImageLayer < Layer
      getter image : String?

      def initialize(id : Int32, name : String, @image : String?, **rest)
        super(id, name, **rest)
      end
    end

    class GroupLayer < Layer
      getter layers : Array(Layer)

      def initialize(id : Int32, name : String, @layers : Array(Layer), **rest)
        super(id, name, **rest)
      end
    end

    # Parsed Tiled map document (`.tmj` or `.tmx`).
    class Map
      getter width : Int32
      getter height : Int32
      getter tile_width : Int32
      getter tile_height : Int32
      getter orientation : Orientation
      getter? infinite : Bool
      getter background_color : String?
      getter tilesets : Array(Tileset)
      getter layers : Array(Layer)
      getter properties : Properties

      def initialize(@width : Int32, @height : Int32, @tile_width : Int32, @tile_height : Int32,
                     @orientation : Orientation, @infinite : Bool, @background_color : String?,
                     @tilesets : Array(Tileset), @layers : Array(Layer), @properties : Properties)
      end

      def self.from_json(input : IO | String) : self
        from_json(input) { |source| raise Error.new("External Tiled tileset requires a resolver block: #{source}") }
      end

      def self.from_json(input : IO | String, &resolve_tileset : String -> Tileset) : self
        Tiled.parse_json_map(JSON.parse(input), &resolve_tileset)
      end

      def self.from_xml(input : IO | String) : self
        from_xml(input) { |source| raise Error.new("External Tiled tileset requires a resolver block: #{source}") }
      end

      def self.from_xml(input : IO | String, &resolve_tileset : String -> Tileset) : self
        text = input.is_a?(IO) ? input.gets_to_end : input
        node = MiniXML.parse(text)
        raise Error.new("Expected <map> root element") unless node.name == "map"
        Tiled.parse_xml_map(node, &resolve_tileset)
      end

      def self.parse(input : IO | String) : self
        parse(input) { |source| raise Error.new("External Tiled tileset requires a resolver block: #{source}") }
      end

      def self.parse(input : IO | String, &resolve_tileset : String -> Tileset) : self
        text = input.is_a?(IO) ? input.gets_to_end : input
        trimmed = text.lstrip
        trimmed.starts_with?('<') ? from_xml(trimmed, &resolve_tileset) : from_json(trimmed, &resolve_tileset)
      end

      def self.load(source : Content::Source) : self
        source.open { |io| parse(io) }
      end

      def self.load(source : Content::Source, &resolve_tileset : String -> Tileset) : self
        source.open { |io| parse(io, &resolve_tileset) }
      end

      # Flattens all tile layers in draw order (expanding nested `GroupLayer`s).
      def tile_layers(*, include_hidden : Bool = false) : Array(TileLayer)
        result = [] of TileLayer
        collect_layers(@layers, include_hidden) { |layer| result << layer if layer.is_a?(TileLayer) }
        result
      end

      # Flattens all object layers in document order.
      def object_layers(*, include_hidden : Bool = false) : Array(ObjectLayer)
        result = [] of ObjectLayer
        collect_layers(@layers, include_hidden) { |layer| result << layer if layer.is_a?(ObjectLayer) }
        result
      end

      # Flattens all image layers in document order.
      def image_layers(*, include_hidden : Bool = false) : Array(ImageLayer)
        result = [] of ImageLayer
        collect_layers(@layers, include_hidden) { |layer| result << layer if layer.is_a?(ImageLayer) }
        result
      end

      # Finds objects across object layers matching optional *kind* and/or *name*.
      def objects(*, kind : String? = nil, name : String? = nil, include_hidden : Bool = false) : Array(MapObject)
        found = [] of MapObject
        object_layers(include_hidden: include_hidden).each do |layer|
          layer.objects.each do |obj|
            next if kind && obj.kind != kind
            next if name && obj.name != name
            found << obj
          end
        end
        found
      end

      # Returns the tileset owning *gid*, or `nil`.
      def tileset_for(gid : Int32) : Tileset?
        return if gid <= 0
        @tilesets.reverse_each do |tileset|
          return tileset if tileset.first_gid <= gid && tileset.contains?(gid)
        end
        nil
      end

      def tile_info(gid : Int32) : TileInfo?
        tileset_for(gid).try(&.tile_info?(gid))
      end

      # Builds a `Garnet::Graphics::TileMap` from finite visible tile layers.
      def to_tilemap(textures : Hash(String, Texture), *, solid_property : String = "solid",
                     solid_layers : Enumerable(String)? = nil) : TileMap
        to_tilemap(solid_property: solid_property, solid_layers: solid_layers) do |image_path|
          textures[image_path]? || raise Error.new("Missing texture for tileset image: #{image_path}")
        end
      end

      # Builds a `Garnet::Graphics::TileMap`, resolving each tileset image path via *resolve_texture*.
      def to_tilemap(*, solid_property : String = "solid", solid_layers : Enumerable(String)? = nil,
                     &resolve_texture : String -> Texture) : TileMap
        raise Error.new("Infinite chunked Tiled maps cannot be converted to a finite TileMap directly") if @infinite
        solid_layer_set = solid_layers.try(&.to_set)
        palette = build_palette(solid_property, &resolve_texture)
        grid_layers = tile_layers.map do |layer|
          force_solid = solid_layer_set.try(&.includes?(layer.name)) || false
          layer.cells.map do |cell|
            gid = cell.gid
            if force_solid && gid > 0 && (existing = palette[gid]?) && !existing.solid
              palette[gid] = Tile.new(existing.region, solid: true)
            end
            gid
          end
        end
        TileMap.new(@width, @height, @tile_width, @tile_height, grid_layers, palette)
      end

      # Records a 2D `Drawing` of all visible tile layers, honoring flip/diagonal flags,
      # layer offsets, and layer opacity.
      def drawing(textures : Hash(String, Texture), *, sampler : Sampler = Sampler.new(filter: :nearest)) : Drawing
        drawing(sampler: sampler) do |image_path|
          textures[image_path]? || raise Error.new("Missing texture for tileset image: #{image_path}")
        end
      end

      def drawing(*, sampler : Sampler = Sampler.new(filter: :nearest), &resolve_texture : String -> Texture) : Drawing
        palette = build_palette("solid", &resolve_texture)
        Drawing.record do |canvas|
          tile_layers.each do |layer|
            next if layer.opacity <= 0_f32
            tint = Color.new(1_f32, 1_f32, 1_f32, layer.opacity)
            if layer.chunked?
              layer.chunks.each do |chunk|
                draw_grid(canvas, chunk.cells, chunk.width, chunk.height, chunk.x, chunk.y, layer, palette, sampler, tint)
              end
            else
              draw_grid(canvas, layer.cells, layer.width, layer.height, 0, 0, layer, palette, sampler, tint)
            end
          end
        end
      end

      # Returns collision rectangles in map pixel coordinates collected from solid tiles,
      # tile collision object groups, and optionally named object layers.
      def collision_rects(*, solid_property : String = "solid",
                          object_layer_names : Enumerable(String)? = nil) : Array(Garnet::Math::Rect)
        rects = [] of Garnet::Math::Rect
        tile_layers.each do |layer|
          collect_tile_collisions(layer, solid_property, rects)
        end
        if names = object_layer_names
          name_set = names.to_set
          object_layers.each do |layer|
            next unless name_set.includes?(layer.name)
            layer.objects.each { |obj| rects << obj.rect if obj.visible }
          end
        end
        rects
      end

      private def build_palette(solid_property : String, & : String -> Texture) : Hash(Int32, Tile)
        palette = {} of Int32 => Tile
        resolved = {} of String => Texture
        @tilesets.each do |tileset|
          if img = tileset.image
            texture = resolved[img] ||= yield img
            count = tileset.tile_count > 0 ? tileset.tile_count : inferred_tile_count(tileset, texture)
            count.times do |local_id|
              gid = tileset.first_gid + local_id
              rx, ry, rw, rh = tileset.tile_rect(local_id)
              next if rx + rw > texture.width || ry + rh > texture.height
              region = TextureRegion.new(texture, rx, ry, width: rw, height: rh)
              palette[gid] = Tile.new(region, solid: tile_solid?(tileset.tiles[local_id]?, solid_property))
            end
          else
            tileset.tiles.each do |local_id, info|
              next unless tile_img = info.image
              texture = resolved[tile_img] ||= yield tile_img
              region = TextureRegion.new(texture)
              palette[tileset.first_gid + local_id] = Tile.new(region, solid: tile_solid?(info, solid_property))
            end
          end
        end
        palette
      end

      private def inferred_tile_count(tileset : Tileset, texture : Texture) : Int32
        cols = (texture.width - 2 * tileset.margin + tileset.spacing) // (tileset.tile_width + tileset.spacing)
        rows = (texture.height - 2 * tileset.margin + tileset.spacing) // (tileset.tile_height + tileset.spacing)
        {cols * rows, 0}.max
      end

      private def tile_solid?(info : TileInfo?, solid_property : String) : Bool
        return false unless info
        return true if info.properties[solid_property]? == true
        !info.objects.empty?
      end

      private def draw_grid(canvas : Recorder, cells : Array(Cell), cols : Int32, rows : Int32,
                            origin_x : Int32, origin_y : Int32, layer : TileLayer,
                            palette : Hash(Int32, Tile), sampler : Sampler, tint : Color) : Nil
        current_texture : Texture? = nil
        positions = [] of Float32
        uvs = [] of Float32
        indices = [] of UInt32

        rows.times do |row|
          cols.times do |col|
            index = row * cols + col
            break if index >= cells.size
            cell = cells[index]
            next if cell.empty?
            tile = palette[cell.gid]? || next
            if current_texture && !current_texture.resource.same?(tile.region.texture.resource)
              flush_tiled_batch(canvas, current_texture, positions, uvs, indices, sampler, tint)
              current_texture = nil
            end
            current_texture ||= tile.region.texture
            px = ((origin_x + col) * @tile_width + layer.offset_x).to_f32
            py = ((origin_y + row) * @tile_height + layer.offset_y).to_f32
            append_tiled_cell(positions, uvs, indices, cell, tile.region, px, py)
          end
        end

        flush_tiled_batch(canvas, current_texture, positions, uvs, indices, sampler, tint) if current_texture
      end

      private def append_tiled_cell(positions : Array(Float32), uvs : Array(Float32), indices : Array(UInt32),
                                    cell : Cell, region : TextureRegion, px : Float32, py : Float32) : Nil
        w = region.width.to_f32
        h = region.height.to_f32
        base = (positions.size // 2).to_u32
        positions << px << py << px << (py + h) << (px + w) << py << (px + w) << (py + h)

        # Map local quad corners (0,0), (0,1), (1,0), (1,1) through Tiled flip flags.
        # Matches apply_cell_flip (rotate +90 then scale) in UV space.
        corners = tiled_cell_uvs(cell)
        corners.each do |(lu, lv)|
          u, v = region.uv(lu, lv)
          uvs << u << v
        end
        indices << base << (base + 1_u32) << (base + 2_u32) << (base + 2_u32) << (base + 1_u32) << (base + 3_u32)
      end

      private def tiled_cell_uvs(cell : Cell) : StaticArray(Tuple(Float32, Float32), 4)
        u0 = cell.flipped_h? ? 1_f32 : 0_f32
        u1 = cell.flipped_h? ? 0_f32 : 1_f32
        v0 = cell.flipped_v? ? 1_f32 : 0_f32
        v1 = cell.flipped_v? ? 0_f32 : 1_f32
        if cell.flipped_d?
          # Anti-diagonal transpose swaps U and V after H/V flips.
          StaticArray[{v0, u0}, {v0, u1}, {v1, u0}, {v1, u1}]
        else
          StaticArray[{u0, v0}, {u0, v1}, {u1, v0}, {u1, v1}]
        end
      end

      private def flush_tiled_batch(canvas : Recorder, texture : Texture,
                                    positions : Array(Float32), uvs : Array(Float32), indices : Array(UInt32),
                                    sampler : Sampler, tint : Color) : Nil
        return if indices.empty?
        mesh = Mesh.new(Stream(Float32).new(positions.dup), Stream(Float32).new(uvs.dup), Stream(UInt32).new(indices.dup))
        canvas.draw_mesh(mesh, Material.new(TextureRegion.new(texture), sampler, tint))
        positions.clear
        uvs.clear
        indices.clear
      end

      private def collect_tile_collisions(layer : TileLayer, solid_property : String, rects : Array(Garnet::Math::Rect)) : Nil
        if layer.chunked?
          layer.chunks.each do |chunk|
            collect_grid_collisions(chunk.cells, chunk.width, chunk.height, chunk.x, chunk.y, layer, solid_property, rects)
          end
        else
          collect_grid_collisions(layer.cells, layer.width, layer.height, 0, 0, layer, solid_property, rects)
        end
      end

      private def collect_grid_collisions(cells : Array(Cell), cols : Int32, rows : Int32,
                                          origin_x : Int32, origin_y : Int32, layer : TileLayer,
                                          solid_property : String, rects : Array(Garnet::Math::Rect)) : Nil
        rows.times do |row|
          cols.times do |col|
            index = row * cols + col
            break if index >= cells.size
            gid = cells[index].gid
            next if gid == 0
            info = tile_info(gid) || next
            base_x = ((origin_x + col) * @tile_width).to_f32 + layer.offset_x
            base_y = ((origin_y + row) * @tile_height).to_f32 + layer.offset_y
            if !info.objects.empty?
              info.objects.each do |obj|
                rects << Garnet::Math::Rect.new(base_x + obj.x, base_y + obj.y, obj.width, obj.height)
              end
            elsif info.properties[solid_property]? == true
              rects << Garnet::Math::Rect.new(base_x, base_y, @tile_width.to_f32, @tile_height.to_f32)
            end
          end
        end
      end

      private def collect_layers(list : Array(Layer), include_hidden : Bool, &block : Layer ->) : Nil
        list.each do |layer|
          next unless include_hidden || layer.visible?
          if layer.is_a?(GroupLayer)
            collect_layers(layer.layers, include_hidden, &block)
          else
            yield layer
          end
        end
      end
    end

    # ---- JSON (.tmj / .tsj) parsing ----

    protected def self.parse_json_map(doc : JSON::Any, & : String -> Tileset) : Map
      width = doc["width"].as_i
      height = doc["height"].as_i
      tile_width = doc["tilewidth"].as_i
      tile_height = doc["tileheight"].as_i
      orientation = Orientation.parse_tiled(doc["orientation"]?.try(&.as_s?))
      infinite = doc["infinite"]?.try(&.as_bool?) || false
      bg = doc["backgroundcolor"]?.try(&.as_s?)
      properties = parse_json_properties(doc["properties"]?)

      tilesets = (doc["tilesets"]?.try(&.as_a?) || [] of JSON::Any).map do |entry|
        first_gid = entry["firstgid"]?.try(&.as_i?) || 1
        if src = entry["source"]?.try(&.as_s?)
          yield(src).with_first_gid(first_gid, src)
        else
          parse_json_tileset(entry, first_gid)
        end
      end
      tilesets.sort_by!(&.first_gid)

      layers = (doc["layers"]?.try(&.as_a?) || [] of JSON::Any).compact_map { |entry| parse_json_layer(entry) }
      Map.new(width, height, tile_width, tile_height, orientation, infinite, bg, tilesets, layers, properties)
    end

    protected def self.parse_json_tileset(doc : JSON::Any, first_gid : Int32) : Tileset
      tiles = parse_json_tiles(doc["tiles"]?)
      Tileset.new(
        first_gid: first_gid,
        name: json_str(doc, "name"),
        tile_width: json_int(doc, "tilewidth"),
        tile_height: json_int(doc, "tileheight"),
        tile_count: json_int(doc, "tilecount"),
        columns: json_int(doc, "columns"),
        margin: json_int(doc, "margin"),
        spacing: json_int(doc, "spacing"),
        image: doc["image"]?.try(&.as_s?),
        image_width: json_int(doc, "imagewidth"),
        image_height: json_int(doc, "imageheight"),
        properties: parse_json_properties(doc["properties"]?),
        tiles: tiles
      )
    end

    private def self.parse_json_tiles(node : JSON::Any?) : Hash(Int32, TileInfo)
      tiles = {} of Int32 => TileInfo
      return tiles unless node
      (node.as_a? || [] of JSON::Any).each do |entry|
        id = entry["id"].as_i
        kind = entry["type"]?.try(&.as_s?) || entry["class"]?.try(&.as_s?)
        image = entry["image"]?.try(&.as_s?)
        props = parse_json_properties(entry["properties"]?)
        objects = parse_json_tile_objects(entry["objectgroup"]?)
        animation = (entry["animation"]?.try(&.as_a?) || [] of JSON::Any).map do |frame|
          AnimationFrame.new(frame["tileid"].as_i, frame["duration"].as_i)
        end
        tiles[id] = TileInfo.new(id, kind, image, props, objects, animation)
      end
      tiles
    end

    private def self.json_int(doc : JSON::Any, key : String, default : Int32 = 0) : Int32
      doc[key]?.try(&.as_i?) || default
    end

    private def self.json_str(doc : JSON::Any, key : String, default : String = "") : String
      doc[key]?.try(&.as_s?) || default
    end

    private def self.parse_json_tile_objects(node : JSON::Any?) : Array(MapObject)
      return [] of MapObject unless node
      (node["objects"]?.try(&.as_a?) || [] of JSON::Any).map { |obj| parse_json_object(obj) }
    end

    private def self.parse_json_layer(doc : JSON::Any) : Layer?
      kind = doc["type"]?.try(&.as_s?)
      id = doc["id"]?.try(&.as_i?) || 0
      name = doc["name"]?.try(&.as_s?) || ""
      visible = doc["visible"]?.try(&.as_bool?)
      visible = true if visible.nil?
      opacity = json_float(doc["opacity"]?, 1_f32)
      offset_x = json_float(doc["offsetx"]?, 0_f32)
      offset_y = json_float(doc["offsety"]?, 0_f32)
      parallax_x = json_float(doc["parallaxx"]?, 1_f32)
      parallax_y = json_float(doc["parallaxy"]?, 1_f32)
      props = parse_json_properties(doc["properties"]?)

      case kind
      when "tilelayer"
        parse_json_tile_layer(doc, id, name, visible, opacity, offset_x, offset_y, parallax_x, parallax_y, props)
      when "objectgroup"
        objects = (doc["objects"]?.try(&.as_a?) || [] of JSON::Any).map { |obj| parse_json_object(obj) }
        ObjectLayer.new(id, name, objects, visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      when "imagelayer"
        ImageLayer.new(id, name, doc["image"]?.try(&.as_s?), visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      when "group"
        children = [] of Layer
        (doc["layers"]?.try(&.as_a?) || [] of JSON::Any).each do |child|
          parse_json_layer(child).try { |layer| children << layer }
        end
        GroupLayer.new(id, name, children, visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      end
    end

    private def self.parse_json_tile_layer(doc : JSON::Any, id : Int32, name : String, visible : Bool, opacity : Float32,
                                           offset_x : Float32, offset_y : Float32, parallax_x : Float32, parallax_y : Float32,
                                           props : Properties) : TileLayer
      width = doc["width"]?.try(&.as_i?) || 0
      height = doc["height"]?.try(&.as_i?) || 0
      encoding = doc["encoding"]?.try(&.as_s?)
      compression = doc["compression"]?.try(&.as_s?)
      chunks = [] of Chunk
      cells = [] of Cell

      if raw_chunks = doc["chunks"]?.try(&.as_a?)
        chunks = raw_chunks.map do |chunk|
          Chunk.new(chunk["x"].as_i, chunk["y"].as_i, chunk["width"].as_i, chunk["height"].as_i,
            decode_json_cells(chunk["data"], encoding, compression))
        end
      elsif data = doc["data"]?
        cells = decode_json_cells(data, encoding, compression)
      end

      TileLayer.new(id, name, width, height, cells, chunks, visible: visible, opacity: opacity,
        offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
    end

    private def self.decode_json_cells(data : JSON::Any, encoding : String?, compression : String?) : Array(Cell)
      if arr = data.as_a?
        arr.map { |item| Cell.new(item.as_i64.to_u32) }
      elsif text = data.as_s?
        decode_encoded_cells(text, encoding || "base64", compression)
      else
        [] of Cell
      end
    end

    private def self.parse_json_object(obj : JSON::Any) : MapObject
      gid_val = obj["gid"]?.try(&.as_i64?)
      gid = gid_val ? Cell.new(gid_val.to_u32) : nil
      shape, points = parse_json_object_shape(obj, gid)
      visible = obj["visible"]?.try(&.as_bool?)
      visible = true if visible.nil?
      MapObject.new(
        id: obj["id"]?.try(&.as_i?) || 0,
        name: obj["name"]?.try(&.as_s?) || "",
        kind: obj["type"]?.try(&.as_s?) || obj["class"]?.try(&.as_s?) || "",
        x: json_float(obj["x"]?, 0_f32),
        y: json_float(obj["y"]?, 0_f32),
        width: json_float(obj["width"]?, 0_f32),
        height: json_float(obj["height"]?, 0_f32),
        rotation: json_float(obj["rotation"]?, 0_f32),
        visible: visible,
        shape: shape,
        gid: gid,
        points: points,
        properties: parse_json_properties(obj["properties"]?)
      )
    end

    private def self.parse_json_object_shape(obj : JSON::Any, gid : Cell?) : Tuple(ObjectShape, Array(Tuple(Float32, Float32)))
      return {ObjectShape::Tile, [] of Tuple(Float32, Float32)} if gid
      return {ObjectShape::Ellipse, [] of Tuple(Float32, Float32)} if obj["ellipse"]?.try(&.as_bool?)
      return {ObjectShape::Point, [] of Tuple(Float32, Float32)} if obj["point"]?.try(&.as_bool?)
      if poly = obj["polygon"]?.try(&.as_a?)
        return {ObjectShape::Polygon, poly.map { |point| {json_float(point["x"]?, 0_f32), json_float(point["y"]?, 0_f32)} }}
      end
      if line = obj["polyline"]?.try(&.as_a?)
        return {ObjectShape::Polyline, line.map { |point| {json_float(point["x"]?, 0_f32), json_float(point["y"]?, 0_f32)} }}
      end
      {ObjectShape::Rectangle, [] of Tuple(Float32, Float32)}
    end

    private def self.parse_json_properties(node : JSON::Any?) : Properties
      props = Properties.new
      return props unless node
      (node.as_a? || [] of JSON::Any).each do |entry|
        name = entry["name"]?.try(&.as_s?) || next
        raw = entry["value"]? || next
        val = convert_json_property(raw)
        props[name] = val unless val.nil?
      end
      props
    end

    private def self.convert_json_property(raw : JSON::Any) : PropertyValue?
      if (b = raw.as_bool?) != nil
        b
      elsif i = raw.as_i64?
        i
      elsif f = raw.as_f?
        f
      elsif s = raw.as_s?
        s
      end
    end

    private def self.json_float(node : JSON::Any?, default : Float32) : Float32
      return default unless node
      if f = node.as_f?
        f.to_f32
      elsif i = node.as_i64?
        i.to_f32
      else
        default
      end
    end

    # ---- XML (.tmx / .tsx) parsing ----

    protected def self.parse_xml_map(node : MiniXML::Node, & : String -> Tileset) : Map
      width = node.int_attr("width")
      height = node.int_attr("height")
      tile_width = node.int_attr("tilewidth")
      tile_height = node.int_attr("tileheight")
      orientation = Orientation.parse_tiled(node["orientation"]?)
      infinite = node.int_attr("infinite", 0) != 0
      bg = node["backgroundcolor"]?
      properties = parse_xml_properties(node.child("properties"))

      tilesets = node.children("tileset").map do |tileset_node|
        first_gid = tileset_node.int_attr("firstgid", 1)
        if src = tileset_node["source"]?
          yield(src).with_first_gid(first_gid, src)
        else
          parse_xml_tileset(tileset_node, first_gid)
        end
      end
      tilesets.sort_by!(&.first_gid)

      layers = node.children.compact_map { |child| parse_xml_layer(child) }
      Map.new(width, height, tile_width, tile_height, orientation, infinite, bg, tilesets, layers, properties)
    end

    protected def self.parse_xml_tileset(node : MiniXML::Node, first_gid : Int32) : Tileset
      image_node = node.child("image")
      tiles = {} of Int32 => TileInfo
      node.children("tile").each do |tile_node|
        id = tile_node.int_attr("id")
        kind = tile_node["type"]? || tile_node["class"]?
        img = tile_node.child("image").try(&.["source"]?)
        props = parse_xml_properties(tile_node.child("properties"))
        objects = tile_node.child("objectgroup").try { |group| group.children("object").map { |obj| parse_xml_object(obj) } } || [] of MapObject
        animation = tile_node.child("animation").try do |anim|
          anim.children("frame").map { |frame| AnimationFrame.new(frame.int_attr("tileid"), frame.int_attr("duration")) }
        end || [] of AnimationFrame
        tiles[id] = TileInfo.new(id, kind, img, props, objects, animation)
      end

      Tileset.new(
        first_gid: first_gid,
        name: node["name"]? || "",
        tile_width: node.int_attr("tilewidth"),
        tile_height: node.int_attr("tileheight"),
        tile_count: node.int_attr("tilecount", 0),
        columns: node.int_attr("columns", 0),
        margin: node.int_attr("margin", 0),
        spacing: node.int_attr("spacing", 0),
        image: image_node.try(&.["source"]?),
        image_width: image_node.try(&.int_attr("width", 0)) || 0,
        image_height: image_node.try(&.int_attr("height", 0)) || 0,
        properties: parse_xml_properties(node.child("properties")),
        tiles: tiles
      )
    end

    private def self.parse_xml_layer(node : MiniXML::Node) : Layer?
      return unless node.name.in?("layer", "objectgroup", "imagelayer", "group")
      id = node.int_attr("id", 0)
      name = node["name"]? || ""
      visible = node.int_attr("visible", 1) != 0
      opacity = node.float_attr("opacity", 1_f32)
      offset_x = node.float_attr("offsetx", 0_f32)
      offset_y = node.float_attr("offsety", 0_f32)
      parallax_x = node.float_attr("parallaxx", 1_f32)
      parallax_y = node.float_attr("parallaxy", 1_f32)
      props = parse_xml_properties(node.child("properties"))

      case node.name
      when "layer"
        parse_xml_tile_layer(node, id, name, visible, opacity, offset_x, offset_y, parallax_x, parallax_y, props)
      when "objectgroup"
        objects = node.children("object").map { |obj| parse_xml_object(obj) }
        ObjectLayer.new(id, name, objects, visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      when "imagelayer"
        img = node.child("image").try(&.["source"]?)
        ImageLayer.new(id, name, img, visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      when "group"
        children = [] of Layer
        node.children.each do |child|
          parse_xml_layer(child).try { |layer| children << layer }
        end
        GroupLayer.new(id, name, children, visible: visible, opacity: opacity,
          offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
      end
    end

    private def self.parse_xml_tile_layer(node : MiniXML::Node, id : Int32, name : String, visible : Bool, opacity : Float32,
                                          offset_x : Float32, offset_y : Float32, parallax_x : Float32, parallax_y : Float32,
                                          props : Properties) : TileLayer
      width = node.int_attr("width", 0)
      height = node.int_attr("height", 0)
      cells = [] of Cell
      chunks = [] of Chunk
      if data = node.child("data")
        encoding = data["encoding"]? || "xml"
        compression = data["compression"]?
        xml_chunks = data.children("chunk")
        if !xml_chunks.empty?
          chunks = xml_chunks.map do |chunk|
            Chunk.new(chunk.int_attr("x"), chunk.int_attr("y"), chunk.int_attr("width"), chunk.int_attr("height"),
              decode_xml_data(chunk, encoding, compression))
          end
        else
          cells = decode_xml_data(data, encoding, compression)
        end
      end
      TileLayer.new(id, name, width, height, cells, chunks, visible: visible, opacity: opacity,
        offset_x: offset_x, offset_y: offset_y, parallax_x: parallax_x, parallax_y: parallax_y, properties: props)
    end

    private def self.decode_xml_data(node : MiniXML::Node, encoding : String, compression : String?) : Array(Cell)
      if encoding == "xml"
        node.children("tile").map { |tile| Cell.new(tile.u32_attr("gid", 0_u32)) }
      else
        decode_encoded_cells(node.text, encoding, compression)
      end
    end

    private def self.parse_xml_object(node : MiniXML::Node) : MapObject
      gid = node["gid"]?.try { |val| Cell.new(val.to_u32) }
      shape, points = parse_xml_object_shape(node, gid)
      MapObject.new(
        id: node.int_attr("id", 0),
        name: node["name"]? || "",
        kind: node["type"]? || node["class"]? || "",
        x: node.float_attr("x", 0_f32),
        y: node.float_attr("y", 0_f32),
        width: node.float_attr("width", 0_f32),
        height: node.float_attr("height", 0_f32),
        rotation: node.float_attr("rotation", 0_f32),
        visible: node.int_attr("visible", 1) != 0,
        shape: shape,
        gid: gid,
        points: points,
        properties: parse_xml_properties(node.child("properties"))
      )
    end

    private def self.parse_xml_object_shape(node : MiniXML::Node, gid : Cell?) : Tuple(ObjectShape, Array(Tuple(Float32, Float32)))
      return {ObjectShape::Tile, [] of Tuple(Float32, Float32)} if gid
      return {ObjectShape::Ellipse, [] of Tuple(Float32, Float32)} if node.child("ellipse")
      return {ObjectShape::Point, [] of Tuple(Float32, Float32)} if node.child("point")
      if poly = node.child("polygon")
        return {ObjectShape::Polygon, parse_xml_points(poly["points"]? || "")}
      end
      if line = node.child("polyline")
        return {ObjectShape::Polyline, parse_xml_points(line["points"]? || "")}
      end
      {ObjectShape::Rectangle, [] of Tuple(Float32, Float32)}
    end

    private def self.parse_xml_points(text : String) : Array(Tuple(Float32, Float32))
      text.split(' ', remove_empty: true).compact_map do |pair|
        parts = pair.split(',')
        next unless parts.size == 2
        {parts[0].to_f32, parts[1].to_f32}
      end
    end

    private def self.parse_xml_properties(node : MiniXML::Node?) : Properties
      props = Properties.new
      return props unless node
      node.children("property").each do |entry|
        name = entry["name"]? || next
        raw = entry["value"]? || entry.text
        props[name] = case entry["type"]?
                      when "bool"          then raw == "true"
                      when "int", "object" then raw.to_i64
                      when "float"         then raw.to_f64
                      else                      raw
                      end
      end
      props
    end

    # ---- Tile data codecs (CSV, base64 raw/zlib/gzip) ----

    private def self.decode_encoded_cells(text : String, encoding : String, compression : String?) : Array(Cell)
      case encoding.downcase
      when "csv"
        text.split(',').compact_map do |token|
          stripped = token.strip
          next if stripped.empty?
          Cell.new(stripped.to_u32)
        end
      when "base64"
        raw = Base64.decode(text.strip)
        bytes = decompress_layer(raw, compression)
        raise Error.new("Tiled base64 layer byte length must be a multiple of 4") unless bytes.size % 4 == 0
        count = bytes.size // 4
        io = IO::Memory.new(bytes)
        Array(Cell).new(count) { Cell.new(io.read_bytes(UInt32, IO::ByteFormat::LittleEndian)) }
      else
        raise Error.new("Unsupported Tiled layer encoding: #{encoding}")
      end
    end

    private def self.decompress_layer(raw : Bytes, compression : String?) : Bytes
      case compression.try(&.downcase)
      when nil, ""
        raw
      when "zlib"
        Compress::Zlib::Reader.open(IO::Memory.new(raw), &.getb_to_end)
      when "gzip"
        Compress::Gzip::Reader.open(IO::Memory.new(raw), &.getb_to_end)
      else
        raise Error.new("Unsupported Tiled layer compression: #{compression}")
      end
    end

    # Minimal pure-Crystal XML parser for Tiled `.tmx` and `.tsx` documents,
    # avoiding any native `libxml2` link dependency on Windows, mobile, or web.
    module MiniXML
      class Node
        getter name : String
        getter attributes : Hash(String, String)
        getter children : Array(Node)
        property text : String = ""

        def initialize(@name : String, @attributes : Hash(String, String) = {} of String => String)
          @children = [] of Node
        end

        def []?(key : String) : String?
          @attributes[key]?
        end

        def int_attr(key : String, default : Int32 = 0) : Int32
          @attributes[key]?.try(&.to_i32) || default
        end

        def u32_attr(key : String, default : UInt32 = 0_u32) : UInt32
          @attributes[key]?.try(&.to_u32) || default
        end

        def float_attr(key : String, default : Float32 = 0_f32) : Float32
          @attributes[key]?.try(&.to_f32) || default
        end

        def child(tag : String) : Node?
          @children.find { |entry| entry.name == tag }
        end

        def children(tag : String) : Array(Node)
          @children.select { |entry| entry.name == tag }
        end
      end

      def self.parse(xml : String) : Node
        Parser.new(xml).parse
      end

      private class Parser
        @pos = 0

        def initialize(@src : String)
        end

        def parse : Node
          skip_misc
          raise Error.new("Empty XML document") if eof?
          read_element
        end

        private def read_element : Node
          expect('<')
          tag = read_name
          attrs = read_attributes
          skip_ws
          if peek? == '/'
            @pos += 1
            expect('>')
            return Node.new(tag, attrs)
          end
          expect('>')
          node = Node.new(tag, attrs)
          read_children(node, tag)
          node
        end

        private def read_children(node : Node, closing_tag : String) : Nil
          text_io = IO::Memory.new
          until eof?
            if @src[@pos] == '<'
              if starts_with?("</")
                @pos += 2
                end_tag = read_name
                skip_ws
                expect('>')
                raise Error.new("Mismatched XML closing tag </#{end_tag}> for <#{closing_tag}>") unless end_tag == closing_tag
                node.text = unescape(text_io.to_s)
                return
              elsif starts_with?("<!--")
                skip_until("-->")
              elsif starts_with?("<![CDATA[")
                @pos += 9
                finish = @src.index("]]>", @pos) || raise Error.new("Unterminated CDATA section")
                text_io << @src[@pos...finish]
                @pos = finish + 3
              elsif starts_with?("<?")
                skip_until("?>")
              else
                node.children << read_element
              end
            else
              text_io << @src[@pos]
              @pos += 1
            end
          end
          raise Error.new("Unexpected end of XML inside <#{closing_tag}>")
        end

        private def read_attributes : Hash(String, String)
          attrs = {} of String => String
          loop do
            skip_ws
            break if eof? || @src[@pos] == '>' || @src[@pos] == '/'
            key = read_name
            skip_ws
            expect('=')
            skip_ws
            quote = @src[@pos]? || raise Error.new("Expected attribute quote")
            raise Error.new("Expected attribute quote") unless quote == '"' || quote == '\''
            @pos += 1
            start = @pos
            finish = @src.index(quote, @pos) || raise Error.new("Unterminated XML attribute #{key}")
            attrs[key] = unescape(@src[start...finish])
            @pos = finish + 1
          end
          attrs
        end

        private def skip_misc : Nil
          loop do
            skip_ws
            if starts_with?("<?")
              skip_until("?>")
            elsif starts_with?("<!--")
              skip_until("-->")
            elsif starts_with?("<!DOCTYPE")
              skip_until(">")
            else
              break
            end
          end
        end

        private def skip_ws : Nil
          while @pos < @src.bytesize && @src[@pos].ascii_whitespace?
            @pos += 1
          end
        end

        private def read_name : String
          start = @pos
          while @pos < @src.bytesize
            ch = @src[@pos]
            break if ch.ascii_whitespace? || ch == '>' || ch == '/' || ch == '=' || ch == '<'
            @pos += 1
          end
          raise Error.new("Expected XML identifier") if @pos == start
          @src[start...@pos]
        end

        private def skip_until(marker : String) : Nil
          idx = @src.index(marker, @pos) || raise Error.new("Unterminated XML construct (#{marker})")
          @pos = idx + marker.bytesize
        end

        private def starts_with?(prefix : String) : Bool
          @pos + prefix.bytesize <= @src.bytesize && @src.byte_slice(@pos, prefix.bytesize) == prefix
        end

        private def expect(char : Char) : Nil
          raise Error.new("Expected '#{char}' in XML") if eof? || @src[@pos] != char
          @pos += 1
        end

        private def peek? : Char?
          @src[@pos]?
        end

        private def eof? : Bool
          @pos >= @src.bytesize
        end

        private def unescape(text : String) : String
          return text unless text.includes?('&')
          text.gsub(/&(#x[0-9a-fA-F]+|#[0-9]+|amp|lt|gt|quot|apos);/) do |_|
            body = $1
            case body
            when "amp"  then "&"
            when "lt"   then "<"
            when "gt"   then ">"
            when "quot" then "\""
            when "apos" then "'"
            else
              code = body.starts_with?("#x") ? body[2..].to_i(16) : body[1..].to_i
              code.chr.to_s
            end
          end
        end
      end
    end
  end

  # Default `Content::Importer` for Tiled maps (`.tmj`, `.tmx`). Validates the
  # map structure on import and reports external `.tsj`/`.tsx` tileset sources
  # as dependencies for hot-reload tracking.
  class TiledMapImporter < Content::Importer
    def kind : String
      "tilemap"
    end

    def extensions : Array(String)
      [".tmj", ".tmx"]
    end

    def import(source : Content::Source, settings : JSON::Any, output : IO) : Nil
      bytes = source.open(&.getb_to_end)
      Tiled::Map.load(Content::MemorySource.new(bytes)) do |external_path|
        Tiled::Tileset.new(first_gid: 1, name: external_path, tile_width: 1, tile_height: 1, tile_count: 0, columns: 0)
      end
      output.write(bytes)
    end

    def dependencies(source : Content::Source, settings : JSON::Any) : Array(String)
      deps = [] of String
      Tiled::Map.load(source) do |external_path|
        deps << external_path unless deps.includes?(external_path)
        Tiled::Tileset.new(first_gid: 1, name: external_path, tile_width: 1, tile_height: 1, tile_count: 0, columns: 0)
      end
      deps
    rescue
      [] of String
    end
  end

  TILED_MAP_IMPORTER     = TiledMapImporter.new
  TILED_TILESET_IMPORTER = Content::Importer.loader("tileset", [".tsj", ".tsx"], Tiled::Tileset)

  Content::Importer.register(TILED_MAP_IMPORTER)
  Content::Importer.register(TILED_TILESET_IMPORTER)
end
