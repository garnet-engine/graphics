require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

private def at(x : Number) : Garnet::Math::Mat4
  Garnet::Math::Mat4.identity.translate(x.to_f32, 0_f32, 0_f32)
end

describe G::DrawBatch3D do
  it "instances identical opaque draws wherever they appear and keeps blended order" do
    a = G::Mesh3D::PLANE
    b = G::Mesh3D.new(G::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
      G::Stream(UInt32).new([0_u32, 1_u32, 2_u32]))
    red = G::Material3D.new(tint: Garnet::Color.new(1_f32, 0_f32, 0_f32, 1_f32))
    glass = G::Material3D.new(tint: Garnet::Color.new(1_f32, 1_f32, 1_f32, 0.5_f32), alpha: :blend)
    draws = [G::Draw3D.new(a, at(0), material: red), G::Draw3D.new(b, at(1), material: red),
             G::Draw3D.new(a, at(2), material: red), G::Draw3D.new(b, at(3), material: red),
             G::Draw3D.new(a, at(4), material: glass), G::Draw3D.new(a, at(5), material: red)]
    batches = G::DrawBatch3D.collect(draws)
    batches.map(&.transforms.size).should eq([2, 2, 1, 1])
    batches[0].transforms.should eq([at(0), at(2)])
    batches[2].draw.material.should eq(glass)
    # Nothing is batched across the blended draw.
    batches[3].transforms.should eq([at(5)])
  end

  it "caps instances per batch" do
    red = G::Material3D.new
    draws = (0...(G::DrawBatch3D::MAX_INSTANCES + 3)).map { |i| G::Draw3D.new(G::Mesh3D::PLANE, at(i), material: red) }
    G::DrawBatch3D.collect(draws).map(&.transforms.size).should eq([G::DrawBatch3D::MAX_INSTANCES, 3])
  end
end

describe "3D outline shells" do
  it "validates widths, keeps them through texture swaps and scales them per frame" do
    G::Material3D.new.outline?.should be_false
    shell = G::Material3D.new(unlit: true, double_sided: false, outline_pixels: 2)
    shell.outline?.should be_true
    shell.with_texture(G::Drawing.white).outline_pixels.should eq(2_f32)
    shell.should_not eq(G::Material3D.new(unlit: true, double_sided: false, outline_pixels: 3))
    expect_raises(ArgumentError) { G::Material3D.new(outline_pixels: -1) }
    expect_raises(ArgumentError) { G::Material3D.new(outline_pixels: Float32::NAN) }
    expect_raises(ArgumentError) { G::Material3D.new(outline_pixels: 2, outline_distance: -5) }
    G::Material3D.new(outline_pixels: 2, outline_distance: 30).with_texture(G::Drawing.white).outline_distance.should eq(30_f32)
    target = G::RenderTarget.new(4, 4)
    frame = G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target, outline_scale: 1.5)
    frame.outline_pixels(shell).should eq(3_f32)
    frame.outline_scale = 2
    frame.outline_pixels(shell).should eq(4_f32)
    expect_raises(ArgumentError) { frame.outline_scale = -1 }
    depth = G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target, output: G::Output3D::Depth)
    depth.outline_pixels(shell).should eq(0_f32)
  end
end

describe G::DebugView3D do
  it "drops the frame's extra passes and outline shells outside the lit view" do
    target = G::RenderTarget.new(4, 4)
    shell = G::Material3D.new(outline_pixels: 2, double_sided: false)
    edges = G::Edges3D.new
    ssao = G::SSAO3D.new
    outline = G::Outline3D.new(Garnet::Color::WHITE)
    reflection = G::Frame3D::PlanarReflection.new(G::ClipPlane3D.above_y(0))
    frame = G::Frame3D.new([G::Draw3D.new(G::Mesh3D::PLANE, at(0), material: shell, highlighted: true)],
      Garnet::Math::Mat4.identity, target, edges: edges, ssao: ssao, outline: outline)
    frame.planar_reflection = reflection
    frame.debug_view.lit?.should be_true
    {frame.edges, frame.ssao, frame.outline, frame.planar_reflection}.should eq({edges, ssao, outline, reflection})
    frame.outline_pixels(shell).should eq(2_f32)
    frame.outline_mask.should_not be_nil
    frame.debug_view = G::DebugView3D::Wireframe
    {frame.edges, frame.ssao, frame.outline, frame.planar_reflection}.should eq({nil, nil, nil, nil})
    frame.outline_pixels(shell).should eq(0_f32)
    frame.outline_mask.should be_nil
    frame.with_reflection_texture(G::Drawing.white).debug_view.should eq(G::DebugView3D::Wireframe)
    frame.debug_view = G::DebugView3D::Lit
    frame.edges.should eq(edges)
  end

  it "needs a color frame" do
    target = G::RenderTarget.new(4, 4)
    expect_raises(ArgumentError, /color frame/) do
      G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target, output: G::Output3D::Depth,
        debug_view: G::DebugView3D::Albedo)
    end
    depth = G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target, output: G::Output3D::Depth)
    expect_raises(ArgumentError, /color frame/) { depth.debug_view = G::DebugView3D::Depth }
  end
