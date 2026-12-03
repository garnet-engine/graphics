require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics
private alias StylizedLit = G::Shaders::StylizedLit
private alias Mesh3D = G::Shaders::Mesh3D

private def field(program : G::Fragment3D, name : String) : G::ShaderField
  program.parameter_field?(name) || raise "#{program.name} has no field #{name}"
end

private def present(parameters : G::ShaderParameters?) : G::ShaderParameters
  parameters || raise "Expected shader parameters"
end

private def float(bytes : Bytes, offset : Int) : Float32
  IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset, 4])
end

describe G::ShaderField do
  it "describes scalars, vectors, matrices and arrays in std140" do
    scalar = G::ShaderField.new("strength", "float", 12)
    {scalar.scalar, scalar.rows, scalar.matrix_columns, scalar.components, scalar.size}.should eq({"float", 1, nil, 1, 4})
    vector = G::ShaderField.new("tint", "float3", 16, attributes: {"Color" => [] of Float64 | String})
    {vector.rows, vector.components, vector.size, vector.byte_offset(0, 2)}.should eq({3, 3, 12, 24})
    vector.attributes.has_key?("Color").should be_true
    matrix = G::ShaderField.new("bones", "float4x4", 64, 2)
    {matrix.components, matrix.stride, matrix.size, matrix.byte_offset(1, 5)}.should eq({16, 64, 128, 64 + 64 + 16 + 4})
    G::ShaderField.new("flags", "uint2", 0, 3).stride.should eq(16)
  end

  it "rejects unsupported types and bad layouts" do
    expect_raises(ArgumentError, /Unsupported shader field type double/) { G::ShaderField.new("x", "double", 0) }
    expect_raises(ArgumentError, /only square matrices/) { G::ShaderField.new("x", "float3x4", 0) }
    expect_raises(ArgumentError, /negative offset/) { G::ShaderField.new("x", "float", -4) }
    expect_raises(ArgumentError, /nonpositive array length/) { G::ShaderField.new("x", "float", 0, 0) }
    expect_raises(IndexError, /element 2 outside 0...2/) { G::ShaderField.new("x", "float", 0, 2).byte_offset(2, 0) }
    expect_raises(IndexError, /component 3 outside 0...3/) { G::ShaderField.new("x", "float3", 0).byte_offset(0, 3) }
  end
end

describe G::ShaderParameters do
  it "copies a generated block and compares by content" do
    block = StylizedLit::StylizedLitParameters.new
    block.specular_strength = 0.5_f32
    parameters = G::ShaderParameters.new(block)
    block.specular_strength = 0.9_f32
    parameters.size.should eq(StylizedLit::StylizedLitParameters::SIZE)
    float(parameters.bytes, 8).should eq(0.5_f32)
    same = StylizedLit::StylizedLitParameters.new
    same.specular_strength = 0.5_f32
    G::ShaderParameters.new(same).should eq(parameters)
    G::ShaderParameters.new(same).hash.should eq(parameters.hash)
    G::ShaderParameters.new(block).should_not eq(parameters)
  end

  it "reads and rewrites fields through reflection, as the editor does" do
    program = G::Materials3D::STYLIZED_LIT_PROGRAM
    parameters = present(program.default_parameters)
    strength = field(program, "specularStrength")
    wet = field(program, "wetLine")
    parameters.values(strength).should eq([0_f32])
    changed = parameters.with(strength, [0.75_f32]).with(wet, [true])
    changed.values(strength).should eq([0.75_f32])
    changed.values(wet).should eq([true])
    parameters.values(strength).should eq([0_f32])
    expect_raises(ArgumentError, /holds float values, not Bool/) { parameters.with(strength, [true]) }
    expect_raises(ArgumentError, /takes 1 values, not 2/) { parameters.with(strength, [1_f32, 2_f32]) }
    expect_raises(ArgumentError, /must be finite/) { parameters.with(strength, [Float32::NAN]) }
    far = G::ShaderField.new("far", "float4", 64)
    expect_raises(ArgumentError, /lies outside these 16-byte parameters/) { parameters.values(far) }
  end

  it "builds zeroed parameters of a block size" do
    G::ShaderParameters.zeroed(32).bytes.should eq(Bytes.new(32))
    expect_raises(ArgumentError, /positive multiple of 16/) { G::ShaderParameters.zeroed(20) }
  end
end

# The entry record of a module generated before HLSL output existed.
private record LegacyEntry, name : String, stage : Symbol, spirv : Bytes, metal : String, metal_ios : String,
  metal_function : String, glsl : String, essl : String

