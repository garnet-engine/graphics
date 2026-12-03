require "spec"
require "../src/garnet-graphics"

describe "Garnet::Graphics Meshlets, VSM and Ray Tracing (G13)" do
  it "builds multi-level meshlet DAGs and culls clusters by LOD error, frustum and cone" do
    # Build an 8x8 subdivided quad (128 tris -> multiple meshlets)
    positions = [] of Float32
    indices = [] of UInt32
    9.times do |row|
      9.times do |col|
        positions << (col - 4).to_f32 << 0_f32 << (row - 4).to_f32
      end
    end
    8.times do |row|
      8.times do |col|
        a = (row * 9 + col).to_u32
        b = a + 1_u32
        c = a + 9_u32
        d = c + 1_u32
        indices << a << c << b << b << c << d
      end
    end
    mesh = Garnet::Graphics::Mesh3D.new(
      Garnet::Graphics::Stream(Float32).new(positions),
      Garnet::Graphics::Stream(UInt32).new(indices)
    )
    meshlet_mesh = Garnet::Graphics::MeshletBuilder.build(mesh, max_verts: 24, max_tris: 32)
    meshlet_mesh.lod_levels.should eq(3)
    meshlet_mesh.meshlet_count.should be > 4

    eye = Garnet::Math::Vec3.new(0_f32, 6_f32, 8_f32)
    view = Garnet::Math::Mat4.look_at(eye, Garnet::Math::Vec3.zero, Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    proj = Garnet::Math::Mat4.perspective(60_f32 * (::Math::PI.to_f32 / 180_f32), 1_f32, 0.1_f32, 1000_f32)
    near_sel = Garnet::Graphics::ClusterCuller.select(meshlet_mesh, Garnet::Math::Mat4.identity, proj * view, eye, 720)
    near_sel.should_not be_empty
    near_sel.all? { |idx| meshlet_mesh.meshlets[idx].lod_level == 0 }.should be_true

    # Far away selects coarser LOD clusters
    far_eye = Garnet::Math::Vec3.new(0_f32, 300_f32, 400_f32)
    far_view = Garnet::Math::Mat4.look_at(far_eye, Garnet::Math::Vec3.zero, Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    far_sel = Garnet::Graphics::ClusterCuller.select(meshlet_mesh, Garnet::Math::Mat4.identity, proj * far_view, far_eye, 720)
    far_sel.should_not be_empty
    far_sel.any? { |idx| meshlet_mesh.meshlets[idx].lod_level > 0 }.should be_true
  end

  it "manages Virtual Shadow Map pages with caching, dirty-rect invalidation and LRU eviction" do
    vsm = Garnet::Graphics::VsmAtlas.new(virtual_resolution: 512, page_size: 128, clipmap_levels: 2, physical_capacity: 2)
    vsm.begin_frame(1_u64)
    t0 = vsm.request_page(0, 0, 0)
    t1 = vsm.request_page(0, 1, 0)
    vsm.mark_rendered(t0)
    vsm.mark_rendered(t1)
    vsm.stats.cache_misses.should eq(2)
    vsm.stats.dirty_tiles.should eq(0)

    # Frame 2 hits cached tile (0, 0, 0) then evicts LRU tile (0, 1, 0) for (0, 2, 0)
    vsm.begin_frame(2_u64)
    vsm.request_page(0, 0, 0).tile_index.should eq(t0.tile_index)
    vsm.stats.cache_hits.should eq(1)
    t2 = vsm.request_page(0, 2, 0)
    t2.tile_index.should eq(t1.tile_index)
    vsm.stats.evictions.should eq(1)

    # Dirty-rect invalidation marks only covered pages dirty
    vsm.invalidate_region(0, 0, 0, 0, 0).should eq(1)
    t0.dirty?.should be_true
  end

  it "traces BLAS/TLAS ray queries with masks and renders a deterministic reference PathTracer image" do
    box_blas = Garnet::Graphics::RayTracing::Blas.new(Garnet::Graphics::Mesh3D::UNIT_BOX)
    tlas = Garnet::Graphics::RayTracing::Tlas.new
    tlas.add(Garnet::Graphics::RayTracing::Instance.new(
      box_blas,
      Garnet::Math::Mat4.identity.translate(0_f32, 0_f32, -3_f32),
      mask: 0x01_u32,
      albedo: {0.9_f32, 0.2_f32, 0.2_f32}
    ))
    tlas.add(Garnet::Graphics::RayTracing::Instance.new(
      box_blas,
      Garnet::Math::Mat4.identity.translate(0_f32, -1_f32, -3_f32).scale(6_f32, 0.2_f32, 6_f32),
      mask: 0x02_u32,
      albedo: {0.8_f32, 0.8_f32, 0.8_f32}
    ))

    hit = tlas.closest_hit(Garnet::Math::Vec3.zero, Garnet::Math::Vec3.new(0_f32, 0_f32, -1_f32), mask: 0x01_u32)
    hit.should_not be_nil
    if resolved = hit
      resolved.instance_index.should eq(0)
      resolved.distance.should be_close(2.5_f32, 0.05_f32)
    end
    tlas.any_hit?(Garnet::Math::Vec3.zero, Garnet::Math::Vec3.new(0_f32, 0_f32, -1_f32), mask: 0x02_u32).should be_false

    sun = Garnet::Graphics::Light3D.directional(Garnet::Math::Vec3.new(0.4_f32, 1_f32, 0.3_f32), Garnet::Color::WHITE, 2_f32)
    tracer = Garnet::Graphics::RayTracing::PathTracer.new(tlas, [sun])
    eye = Garnet::Math::Vec3.new(0_f32, 0.5_f32, 1_f32)
    view = Garnet::Math::Mat4.look_at(eye, Garnet::Math::Vec3.new(0_f32, 0_f32, -3_f32), Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
    proj = Garnet::Math::Mat4.perspective(60_f32 * (::Math::PI.to_f32 / 180_f32), 1_f32, 0.1_f32, 50_f32)
    inv_vp = (proj * view).inverse?
    inv_vp.should_not be_nil
    if inv = inv_vp
      img = tracer.render(8, 8, eye, inv, max_bounces: 1, samples_per_pixel: 2)
      img.width.should eq(8)
      img.height.should eq(8)
      # Center pixel hits the red box -> red channel > blue channel
      center_offset = (4 * 8 + 4) * 4
      img.pixels[center_offset].should be > img.pixels[center_offset + 2]
    end
  end
end
