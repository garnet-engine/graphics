require "spec"
require "../src/garnet-graphics"

private alias EdgeShaders = Garnet::Graphics::Shaders::Edges3D
private alias SsaoShaders = Garnet::Graphics::Shaders::Ssao3D

private def floats(bytes : Bytes, offset : Int32, count : Int32) : Array(Float32)
  Array.new(count) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset + index * 4, 4]) }
end

describe "screen-space 3D passes" do
  it "packs the edge pass's uniforms for each backend's row order" do
    edges = Garnet::Graphics::Edges3D.new(Garnet::Color.new(1_f32, 0.5_f32, 0_f32, 0.5_f32), depth_step: 0.02_f32)
    eye = Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32)
    block = edges.uniforms(Garnet::Math::Mat4.identity, eye, 1_f32, 200, 100, -1_f32)
    bytes = block.bytes
    bytes.size.should eq(Garnet::Graphics::Shaders::Edges3D::EdgeUniforms::SIZE)
    floats(bytes, 0, 4).should eq([1_f32, 0_f32, 0_f32, 0_f32])
    floats(bytes, 64, 4).should eq([1_f32, 2_f32, 3_f32, 0.02_f32])
    floats(bytes, 80, 4).should eq(edges.settings(1_f32).to_a)
    floats(bytes, 96, 4).should eq([0.5_f32, 0.25_f32, 0_f32, 0.5_f32])
    floats(bytes, 112, 4).should eq([0.005_f32, 0.01_f32, -1_f32, 0_f32])
  end

  it "packs the SSAO passes' uniforms" do
    ssao = Garnet::Graphics::SSAO3D.new(radius: 0.5_f32, samples: 12)
    block = ssao.uniforms(Garnet::Math::Mat4.identity, Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), 100, 50, 1_f32)
    floats(block.bytes, 64, 4).should eq([0_f32, 1_f32, 0_f32, 12_f32])
    floats(block.bytes, 80, 4).should eq(ssao.settings.to_a)
    floats(block.bytes, 96, 4).should eq([0.01_f32, 0.02_f32, 1_f32, 0_f32])
  end

  it "binds the passes' textures and blocks to the same slots on every backend" do
    EdgeShaders::BINDINGS.should eq({"depthImage" => 0, "edges" => 1})
    EdgeShaders::GL_BLOCKS.should eq({"edges" => "garnet_block1"})
    SsaoShaders::BINDINGS.should eq({"depthImage" => 0, "ssao" => 1, "aoImage" => 2})
    [EdgeShaders::EDGES_VERTEX, EdgeShaders::EDGES_FRAGMENT, SsaoShaders::SSAO_VERTEX, SsaoShaders::SSAO_FRAGMENT, SsaoShaders::SSAO_BLUR_FRAGMENT].each do |entry|
      entry.spirv.should_not be_empty
      entry.metal.should contain(entry.metal_function)
      entry.glsl.should start_with("#version 330")
      entry.essl.should start_with("#version 300 es")
    end
  end
end
