require "spec"
require "../src/garnet-graphics"

alias G = Garnet::Graphics

def triangle
  G::Mesh.new(
    G::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32]),
    G::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32]),
    G::Stream(UInt32).new([0_u32, 1_u32, 2_u32]))
end

describe "immutable graphics resources" do
  it "copies publication input and never exposes its storage through array conversion" do
    input = [1_f32, 2_f32]
    stream = G::Stream(Float32).new(input)
    input[0] = 9_f32
    output = stream.to_a
    output[1] = 9_f32
    stream.to_a.should eq([1_f32, 2_f32])
  end

  it "builds replacement streams without changing retained versions" do
    old = G::Stream(UInt32).new([1_u32, 2_u32])
    replacement = old.to_a
    replacement[0] = 3_u32
    current = G::Stream(UInt32).new(replacement)
    replacement[0] = 4_u32
    old[0].should eq(1_u32)
    current[0].should eq(3_u32)
  end

  it "copies image bytes and respects explicit padded row stride" do
    bytes = Bytes[255, 0, 0, 255, 99, 99, 99, 99]
    image = G::Image.new(1, 1, bytes, row_stride: 8)
    bytes[0] = 0
    image.pixels[0].should eq(255)
    copy = image.bytes
    copy.should eq(Bytes[255, 0, 0, 255, 99, 99, 99, 99])
    copy[0] = 0
    image.bytes[0].should eq(255_u8)
    image.row_stride.should eq(8)
    image.color_space.should eq(G::ColorSpace::SRGB)
    image.alpha_mode.should eq(G::AlphaMode::Straight)
  end

  it "rejects invalid image dimensions, stride and storage extent" do
    expect_raises(ArgumentError) { G::Image.new(0, 1, Bytes.empty) }
    expect_raises(ArgumentError) { G::Image.new(2, 1, Bytes.new(8), row_stride: 4) }
    expect_raises(ArgumentError) { G::Image.new(2, 2, Bytes.new(4)) }
    expect_raises(ArgumentError) { G::Image.new(Int32::MAX, Int32::MAX, Bytes.empty) }
  end

  it "shares an atlas while region values have independent mappings" do
    texture = G::Texture.new(G::Image.new(4, 2, Bytes.new(32)))
    left = G::TextureRegion.new(texture, 0, 0, 2, 2)
    right = G::TextureRegion.new(texture, 2, 0, 2, 2)
    left.texture.resource.same?(right.texture.resource).should be_true
    left.uv(1_f32, 1_f32).should eq({0.5_f32, 1_f32})
    right.uv(0_f32, 0_f32).should eq({0.5_f32, 0_f32})
    expect_raises(ArgumentError) { G::TextureRegion.new(texture, 3, 0, 2, 2) }
  end

  it "maps a clockwise-packed region and preserves original trim dimensions" do
    texture = G::Texture.new(G::Image.new(4, 4, Bytes.new(64)))
    region = G::TextureRegion.new(texture, 0, 0, 2, 4, rotated: true,
      original_width: 6, original_height: 4, trim_x: 1, trim_y: 1)
    region.uv(0_f32, 0_f32).should eq({0.5_f32, 0_f32})
    region.uv(1_f32, 1_f32).should eq({0_f32, 1_f32})
    region.original_width.should eq(6)
    expect_raises(ArgumentError) { G::TextureRegion.new(texture, 0, 0, 2, 4, original_width: 1) }
  end

  it "replaces mesh positions while retaining UV and index allocations" do
    old = triangle
    positions = G::Stream(Float32).new([0_f32, 0_f32, 2_f32, 0_f32, 0_f32, 2_f32])
    current = old.with_positions(positions)
    current.uvs.same?(old.uvs).should be_true
    current.indices.same?(old.indices).should be_true
    old.positions[2].should eq(1_f32)
    current.positions[2].should eq(2_f32)
    current.vertex_count.should eq(3)
    current.index_count.should eq(3)
  end

  it "rejects incomplete or unsafe indexed geometry" do
    mesh = triangle
    expect_raises(ArgumentError) { mesh.with_positions(G::Stream(Float32).new([0_f32])) }
    expect_raises(ArgumentError) { G::Mesh.new(mesh.positions, mesh.uvs, G::Stream(UInt32).new([0_u32, 1_u32, 3_u32])) }
    expect_raises(ArgumentError) { G::Mesh.new(mesh.positions, mesh.uvs, G::Stream(UInt32).new([0_u32])) }
    expect_raises(ArgumentError) { mesh.with_positions(G::Stream(Float32).new([Float32::NAN, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])) }
  end

  it "copies draw descriptions and matrices without sharing mutable placement" do
    texture = G::Texture.new(G::Image.new(1, 1, Bytes[255, 255, 255, 255]))
    original = G::Draw.new(triangle, G::Material.new(G::TextureRegion.new(texture)))
    changed = original
    changed.transform = changed.transform.translate(2_f32, 0_f32)
    original.transform.transform(0_f32, 0_f32).should eq({0_f32, 0_f32})
    changed.transform.transform(0_f32, 0_f32).should eq({2_f32, 0_f32})
    changed.material.region.texture.resource.same?(texture.resource).should be_true
  end
end

describe Garnet::Graphics::RenderTarget do
  it "validates output extent before native allocation" do
    target = G::RenderTarget.new(8, 4)
    target.width.should eq(8)
    expect_raises(ArgumentError) { G::RenderTarget.new(-1, 1) }
    expect_raises(ArgumentError) { G::RenderTarget.new(Int32::MAX, Int32::MAX) }
  end

  it "defaults to single-sampled 3D rendering and accepts 2, 4 or 8 MSAA samples" do
    G::RenderTarget.new(8, 4).msaa.should eq(1)
    G::RenderTarget.new(8, 4).multisampled?.should be_false
    target = G::RenderTarget.new(8, 4, format: G::ColorFormat::RGBA16F, msaa: 4)
    target.msaa.should eq(4)
    target.multisampled?.should be_true
    target.with_msaa(1).should eq(G::RenderTarget.new(8, 4, format: G::ColorFormat::RGBA16F))
    {0, 3, 16, -4}.each do |count|
      expect_raises(ArgumentError) { G::RenderTarget.new(8, 4, msaa: count) }
    end
  end

  it "lowers a requested MSAA count to the largest one a device supports" do
    G::RenderTarget.supported_msaa(8) { |count| count <= 4 }.should eq(4)
    G::RenderTarget.supported_msaa(4) { true }.should eq(4)
    G::RenderTarget.supported_msaa(4) { |count| count == 2 }.should eq(2)
    G::RenderTarget.supported_msaa(8) { false }.should eq(1)
    G::RenderTarget.supported_msaa(1) { true }.should eq(1)
  end
end

describe "Garnet::Graphics::Frame3D#msaa" do
  it "follows the target, except for depth frames, which never multisample" do
    target = G::RenderTarget.new(8, 8, msaa: 4)
    camera = Garnet::Math::Mat4.identity
    color = G::Frame3D.new([] of G::Draw3D, camera, target)
    color.msaa.should eq(4)
    G::Frame3D.new([] of G::Draw3D, camera, target, output: G::Output3D::Mask).msaa.should eq(4)
    G::Frame3D.new([] of G::Draw3D, camera, target, output: G::Output3D::Depth).msaa.should eq(1)
    color.depth_frame.msaa.should eq(1)
    color.reflection(G::ClipPlane3D.above_y(0)).target.msaa.should eq(4)
  end
end
