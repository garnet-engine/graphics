require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

describe "Garnet::Graphics::Materials3D.building_splat" do
  it "wires BUILDING_SPLAT_PROGRAM, physical maps, and packed parameters" do
    albedo = G::Drawing.white
    linear_img = G::Image.new(1, 1, Bytes[128_u8, 128_u8, 255_u8, 128_u8], color_space: G::ColorSpace::Linear)
    normal_height = G::Texture.new(linear_img)
    orm = G::Texture.new(linear_img)

    material = G::Materials3D.building_splat(
      albedo,
      normal_height_atlas: normal_height,
      orm_atlas: orm,
      normal_scale: 1.1_f32,
      roughness: 0.68_f32,
      tile_scale: 0.35_f32,
      height_blend: 0.25_f32,
      world_variation: 0.12_f32,
      specular_strength: 0.6_f32,
      water_y: 0.5_f32,
      double_sided: true,
      casts_shadow: true
    )

    material.program.should eq(G::Materials3D::BUILDING_SPLAT_PROGRAM)
    material.texture.should eq(albedo)
    material.double_sided?.should be_true
    material.casts_shadow?.should be_true

    phys = material.physical.should_not be_nil
    phys.roughness.should be_close(0.68_f32, 0.0001_f32)
    phys.normal_scale.should be_close(1.1_f32, 0.0001_f32)
    phys.normal_map.should_not be_nil
    phys.metallic_roughness_map.should_not be_nil

    params = material.parameters.should_not be_nil
    bytes = params.bytes
    bytes.size.should eq(G::Shaders::BuildingSplat::BuildingSplatParameters::SIZE)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[0, 4]).should be_close(0.35_f32, 0.0001_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[4, 4]).should be_close(0.25_f32, 0.0001_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[8, 4]).should be_close(0.12_f32, 0.0001_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[12, 4]).should be_close(0.6_f32, 0.0001_f32)
    IO::ByteFormat::LittleEndian.decode(Float32, bytes[16, 4]).should be_close(0.5_f32, 0.0001_f32)
    IO::ByteFormat::LittleEndian.decode(UInt32, bytes[20, 4]).should eq(1_u32)
  end

  it "disables wet_line when water_y is omitted" do
    material = G::Materials3D.building_splat(G::Drawing.white)
    bytes = material.parameters.should_not(be_nil).bytes
    IO::ByteFormat::LittleEndian.decode(UInt32, bytes[20, 4]).should eq(0_u32)
  end
end
