require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

private def floats(values : Array(Number)) : G::Stream(Float32)
  G::Stream(Float32).new(values.map(&.to_f32))
end

# A floor quad from -2 to 2 on X and Z, facing up, with UVs and normals but
# no lightmap UVs.
private def floor_mesh : G::Mesh3D
  G::Mesh3D.new(floats([-2, 0, -2, 2, 0, -2, 2, 0, 2, -2, 0, 2]),
    G::Stream(UInt32).new([0_u32, 2_u32, 1_u32, 0_u32, 3_u32, 2_u32]),
    uvs: floats([0, 0, 1, 0, 1, 1, 0, 1]),
    normals: floats([0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0]))
end

# A cube with its eight corners shared between faces and no UVs.
private def welded_cube : G::Mesh3D
  positions = floats([-1, -1, -1, 1, -1, -1, 1, 1, -1, -1, 1, -1, -1, -1, 1, 1, -1, 1, 1, 1, 1, -1, 1, 1])
  indices = [0, 2, 1, 0, 3, 2, 4, 5, 6, 4, 6, 7, 0, 1, 5, 0, 5, 4, 3, 6, 2, 3, 7, 6, 0, 4, 7, 0, 7, 3, 1, 2, 6, 1, 6, 5]
  G::Mesh3D.new(positions, G::Stream(UInt32).new(indices.map(&.to_u32)))
end

private def uv(stream : G::Stream(Float32), vertex : Int) : Tuple(Float32, Float32)
  {stream[vertex * 2], stream[vertex * 2 + 1]}
end

private def position(mesh : G::Mesh3D, vertex : Int) : Tuple(Float32, Float32, Float32)
  {mesh.positions[vertex * 3], mesh.positions[vertex * 3 + 1], mesh.positions[vertex * 3 + 2]}
end

