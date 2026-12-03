require "spec"
require "file_utils"
require "../src/garnet-graphics"

describe "3D Color-Grading LUT (.cube & garnet-lut-v1)" do
  it "parses an Adobe .cube 3D LUT into a horizontal-strip Image and round-trips" do
    # Build a 4x4x4 LUT that swaps R and B and slightly boosts G.
    entries = [] of String
    4.times do |blue_idx|
      blue = blue_idx / 3.0_f32
      4.times do |green_idx|
        green = green_idx / 3.0_f32
        4.times do |red_idx|
          red = red_idx / 3.0_f32
          entries << sprintf("%.6f %.6f %.6f", blue, (green * 0.5_f32 + 0.25_f32), red)
        end
      end
    end
    cube_text = <<-CUBE
      # Test 3D LUT
      TITLE "Swap RB"
      LUT_3D_SIZE 4
      DOMAIN_MIN 0.0 0.0 0.0
      DOMAIN_MAX 1.0 1.0 1.0

      #{entries.join("\n")}
      CUBE

    cube = Garnet::Graphics::ColorLUT.parse_cube(cube_text)
    cube.title.should eq("Swap RB")
    cube.size.should eq(4)
    cube.entries.size.should eq(64)

    image = cube.to_image
    image.width.should eq(16)
    image.height.should eq(4)

    # Sampling pure red (1, 0, 0) yields (0, 0.25, 1) because R and B are swapped.
    out_r, out_g, out_b = Garnet::Graphics::ColorLUT.sample(image, 1.0_f32, 0.0_f32, 0.0_f32)
    out_r.should be_close(0.0_f32, 0.01_f32)
    out_g.should be_close(0.25_f32, 0.01_f32)
    out_b.should be_close(1.0_f32, 0.01_f32)

    # Half intensity blends 50/50 with source color.
    half_r, _, half_b = Garnet::Graphics::ColorLUT.sample(image, 1.0_f32, 0.0_f32, 0.0_f32, intensity: 0.5_f32)
    half_r.should be_close(0.5_f32, 0.01_f32)
    half_b.should be_close(0.5_f32, 0.01_f32)

    # Exporting back to .cube and re-parsing preserves exact sampled output.
    exported = Garnet::Graphics::ColorLUT.to_cube(image, title: "Roundtrip")
    reloaded = Garnet::Graphics::ColorLUT.from_cube(exported)
    rr, rg, rb = Garnet::Graphics::ColorLUT.sample(reloaded, 0.25_f32, 0.5_f32, 0.75_f32)
    orig_r, orig_g, orig_b = Garnet::Graphics::ColorLUT.sample(image, 0.25_f32, 0.5_f32, 0.75_f32)
    rr.should be_close(orig_r, 0.01_f32)
    rg.should be_close(orig_g, 0.01_f32)
    rb.should be_close(orig_b, 0.01_f32)
  end

  it "parses a standard 33^3 .cube LUT and validates identity mapping" do
    identity = Garnet::Graphics::ColorLUT.identity_image(33)
    cube_text = Garnet::Graphics::ColorLUT.to_cube(identity, title: "Identity 33")
    parsed = Garnet::Graphics::ColorLUT.from_cube(cube_text)
    parsed.width.should eq(33 * 33)
    parsed.height.should eq(33)

    red, green, blue = Garnet::Graphics::ColorLUT.sample(parsed, 0.37_f32, 0.61_f32, 0.83_f32)
    red.should be_close(0.37_f32, 0.01_f32)
    green.should be_close(0.61_f32, 0.01_f32)
    blue.should be_close(0.83_f32, 0.01_f32)
  end

  it "rejects malformed and 1D .cube inputs" do
    expect_raises(ArgumentError, /1D/) do
      Garnet::Graphics::ColorLUT.parse_cube("LUT_1D_SIZE 16\n0 0 0\n")
    end
    expect_raises(ArgumentError, /LUT_3D_SIZE/) do
      Garnet::Graphics::ColorLUT.parse_cube("0.0 0.0 0.0\n")
    end
    expect_raises(ArgumentError, /Expected 8 RGB entries/) do
      Garnet::Graphics::ColorLUT.parse_cube("LUT_3D_SIZE 2\n0 0 0\n1 1 1\n")
    end
  end

  it "round-trips garnet-lut-v1 JSON descriptors and loads linked .cube files" do
    descriptor = Garnet::Graphics::ColorLUTAsset.new(
      "grade.cube",
      title: "Evening Grade",
      format: Garnet::Graphics::ColorLUTAsset::Format::Cube,
      size: 4,
      intensity: 0.75_f32,
      color_space: Garnet::Graphics::ColorSpace::SRGB
    )
    parsed = Garnet::Graphics::ColorLUTAsset.from_json(descriptor.to_json)
    parsed.title.should eq("Evening Grade")
    parsed.source.should eq("grade.cube")
    parsed.format.should eq(Garnet::Graphics::ColorLUTAsset::Format::Cube)
    parsed.size.should eq(4)
    parsed.intensity.should be_close(0.75_f32, 1e-5_f32)

    dir = File.tempname("garnet-lut-spec")
    Dir.mkdir_p(dir)
    begin
      File.write(File.join(dir, "grade.cube"), Garnet::Graphics::ColorLUT.to_cube(Garnet::Graphics::ColorLUT.identity_image(4)))
      loaded = parsed.load_cube_image(dir)
      loaded.width.should eq(16)
      loaded.height.should eq(4)
    ensure
      FileUtils.rm_rf(dir)
    end
  end