describe G::Fragment3D do
  it "carries every backend's code and the parameter fields of a generated program" do
    program = G::Materials3D::STYLIZED_LIT_PROGRAM
    entry = StylizedLit::STYLIZED_LIT_FRAGMENT
    program.name.should eq("stylizedLitFragment")
    program.spirv.should eq(entry.spirv)
    program.metal_function.should eq(entry.metal_function)
    {program.metal, program.metal_ios, program.glsl, program.essl, program.hlsl}.should eq({entry.metal, entry.metal_ios, entry.glsl, entry.essl, entry.hlsl})
    program.parameter_size.should eq(16)
    program.parameter_fields.map(&.name).should eq(%w[waterY wetLine specularStrength worldVariation])
    field(program, "worldVariation").attributes["Range"].should eq([0.0, 1.0])
    program.parameter_field?("missing").should be_nil
  end

  it "leaves HLSL empty for modules generated before HLSL output" do
    entry = StylizedLit::STYLIZED_LIT_FRAGMENT
    legacy = LegacyEntry.new(entry.name, entry.stage, entry.spirv, entry.metal, entry.metal_ios, entry.metal_function, entry.glsl, entry.essl)
    G::Fragment3D.new(legacy).hlsl.should eq("")
  end

  it "replaces one backend's code by hand and rejects vertex entry points" do
    program = G::Fragment3D.new(StylizedLit::STYLIZED_LIT_FRAGMENT, StylizedLit::StylizedLitParameters, metal: "custom")
    program.metal.should eq("custom")
    program.glsl.should eq(StylizedLit::STYLIZED_LIT_FRAGMENT.glsl)
    G::Fragment3D.new(StylizedLit::STYLIZED_LIT_FRAGMENT, StylizedLit::StylizedLitParameters, hlsl: "custom").hlsl.should eq("custom")
    G::Fragment3D.new(Mesh3D::MESH3D_FRAGMENT).default_parameters.should be_nil
    expect_raises(ArgumentError, /mesh3dVertex is a vertex entry point, not a fragment one/) { G::Fragment3D.new(Mesh3D::MESH3D_VERTEX) }
  end
end

describe G::Material3D do
  it "defaults, checks and keeps a program's parameters" do
    program = G::Materials3D::STYLIZED_LIT_PROGRAM
    G::Material3D.new(program: program).parameters.should eq(program.default_parameters)
    G::Material3D.new.parameters.should be_nil
    expect_raises(ArgumentError, /need a program that declares them/) do
      G::Material3D.new(parameters: G::ShaderParameters.zeroed(16))
    end
    expect_raises(ArgumentError, /stylizedLitFragment takes 16 bytes of parameters, not 32/) do
      G::Material3D.new(program: program, parameters: G::ShaderParameters.zeroed(32))
    end
    material = G::Materials3D.stylized_lit(specular_strength: 0.4_f32, water_y: 1.5_f32)
    fields = material.program || raise "Expected a program"
    values = present(material.parameters)
    values.values(field(fields, "waterY")).should eq([1.5_f32])
    values.values(field(fields, "wetLine")).should eq([true])
    material.with_texture(G::Drawing.white).parameters.should eq(values)
  end
end

