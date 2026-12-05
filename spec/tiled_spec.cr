require "spec"
require "base64"
require "compress/gzip"
require "compress/zlib"
require "../src/garnet-graphics"

private def encode_gids_base64(gids : Array(UInt32), compression : String? = nil) : String
  raw = IO::Memory.new
  gids.each { |gid| raw.write_bytes(gid, IO::ByteFormat::LittleEndian) }
  payload = case compression
            when "zlib"
              buf = IO::Memory.new
              Compress::Zlib::Writer.open(buf, &.write(raw.to_slice))
              buf.to_slice
            when "gzip"
              buf = IO::Memory.new
              Compress::Gzip::Writer.open(buf, &.write(raw.to_slice))
              buf.to_slice
            else
              raw.to_slice
            end
  Base64.strict_encode(payload)
end

private def dummy_tileset_texture(width = 64, height = 32) : Garnet::Graphics::Texture
  Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(width, height, Bytes.new(width * height * 4, 255_u8)))
end

describe Garnet::Graphics::Tiled do
  it "parses .tmj JSON maps with external .tsj tilesets, zlib/gzip base64 layers, flips, animations, and objects" do
    tsj = <<-JSON
      {
        "name": "terrain",
        "tilewidth": 16,
        "tileheight": 16,
        "tilecount": 8,
        "columns": 4,
        "image": "tiles/terrain.png",
        "imagewidth": 64,
        "imageheight": 32,
        "tiles": [
          {
            "id": 0,
            "class": "wall",
            "properties": [{"name": "solid", "type": "bool", "value": true}],
            "objectgroup": {
              "objects": [{"id": 1, "x": 2, "y": 2, "width": 12, "height": 12}]
            }
          },
          {
            "id": 1,
            "animation": [{"tileid": 1, "duration": 120}, {"tileid": 2, "duration": 150}]
          }
        ]
      }
      JSON

    flipped = 2_u32 | Garnet::Graphics::Tiled::FLIPPED_HORIZONTALLY | Garnet::Graphics::Tiled::FLIPPED_DIAGONALLY
    zlib_data = encode_gids_base64([1_u32, 0_u32, flipped, 1_u32], "zlib")
    gzip_data = encode_gids_base64([0_u32, 2_u32, 0_u32, 0_u32], "gzip")

    tmj = <<-JSON
      {
        "width": 2,
        "height": 2,
        "tilewidth": 16,
        "tileheight": 16,
        "orientation": "orthogonal",
        "infinite": false,
        "backgroundcolor": "#202030",
        "properties": [{"name": "biome", "type": "string", "value": "coast"}],
        "tilesets": [{"firstgid": 1, "source": "terrain.tsj"}],
        "layers": [
          {
            "id": 1,
            "name": "ground",
            "type": "tilelayer",
            "width": 2,
            "height": 2,
            "encoding": "base64",
            "compression": "zlib",
            "data": "#{zlib_data}"
          },
          {
            "id": 2,
            "name": "group",
            "type": "group",
            "layers": [
              {
                "id": 3,
                "name": "decor",
                "type": "tilelayer",
                "width": 2,
                "height": 2,
                "opacity": 0.5,
                "encoding": "base64",
                "compression": "gzip",
                "data": "#{gzip_data}"
              },
              {
                "id": 4,
                "name": "hidden",
                "type": "tilelayer",
                "visible": false,
                "width": 2,
                "height": 2,
                "data": [1, 1, 1, 1]
              }
            ]
          },
          {
            "id": 5,
            "name": "entities",
            "type": "objectgroup",
            "objects": [
              {"id": 10, "name": "hero_spawn", "type": "spawn", "x": 8, "y": 12, "point": true},
              {"id": 11, "name": "trigger", "type": "zone", "x": 0, "y": 0, "width": 32, "height": 16,
               "polygon": [{"x": 0, "y": 0}, {"x": 16, "y": 0}, {"x": 8, "y": 16}]},
              {"id": 12, "name": "prop", "type": "crate", "x": 16, "y": 16, "width": 16, "height": 16, "gid": 2}
            ]
          },
          {
            "id": 6,
            "name": "backdrop",
            "type": "imagelayer",
            "image": "bg/sky.png",
            "parallaxx": 0.5
          }
        ]
      }
      JSON

    source = Garnet::Content::MemorySource.new(tmj.to_slice)
    map = Garnet::Graphics::Tiled::Map.load(source) do |path|
      path.should eq("terrain.tsj")
      Garnet::Graphics::Tiled::Tileset.parse(tsj)
    end

    map.width.should eq(2)
    map.height.should eq(2)
    map.orientation.should eq(Garnet::Graphics::Tiled::Orientation::Orthogonal)
    map.properties["biome"].should eq("coast")
    map.tile_layers.map(&.name).should eq(["ground", "decor"])
    map.tile_layers(include_hidden: true).map(&.name).should eq(["ground", "decor", "hidden"])
    map.image_layers.first.image.should eq("bg/sky.png")
    map.image_layers.first.parallax_x.should eq(0.5_f32)

    cell = map.tile_layers.first.cell(0, 1)
    cell.gid.should eq(2)
    cell.flipped_h?.should be_true
    cell.flipped_d?.should be_true
    cell.flipped_v?.should be_false

    anim = map.tile_info(2).try(&.animation)
    anim.should eq([
      Garnet::Graphics::Tiled::AnimationFrame.new(1, 120),
      Garnet::Graphics::Tiled::AnimationFrame.new(2, 150),
    ])

    spawns = map.objects(kind: "spawn")
    spawns.size.should eq(1)
    spawns.first.shape.should eq(Garnet::Graphics::Tiled::ObjectShape::Point)
    map.objects(name: "trigger").first.points.size.should eq(3)
    map.objects(name: "prop").first.shape.should eq(Garnet::Graphics::Tiled::ObjectShape::Tile)

    tex = dummy_tileset_texture
    tilemap = map.to_tilemap({"tiles/terrain.png" => tex})
    tilemap.width.should eq(2)
    tilemap.solid_bounds.should eq([{0, 0, 16, 16}, {16, 16, 16, 16}])

    # Tile collision object groups yield per-tile sub-rectangles
    collisions = map.collision_rects
    collisions.size.should eq(2)
    collisions.first.should eq(Garnet::Math::Rect.new(2_f32, 2_f32, 12_f32, 12_f32))

    # Drawing renders visible cells including flipped tiles
    drawing = map.drawing({"tiles/terrain.png" => tex})
    drawing.empty?.should be_false
  end

  it "parses .tmx XML maps with .tsx external tilesets, CSV layers, entities, and infinite chunks" do
    tsx = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <tileset name="dungeon" tilewidth="16" tileheight="16" tilecount="4" columns="2" margin="0" spacing="0">
        <image source="dungeon.png" width="32" height="32"/>
        <tile id="0">
          <properties>
            <property name="solid" type="bool" value="true"/>
            <property name="label" value="stone &amp; mortar"/>
          </properties>
        </tile>
      </tileset>
      XML

    tmx = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <!-- sample tmx map -->
      <map version="1.10" orientation="isometric" width="2" height="2" tilewidth="16" tileheight="16">
        <tileset firstgid="1" source="dungeon.tsx"/>
        <layer id="1" name="floor" width="2" height="2">
          <data encoding="csv">
            1,2,
            0,1
          </data>
        </layer>
        <objectgroup id="2" name="colliders">
          <object id="7" name="gate" class="door" x="10" y="20" width="16" height="32">
            <properties>
              <property name="locked" type="bool" value="true"/>
              <property name="key_id" type="int" value="42"/>
            </properties>
          </object>
          <object id="8" name="path" x="0" y="0">
            <polyline points="0,0 16,8 32,0"/>
          </object>
        </objectgroup>
      </map>
      XML

    map = Garnet::Graphics::Tiled::Map.parse(tmx) do |path|
      path.should eq("dungeon.tsx")
      Garnet::Graphics::Tiled::Tileset.parse(tsx)
    end

    map.orientation.should eq(Garnet::Graphics::Tiled::Orientation::Isometric)
    map.tile_layers.first.cell(0, 0).gid.should eq(1)
    map.tile_layers.first.cell(1, 0).gid.should eq(2)
    map.tile_layers.first.cell(0, 1).empty?.should be_true
    map.tile_info(1).try(&.properties["label"]).should eq("stone & mortar")

    gate = map.objects(name: "gate").first
    gate.kind.should eq("door")
    gate.properties["locked"].should eq(true)
    gate.properties["key_id"].should eq(42_i64)
    map.objects(name: "path").first.shape.should eq(Garnet::Graphics::Tiled::ObjectShape::Polyline)

    tex = dummy_tileset_texture(32, 32)
    tilemap = map.to_tilemap({"dungeon.png" => tex})
    tilemap.solid_bounds.should eq([{0, 0, 16, 16}, {16, 16, 16, 16}])
    map.collision_rects(object_layer_names: ["colliders"]).size.should eq(4)
  end

  it "parses infinite chunked maps and renders chunked drawings" do
    tmj = <<-JSON
      {
        "width": 4,
        "height": 4,
        "tilewidth": 16,
        "tileheight": 16,
        "infinite": true,
        "tilesets": [{"firstgid": 1, "name": "s", "tilewidth": 16, "tileheight": 16, "tilecount": 4, "columns": 2, "image": "s.png", "imagewidth": 32, "imageheight": 32}],
        "layers": [
          {
            "id": 1,
            "name": "world",
            "type": "tilelayer",
            "chunks": [
              {"x": -2, "y": 0, "width": 2, "height": 1, "data": [1, 2]}
            ]
          }
        ]
      }
      JSON

    map = Garnet::Graphics::Tiled::Map.from_json(tmj)
    map.infinite?.should be_true
    map.tile_layers.first.chunked?.should be_true
    map.tile_layers.first.chunks.first.x.should eq(-2)
    tex = dummy_tileset_texture(32, 32)
    expect_raises(Garnet::Graphics::Error) { map.to_tilemap({"s.png" => tex}) }
    map.drawing({"s.png" => tex}).empty?.should be_false
  end
end
