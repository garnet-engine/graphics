require "spec"
require "../src/garnet-graphics"

describe "Garnet::Graphics TAA, upscaling, LOD, occlusion and 2D lighting (G10-G12)" do
  it "generates Halton sub-pixel jitter, motion vectors, TAA resolve and CAS/FSR1 upscaling" do
    jitter = Garnet::Graphics::TemporalJitter.new(0_u64, 8)
    jx0, jy0 = jitter.pixel_offset
    jx1, jy1 = jitter.next_frame.pixel_offset
    {jx0, jy0}.should_not eq({jx1, jy1})
    (-0.5_f32..0.5_f32).includes?(jx0).should be_true
    (-0.5_f32..0.5_f32).includes?(jy0).should be_true

    proj = Garnet::Math::Mat4.perspective(60_f32 * (::Math::PI.to_f32 / 180_f32), 16_f32 / 9_f32, 0.1_f32, 100_f32)
    jittered = jitter.jittered_projection(proj, 1280, 720)
    jittered.should_not eq(proj)

    taa = Garnet::Graphics::TAA3D.new(blend_factor: 0.2_f32)
    # Current frame is 0.5 grey; history had outlier 10.0 -> variance clamping rejects ghosting
    w, h = 4, 4
    current = Array(Float32).new(w * h * 3, 0.5_f32)
    history = Array(Float32).new(w * h * 3, 10_f32)
    motion = Array(Float32).new(w * h * 2, 0_f32)
    resolved = taa.resolve_cpu(current, history, motion, w, h)
    resolved[0].should be_close(0.5_f32, 1e-4_f32)

    upscaler = Garnet::Graphics::Upscaler3D.new(Garnet::Graphics::UpscalerMode::SpatialFSR1, scale: 0.5_f32, sharpness: 0.5_f32)
    upscaler.render_size(1920, 1080).should eq({960, 540})
    upscaled = upscaler.upscale_cpu(current, 4, 4, 8, 8)
    upscaled.size.should eq(8 * 8 * 3)
    upscaled[0].should be_close(0.5_f32, 1e-4_f32)
  end

  it "simplifies meshes into LOD chains and culls occluded bounds with Hi-Z" do
    # Build a 10x10 subdivided plane (200 triangles)
    positions = [] of Float32
    uvs = [] of Float32
    normals = [] of Float32
    indices = [] of UInt32
    11.times do |row|
      11.times do |col|
        positions << col.to_f32 << 0_f32 << row.to_f32
        uvs << (col / 10_f32) << (row / 10_f32)
        normals << 0_f32 << 1_f32 << 0_f32
      end
    end
    10.times do |row|
      10.times do |col|
        a = (row * 11 + col).to_u32
        b = a + 1_u32
        c = a + 11_u32
        d = c + 1_u32
        indices << a << c << b << b << c << d
      end
    end
    grid_mesh = Garnet::Graphics::Mesh3D.new(
      Garnet::Graphics::Stream(Float32).new(positions),
      Garnet::Graphics::Stream(UInt32).new(indices),
      uvs: Garnet::Graphics::Stream(Float32).new(uvs),
      normals: Garnet::Graphics::Stream(Float32).new(normals)
    )
    chain = Garnet::Graphics::MeshSimplifier.build_lod_chain(grid_mesh, [1_f32, 0.5_f32, 0.2_f32])
    chain.size.should eq(3)
    chain[0].mesh.indices.size.should eq(grid_mesh.indices.size)
    chain[2].mesh.indices.size.should be < chain[0].mesh.indices.size

    # Hi-Z OcclusionCuller3D: large wall at z=-3 hides small box at z=-10
    view = Garnet::Math::Mat4.look_at(
      Garnet::Math::Vec3.new(0_f32, 0_f32, 2_f32),
      Garnet::Math::Vec3.new(0_f32, 0_f32, -5_f32),
      Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
    )
    proj = Garnet::Math::Mat4.perspective(60_f32 * (::Math::PI.to_f32 / 180_f32), 1_f32, 0.5_f32, 100_f32)
    vp = proj * view

    culler = Garnet::Graphics::OcclusionCuller3D.new(64, 64)
    wall = Garnet::Graphics::Mesh3D::UNIT_BOX
    wall_model = Garnet::Math::Mat4.identity.translate(0_f32, 0_f32, -3_f32).scale(10_f32, 10_f32, 0.5_f32)
    culler.rasterize_occluder(wall, wall_model, vp)
    culler.build_pyramid

    hidden_box = Garnet::Math::Bounds3D.new(
      Garnet::Math::Vec3.new(-0.5_f32, -0.5_f32, -10.5_f32),
      Garnet::Math::Vec3.new(0.5_f32, 0.5_f32, -9.5_f32)
    )
    front_box = Garnet::Math::Bounds3D.new(
      Garnet::Math::Vec3.new(-0.5_f32, -0.5_f32, -1.5_f32),
      Garnet::Math::Vec3.new(0.5_f32, 0.5_f32, -0.5_f32)
    )
    culler.visible?(hidden_box, vp).should be_false
    culler.visible?(front_box, vp).should be_true
  end

  it "evaluates 2D point/spot/directional lights with occluder shadows, normal maps and canvas shaders" do
    lighting = Garnet::Graphics::Lighting2D.new(Garnet::Color.new(0.1_f32, 0.1_f32, 0.1_f32, 1_f32))
    lighting.add_light(Garnet::Graphics::Light2D.point(
      Garnet::Math::Vec2.new(0_f32, 0_f32), 200_f32, Garnet::Color::WHITE, 2_f32,
      height: 10_f32, casts_shadows: true
    ))
    lighting.add_occluder(Garnet::Graphics::Occluder2D.new([
      Garnet::Math::Vec2.new(30_f32, -20_f32),
      Garnet::Math::Vec2.new(30_f32, 20_f32),
    ], closed: false))

    # Point at (60, 0) is behind occluder -> ambient only
    sh_r, _, _ = lighting.evaluate(Garnet::Math::Vec2.new(60_f32, 0_f32))
    sh_r.should be_close(0.1_f32, 1e-4_f32)

    # Point at (-40, 0) is unoccluded; normal facing +X (toward light) is brighter than -X
    toward_r, _, _ = lighting.evaluate(Garnet::Math::Vec2.new(-40_f32, 0_f32), Garnet::Math::Vec3.new(1_f32, 0_f32, 0.2_f32))
    away_r, _, _ = lighting.evaluate(Garnet::Math::Vec2.new(-40_f32, 0_f32), Garnet::Math::Vec3.new(-1_f32, 0_f32, 0.2_f32))
    toward_r.should be > away_r

    shader = Garnet::Graphics::CanvasShader2D.new("ripple").with_param("speed", 2.5_f32)
    shader.parameters["speed"].should eq(2.5_f32)
  end
end
