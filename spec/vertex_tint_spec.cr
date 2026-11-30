require "spec"
require "../src/garnet-graphics"

it "retains immutable packed RGBA vertex tints through mesh deformation" do
  colors = [0xff0000ff_u32, 0x00ff0080_u32, 0x0000ffff_u32, 0xffffffff_u32]
  tint = Garnet::Graphics::VertexTint.new(colors)
  colors.clear
  mesh = Garnet::Graphics::Mesh.new(Garnet::Graphics::Drawing::QUAD.positions,
    Garnet::Graphics::Drawing::QUAD.uvs, Garnet::Graphics::Drawing::QUAD.indices, tint)
  moved = mesh.with_positions(Garnet::Graphics::Stream(Float32).new(mesh.positions.to_a.map { |value| value + 1_f32 }))
  moved.vertex_tint.should be(tint)
  tint.light.to_a.first.should eq(0xff0000ff_u32)
  image = tint.texture.resource.source.as(Garnet::Content::Source).open do |io|
    tint.texture.resource.decoder.not_nil!.decode(io)
  end
  image.pixels.to_a[0, 8].should eq([255_u8, 0_u8, 0_u8, 255_u8, 0_u8, 255_u8, 0_u8, 128_u8])
  expect_raises(ArgumentError, "vertex") do
    Garnet::Graphics::Mesh.new(mesh.positions, mesh.uvs, mesh.indices, Garnet::Graphics::VertexTint.new([0xffffffff_u32]))
  end
end
