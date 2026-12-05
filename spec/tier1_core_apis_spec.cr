require "spec"
require "../src/garnet-graphics"

private def make_grid_mesh(cols : Int32, rows : Int32) : Garnet::Graphics::Mesh3D
  positions = [] of Float32
  normals = [] of Float32
  uvs = [] of Float32
  tangents = [] of Float32
  (rows + 1).times do |row|
    (cols + 1).times do |col|
      x = col.to_f32 / cols
      z = row.to_f32 / rows
      y = ::Math.sin(x * ::Math::PI).to_f32 * ::Math.sin(z * ::Math::PI).to_f32 * 0.25_f32
      positions << x << y << z
      normals << 0_f32 << 1_f32 << 0_f32
      uvs << x << z
      tangents << 1_f32 << 0_f32 << 0_f32 << 1_f32
    end
  end
  indices = [] of UInt32
  stride = cols + 1
  rows.times do |row|
    cols.times do |col|
      i00 = (row * stride + col).to_u32
      i10 = i00 + 1
      i01 = ((row + 1) * stride + col).to_u32
      i11 = i01 + 1
      indices << i00 << i01 << i10 << i10 << i01 << i11
    end
  end
  Garnet::Graphics::Mesh3D.new(
    Garnet::Graphics::Stream(Float32).new(positions),
    Garnet::Graphics::Stream(UInt32).new(indices),
    uvs: Garnet::Graphics::Stream(Float32).new(uvs),
    normals: Garnet::Graphics::Stream(Float32).new(normals),
    tangents: Garnet::Graphics::Stream(Float32).new(tangents)
  )
end