# Each triangle's lightmap UV bounds: min u, min v, max u, max v.
private def triangle_bounds(mesh : G::Mesh3D) : Array(Tuple(Float32, Float32, Float32, Float32))
  layout = mesh.uv_set(1).as(G::Stream(Float32))
  Array.new(mesh.indices.size // 3) do |triangle|
    corners = Array.new(3) { |corner| uv(layout, mesh.indices[triangle * 3 + corner]) }
    {corners.min_of(&.[0]), corners.min_of(&.[1]), corners.max_of(&.[0]), corners.max_of(&.[1])}
  end
end

private def overlap?(a : Tuple(Float32, Float32, Float32, Float32), b : Tuple(Float32, Float32, Float32, Float32)) : Bool
  a[0] < b[2] && b[0] < a[2] && a[1] < b[3] && b[1] < a[3]
end

describe G::ShelfPack do
  it "places rectangles tallest first on shelves inside the unit square" do
    places = G::ShelfPack.pack([{0.4, 0.2}, {0.4, 0.5}, {0.4, 0.3}], 0.0).as(Array(Tuple(Float64, Float64)))
    places.should eq([{0.0, 0.5}, {0.0, 0.0}, {0.4, 0.0}])
    G::ShelfPack.pack([{0.6, 0.6}, {0.6, 0.6}], 0.0).should be_nil
    G::ShelfPack.pack([{0.9, 0.1}], 0.1).should be_nil
  end

  it "fits rectangles at the largest scale it finds, with padding" do
    scale, places = G::ShelfPack.fit([{2.0, 2.0}, {2.0, 2.0}, {2.0, 2.0}, {2.0, 2.0}], 0.01)
    (scale * 2).should be_close(0.48, 0.03)
    places.each do |(u, v)|
      (u + scale * 2 + 0.01).should be <= 1.0
      (v + scale * 2 + 0.01).should be <= 1.0
    end
    expect_raises(ArgumentError) { G::ShelfPack.fit([{1.0, 1.0}], 0.6) }
  end
end

describe G::LightmapUV do
  it "gives every face of a box its own chart and splits shared corners" do
    cube = welded_cube
    laid_out = cube.with_lightmap_uvs(resolution: 64, padding: 2)
    laid_out.indices.size.should eq(cube.indices.size)
    laid_out.vertex_count.should eq(24)
    laid_out.uvs.should_not be_nil
    laid_out.uv_set(1).should_not be_nil
    # Each corner keeps its position.
    cube.indices.size.times do |corner|
      position(laid_out, laid_out.indices[corner]).should eq(position(cube, cube.indices[corner]))
    end
    bounds = triangle_bounds(laid_out)
    bounds.each do |(min_u, min_v, max_u, max_v)|
      min_u.should be >= 0
      min_v.should be >= 0
      max_u.should be <= 1
      max_v.should be <= 1
    end
    # Triangles of different faces never share lightmap texels.
    bounds.each_with_index do |first, first_index|
      bounds.each_with_index do |second, second_index|
        next if first_index // 2 == second_index // 2
        overlap?(first, second).should be_false
      end
    end
    # Faces keep their proportions: equal squares.
    sizes = (0...6).map { |face| bounds[face * 2][2] - bounds[face * 2][0] }
    sizes.max.should be_close(sizes.min, 1e-5)
  end

  it "keeps a mesh's own UVs and other attributes" do
    floor = floor_mesh
    laid_out = G::LightmapUV.generate(floor)
    laid_out.vertex_count.should eq(4)
    floor.indices.size.times do |corner|
      uv(laid_out.uvs.as(G::Stream(Float32)), laid_out.indices[corner]).should eq(uv(floor.uvs.as(G::Stream(Float32)), floor.indices[corner]))
    end
    laid_out.normals.as(G::Stream(Float32)).to_a.should eq(floor.normals.as(G::Stream(Float32)).to_a)
    laid_out.uv_set(1).as(G::Stream(Float32)).to_a.should_not eq(floor.uvs.as(G::Stream(Float32)).to_a)
    # A mesh with lightmap UVs already keeps them.
    laid_out.with_lightmap_uvs.should eq(laid_out)
    expect_raises(ArgumentError) { G::LightmapUV.generate(floor, resolution: 0) }
    expect_raises(ArgumentError) { G::LightmapUV.generate(floor, padding: -1) }
  end
end

describe G::LightmapBaker do
  it "bakes instances into one atlas with generated lightmap UVs" do
    floor = floor_mesh
    box = welded_cube
    instances = [
      G::LightmapInstance.new(floor),
      G::LightmapInstance.new(box, Garnet::Math::Mat4.identity.translate(0_f32, 2_f32, 0_f32).scale(0.5_f32, 0.5_f32, 0.5_f32)),
      G::LightmapInstance.new(box, Garnet::Math::Mat4.identity.translate(1.5_f32, 2_f32, 1.5_f32).scale(0.25_f32, 0.25_f32, 0.25_f32)),
    ]
    sun = G::Light3D.directional(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), Garnet::Color::WHITE, 2_f32)
    settings = G::LightmapSettings.new(width: 64, height: 64, bounces: 0, samples_per_texel: 4)
    bake = G::LightmapBaker.bake_instances(instances, [sun], settings)

    bake.meshes.size.should eq(3)
    bake.meshes[1].should eq(bake.meshes[2]) # One layout per distinct mesh.
    bake.meshes.each(&.uv_set(1).should_not(be_nil))
    # Rectangles sit in the atlas without overlapping, sized by area.
    rects = bake.rects.map { |rect| {rect[2], rect[3], rect[2] + rect[0], rect[3] + rect[1]} }
    rects.each { |rect| rect[2].should be <= 1; rect[3].should be <= 1 }
    rects.each_combination(2) { |(a, b)| overlap?(a, b).should be_false }
    (bake.rects[0][0] / bake.rects[1][0]).should be_close(::Math.sqrt(16.0 / 6.0), 0.01)
    (bake.rects[1][0] / bake.rects[2][0]).should be_close(2, 0.01)

    # The floor under the larger box lies in its shadow; the far corner
    # does not.
    layout = bake.meshes[0].uv_set(1).as(G::Stream(Float32))
    corners = (0...4).map { |vertex| uv(layout, vertex) }
    at = ->(fu : Float64, fv : Float64) do
      u = corners.min_of(&.[0]) + (corners.max_of(&.[0]) - corners.min_of(&.[0])) * fu
      v = corners.min_of(&.[1]) + (corners.max_of(&.[1]) - corners.min_of(&.[1])) * fv
      x = ((u * bake.rects[0][0] + bake.rects[0][2]) * 64).to_i
      y = ((v * bake.rects[0][1] + bake.rects[0][3]) * 64).to_i
      bake.result.texel(x, y)[0]
    end
    at.call(0.5, 0.5).should be < at.call(0.08, 0.08) - 0.5

    lightmap = bake.lightmap(1, intensity: 0.5)
    lightmap.uv_set.should eq(1)
    lightmap.intensity.should eq(0.5_f32)
    lightmap.scale_offset.should eq(bake.rects[1])
    lightmap.texture.should eq(bake.texture)
    bake.texture.resource.info.format.should eq(G::ColorFormat::RGBA16F)
    bake.texture.resource.info.color_space.linear?.should be_true
    {bake.texture.width, bake.texture.height}.should eq({64, 64})
    expect_raises(ArgumentError) { G::LightmapBaker.bake_instances([] of G::LightmapInstance, [sun], settings) }
  end

  it "leaves direct light out when asked" do
    floor = G::LightmapUV.generate(floor_mesh)
    sun = G::Light3D.directional(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), Garnet::Color::WHITE, 2_f32)
    lit = G::LightmapBaker.bake_instances([G::LightmapInstance.new(floor)], [sun],
      G::LightmapSettings.new(width: 16, height: 16, bounces: 0, samples_per_texel: 2))
    indirect = G::LightmapBaker.bake_instances([G::LightmapInstance.new(floor)], [sun],
      G::LightmapSettings.new(width: 16, height: 16, bounces: 0, samples_per_texel: 2, direct: false))
    lit.meshes[0].should eq(floor)
    lit.result.texel(8, 8)[0].should be > indirect.result.texel(8, 8)[0] + 1
    indirect.result.texel(8, 8)[0].should be_close(0.05_f32, 0.01_f32) # ambient only
  end

  it "writes the lightmap as half floats" do
    result = G::LightmapResult.new(2, 1, [0.5_f32, 1_f32, 2_f32, 4_f32, 0_f32, 0.25_f32], [true, true])
    data = result.to_texture_data
    data.format.should eq(G::TextureFormat::RGBA16F)
    G::HalfFloat.unpack(data.levels[0]).should eq([0.5_f32, 1_f32, 2_f32, 1_f32, 4_f32, 0_f32, 0.25_f32, 1_f32])
    io = IO::Memory.new
    result.write_ktx2(io)
    io.to_slice[0, 12].should eq(Bytes[0xAB, 0x4B, 0x54, 0x58, 0x20, 0x32, 0x30, 0xBB, 0x0D, 0x0A, 0x1A, 0x0A])
  end