end

describe G::GPUTimings do
  it "keeps the latest resolved frame's passes" do
    timings = G::GPUTimings.new
    timings.enabled?.should be_false
    timings.latest.should be_empty
    timings.publish([G::GPUPassTiming.new("shadow", 0.5), G::GPUPassTiming.new("scene", 1.25)])
    timings.publish([G::GPUPassTiming.new("scene", 2.0)])
    timings.latest.map(&.name).should eq(["scene"])
    timings.frames.should eq(2)
    timings.total_milliseconds.should eq(2.0)
    timings.clear
    timings.latest.should be_empty
  end
end

describe G::Edges3D do
  it "validates its settings, scales its radii and needs a color frame" do
    edges = G::Edges3D.new(contour_pixels: 2, crease_pixels: 1, crease_angle: 60, distance: 40)
    settings = edges.settings(2_f32)
    settings[0].should eq(1_f32)
    settings[1].should eq(4_f32)
    settings[2].should be_close(0.5, 1e-6)
    settings[3].should eq(40_f32)
    G::Edges3D.new(crease_pixels: 0).settings(1_f32)[2].should eq(-2_f32)
    expect_raises(ArgumentError) { G::Edges3D.new(crease_angle: 0) }
    expect_raises(ArgumentError) { G::Edges3D.new(contour_pixels: -1) }
    target = G::RenderTarget.new(4, 4)
    expect_raises(ArgumentError) do
      G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target, output: G::Output3D::Depth, edges: edges)
    end
    frame = G::Frame3D.new([] of G::Draw3D, Garnet::Math::Mat4.identity, target)
    frame.edges = edges
    frame.edges.should eq(edges)
  end

  it "splits batches around the edge pass" do
    plain = G::Material3D.new
    shell = G::Material3D.new(outline_pixels: 2, double_sided: false)
    glass = G::Material3D.new(tint: Garnet::Color.new(1_f32, 1_f32, 1_f32, 0.5_f32), alpha: :blend)
    batches = G::DrawBatch3D.collect([G::Draw3D.new(G::Mesh3D::PLANE, at(0), material: shell),
                                      G::Draw3D.new(G::Mesh3D::PLANE, at(1), material: plain),
                                      G::Draw3D.new(G::Mesh3D::PLANE, at(2), material: glass)])
    first, last = G::DrawBatch3D.edge_phases(batches)
    first.map(&.draw.material).should eq([plain])
    last.map(&.draw.material).should eq([shell, glass])
  end
end