describe "Tier 1 Graphics Core APIs" do
  it "simplifies meshes with true Garland-Heckbert QEM edge collapse while preserving bounds and attributes" do
    mesh = make_grid_mesh(8, 8)
    orig_tris = mesh.indices.size // 3
    orig_tris.should eq(128)

    lod1 = Garnet::Graphics::MeshSimplifier.simplify(mesh, 64)
    lod2 = Garnet::Graphics::MeshSimplifier.simplify(mesh, 24)

    (lod1.mesh.indices.size // 3).should be <= 64
    (lod1.mesh.indices.size // 3).should be >= 40
    (lod2.mesh.indices.size // 3).should be <= 24
    (lod2.mesh.indices.size // 3).should be >= 8
    lod2.error.should be >= lod1.error
    # Boundary preservation keeps outer grid footprint intact
    lod1.mesh.bounds.minimum.x.should be_close(0_f32, 0.05_f32)
    lod1.mesh.bounds.maximum.x.should be_close(1_f32, 0.05_f32)
    lod1.mesh.bounds.minimum.z.should be_close(0_f32, 0.05_f32)
    lod1.mesh.bounds.maximum.z.should be_close(1_f32, 0.05_f32)
    # Preserves normals, UVs, and tangents
    lod1.mesh.normals.should_not be_nil
    lod1.mesh.uvs.should_not be_nil
    lod1.mesh.tangents.should_not be_nil
  end

  it "supports auxiliary ColorFormats and cubemap/array/volume texture descriptors" do
    Garnet::Graphics::ColorFormat::R8.bytes_per_pixel.should eq(1)
    Garnet::Graphics::ColorFormat::RG8.bytes_per_pixel.should eq(2)
    Garnet::Graphics::ColorFormat::RG16F.hdr?.should be_true
    Garnet::Graphics::ColorFormat::RG16F.bytes_per_pixel.should eq(4)
    Garnet::Graphics::ColorFormat::R11G11B10F.hdr?.should be_true
    Garnet::Graphics::ColorFormat::R11G11B10F.channels.should eq(3)

    cube = Garnet::Graphics::CubeMapData.solid(4, Garnet::Color::RED)
    cube.dimension.should eq(Garnet::Graphics::TextureDimension::Cube)
    cube.faces.size.should eq(6)
    cube.total_bytes.should eq(6 * 4 * 4 * 4)

    layer0 = Bytes.new(4 * 4 * 4, 128_u8)
    layer1 = Bytes.new(4 * 4 * 4, 255_u8)
    arr = Garnet::Graphics::TextureArrayData.new(4, 4, [[layer0], [layer1]])
    arr.dimension.should eq(Garnet::Graphics::TextureDimension::Array2D)
    arr.layers.should eq(2)

    bounds = Garnet::Math::Bounds3D.new(Garnet::Math::Vec3.zero, Garnet::Math::Vec3.new(10_f32, 10_f32, 10_f32))
    probes = Garnet::Graphics::ProbeVolume3D.new(bounds, 2, 2, 2)
    vol = Garnet::Graphics::VolumeTextureData.from_probe_volume(probes)
    vol.dimension.should eq(Garnet::Graphics::TextureDimension::Texture3D)
    vol.width.should eq(14)
    vol.height.should eq(2)
    vol.depth.should eq(2)
    atlas = Garnet::Graphics::VolumeTextureData.probe_volume_atlas_2d(probes)
    atlas.width.should eq(14)
    atlas.height.should eq(4)
  end

  it "supports Alpha3D::Multiply, tangents, morph targets, Vertex3D, velocity and normal-roughness passes" do
    Garnet::Graphics::Alpha3D::Multiply.translucent?.should be_true

    base = Garnet::Graphics::Mesh3D::PLANE
    target = Garnet::Graphics::MorphTarget3D.new(
      Garnet::Graphics::Stream(Float32).new([0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32])
    )
    tangents = Garnet::Graphics::Stream(Float32).new([1_f32, 0_f32, 0_f32, 1_f32] * 4)
    morphed_mesh = Garnet::Graphics::Mesh3D.new(base.positions, base.indices, uvs: base.uvs, tangents: tangents, morph_targets: [target])
    morphed_mesh.tangents.should_not be_nil
    morphed_mesh.pack_morph_deltas.size.should eq(4 * 32)
    deformed = morphed_mesh.apply_morphs([0.5_f32])
    deformed.positions[1].should be_close(0.5_f32, 1e-5_f32)

    vs = Garnet::Graphics::Vertex3D.new(Garnet::Graphics::Shaders::Mesh3D::MESH3D_VERTEX)
    mat = Garnet::Graphics::Material3D.new(alpha: Garnet::Graphics::Alpha3D::Multiply, vertex: vs)
    mat.vertex.should eq(vs)
    mat.depth_write?.should be_false

    prev_xform = Garnet::Math::Mat4.identity.translate(-1_f32, 0_f32, 0_f32)
    draw = Garnet::Graphics::Draw3D.new(morphed_mesh, Garnet::Math::Mat4.identity, material: mat,
      previous_transform: prev_xform, morph_weights: [0.5_f32])
    draw.previous_transform.should eq(prev_xform)
    draw.morph_weights.should eq([0.5_f32])

    opaque_draw = Garnet::Graphics::Draw3D.new(morphed_mesh, Garnet::Math::Mat4.identity,
      material: Garnet::Graphics::Material3D.new, previous_transform: prev_xform)
    frame = Garnet::Graphics::Frame3D.new([opaque_draw], Garnet::Math::Mat4.identity, Garnet::Graphics::RenderTarget.new(32, 32))
    frame.previous_view_projection = Garnet::Math::Mat4.identity.translate(0.1_f32, 0_f32, 0_f32)
    vel = frame.velocity_frame
    vel.output.should eq(Garnet::Graphics::Output3D::Velocity)
    vel.target.format.should eq(Garnet::Graphics::ColorFormat::RG16F)
    nr = frame.normal_roughness_frame
    nr.output.should eq(Garnet::Graphics::Output3D::NormalRoughness)
    nr.target.format.should eq(Garnet::Graphics::ColorFormat::RGBA16F)

    mb = Garnet::Graphics::MotionBlur3D.new(intensity: 0.75_f32, max_radius_px: 16_f32, samples: 12)
    mb_pass = Garnet::Graphics::MotionBlurPass.new(Garnet::Graphics::Drawing.white, mb)
    mb_pass.settings.samples.should eq(12)
  end
end