end

describe G::Lightmap3D do
  it "validates its settings" do
    texture = G::LightmapResult.new(1, 1, [1_f32, 1_f32, 1_f32], [true]).to_texture
    G::Lightmap3D.new(texture).scale_offset.should eq(StaticArray[1_f32, 1_f32, 0_f32, 0_f32])
    expect_raises(ArgumentError) { G::Lightmap3D.new(texture, uv_set: 4) }
    expect_raises(ArgumentError) { G::Lightmap3D.new(texture, scale_offset: {1, 1, 0}) }
    expect_raises(ArgumentError) { G::Lightmap3D.new(texture, intensity: -1) }
    expect_raises(ArgumentError, /linear/) { G::Lightmap3D.new(G::Drawing.white) }
  end

  it "rides on materials into the Draw3D block" do
    texture = G::LightmapResult.new(1, 1, [1_f32, 1_f32, 1_f32], [true]).to_texture
    lightmap = G::Lightmap3D.new(texture, uv_set: 2, scale_offset: {0.5, 0.25, 0.125, 0.75}, intensity: 1.5)
    material = G::Material3D.new(tint: Garnet::Color.new(0.5_f32, 0.5_f32, 0.5_f32, 1_f32), uv_set: 1).with_lightmap(lightmap)
    material.lightmap.should eq(lightmap)
    material.uv_set.should eq(1)
    material.with_texture(G::Drawing.white).lightmap.should eq(lightmap)
    material.with_lightmap(nil).lightmap.should be_nil

    expect_raises(ArgumentError, /needs UVs/) { G::Draw3D.new(welded_cube, material: material) }
    uniforms = G::Mesh3DUniforms.new
    identity = Garnet::Math::Mat4.identity
    uniforms.frame(view_projection: identity, environment: Array.new(92, 0_f32), probe: Array.new(24, 0_f32),
      spots: Array.new(32, 0_f32), bound_shadows: Array.new(192, 0_f32), cascade_shadows: Array.new(60, 0_f32),
      scene_env: Array.new(8, 0_f32), shadow_view: identity, shadow: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
      clip_plane: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], inverse_view_projection: identity, shadow_bottom_up: false)
    fields = G::Shaders::Mesh3D::Draw3D::FIELDS.to_h { |field| {field.name, field.offset} }
    read = ->(bytes : Bytes, field : String) do
      Array.new(4) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[fields[field] + index * 4, 4]) }
    end
    pack = ->(draw_material : G::Material3D, bottom_up : Bool) do
      batch = G::DrawBatch3D.collect([G::Draw3D.new(G::Mesh3D::PLANE, identity, material: draw_material)]).first
      uniforms.draw(batch, uvs: true, normals: false, colors: false, premultiplied: false, base_bottom_up: false,
        map_flags: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], outline: StaticArray[0_f32, 0_f32, 0_f32, 0_f32],
        scene_depth_params: StaticArray[0_f32, 0_f32, 0_f32, 0_f32], lightmap_bottom_up: bottom_up)
    end
    bytes = pack.call(material, false)
    read.call(bytes, "lightmap").should eq([3_f32, 1.5_f32, 0_f32, 0_f32])
    read.call(bytes, "lightmapRect").should eq([0.5_f32, 0.25_f32, 0.125_f32, 0.75_f32])
    read.call(pack.call(material, true), "lightmap")[0].should eq(-3_f32)
    bytes = pack.call(material.with_lightmap(nil), false)
    read.call(bytes, "lightmap").should eq([0_f32, 0_f32, 0_f32, 0_f32])
    read.call(bytes, "lightmapRect").should eq([1_f32, 1_f32, 0_f32, 0_f32])
  end
end