describe G::Mesh3DUniforms do
  it "packs frame and draw values into the Draw3D block" do
    uniforms = G::Mesh3DUniforms.new
    identity = Garnet::Math::Mat4.identity
    environment = Array(Float32).new(92, &.to_f32)
    uniforms.frame(view_projection: identity.translate(1_f32, 2_f32, 3_f32), environment: environment,
      probe: Array.new(24, 0.5_f32), spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32),
      cascade_shadows: Array.new(60, 0_f32), scene_env: Array.new(8, 2_f32), shadow_view: identity,
      shadow: StaticArray[0.1_f32, 0.2_f32, 0_f32, 1_f32], clip_plane: StaticArray[0_f32, 1_f32, 0_f32, 0_f32],
      inverse_view_projection: identity, shadow_bottom_up: true)
    material = G::Material3D.new(tint: Garnet::Color.new(0.25_f32, 0.5_f32, 0.75_f32, 1_f32), alpha: :cutout, cutoff: 0.3_f32)
    draw = G::Draw3D.new(G::Mesh3D::PLANE, identity.translate(4_f32, 0_f32, 0_f32), material: material)
    batch = G::DrawBatch3D.collect([draw]).first
    bytes = uniforms.draw(batch, uvs: true, normals: false, colors: true, premultiplied: false, base_bottom_up: true,
      map_flags: StaticArray[0_f32, -1_f32, 0_f32, 0_f32], outline: StaticArray[2_f32, 0.1_f32, 0.1_f32, 0_f32],
      scene_depth_params: StaticArray[0.5_f32, 0.5_f32, 0_f32, -1_f32])
    fields = Mesh3D::Draw3D::FIELDS.to_h { |field| {field.name, field.offset} }
    bytes.size.should eq(Mesh3D::Draw3D::SIZE)
    float(bytes, fields["viewProjection"] + 48).should eq(1_f32)
    float(bytes, fields["models"] + 48).should eq(4_f32)
    {float(bytes, fields["tint"]), float(bytes, fields["tint"] + 8)}.should eq({0.25_f32, 0.75_f32})
    {float(bytes, fields["material"]), float(bytes, fields["material"] + 4)}.should eq({1_f32, 0.3_f32})
    Array.new(4) { |index| float(bytes, fields["attributes"] + index * 4) }.should eq([1_f32, 0_f32, 0_f32, 0_f32])
    Array.new(4) { |index| float(bytes, fields["options"] + index * 4) }.should eq([1_f32, 1_f32, 1_f32, 0_f32])
    float(bytes, fields["mapFlags"] + 4).should eq(-1_f32)
    float(bytes, fields["environment"] + 91 * 4).should eq(91_f32)
    float(bytes, fields["sceneEnv"] + 28).should eq(2_f32)
    float(bytes, fields["outline"]).should eq(2_f32)
    expect_raises(ArgumentError, /Expected 92 uniform values, not 4/) do
      uniforms.frame(view_projection: identity, environment: [0_f32] * 4, probe: Array.new(24, 0_f32),
        spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32), cascade_shadows: Array.new(60, 0_f32),
        scene_env: Array.new(8, 0_f32), shadow_view: identity, shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
        clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], inverse_view_projection: identity, shadow_bottom_up: false)
    end
  end
  it "carries the frame's debug view in options.w" do
    uniforms = G::Mesh3DUniforms.new
    identity = Garnet::Math::Mat4.identity
    uniforms.frame(view_projection: identity, environment: Array.new(92, 0_f32), probe: Array.new(24, 0_f32),
      spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32), cascade_shadows: Array.new(60, 0_f32),
      scene_env: Array.new(8, 0_f32), shadow_view: identity, shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], inverse_view_projection: identity, shadow_bottom_up: false,
      debug_view: G::DebugView3D::Normals)
    batch = G::DrawBatch3D.collect([G::Draw3D.new(G::Mesh3D::PLANE, identity)]).first
    bytes = uniforms.draw(batch, uvs: false, normals: true, colors: false, premultiplied: false, base_bottom_up: false,
      map_flags: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, 0_f32])
    fields = Mesh3D::Draw3D::FIELDS.to_h { |field| {field.name, field.offset} }
    float(bytes, fields["options"] + 12).should eq(G::DebugView3D::Normals.uniform)
    G::DebugView3D::Normals.uniform.should eq(3_f32)
  end

  it "packs the bound UV set count and each texture's UV set" do
    uniforms = G::Mesh3DUniforms.new
    identity = Garnet::Math::Mat4.identity
    uniforms.frame(view_projection: identity, environment: Array.new(92, 0_f32), probe: Array.new(24, 0_f32),
      spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32), cascade_shadows: Array.new(60, 0_f32),
      scene_env: Array.new(8, 0_f32), shadow_view: identity, shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], inverse_view_projection: identity, shadow_bottom_up: false)
    white = G::Texture.new(G::Image.new(1, 1, Bytes[255, 255, 255, 255], color_space: G::ColorSpace::Linear))
    material = G::Material3D.new(texture: white, uv_set: 1,
      physical: G::PhysicalMaterial3D.new(normal_map: G::MaterialMap3D.new(white, uv_set: 2),
        occlusion_map: G::MaterialMap3D.new(white, uv_set: 1)))
    batch = G::DrawBatch3D.collect([G::Draw3D.new(G::Mesh3D::PLANE, identity, material: material)]).first
    fields = Mesh3D::Draw3D::FIELDS.to_h { |field| {field.name, field.offset} }
    pack = ->(uvs : Bool, sets : Int32?) do
      uniforms.draw(batch, uvs: uvs, uv_sets: sets, normals: true, colors: false, premultiplied: false,
        base_bottom_up: false, map_flags: StaticArray[0_f32, -1_f32, 1_f32, 0_f32],
        outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, 0_f32])
    end
    bytes = pack.call(true, 3)
    float(bytes, fields["attributes"]).should eq(3_f32)
    float(bytes, fields["material"] + 12).should eq(1_f32)
    # Each map flag is +-(1 + its UV set): the normal map (set 2) is stored
    # bottom-up, the occlusion map (set 1) top-down.
    Array.new(4) { |index| float(bytes, fields["mapFlags"] + index * 4) }.should eq([0_f32, -3_f32, 2_f32, 0_f32])
    # The block layout is unchanged, so OpenGL links programs generated
    # against it with the new vertex stage.
    fields.has_key?("uvSets").should be_false
    float(pack.call(true, nil), fields["attributes"]).should eq(1_f32)
    float(pack.call(false, nil), fields["attributes"]).should eq(0_f32)
    expect_raises(ArgumentError, "Expected 0 to 4 UV sets, not 5") { pack.call(true, 5) }
  end
end
