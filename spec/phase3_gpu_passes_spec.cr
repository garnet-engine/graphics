require "spec"
require "../src/garnet-graphics"

private def floats(bytes : Bytes) : Array(Float32)
  Array.new(bytes.size // 4) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[index * 4, 4]) }
end

describe "Garnet::Graphics Phase 3 GPU pass uniforms and generated compute shaders" do
  it "packs SSRPass, TAAPass, UpscalerPass, and Lighting2DPass parameter blocks" do
    color = Garnet::Graphics::Drawing.white
    depth = Garnet::Graphics::Drawing.white
    packer = Garnet::Graphics::Draw2DUniforms.new

    vp = Garnet::Math::Mat4.perspective(1_f32, 1_f32, 0.1_f32, 50_f32)
    inv_vp = vp.inverse? || Garnet::Math::Mat4.identity
    ssr_pass = Garnet::Graphics::SSRPass.new(depth, Garnet::Graphics::SSR3D.new(max_steps: 24, intensity: 0.9_f32),
      vp, inv_vp, Garnet::Math::Vec3.new(0_f32, 2_f32, 5_f32))
    ssr_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: ssr_pass)
    ssr_mat.secondary_texture.should eq(depth)
    ssr_data = floats(packer.params(ssr_mat))
    ssr_data.size.should eq(Garnet::Graphics::Shaders::Draw2DPost::SSRParams::SIZE // 4)
    ssr_data[0, 16].should eq(vp.to_a)
    ssr_data[32, 3].should eq([0_f32, 2_f32, 5_f32])
    ssr_data[35].should eq(24_f32)
    ssr_data[40].should eq(0.9_f32)

    taa_pass = Garnet::Graphics::TAAPass.new(depth, Garnet::Graphics::TAA3D.new(blend_factor: 0.15_f32, variance_gamma: 1.5_f32, sharpening: 0.25_f32))
    taa_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: taa_pass)
    taa_mat.secondary_texture.should eq(depth)
    floats(packer.params(taa_mat))[0, 3].should eq([0.15_f32, 1.5_f32, 0.25_f32])

    up_pass = Garnet::Graphics::UpscalerPass.new(Garnet::Graphics::Upscaler3D.new(mode: Garnet::Graphics::UpscalerMode::SpatialFSR1, scale: 0.5_f32, sharpness: 0.4_f32))
    up_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: up_pass)
    floats(packer.params(up_mat))[0, 2].should eq([0.4_f32, 2_f32])

    lighting = Garnet::Graphics::Lighting2D.new(ambient: Garnet::Color.new(0.1_f32, 0.1_f32, 0.2_f32, 1_f32))
    lighting.add_light(Garnet::Graphics::Light2D.point(Garnet::Math::Vec2.new(32_f32, 24_f32), 64_f32, intensity: 1.5_f32))
    l2d_pass = Garnet::Graphics::Lighting2DPass.new(lighting, 128, 128)
    l2d_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: l2d_pass)
    l2d_data = floats(packer.params(l2d_mat))
    l2d_data[0].should eq(1_f32)
    l2d_data[2, 2].should eq([128_f32, 128_f32])
    l2d_data[12, 3].should eq([32_f32, 24_f32, 64_f32])
  end

  it "ships compiled cross-backend compute shaders for meshlet culling and VSM page demand" do
    mc = Garnet::Graphics::Shaders::MeshletCull::MESHLET_CULL_MAIN
    mc.glsl.should_not be_empty
    mc.metal.should_not be_empty
    mc.spirv.should_not be_empty
    mc.hlsl.should_not be_empty

    vsm = Garnet::Graphics::Shaders::VsmPages::VSM_MARK_PAGES_MAIN
    vsm.glsl.should_not be_empty
    vsm.metal.should_not be_empty
    vsm.spirv.should_not be_empty
    vsm.hlsl.should_not be_empty
  end
end
