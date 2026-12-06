require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics
private alias M4 = Garnet::Math::Mat4
private alias V3 = Garnet::Math::Vec3

describe "Wave 1 3D GPU wiring" do
  it "declares dedicated reflectionProbeImage and clusterGridImage bindings in Mesh3D" do
    G::Shaders::Mesh3D::BINDINGS["specularImage"].should eq(7)
    G::Shaders::Mesh3D::BINDINGS["reflectionProbeImage"].should eq(14)
    G::Shaders::Mesh3D::BINDINGS["clusterGridImage"].should eq(15)
    G::Shaders::Mesh3D::Draw3D::FIELDS.map(&.name).should contain("clusterGridParams")
    G::Shaders::Mesh3D::Draw3D::FIELDS.map(&.name).should contain("clusterDepthParams")
    G::Shaders::Mesh3D::Draw3D::FIELDS.map(&.name).should contain("clusterViewZ")
    G::Shaders::Mesh3D::Draw3D::FIELDS.map(&.name).should contain("instanceParams")
  end

  it "packs ClusterGrid3D extra-light assignments into a linear RGBA16F lookup texture" do
    lights = Array(G::Light3D).new(12) do |i|
      G::Light3D.point(V3.new((i - 6).to_f32 * 0.5_f32, 0_f32, -5_f32), 4.0_f32)
    end
    env = G::Environment3D.new(lights: lights)
    view = M4.identity
    proj = M4.perspective((::Math::PI / 3.0).to_f32, (16.0 / 9.0).to_f32, 0.1_f32, 100.0_f32)

    grid = G::ClusterGrid3D.new(tiles_x: 4, tiles_y: 4, slices_z: 6, max_lights_per_cluster: 16)
    grid.assign_extra(env, view, proj, near: 0.1, far: 100.0)

    grid.light_count.should eq(4)
    grid.view_z_row.should eq(StaticArray[0_f32, 0_f32, 1_f32, 0_f32])
    grid.inv_log_ratio.should be_close((1.0 / ::Math.log(1000.0)).to_f32, 1e-4_f32)

    data = grid.atlas_texture_data
    data.format.should eq(G::TextureFormat::RGBA16F)
    data.width.should eq(5) # 1 count column + 4 index columns (16 indices / 4 lanes)
    data.height.should eq(grid.cluster_count)

    # Verify at least one cluster covering z = -5 encodes the expected light count and indices.
    hit = grid.cluster_for_view_point(V3.new(0_f32, 0_f32, -5_f32), proj).should_not be_nil
    tx, ty, sz = hit
    cluster_idx = sz * (grid.tiles_x * grid.tiles_y) + ty * grid.tiles_x + tx
    assigned = grid.lights_in_cluster(tx, ty, sz)
    assigned.empty?.should be_false

    # Decode row `cluster_idx` from the RGBA16F bytes and confirm exact match.
    row_bytes = data.levels[0][cluster_idx * data.width * 8, data.width * 8]
    unpacked = G::HalfFloat.unpack(row_bytes)
    unpacked[0].to_i.should eq(assigned.size)

    assigned.each_with_index do |expected_idx, slot|
      col = 1 + (slot >> 2)
      lane = slot & 3
      decoded = unpacked[col * 4 + lane].to_u32
      decoded.should eq(expected_idx)
    end
  end

  it "packs cluster grid uniforms, reflection probe bottom-up flag, and instance buffer flag in Mesh3DUniforms" do
    lights = Array(G::Light3D).new(10) { |i| G::Light3D.point(V3.new(0_f32, 0_f32, -3_f32 - i), 6_f32) }
    env = G::Environment3D.new(lights: lights)
    view = M4.identity
    proj = M4.perspective((::Math::PI / 3.0).to_f32, 1.0_f32, 0.1_f32, 100.0_f32)
    grid = G::ClusterGrid3D.new(tiles_x: 4, tiles_y: 4, slices_z: 4, max_lights_per_cluster: 8)
    grid.assign_extra(env, view, proj, near: 0.1, far: 100.0)

    mesh = G::Mesh3D.new(
      G::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
      G::Stream(UInt32).new([0_u32, 1_u32, 2_u32])
    )
    draws = Array(G::Draw3D).new(64) { |i| G::Draw3D.new(mesh, M4.identity.translate(i.to_f32, 0_f32, 0_f32)) }
    batches = G::DrawBatch3D.collect(draws, max_instances: G::DrawBatch3D::STORAGE_MAX_INSTANCES)
    batches.size.should eq(1)
    batches[0].size.should eq(64)
    batches[0].pack_instance_matrices.size.should eq(64 * 64)

    uniforms = G::Mesh3DUniforms.new
    uniforms.frame(
      view_projection: proj * view,
      environment: env.uniforms(V3.zero),
      probe: env.diffuse_probe_uniforms,
      spots: env.spot_uniforms,
      bound_shadows: Array(Float32).new(G::Environment3D::UNIFORM_MAX_LIGHTS * 24, 0_f32),
      cascade_shadows: Array(Float32).new(60, 0_f32),
      scene_env: env.scene_uniforms,
      shadow_view: M4.identity,
      shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      inverse_view_projection: (proj * view).inverse? || M4.identity,
      shadow_bottom_up: false,
      extra_light_count: env.extra_light_count,
      reflection_probe_bottom_up: true,
      cluster_grid: grid,
      cluster_grid_bottom_up: true
    )

    bytes = uniforms.draw(
      batches[0],
      uvs: false,
      normals: false,
      colors: false,
      premultiplied: false,
      base_bottom_up: false,
      map_flags: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, -1_f32],
      instance_buffer: true
    )

    bytes.size.should eq(G::Shaders::Mesh3D::Draw3D::SIZE)
    grid_field = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "clusterGridParams" }
    depth_field = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "clusterDepthParams" }
    inst_field = G::Shaders::Mesh3D::Draw3D::FIELDS.find! { |field| field.name == "instanceParams" }

    IO::ByteFormat::LittleEndian.decode(Float32, bytes[grid_field.offset + 12, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[depth_field.offset + 8, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[depth_field.offset + 12, 4]).should eq(1_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[inst_field.offset, 4]).should eq(1_f32)
  end
end
