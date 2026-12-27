require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

private def floats(values : Array(Float32))
  G::Stream(Float32).new(values)
end

private def triangle_positions
  floats([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32])
end

private def triangle_indices
  G::Stream(UInt32).new([0_u32, 1_u32, 2_u32])
end

describe G::Mesh3D do
  it "has no UV sets beyond the first by default" do
    mesh = G::Mesh3D.new(triangle_positions, triangle_indices, uvs: floats([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32]))
    mesh.extra_uvs.should be_empty
    mesh.uv_set_count.should eq(1)
    mesh.uv_set(0).should be(mesh.uvs)
    mesh.uv_set(1).should be_nil
    G::Mesh3D.new(triangle_positions, triangle_indices).uv_set_count.should eq(0)
  end

  it "carries extra UV sets by index" do
    uv0 = floats([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])
    uv1 = floats([0.5_f32, 0.5_f32, 0.75_f32, 0.5_f32, 0.5_f32, 0.75_f32])
    uv2 = floats([0.1_f32, 0.2_f32, 0.3_f32, 0.4_f32, 0.5_f32, 0.6_f32])
    mesh = G::Mesh3D.new(triangle_positions, triangle_indices, uvs: uv0, extra_uvs: [uv1, uv2])
    mesh.uv_set_count.should eq(3)
    mesh.uv_set(1).should be(uv1)
    mesh.uv_set(2).should be(uv2)
    mesh.uv_set(3).should be_nil
    mesh.uv_set(-1).should be_nil
    # Renderers upload extra sets as vertex streams, so they count.
    mesh.upload_bytes.should eq((9 + 3 + 6 * 3) * 4)
  end

  it "validates extra UV sets" do
    uv = floats([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])
    expect_raises(ArgumentError, "first UV set") do
      G::Mesh3D.new(triangle_positions, triangle_indices, extra_uvs: [uv])
    end
    expect_raises(ArgumentError, "UV pair per vertex") do
      G::Mesh3D.new(triangle_positions, triangle_indices, uvs: uv, extra_uvs: [floats([0_f32, 0_f32])])
    end
    expect_raises(ArgumentError, "UV pair per vertex") do
      G::Mesh3D.new(triangle_positions, triangle_indices, uvs: uv,
        extra_uvs: [floats([Float32::NAN, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])])
    end
    expect_raises(ArgumentError, "at most 4 UV sets") do
      G::Mesh3D.new(triangle_positions, triangle_indices, uvs: uv, extra_uvs: [uv, uv, uv, uv])
    end
  end

  it "keeps UV sets and colours when positions change" do
    uv = floats([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])
    uv1 = floats([1_f32, 1_f32, 0_f32, 1_f32, 1_f32, 0_f32])
    colors = floats(Array.new(12, 1_f32))
    normals = floats([0_f32, 0_f32, 1_f32] * 3)
    mesh = G::Mesh3D.new(triangle_positions, triangle_indices, uvs: uv, normals: normals, colors: colors, extra_uvs: [uv1])
    moved = mesh.with_positions(floats(triangle_positions.to_a.map { |value| value + 2_f32 }))
    moved.bounds.minimum.x.should eq(2_f32)
    moved.uvs.should be(uv)
    moved.normals.should be(normals)
    moved.colors.should be(colors)
    moved.uv_set(1).should be(uv1)
    flipped = floats([0_f32, 0_f32, -1_f32] * 3)
    mesh.with_positions(mesh.positions, flipped).normals.should be(flipped)
  end
end

describe G::Material3D do
  it "picks the UV set of the base texture and of each physical map" do
    white = G::Texture.new(G::Image.new(1, 1, Bytes[255, 255, 255, 255], color_space: G::ColorSpace::Linear))
    G::Material3D.new.uv_set.should eq(0)
    material = G::Material3D.new(texture: white, uv_set: 2,
      physical: G::PhysicalMaterial3D.new(occlusion_map: G::MaterialMap3D.new(white, uv_set: 1),
        emissive_map: G::MaterialMap3D.new(white, G::Sampler3D.trilinear, uv_set: 3)))
    material.uv_set.should eq(2)
    material.physical_uv_sets.should eq(StaticArray[0_f32, 0_f32, 1_f32, 3_f32])
    material.with_texture(white).uv_set.should eq(2)
    material.with_program(nil).uv_set.should eq(2)
    G::MaterialMap3D.new(white).uv_set.should eq(0)
    G::Material3D.new.physical_uv_sets.should eq(StaticArray[0_f32, 0_f32, 0_f32, 0_f32])
  end

  it "rejects UV sets a mesh can't carry" do
    expect_raises(ArgumentError, "UV set in 0...4, not 4") { G::Material3D.new(uv_set: 4) }
    expect_raises(ArgumentError, "UV set in 0...4, not -1") { G::MaterialMap3D.new(G::Drawing.white, uv_set: -1) }
  end
end

describe "Custom mesh texture bindings" do
  it "overrides physical slots only while a fragment program is active" do
    color = G::Texture.new(G::Image.new(1, 1, Bytes[180, 60, 120, 255]))
    data = G::Texture.new(G::Image.new(1, 1, Bytes[128, 128, 255, 255], color_space: G::ColorSpace::Linear))
    tint = G::MaterialMap3D.new(color, G::Sampler3D.trilinear, uv_set: 2)
    normal = G::MaterialMap3D.new(data, uv_set: 1)
    expect_raises(ArgumentError, /linear/) { G::PhysicalMaterial3D.new(normal_map: tint) }
    overrides = G::ShaderMaps3D.new(slot3: tint, slot4: tint, slot5: tint, slot6: normal)
    physical = G::PhysicalMaterial3D.new(normal_map: normal, shader_maps: overrides)
    program = G::Fragment3D.new(G::Shaders::Mesh3D::MESH3D_FRAGMENT)
    material = G::Material3D.new(texture: color, program: program, physical: physical)
    material.physical_maps.should eq({tint, tint, tint, normal})
    material.physical_uv_sets.should eq(StaticArray[2_f32, 2_f32, 2_f32, 1_f32])
    material.with_texture(data).physical_maps.should eq(material.physical_maps)
    fallback = material.with_program(nil)
    fallback.physical_maps.should eq({nil, normal, nil, nil})
    fallback.with_program(program).should eq(material)
  end

  it "keeps unassigned slots and compares the effective bindings when batching" do
    program = G::Fragment3D.new(G::Shaders::Mesh3D::MESH3D_FRAGMENT)
    map = G::MaterialMap3D.new(G::Drawing.white)
    materials = [map, map, nil].map do |extra|
      overrides = G::ShaderMaps3D.new(slot3: extra)
      physical = G::PhysicalMaterial3D.new(emissive_map: map, shader_maps: overrides)
      G::Material3D.new(program: program, physical: physical)
    end
    materials[0].physical_maps.should eq({map, nil, nil, map})
    materials[0].should eq(materials[1])
    materials[0].hash.should eq(materials[1].hash)
    materials[0].should_not eq(materials[2])
    materials[2].physical_maps.should eq({nil, nil, nil, map})
  end
end