describe "Custom vertex programs across mesh passes" do
  it "separates programs and parameters in color and depth batches while retaining stock depth instancing" do
    entry = G::Shaders::Mesh3D::MESH3D_VERTEX
    first = G::Vertex3D.new(entry, G::Shaders::StylizedLit::StylizedLitParameters)
    second = G::Vertex3D.new(entry, G::Shaders::StylizedLit::StylizedLitParameters)
    a = G::Material3D.new(vertex: first)
    b = G::Material3D.new(vertex: second)
    plane = G::Mesh3D::PLANE
    block = G::Shaders::StylizedLit::StylizedLitParameters.new
    block.specular_strength = 0.5_f32
    variant = G::Material3D.new(vertex: first, parameters: G::ShaderParameters.new(block))
    draws = [a, b, a, variant, G::Material3D.new, G::Material3D.new(unlit: true)].map do |material|
      G::Draw3D.new(plane, material: material)
    end
    G::DrawBatch3D.collect(draws).map(&.size).should eq([2, 1, 1, 1, 1])
    G::DrawBatch3D.collect(draws, depth_only: true).map(&.size).should eq([2, 1, 1, 2])
  end

  it "keeps distinct secondary UV streams apart when a vertex shader reads them" do
    vertex = G::Vertex3D.new(G::Shaders::Mesh3D::MESH3D_VERTEX)
    material = G::Material3D.new(vertex: vertex)
    plane = G::Mesh3D::PLANE
    draws = [0_f32, 1_f32].map do |value|
      coords = G::Stream(Float32).new(Array(Float32).new(8, value))
      mesh = G::Mesh3D.new(plane.positions, plane.indices, uvs: plane.uvs, extra_uvs: [coords])
      G::Draw3D.new(mesh, material: material)
    end
    G::DrawBatch3D.collect(draws).size.should eq(2)
    G::DrawBatch3D.collect(draws, depth_only: true).size.should eq(2)
  end

  it "keeps animated shadow views independent across cameras and atlas tiles" do
    vertex = G::Vertex3D.new(G::Shaders::Mesh3D::MESH3D_VERTEX)
    target = G::RenderTarget.new(8, 8)
    caster = G::Draw3D.new(G::Mesh3D::PLANE, material: G::Material3D.new(vertex: vertex))
    eye = Garnet::Math::Vec3.new(1_f32, 0_f32, 0_f32)
    view = G::Frame3D.new([caster], at(0), target, environment: G::Environment3D.new(time: 5_f32), eye: eye)
    other = G::Frame3D.new([caster], at(1), target, environment: G::Environment3D.new(time: 9_f32))
    shadow = G::Shadow3D.cascaded([at(0), at(1)], target, [caster])
    first = shadow.for_view(view)
    second = shadow.for_view(other)
    first.frames.map(&.view_projection).should eq([at(0), at(1)])
    first.frames.each do |face|
      face.eye.should eq(view.eye)
      face.environment.should be(view.environment)
    end
    second.frames.first.environment.should be(other.environment)
    shadow.frames.first.environment.should be(G::Environment3D::DEFAULT)
    fixed = G::Shadow3D.adopt(at(0), target, [G::Draw3D.new(G::Mesh3D::PLANE)])
    fixed.for_view(view).should be(fixed)
  end

  it "keeps vertex displacement maps in the silhouette for highlighted meshes and occluders" do
    vertex = G::Vertex3D.new(G::Shaders::Mesh3D::MESH3D_VERTEX)
    data = G::Texture.new(G::Image.new(1, 1, Bytes[0, 255, 255, 255], color_space: G::ColorSpace::Linear))
    height = G::MaterialMap3D.new(data, G::Sampler3D.trilinear, uv_set: 2)
    field = G::MaterialMap3D.new(data, uv_set: 1)
    maps = G::ShaderMaps3D.new(slot3: field, slot6: height)
    physical = G::PhysicalMaterial3D.new(normal_map: height, occlusion_map: field, shader_maps: maps)
    program = G::Fragment3D.new(G::Shaders::Mesh3D::MESH3D_FRAGMENT)
    style = G::Material3D.new(vertex: vertex, program: program, physical: physical)
    draws = [true, false].map { |selected| G::Draw3D.new(G::Mesh3D::PLANE, material: style, highlighted: selected) }
    draws << G::Draw3D.new(G::Mesh3D::PLANE, material: G::Material3D.new(physical: physical))
    frame = G::Frame3D.new(draws, at(0), G::RenderTarget.new(8, 8), outline: G::Outline3D.new(Garnet::Color::WHITE))
    mask = frame.outline_mask || fail "Expected a silhouette pass"
    mask.map(&.material.physical_maps).first(2).each do |bound|
      bound.should eq({field, height, field, height})
    end
    mask.to_a.last.material.physical.should be_nil
  end

  it "keeps vertex parameters and the camera clock through auxiliary passes" do
    vertex = G::Vertex3D.new(G::Shaders::Mesh3D::MESH3D_VERTEX, G::Shaders::StylizedLit::StylizedLitParameters)
    material = G::Material3D.new(vertex: vertex)
    draw = G::Draw3D.new(G::Mesh3D::PLANE, material: material, highlighted: true, previous_transform: at(2))
    environment = G::Environment3D.new(time: 4.5_f32)
    eye = Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32)
    frame = G::Frame3D.new([draw], at(0), G::RenderTarget.new(8, 8), environment: environment, eye: eye,
      outline: G::Outline3D.new(Garnet::Color::WHITE))
    mask = frame.outline_mask || fail "Expected a silhouette pass"
    {mask, frame.depth_frame, frame.normal_roughness_frame, frame.velocity_frame}.each do |pass|
      pass.environment.should be(environment)
      pass.eye.should eq(eye)
      pass.first.material.vertex.should be(vertex)
      pass.first.material.parameters.should eq(material.parameters)
      pass.first.previous_transform.should eq(at(2))
    end
  end

  it "retains displaced casters outside the undeformed clip bounds" do
    vertex = G::Vertex3D.new(G::Shaders::Mesh3D::MESH3D_VERTEX)
    plane = G::Mesh3D::PLANE
    displaced = G::Draw3D.new(plane, at(20), material: G::Material3D.new(vertex: vertex))
    static = G::Draw3D.new(plane, at(20))
    shadow = G::Shadow3D.new(at(0), G::RenderTarget.new(8, 8), [static, displaced])
    shadow.frames.first.to_a.should eq([displaced])
  end
end

describe G::GPUTimings do
  it "pairs each completed frame number with its passes across later publications and clears" do
    timings = G::GPUTimings.new
    timings.publish([G::GPUPassTiming.new("material.preview.17", 0.5)])
    number, passes = timings.snapshot
    timings.publish([G::GPUPassTiming.new("scene", 1.0)])
    timings.clear
    number.should eq(1_u64)
    passes.map(&.name).should eq(["material.preview.17"])
    timings.snapshot.should eq({2_u64, [] of G::GPUPassTiming})
  end
end
