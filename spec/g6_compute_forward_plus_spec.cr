require "spec"
require "../src/garnet-graphics"

describe "Compute passes, Forward+ clustered lighting, local shadow atlas and storage instancing (G6)" do
  it "assigns 100+ dynamic lights into Forward+ 3D frustum clusters and builds GPU compute passes" do
    lights = [
      Garnet::Graphics::Light3D.directional(Garnet::Math::Vec3.new(0.2_f32, 0.9_f32, 0.3_f32), intensity: 0.8_f32),
    ]
    # Place 100 point lights distributed along the view frustum (z in -2..-40).
    100.times do |idx|
      x = ((idx % 10) - 4.5_f32) * 3.0_f32
      y = (((idx // 10) % 5) - 2.0_f32) * 2.0_f32
      z = -3.0_f32 - (idx // 10) * 3.5_f32
      lights << Garnet::Graphics::Light3D.point(
        Garnet::Math::Vec3.new(x, y, z),
        range: 4.0_f32,
        color: Garnet::Color.srgb(1.0_f32, 0.7_f32, 0.4_f32),
        intensity: 1.5_f32
      )
    end

    env = Garnet::Graphics::Environment3D.new(lights: lights)
    env.light_count.should eq(101)
    # Legacy 8-light uniform path remains bounded and valid.
    env.uniforms(Garnet::Math::Vec3.zero).size.should eq(92)
    env.spot_uniforms.size.should eq(32)

    view = Garnet::Math::Mat4.identity
    proj = Garnet::Math::Mat4.perspective(60_f32 * Math::PI.to_f32 / 180_f32, 16_f32 / 9_f32, 0.5_f32, 80_f32)
    grid = Garnet::Graphics::ClusterGrid3D.new(8, 6, 12, max_lights_per_cluster: 32)
    grid.assign(lights, view, proj, near: 0.5_f32, far: 80_f32)
    grid.light_count.should eq(101)
    grid.packed_lights.size.should eq(101 * Garnet::Graphics::ClusterGrid3D::LIGHT_RECORD_SIZE)
    grid.packed_cluster_grid.size.should eq(grid.cluster_count * 8)

    # A point right near light #5 (x = 1.5, y = -1.0, z = -3.0), well inside the 60° frustum.
    center_cluster = grid.cluster_for_view_point(Garnet::Math::Vec3.new(1.5_f32, -1.0_f32, -3.0_f32), proj)
    center_cluster.should_not be_nil
    if coords = center_cluster
      assigned = grid.lights_in_cluster(coords[0], coords[1], coords[2])
      # Directional light 0 is always present, plus local lights near (1.5, -2, -3), far fewer than all 101 lights.
      assigned.should contain(0_u32)
      assigned.size.should be > 1
      assigned.size.should be < 40
    end

    # GPU compute dispatch mirrors the exact same buffers and compiled Slang compute shader.
    pass, grid_buf, idx_buf = grid.build_compute_pass(lights, view, proj, near: 0.5_f32, far: 80_f32)
    pass.shader.name.should eq("clusterCullMain")
    pass.shader.metal.should contain("kernel void clusterCullMain")
    pass.shader.hlsl.should contain("register(u2, space0)")
    pass.shader.glsl.should contain("#version 430")
    pass.groups_x.should eq(Garnet::Graphics::ComputePass.groups_for(grid.cluster_count, 64))
    pass.bindings.size.should eq(4)
    grid_buf.element_count.should eq(grid.cluster_count)
    idx_buf.element_count.should eq(grid.cluster_count * 32)
  end

  it "subdivides a local shadow atlas for 16+ simultaneous shadowed local lights without overlap" do
    atlas = Garnet::Graphics::LocalShadowAtlas.new(2048, min_tile: 128)
    requests = (0...20).map { |idx| {idx, idx < 4 ? 512 : 256} }
    tiles = atlas.pack(requests)
    tiles.size.should eq(20)
    atlas.slot_map.size.should eq(20)

    # Verify zero overlap between every pair of allocated tiles.
    tiles.each_with_index do |first, i|
      ((i + 1)...tiles.size).each do |j|
        second = tiles[j]
        separated = (first.x + first.size <= second.x) ||
                    (second.x + second.size <= first.x) ||
                    (first.y + first.size <= second.y) ||
                    (second.y + second.size <= first.y)
        separated.should be_true
      end
    end
  end

  it "lifts 3D instancing above 32 draws per batch using storage-buffer packing" do
    red = Garnet::Graphics::Material3D.new(tint: Garnet::Color::RED)
    draws = (0...200).map do |idx|
      Garnet::Graphics::Draw3D.new(
        Garnet::Graphics::Mesh3D::PLANE,
        Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(idx.to_f32, 0_f32, 0_f32)),
        material: red
      )
    end

    # Compatibility default keeps 32-instance cap; modern storage-buffer path merges all 200 into 1 batch.
    compat = Garnet::Graphics::RendererFeatures.compatibility
    modern = Garnet::Graphics::RendererFeatures.modern
    compat.compute?.should be_false
    modern.compute?.should be_true

    compat_batches = Garnet::Graphics::DrawBatch3D.collect(draws, max_instances: compat.max_instances_per_batch)
    modern_batches = Garnet::Graphics::DrawBatch3D.collect(draws, max_instances: modern.max_instances_per_batch)
    compat_batches.size.should eq(7)
    modern_batches.size.should eq(1)
    modern_batches.first.size.should eq(200)
    packed = modern_batches.first.pack_instance_matrices
    packed.size.should eq(200 * 64)
    buf = Garnet::Graphics::StorageBuffer.new(packed, stride: 64)
    buf.element_count.should eq(200)
    Garnet::Graphics::DrawingRenderer::EMPTY_SHADOW_FIELDS.size.should eq(Garnet::Graphics::Environment3D::UNIFORM_MAX_LIGHTS * 24)
  end

  it "wraps a StorageImage as a sampleable Texture via StorageImageSource" do
    img = Garnet::Graphics::StorageImage.new(128, 128, Garnet::Graphics::ColorFormat::RGBA16F)
    tex = img.to_texture
    tex.width.should eq(128)
    tex.height.should eq(128)
    tex.resource.info.format.should eq(Garnet::Graphics::ColorFormat::RGBA16F)
    tex.resource.info.color_space.should eq(Garnet::Graphics::ColorSpace::Linear)
    src = tex.resource.source.as(Garnet::Graphics::StorageImageSource)
    src.image.should be(img)
  end
end
