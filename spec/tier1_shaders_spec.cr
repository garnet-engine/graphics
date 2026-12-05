require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

private def decode_floats(bytes : Bytes, offset : Int32, count : Int32) : Array(Float32)
  Array.new(count) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset + index * 4, 4]) }
end

describe "Tier 1 graphics shader uniforms and pipeline wiring" do
  it "maps MotionBlurPass to Draw2DFragment::MotionBlur and packs its uniforms" do
    vel = G::Drawing.white
    blur = G::MotionBlur3D.new(intensity: 0.75_f32, max_radius_px: 16_f32, samples: 12)
    pass = G::MotionBlurPass.new(vel, blur)
    material = G::Material.new(G::TextureRegion.new(G::Drawing.white), effect: pass)

    G::Draw2DFragment.for(material).should eq(G::Draw2DFragment::MotionBlur)
    G::Draw2DFragment::MotionBlur.shader.should eq(G::Shaders::Draw2DPost::MOTION_BLUR_FRAGMENT)
    material.secondary_texture.should eq(vel)
    material.aux_texture.should be_nil

    uniforms = G::Draw2DUniforms.new
    bytes = uniforms.params(material)
    bytes.size.should eq(G::Shaders::Draw2DPost::MotionBlurParams::SIZE)
    decode_floats(bytes, 0, 3).should eq([0.75_f32, 16_f32, 12_f32])
  end

  it "exposes aux textures and packs use_aux / use_velocity flags for SSRPass and TAAPass" do
    tex = G::Drawing.white
    vp = Garnet::Math::Mat4.identity
    ssr = G::SSRPass.new(tex, G::SSR3D.new, vp, vp, Garnet::Math::Vec3.new, normal_roughness: tex)
    ssr_mat = G::Material.new(G::TextureRegion.new(tex), effect: ssr)
    ssr_mat.aux_texture.should eq(tex)

    taa = G::TAAPass.new(tex, G::TAA3D.new, velocity: tex)
    taa_mat = G::Material.new(G::TextureRegion.new(tex), effect: taa)
    taa_mat.aux_texture.should eq(tex)

    uniforms = G::Draw2DUniforms.new(flip_y: -1_f32, zero_to_one_depth: true)
    draw_bytes = uniforms.draw(G::Draw.new(G::Drawing::QUAD, taa_mat), G::ImageInfo.new(1, 1), aux_bottom_up: true)
    decode_floats(draw_bytes, 128, 4).should eq([-1_f32, 1_f32, 1_f32, 0_f32])
    decode_floats(uniforms.params, 12, 1).should eq([1_f32])

    ssr_bytes = uniforms.params(ssr_mat)
    decode_floats(ssr_bytes, 168, 1).should eq([1_f32])
  end

  it "packs Forward+ extra lights (beyond 8 uniform slots) into RGBA16F texture data" do
    lights = Array(G::Light3D).new(20) do |idx|
      if idx == 12
        G::Light3D.spot(
          Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32),
          Garnet::Math::Vec3.new(0_f32, -1_f32, 0_f32),
          10_f32, inner: 0.2_f32, outer: 0.5_f32,
          color: Garnet::Color.new(0.5_f32, 0.25_f32, 1_f32, 1_f32), intensity: 2_f32
        )
      else
        G::Light3D.point(Garnet::Math::Vec3.new(idx.to_f32, 1_f32, 0_f32), 8_f32, intensity: 1.5_f32)
      end
    end
    env = G::Environment3D.new(lights: lights)
    env.extra_light_count.should eq(12)
    data = env.extra_lights_texture_data.should_not be_nil
    data.width.should eq(3)
    data.height.should eq(12)
    data.format.should eq(G::TextureFormat::RGBA16F)
    env.extra_lights_texture.should_not be_nil
    env.extra_lights_texture.should eq(env.extra_lights_texture)

    small_env = G::Environment3D.new(lights: lights.first(8))
    small_env.extra_light_count.should eq(0)
    small_env.extra_lights_texture_data.should be_nil
    small_env.extra_lights_texture.should be_nil
  end

  it "packs velocity, SH9 probe volume, tangent, and Forward+ cluster uniforms in Mesh3DUniforms" do
    bounds = Garnet::Math::Bounds3D.new(Garnet::Math::Vec3.new(-2_f32, 0_f32, -2_f32), Garnet::Math::Vec3.new(2_f32, 4_f32, 2_f32))
    volume = G::ProbeVolume3D.new(bounds, 2, 3, 4)
    volume.set_probe(0, 0, 0, G::SH9.ambient(0.5_f32, 0.25_f32, 0.75_f32))
    volume.atlas_texture.width.should eq(14)
    volume.atlas_texture.height.should eq(12)

    prev_vp = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32))
    prev_model = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(4_f32, 5_f32, 6_f32))
    mesh = G::Mesh3D.new(
      G::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
      G::Stream(UInt32).new([0_u32, 1_u32, 2_u32]),
      tangents: G::Stream(Float32).new([1_f32, 0_f32, 0_f32, 1_f32, 1_f32, 0_f32, 0_f32, 1_f32, 1_f32, 0_f32, 0_f32, 1_f32])
    )
    draw = G::Draw3D.new(mesh, Garnet::Math::Mat4.identity, material: G::Material3D.new, previous_transform: prev_model)
    batch = G::DrawBatch3D.collect([draw]).first

    uniforms = G::Mesh3DUniforms.new
    uniforms.frame(
      view_projection: Garnet::Math::Mat4.identity,
      environment: G::Environment3D::DEFAULT.uniforms(Garnet::Math::Vec3.new),
      probe: G::Environment3D::EMPTY_PROBE,
      spots: G::Environment3D::DEFAULT.spot_uniforms,
      bound_shadows: G::DrawingRenderer::EMPTY_SHADOW_FIELDS,
      cascade_shadows: G::DrawingRenderer::EMPTY_CASCADES,
      scene_env: G::Environment3D::DEFAULT.scene_uniforms,
      shadow_view: Garnet::Math::Mat4.identity,
      shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      inverse_view_projection: Garnet::Math::Mat4.identity,
      shadow_bottom_up: false,
      previous_view_projection: prev_vp,
      probe_volume: volume,
      probe_bottom_up: true,
      extra_light_count: 24,
      extra_lights_bottom_up: true
    )
    bytes = uniforms.draw(
      batch,
      uvs: false, normals: false, colors: false, premultiplied: false, base_bottom_up: false,
      map_flags: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, 1_f32],
      tangents: true
    )
    bytes.size.should eq(G::Shaders::Mesh3D::Draw3D::SIZE)
    decode_floats(bytes, 12304, 16).should eq(prev_vp.to_a)
    decode_floats(bytes, 12368, 16).should eq(prev_model.to_a)
    decode_floats(bytes, 12432, 4).should eq([-2_f32, 0_f32, -2_f32, 1_f32])
    decode_floats(bytes, 12448, 4).should eq([2_f32, 4_f32, 2_f32, 2_f32])
    decode_floats(bytes, 12464, 4).should eq([3_f32, 4_f32, 1_f32, 1_f32])
    decode_floats(bytes, 12480, 4).should eq([24_f32, 1_f32, 0_f32, 0_f32])
  end

  it "preserves Tier 1 frame properties through with_target and with_view_projection" do
    bounds = Garnet::Math::Bounds3D.new(Garnet::Math::Vec3.new(-1_f32, -1_f32, -1_f32), Garnet::Math::Vec3.new(1_f32, 1_f32, 1_f32))
    volume = G::ProbeVolume3D.new(bounds, 2, 2, 2)
    atlas = G::LocalShadowAtlas.new(512, 128)
    blur = G::MotionBlur3D.new(0.6_f32)
    prev_vp = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(0_f32, 0_f32, -2_f32))

    frame = G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, G::RenderTarget.new(64, 64))
    frame.previous_view_projection = prev_vp
    frame.probe_volume = volume
    frame.local_shadow_atlas = atlas
    frame.motion_blur = blur
    frame.taa = G::TAA3D.new

    resized = frame.with_target(G::RenderTarget.new(32, 32))
    resized.previous_view_projection.should eq(prev_vp)
    resized.probe_volume.should eq(volume)
    resized.local_shadow_atlas.should eq(atlas)
    resized.motion_blur.should eq(blur)
    resized.taa.should_not be_nil

    jittered = frame.with_view_projection(prev_vp)
    jittered.view_projection.should eq(prev_vp)
    jittered.probe_volume.should eq(volume)
    jittered.motion_blur.should eq(blur)
  end
end
