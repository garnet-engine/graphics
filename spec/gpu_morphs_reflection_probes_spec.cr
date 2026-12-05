require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics
private alias M = Garnet::Math

describe "GPU MorphTarget3D and box-projected ReflectionProbe3D" do
  it "packs CubeMapData into a 3x2 2D atlas with each face in its slot" do
    # 6 distinct face colors for [+X, -X, +Y, -Y, +Z, -Z]
    face_colors = [
      {255_u8, 0_u8, 0_u8, 255_u8},
      {0_u8, 255_u8, 0_u8, 255_u8},
      {0_u8, 0_u8, 255_u8, 255_u8},
      {255_u8, 255_u8, 0_u8, 255_u8},
      {0_u8, 255_u8, 255_u8, 255_u8},
      {255_u8, 0_u8, 255_u8, 255_u8},
    ]
    faces = face_colors.map do |(r, g, b, a)|
      bytes = Bytes.new(2 * 2 * 4)
      4.times do |i|
        bytes[i * 4] = r
        bytes[i * 4 + 1] = g
        bytes[i * 4 + 2] = b
        bytes[i * 4 + 3] = a
      end
      [bytes]
    end
    cube = G::CubeMapData.new(2, faces)
    atlas = cube.to_atlas_2d
    atlas.width.should eq(6)
    atlas.height.should eq(4)
    atlas.format.should eq(G::TextureFormat::RGBA8)
    raw = atlas.levels[0]
    face_colors.each_with_index do |(r, g, b, a), slot|
      tx = (slot % 3) * 2
      ty = (slot // 3) * 2
      off = (ty * 6 + tx) * 4
      {raw[off], raw[off + 1], raw[off + 2], raw[off + 3]}.should eq({r, g, b, a})
    end
    cube.to_texture.width.should eq(6)
    cube.to_texture.height.should eq(4)
  end

  it "resolves Frame3D#active_reflection_probe from direct probe or ReflectionProbeSet3D" do
    bounds = M::Bounds3D.new(M::Vec3.new(-5_f32, -5_f32, -5_f32), M::Vec3.new(5_f32, 5_f32, 5_f32))
    cube = G::CubeMapData.solid(2, Garnet::Color.new(0_f32, 0.5_f32, 1_f32, 1_f32))
    probe_lo = G::ReflectionProbe3D.new(bounds, cubemap: cube, priority: 1, intensity: 1.5_f32)
    probe_hi = G::ReflectionProbe3D.new(bounds, cubemap: cube, priority: 5, intensity: 2.0_f32)
    probe_lo.cubemap_atlas?.should be_true
    probe_lo.environment.should_not be_nil

    set = G::ReflectionProbeSet3D.new.add(probe_lo).add(probe_hi)
    mesh = G::Mesh3D.new(G::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
      G::Stream(UInt32).new([0_u32, 1_u32, 2_u32]))
    frame = G::Frame3D.new([G::Draw3D.new(mesh)], M::Mat4.identity, G::RenderTarget.new(16, 16), eye: M::Vec3.new)
    frame.reflection_probes = set
    frame.active_reflection_probe.should eq(probe_hi)

    frame.reflection_probe = probe_lo
    frame.active_reflection_probe.should eq(probe_lo)

    copied = frame.with_view_projection(M::Mat4.identity)
    copied.reflection_probe.should eq(probe_lo)
  end

  it "lazily caches an RGBA16F GPU morph atlas texture and packs uniforms" do
    positions = G::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32])
    normals = G::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])
    indices = G::Stream(UInt32).new([0_u32, 1_u32, 2_u32])
    delta_pos = G::Stream(Float32).new([0_f32, 0_f32, 2_f32, 0_f32, 0_f32, 2_f32, 0_f32, 0_f32, 2_f32])
    delta_norm = G::Stream(Float32).new([0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32])
    mesh = G::Mesh3D.new(positions, indices, normals: normals,
      morph_targets: [G::MorphTarget3D.new(delta_pos, delta_norm)])

    mesh.morph_atlas_dimensions.should eq({3, 1, 2})
    tex = mesh.morph_atlas_texture.should_not be_nil
    tex.width.should eq(3)
    tex.height.should eq(2)
    mesh.morph_atlas_texture.try(&.resource).should be(tex.resource)

    cube = G::CubeMapData.solid(2, Garnet::Color::WHITE)
    probe = G::ReflectionProbe3D.new(M::Bounds3D.new(M::Vec3.new(-2_f32, -2_f32, -2_f32), M::Vec3.new(2_f32, 2_f32, 2_f32)),
      cubemap: cube, blend_distance: 0.5_f32, intensity: 1.25_f32)
    uniforms = G::Mesh3DUniforms.new
    env = G::Environment3D.new
    uniforms.frame(
      view_projection: M::Mat4.identity,
      environment: env.uniforms(M::Vec3.new),
      probe: env.diffuse_probe_uniforms,
      spots: env.spot_uniforms,
      bound_shadows: StaticArray(Float32, 192).new(0_f32),
      cascade_shadows: StaticArray(Float32, 60).new(0_f32),
      scene_env: env.scene_uniforms,
      shadow_view: M::Mat4.identity,
      shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 1_f32],
      inverse_view_projection: M::Mat4.identity,
      shadow_bottom_up: false,
      reflection_probe: probe,
      morph_bottom_up: true,
    )
    draw = G::Draw3D.new(mesh, M::Mat4.identity, material: G::Material3D.new, morph_weights: [0.75_f32])
    batch = G::DrawBatch3D.collect([draw]).first
    bytes = uniforms.draw(batch, uvs: false, normals: true, colors: false, premultiplied: false,
      base_bottom_up: false, map_flags: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, -1_f32])

    bytes.size.should eq(G::Shaders::Mesh3D::Draw3D::SIZE)
    # Check clusterParams.zw (cubemap flag = 1.0, morph_bottom_up = 1.0)
    cp_off = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "clusterParams" }.offset
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[cp_off + 8, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[cp_off + 12, 4]).should eq(1_f32)
    # Check reflectionOrigin.w (intensity = 1.25)
    ro_off = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "reflectionOrigin" }.offset
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[ro_off + 12, 4]).should eq(1.25_f32)
    # Check morphWeights[0].x (0.75) and morphParams (1, 3, 1, 2)
    mw_off = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "morphWeights" }.offset
    mp_off = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "morphParams" }.offset
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[mw_off, 4]).should eq(0.75_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[mp_off, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[mp_off + 4, 4]).should eq(3_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[mp_off + 8, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[mp_off + 12, 4]).should eq(2_f32)
  end
end
