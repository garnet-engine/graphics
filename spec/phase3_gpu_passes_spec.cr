require "spec"
require "../src/garnet-graphics"

describe "Garnet::Graphics Phase 3 GPU pass uniforms and generated compute shaders" do
  it "packs SSRPass, TAAPass, UpscalerPass, and Lighting2DPass uniforms without enabling gradient/pattern" do
    color = Garnet::Graphics::Drawing.white
    depth = Garnet::Graphics::Drawing.white
    packer = Garnet::Graphics::Draw2DUniforms.new

    # SSRPass (effect 12)
    vp = Garnet::Math::Mat4.perspective(1_f32, 1_f32, 0.1_f32, 50_f32)
    inv_vp = vp.inverse? || Garnet::Math::Mat4.identity
    ssr_pass = Garnet::Graphics::SSRPass.new(depth, Garnet::Graphics::SSR3D.new(max_steps: 24, intensity: 0.9_f32),
      vp, inv_vp, Garnet::Math::Vec3.new(0_f32, 2_f32, 5_f32))
    ssr_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: ssr_pass)
    ssr_mat.secondary_texture.should eq(depth)
    ssr_data = packer.paint(ssr_mat)
    ssr_data[0].should eq(0_f32)   # g[0].x == 0 (no gradient)
    ssr_data[114].should eq(0_f32) # g[28].z == 0 (no pattern)
    ssr_data[116].should eq(12_f32)
    ssr_data[117].should eq(24_f32)
    ssr_data[122].should eq(0.9_f32)

    # TAAPass (effect 13)
    taa_pass = Garnet::Graphics::TAAPass.new(depth, Garnet::Graphics::TAA3D.new(blend_factor: 0.15_f32, variance_gamma: 1.5_f32, sharpening: 0.25_f32))
    taa_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: taa_pass)
    taa_mat.secondary_texture.should eq(depth)
    taa_data = packer.paint(taa_mat)
    taa_data[0].should eq(0_f32)
    taa_data[116].should eq(13_f32)
    taa_data[117].should eq(0.15_f32)
    taa_data[118].should eq(1.5_f32)
    taa_data[119].should eq(0.25_f32)

    # UpscalerPass (effect 14)
    up_pass = Garnet::Graphics::UpscalerPass.new(Garnet::Graphics::Upscaler3D.new(mode: Garnet::Graphics::UpscalerMode::SpatialFSR1, scale: 0.5_f32, sharpness: 0.4_f32))
    up_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: up_pass)
    up_data = packer.paint(up_mat)
    up_data[0].should eq(0_f32)
    up_data[116].should eq(14_f32)
    up_data[117].should eq(0.4_f32)
    up_data[118].should eq(2_f32)

    # Lighting2DPass (effect 15)
    lighting = Garnet::Graphics::Lighting2D.new(ambient: Garnet::Color.new(0.1_f32, 0.1_f32, 0.2_f32, 1_f32))
    lighting.add_light(Garnet::Graphics::Light2D.point(Garnet::Math::Vec2.new(32_f32, 24_f32), 64_f32, intensity: 1.5_f32))
    l2d_pass = Garnet::Graphics::Lighting2DPass.new(lighting, 128, 128)
    l2d_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(color), effect: l2d_pass)
    l2d_data = packer.paint(l2d_mat)
    l2d_data[0].should eq(0_f32)
    l2d_data[114].should eq(0_f32)
    l2d_data[116].should eq(15_f32)
    l2d_data[117].should eq(1_f32)
    l2d_data[4].should eq(32_f32)
    l2d_data[5].should eq(24_f32)
    l2d_data[6].should eq(64_f32)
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
