require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics
private alias Complexity = G::ShaderComplexity3D
private alias Mesh = G::Shaders::Mesh3D

private def packed_tint(material, view : G::DebugView3D)
  uniforms = G::Mesh3DUniforms.new
  identity = Garnet::Math::Mat4.identity
  zero = StaticArray(Float32, 4).new(0_f32)
  uniforms.frame(view_projection: identity, environment: Array.new(92, 0_f32), probe: Array.new(24, 0_f32),
    spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32), cascade_shadows: Array.new(60, 0_f32),
    scene_env: Array.new(8, 0_f32), shadow_view: identity, shadow: zero, clip_plane: zero,
    inverse_view_projection: identity, shadow_bottom_up: false, debug_view: view)
  batch = G::DrawBatch3D.collect([G::Draw3D.new(G::Mesh3D::PLANE, material: material)]).first
  bytes = uniforms.draw(batch, uvs: true, normals: true, colors: true, premultiplied: false, base_bottom_up: false,
    map_flags: zero, outline: zero, scene_depth_params: zero)
  offset = Mesh::Draw3D::FIELDS.find!(&.name.==("tint")).offset
  StaticArray(Float32, 4).new { |i| IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset + i * 4, 4]) }
end

describe G::ShaderComplexity3D do
  it "counts the bound fragment entry and falls back only for the stock program" do
    stock = G::Material3D.new
    custom = G::Materials3D.stylized_lit
    stock.fragment_instructions.should eq(G::Fragment3D.new(Mesh::MESH3D_FRAGMENT).instruction_count)
    stock.fragment_instructions.should_not be_nil
    custom.fragment_instructions.should_not eq(stock.fragment_instructions)
    custom.fragment_instructions.should eq(custom.program.should_not(be_nil).instruction_count)
    bad = G::Fragment3D.new(Mesh::MESH3D_FRAGMENT.copy_with(name: "notAnEntry"))
    missing = G::Material3D.new(program: bad)
    missing.fragment_instructions.should be_nil
    Complexity.color(missing.fragment_instructions).should eq(Complexity::UNKNOWN)
    truncated = Mesh::MESH3D_FRAGMENT.spirv[0, 24]
    G::Fragment3D.new(Mesh::MESH3D_FRAGMENT.copy_with(spirv: truncated)).instruction_count.should be_nil
  end

  it "interpolates the legend and clamps the hottest shaders" do
    Complexity::STOPS.each { |limit, color| Complexity.color(limit).should eq(color) }
    Complexity.color(500).should eq(Complexity.color(0).lerp(Complexity.color(1000), 0.5))
    Complexity.color(Int32::MAX).should eq(Complexity::STOPS.last[1])
  end

  it "uses the original program's color only in the complexity view, preserving cutout alpha" do
    tint = Garnet::Color.new(0.5_f32, 0.4_f32, 0.2_f32, 0.7_f32)
    material = G::Materials3D.stylized_lit(tint: tint)
    heat = Complexity.color(material.fragment_instructions)
    G::DebugView3D::ShaderComplexity.uniform.should eq(7_f32)
    packed_tint(material, :shader_complexity).should eq(StaticArray[heat.red, heat.green, heat.blue, tint.alpha])
    packed_tint(material, :lit).should eq(StaticArray[tint.red, tint.green, tint.blue, tint.alpha])
    material.tint.should eq(tint)
  end
end