end

describe "PBR Projected Decals (garnet-decal-v1)" do
  it "provides a valid Mesh3D::UNIT_BOX and projected_decal material" do
    box = Garnet::Graphics::Mesh3D::UNIT_BOX
    box.vertex_count.should eq(24)
    box.indices.size.should eq(36)
    box.bounds.minimum.should eq(Garnet::Math::Vec3.new(-0.5_f32, -0.5_f32, -0.5_f32))
    box.bounds.maximum.should eq(Garnet::Math::Vec3.new(0.5_f32, 0.5_f32, 0.5_f32))

    albedo = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 255_u8)))
    normal = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 128_u8), color_space: Garnet::Graphics::ColorSpace::Linear))
    orm = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 200_u8), color_space: Garnet::Graphics::ColorSpace::Linear))
    transform = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32)).scale(2_f32, 2_f32, 1_f32)

    material = Garnet::Graphics::Materials3D.projected_decal(
      transform,
      albedo: albedo, normal_map: normal, orm_map: orm,
      opacity: 0.85_f32, roughness: 0.6_f32, angle_cutoff: 0.2_f32
    )
    material.alpha.should eq(Garnet::Graphics::Alpha3D::Blend)
    material.reads_scene_depth?.should be_true
    material.depth_write?.should be_false
    material.double_sided?.should be_false
    material.casts_shadow?.should be_false
    material.program.should eq(Garnet::Graphics::Materials3D::PROJECTED_DECAL_PROGRAM)
    material.parameters.try(&.size).should eq(Garnet::Graphics::Shaders::ProjectedDecal::ProjectedDecalParameters::SIZE)
    material.physical.try(&.normal_map).should_not be_nil
    material.physical.try(&.metallic_roughness_map).should_not be_nil

    draw = Garnet::Graphics::Draw3D.new(box, transform, material: material)
    draw.mesh.vertex_count.should eq(24)
  end

  it "round-trips garnet-decal-v1 JSON descriptors and builds materials" do
    asset = Garnet::Graphics::DecalAsset.new(
      name: "moss_patch",
      albedo: "textures/moss_albedo.png",
      normal: "textures/moss_normal.png",
      orm: "textures/moss_orm.png",
      size: Garnet::Math::Vec3.new(2.5_f32, 2.5_f32, 1.0_f32),
      opacity: 0.9_f32,
      roughness: 0.7_f32,
      angle_cutoff: 0.3_f32,
      depth_fade: 0.2_f32,
      edge_fade: 0.1_f32,
      sort_order: 2
    )
    parsed = Garnet::Graphics::DecalAsset.from_json(asset.to_json)
    parsed.name.should eq("moss_patch")
    parsed.albedo.should eq("textures/moss_albedo.png")
    parsed.normal.should eq("textures/moss_normal.png")
    parsed.orm.should eq("textures/moss_orm.png")
    parsed.size.should eq(Garnet::Math::Vec3.new(2.5_f32, 2.5_f32, 1.0_f32))
    parsed.opacity.should be_close(0.9_f32, 1e-5_f32)
    parsed.sort_order.should eq(2)

    srgb_tex = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 255_u8)))
    lin_tex = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 200_u8), color_space: Garnet::Graphics::ColorSpace::Linear))
    mat = parsed.to_material(Garnet::Math::Mat4.identity) { |path| path.includes?("albedo") ? srgb_tex : lin_tex }
    mat.reads_scene_depth?.should be_true
    mat.program.should eq(Garnet::Graphics::Materials3D::PROJECTED_DECAL_PROGRAM)
  end
end
