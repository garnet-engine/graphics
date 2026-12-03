require "spec"
require "../src/garnet-graphics"

describe "Garnet::Graphics GI probes, lightmap baker and SSR (G9)" do
  it "projects and evaluates SH9 irradiance and trilinearly interpolates ProbeVolume3D" do
    bounds = Garnet::Math::Bounds3D.new(
      Garnet::Math::Vec3.new(-2_f32, 0_f32, -2_f32),
      Garnet::Math::Vec3.new(2_f32, 2_f32, 2_f32)
    )
    volume = Garnet::Graphics::ProbeVolume3D.new(bounds, 3, 2, 3)
    sun = Garnet::Graphics::Light3D.directional(
      Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32),
      Garnet::Color.new(1_f32, 0.9_f32, 0.8_f32, 1_f32),
      2_f32
    )
    volume.bake([sun])

    up_r, up_g, _ = volume.sample(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    down_r, _, _ = volume.sample(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), Garnet::Math::Vec3.new(0_f32, -1_f32, 0_f32))
    up_r.should be > down_r
    up_g.should be > 0_f32

    restored = Garnet::Graphics::ProbeVolume3D.from_json(volume.to_json)
    restored.probe_count.should eq(18)
    r2, _, _ = restored.sample(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    r2.should be_close(up_r, 1e-4_f32)
  end

  it "computes box-projected ReflectionProbe3D parallax correction and priority blending" do
    room = Garnet::Graphics::ReflectionProbe3D.new(
      Garnet::Math::Bounds3D.new(
        Garnet::Math::Vec3.new(-5_f32, 0_f32, -5_f32),
        Garnet::Math::Vec3.new(5_f32, 4_f32, 5_f32)
      ),
      Garnet::Math::Vec3.new(0_f32, 2_f32, 0_f32),
      blend_distance: 1_f32,
      priority: 1
    )
    alcove = Garnet::Graphics::ReflectionProbe3D.new(
      Garnet::Math::Bounds3D.new(
        Garnet::Math::Vec3.new(-1_f32, 0_f32, -1_f32),
        Garnet::Math::Vec3.new(1_f32, 3_f32, 1_f32)
      ),
      blend_distance: 0.5_f32,
      priority: 5
    )

    corrected = room.parallax_correct(Garnet::Math::Vec3.new(3_f32, 1_f32, 0_f32), Garnet::Math::Vec3.new(1_f32, 0_f32, 0_f32))
    corrected.x.should be > 0.9_f32
    corrected.y.should be < 0_f32 # aims from probe origin (y=2) toward wall hit (y=1)

    set = Garnet::Graphics::ReflectionProbeSet3D.new.add(room).add(alcove)
    picks = set.select(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    picks.size.should eq(2)
    picks[0][0].priority.should eq(5)
    (picks[0][1] + picks[1][1]).should be_close(1_f32, 1e-5_f32)
  end

  it "bakes direct shadow-occluded and multi-bounce lightmaps using UV2" do
    # Floor quad at y=0 with UV2 covering [0, 1]^2
    floor = Garnet::Graphics::Mesh3D.new(
      Garnet::Graphics::Stream(Float32).new([
        -2_f32, 0_f32, -2_f32,
        2_f32, 0_f32, -2_f32,
        2_f32, 0_f32, 2_f32,
        -2_f32, 0_f32, 2_f32,
      ]),
      Garnet::Graphics::Stream(UInt32).new([0_u32, 2_u32, 1_u32, 0_u32, 3_u32, 2_u32]),
      uvs: Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 1_f32, 1_f32, 0_f32, 1_f32]),
      normals: Garnet::Graphics::Stream(Float32).new([
        0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32,
      ]),
      extra_uvs: [
        Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 1_f32, 1_f32, 0_f32, 1_f32]),
      ]
    )
    # Blocker roof over the center [-0.5, 0.5]^2 at y=1.5
    blocker = Garnet::Graphics::Mesh3D.new(
      Garnet::Graphics::Stream(Float32).new([
        -0.5_f32, 1.5_f32, -0.5_f32,
        0.5_f32, 1.5_f32, -0.5_f32,
        0.5_f32, 1.5_f32, 0.5_f32,
        -0.5_f32, 1.5_f32, 0.5_f32,
      ]),
      Garnet::Graphics::Stream(UInt32).new([0_u32, 2_u32, 1_u32, 0_u32, 3_u32, 2_u32]),
      uvs: Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 0.1_f32, 0_f32, 0.1_f32, 0.1_f32, 0_f32, 0.1_f32])
    )

    baker = Garnet::Graphics::LightmapBaker.from_meshes([
      {floor, Garnet::Math::Mat4.identity, {0.8_f32, 0.8_f32, 0.8_f32}, {0_f32, 0_f32, 0_f32}},
      {blocker, Garnet::Math::Mat4.identity, {0.8_f32, 0.2_f32, 0.2_f32}, {0_f32, 0_f32, 0_f32}},
    ])
    sun = Garnet::Graphics::Light3D.directional(
      Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32),
      Garnet::Color::WHITE,
      2_f32
    )
    settings = Garnet::Graphics::LightmapSettings.new(width: 16, height: 16, bounces: 1, samples_per_texel: 8)
    result = baker.bake([sun], settings)
    result.covered_texels.should be > 100

    # Center texel is shadowed by blocker; outer corner is directly lit
    shadowed_r, _, _ = result.texel(8, 8)
    lit_r, _, _ = result.texel(14, 14)
    lit_r.should be > shadowed_r + 0.5_f32
    result.to_image.width.should eq(16)
  end

  it "traces screen-space reflections against a depth buffer and attaches SSR3D to Frame3D" do
    ssr = Garnet::Graphics::SSR3D.new(max_steps: 32, step_size: 0.2_f32, max_distance: 10_f32, thickness: 0.2_f32)
    ssr.uniform_data[0].should eq(32_f32)

    view = Garnet::Math::Mat4.look_at(
      Garnet::Math::Vec3.new(0_f32, 2_f32, 5_f32),
      Garnet::Math::Vec3.new(0_f32, 0_f32, 0_f32),
      Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
    )
    proj = Garnet::Math::Mat4.perspective(60_f32 * (::Math::PI.to_f32 / 180_f32), 1_f32, 0.1_f32, 50_f32)
    vp = proj * view
    # Project a wall point along the reflection ray to populate the depth buffer
    _, _, wall_z, wall_w = vp.transform(0_f32, 0.3_f32, -1_f32, 1_f32)
    wall_depth = wall_z / wall_w
    depth = Array(Float32).new(32 * 32, wall_depth)

    hit = ssr.trace_cpu(
      Garnet::Math::Vec3.new(0_f32, 0_f32, 0_f32),
      Garnet::Math::Vec3.new(0_f32, 0.3_f32, -1_f32),
      0.1_f32, vp, depth, 32, 32
    )
    hit.should_not be_nil
    if resolved = hit
      resolved.confidence.should be > 0_f32
    end

    # Roughness above cutoff skips SSR
    ssr.trace_cpu(
      Garnet::Math::Vec3.new(0_f32, 0_f32, 0_f32),
      Garnet::Math::Vec3.new(0_f32, 0.3_f32, -1_f32),
      0.9_f32, vp, depth, 32, 32
    ).should be_nil

    frame = Garnet::Graphics::Frame3D.new([] of Garnet::Graphics::Draw3D, vp, Garnet::Graphics::RenderTarget.new(32, 32))
    frame.ssr = ssr
    frame.ssr.should eq(ssr)
  end
end
