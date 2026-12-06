require "spec"
require "../src/garnet-graphics"

describe Garnet::Graphics::DrawBatcher2D do
  it "merges consecutive compatible 2D draws into one draw call and splits on state changes" do
    tex_a = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(16, 16, Bytes.new(16 * 16 * 4, 255_u8)))
    tex_b = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(16, 16, Bytes.new(16 * 16 * 4, 128_u8)))
    reg_a0 = Garnet::Graphics::TextureRegion.new(tex_a, 0, 0, 8, 8)
    reg_a1 = Garnet::Graphics::TextureRegion.new(tex_a, 8, 0, 8, 8)
    reg_b = Garnet::Graphics::TextureRegion.new(tex_b)

    draws = [
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(reg_a0),
        Garnet::Math::Mat4.identity.translate(0_f32, 0_f32).scale(8_f32, 8_f32)),
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(reg_a1),
        Garnet::Math::Mat4.identity.translate(8_f32, 0_f32).scale(8_f32, 8_f32)),
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(reg_b),
        Garnet::Math::Mat4.identity.translate(16_f32, 0_f32).scale(8_f32, 8_f32)),
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(reg_a0),
        Garnet::Math::Mat4.identity.translate(24_f32, 0_f32).scale(8_f32, 8_f32)),
    ]

    batched = Garnet::Graphics::DrawBatcher2D.batch(draws)
    batched.size.should eq(3)
    batched[0].mesh.vertex_count.should eq(8)
    batched[0].mesh.index_count.should eq(12)
    batched[0].transform.should eq(Garnet::Math::Mat4.identity)
    # First quad UVs stay in [0, 0.5] x [0, 0.5], second quad UVs map into [0.5, 1.0] x [0, 0.5].
    batched[0].mesh.uvs[0].should be_close(0_f32, 1e-5_f32)
    batched[0].mesh.uvs[8].should be_close(0.5_f32, 1e-5_f32)
    batched[0].mesh.uvs[14].should be_close(1.0_f32, 1e-5_f32)
  end

  it "batches TileMap layers into one draw operation per contiguous texture run" do
    tex = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(32, 16, Bytes.new(32 * 16 * 4, 255_u8)))
    palette = {
      1 => Garnet::Graphics::Tile.new(Garnet::Graphics::TextureRegion.new(tex, 0, 0, 16, 16)),
      2 => Garnet::Graphics::Tile.new(Garnet::Graphics::TextureRegion.new(tex, 16, 0, 16, 16)),
    }
    layer = Array.new(100) { |idx| (idx % 2) + 1 }
    map = Garnet::Graphics::TileMap.new(10, 10, 16, 16, [layer], palette)

    drawing = map.drawing
    drawing.size.should eq(1)
    draws = [] of Garnet::Graphics::Draw
    drawing.first.as(Garnet::Graphics::PrimitiveOp).primitive.each_draw { |draw| draws << draw }
    draws.size.should eq(1)
    draws.first.mesh.vertex_count.should eq(400)
    draws.first.mesh.index_count.should eq(600)
  end
end

describe Garnet::Graphics::NinePatch do
  it "builds a 16-vertex, 18-triangle 9-slice mesh preserving corner sizes and clamping small targets" do
    tex = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(32, 32, Bytes.new(32 * 32 * 4, 255_u8)))
    region = Garnet::Graphics::TextureRegion.new(tex)
    patch = Garnet::Graphics::NinePatch.from_center(region, 8, 6, 16, 20)
    patch.left.should eq(8)
    patch.top.should eq(6)
    patch.right.should eq(8)
    patch.bottom.should eq(6)

    mesh = patch.mesh(100, 50)
    mesh.vertex_count.should eq(16)
    mesh.index_count.should eq(54)
    # Row 0 x-coordinates: 0, 8, 92, 100
    mesh.positions[0].should be_close(0_f32, 1e-5_f32)
    mesh.positions[2].should be_close(8_f32, 1e-5_f32)
    mesh.positions[4].should be_close(92_f32, 1e-5_f32)
    mesh.positions[6].should be_close(100_f32, 1e-5_f32)
    # Clamping when target width (8) < left + right (16): borders scale to 4 and 4.
    small = patch.mesh(8, 6)
    small.positions[2].should be_close(4_f32, 1e-5_f32)
    small.positions[4].should be_close(4_f32, 1e-5_f32)
  end
end
