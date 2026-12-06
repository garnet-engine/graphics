require "spec"
require "../src/garnet-graphics"

alias TileGraphics = Garnet::Graphics

describe TileGraphics::SpriteAtlas do
  it "packs named images and extrudes edges into padding" do
    red = TileGraphics::Image.new(1, 1, Bytes[255, 0, 0, 255])
    blue = TileGraphics::Image.new(1, 1, Bytes[0, 0, 255, 255])
    atlas = TileGraphics::SpriteAtlas.pack({"red" => red, "blue" => blue}, width: 6, max_height: 8)
    atlas["red"].texture.should eq(atlas["blue"].texture)
    atlas["blue"].width.should eq(1)
    atlas.image.height.should eq(3)
    region = atlas["red"]
    corner = (region.y - 1) * atlas.image.row_stride + (region.x - 1) * 4
    atlas.image.pixels[corner].should eq(255_u8)
  end
end

describe TileGraphics::TileMap do
  it "loads layers, emits a drawing, and merges adjacent solid cells" do
    region = TileGraphics::TextureRegion.new(TileGraphics::Drawing.white)
    map = TileGraphics::TileMap.from_json(%({"width":3,"height":2,"tile_width":8,"tile_height":12,"layers":[[1,1,0,0,2,1]]}),
      {1 => TileGraphics::Tile.new(region, solid: true), 2 => TileGraphics::Tile.new(region)})
    drawing = map.drawing
    drawing.size.should eq(1)
    quads = 0
    drawing.first.as(TileGraphics::PrimitiveOp).primitive.each_draw { |draw| quads += draw.mesh.vertex_count // 4 }
    quads.should eq(4)

    sliced = map.drawing(columns: 0...1)
    sliced.size.should eq(1)
    sliced_quads = 0
    sliced.first.as(TileGraphics::PrimitiveOp).primitive.each_draw { |draw| sliced_quads += draw.mesh.vertex_count // 4 }
    sliced_quads.should eq(1)
    map.solid_bounds.should eq([{0, 0, 16, 12}, {16, 12, 8, 12}])
    map.solid_rects.map(&.to_a).should eq([[0, 0, 16, 12], [16, 12, 8, 12]].map(&.map(&.to_f32)))
  end

  it "loads from a content source" do
    region = TileGraphics::TextureRegion.new(TileGraphics::Drawing.white)
    source = Garnet::Content::MemorySource.new(%({"width":2,"height":1,"tile_width":4,"tile_height":4,"layers":[[1,0]]}).to_slice)
    map = TileGraphics::TileMap.load(source, {1 => TileGraphics::Tile.new(region, solid: true)})
    map.solid_bounds.should eq([{0, 0, 4, 4}])
  end
end
