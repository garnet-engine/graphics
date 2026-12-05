require "spec"
require "../src/garnet-graphics"

private def flat_texture(width : Int32 = 16, height : Int32 = 16) : Garnet::Graphics::Texture
  pixels = Bytes.new(width * height * 4, 255_u8)
  Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(width, height, pixels))
end

private def read_f32(bytes : Bytes, offset : Int32) : Float32
  IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset, 4])
end

describe "2D GPU Shadows, Material2D, Fragment2D, MSDF Text & Importers" do
  it "packs Lighting2DPass occluder segments, shadow flags, and Material2D specular parameters" do
    lighting = Garnet::Graphics::Lighting2D.new(Garnet::Color.new(0.1_f32, 0.2_f32, 0.3_f32, 1_f32))
    lighting.add_light(Garnet::Graphics::Light2D.point(
      Garnet::Math::Vec2.new(32_f32, 48_f32), 120_f32,
      Garnet::Color.new(1_f32, 0.8_f32, 0.5_f32, 1_f32), 2_f32,
      height: 16_f32, casts_shadows: true
    ))
    lighting.add_light(Garnet::Graphics::Light2D.directional(
      Garnet::Math::Vec2.new(1_f32, 0_f32), Garnet::Color::WHITE, 0.5_f32
    ))
    lighting.add_occluder(Garnet::Graphics::Occluder2D.new([
      Garnet::Math::Vec2.new(50_f32, 10_f32),
      Garnet::Math::Vec2.new(50_f32, 90_f32),
    ], closed: false))

    base = flat_texture(64, 64)
    normals = flat_texture(64, 64)
    spec = flat_texture(64, 64)
    mat2d = Garnet::Graphics::Material2D.new(
      normal_map: normals, specular_map: spec, normal_scale: 1.5_f32, shininess: 32_f32
    )
    pass = Garnet::Graphics::Lighting2DPass.new(lighting, 64, 64, mat2d, shadow_softness: 3_f32)

    material = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(base), effect: pass)
    material.secondary_texture.should eq(normals)
    material.aux_texture.should eq(spec)
    Garnet::Graphics::Draw2DFragment.for(material).should eq(Garnet::Graphics::Draw2DFragment::Lighting2D)

    uniforms = Garnet::Graphics::Draw2DUniforms.new
    bytes = uniforms.params(material)
    bytes.size.should eq(Garnet::Graphics::Shaders::Draw2DPost::Lighting2DParams::SIZE)

    read_f32(bytes, 0).should eq(2_f32)   # lightCount
    read_f32(bytes, 16).should eq(1_f32)  # normalMap
    read_f32(bytes, 44).should eq(1_f32)  # occluderCount
    read_f32(bytes, 48).should eq(32_f32) # lightPlacement[0].x
    read_f32(bytes, 432).should eq(1_f32) # materialParams.x (hasSpecularMap)
    read_f32(bytes, 436).should eq(1.5_f32)
    read_f32(bytes, 440).should eq(32_f32)
    read_f32(bytes, 444).should eq(3_f32)
    read_f32(bytes, 448).should eq(1_f32) # lightFlags[0].x (castsShadows)
    read_f32(bytes, 464).should eq(0_f32) # lightFlags[1].x
    read_f32(bytes, 576).should eq(50_f32)
    read_f32(bytes, 580).should eq(10_f32)
    read_f32(bytes, 584).should eq(50_f32)
    read_f32(bytes, 588).should eq(90_f32)
  end

  it "packs MsdfTextEffect uniforms and exposes compiled shaders for every backend" do
    atlas = flat_texture(256, 128)
    effect = Garnet::Graphics::MsdfTextEffect.new(
      6_f32,
      mode: Garnet::Graphics::MsdfMode::Mtsdf,
      outline_width: 0.12_f32,
      outline_color: Garnet::Color.new(0_f32, 0_f32, 0_f32, 1_f32),
      shadow_offset: Garnet::Math::Vec2.new(0.01_f32, 0.02_f32),
      shadow_color: Garnet::Color.new(0_f32, 0_f32, 0_f32, 0.5_f32),
      shadow_softness: 0.75_f32
    )
    material = Garnet::Graphics::Material.new(
      Garnet::Graphics::TextureRegion.new(atlas),
      Garnet::Graphics::Sampler.new(Garnet::Graphics::Filter::Linear),
      effect: effect
    )
    Garnet::Graphics::Draw2DFragment.for(material).should eq(Garnet::Graphics::Draw2DFragment::MsdfText)
    entry = Garnet::Graphics::Draw2DFragment::MsdfText.shader
    entry.spirv.empty?.should be_false
    entry.metal.empty?.should be_false
    entry.metal_ios.empty?.should be_false
    entry.glsl.empty?.should be_false
    entry.essl.empty?.should be_false
    entry.hlsl.empty?.should be_false

    uniforms = Garnet::Graphics::Draw2DUniforms.new
    bytes = uniforms.params(material)
    bytes.size.should eq(Garnet::Graphics::Shaders::Draw2D::MsdfTextParams::SIZE)
    read_f32(bytes, 0).should eq(6_f32)
    read_f32(bytes, 4).should eq(2_f32)
    read_f32(bytes, 8).should be_close(0.12_f32, 1e-6_f32)
    read_f32(bytes, 12).should be_close(0.75_f32, 1e-6_f32)
    read_f32(bytes, 48).should be_close(0.01_f32, 1e-6_f32)
    read_f32(bytes, 52).should be_close(0.02_f32, 1e-6_f32)
    read_f32(bytes, 56).should eq(256_f32)
    read_f32(bytes, 60).should eq(128_f32)
  end

  it "bridges Fragment2D and CanvasShader2D through CanvasShaderPass and Draw2DFragment.stage_for" do
    entry = Garnet::Graphics::Shaders::Draw2D::VIGNETTE_FRAGMENT
    fragment = Garnet::Graphics::Fragment2D.new(entry, Garnet::Graphics::Shaders::Draw2D::VignetteParams)
    block = Garnet::Graphics::Shaders::Draw2D::VignetteParams.new
    block.intensity = 0.75_f32
    params = Garnet::Graphics::ShaderParameters.new(block)

    base = flat_texture(32, 32)
    aux = flat_texture(32, 32)
    pass = Garnet::Graphics::CanvasShaderPass.new(fragment, params, aux: aux)
    material = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(base), effect: pass)

    Garnet::Graphics::Draw2DFragment.stage_for(material).should eq(fragment)
    material.aux_texture.should eq(aux)
    bytes = Garnet::Graphics::Draw2DUniforms.new.params(material)
    bytes.size.should eq(Garnet::Graphics::Shaders::Draw2D::VignetteParams::SIZE)
    read_f32(bytes, 12).should be_close(0.75_f32, 1e-6_f32)

    canvas = Garnet::Graphics::CanvasShader2D.new(
      "pulse",
      glsl: "void main() {}",
      metal: "fragment float4 pulse() { return float4(1); }",
      hlsl: "float4 main() : SV_Target { return 1; }",
      spirv: entry.spirv
    ).with_param("time", 2.5_f32).with_param("strength", 0.5_f32)
    canvas_pass = canvas.pass
    canvas_mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(base), effect: canvas_pass)
    stage = Garnet::Graphics::Draw2DFragment.stage_for(canvas_mat)
    stage.should be_a(Garnet::Graphics::Fragment2D)
    packed = Garnet::Graphics::Draw2DUniforms.new.params(canvas_mat)
    packed.size.should eq(16)
    read_f32(packed, 0).should eq(2.5_f32)
    read_f32(packed, 4).should eq(0.5_f32)
  end

  it "registers default Content::Importers for Tiled maps/tilesets and Aseprite documents" do
    map_imp = Garnet::Content::Importer.default?("tilemap") || raise "missing tilemap importer"
    map_imp.extensions.should eq([".tmj", ".tmx"])
    ts_imp = Garnet::Content::Importer.default?("tileset") || raise "missing tileset importer"
    ts_imp.extensions.should eq([".tsj", ".tsx"])
    ase_imp = Garnet::Content::Importer.default?("spritesheet") || raise "missing spritesheet importer"
    ase_imp.extensions.should eq([".ase", ".aseprite"])

    tmj = %({"width":2,"height":2,"tilewidth":16,"tileheight":16,"orientation":"orthogonal","tilesets":[{"firstgid":1,"source":"terrain.tsj"}],"layers":[{"type":"tilelayer","id":1,"name":"ground","width":2,"height":2,"data":[1,0,0,1]}]})
    source = Garnet::Content::MemorySource.new(tmj.to_slice)
    map_imp.dependencies(source, map_imp.default_settings).should eq(["terrain.tsj"])
    output = IO::Memory.new
    map_imp.import(source, map_imp.default_settings, output)
    output.to_s.should eq(tmj)

    # Minimal 2x2 RGBA Aseprite binary (single 128-byte header + 16-byte frame).
    ase_io = IO::Memory.new
    frame_size = 16_u32
    file_size = 128_u32 + frame_size
    ase_io.write_bytes(file_size, IO::ByteFormat::LittleEndian)
    ase_io.write_bytes(0xA5E0_u16, IO::ByteFormat::LittleEndian)
    ase_io.write_bytes(1_u16, IO::ByteFormat::LittleEndian)  # frames
    ase_io.write_bytes(2_u16, IO::ByteFormat::LittleEndian)  # width
    ase_io.write_bytes(2_u16, IO::ByteFormat::LittleEndian)  # height
    ase_io.write_bytes(32_u16, IO::ByteFormat::LittleEndian) # color depth RGBA
    ase_io.write(Bytes.new(128 - 14))
    ase_io.write_bytes(frame_size, IO::ByteFormat::LittleEndian)
    ase_io.write_bytes(0xF1FA_u16, IO::ByteFormat::LittleEndian)
    ase_io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
    ase_io.write_bytes(100_u16, IO::ByteFormat::LittleEndian)
    ase_io.write(Bytes.new(8))

    ase_source = Garnet::Content::MemorySource.new(ase_io.to_slice)
    ase_out = IO::Memory.new
    ase_imp.import(ase_source, ase_imp.default_settings, ase_out)
    ase_out.size.should eq(ase_io.size)
    thumb = ase_imp.thumbnail(ase_source, ase_imp.default_settings) || raise "missing thumbnail"
    decoded = Garnet::Graphics::Thumbnail.decode(thumb) || raise "invalid thumbnail"
    decoded.width.should eq(2)
  end
end
