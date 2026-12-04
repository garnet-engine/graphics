require "spec"
require "../src/garnet-graphics"

private alias Draw2DShaders = Garnet::Graphics::Shaders::Draw2D
private alias G2D = Garnet::Graphics

private def floats(bytes : Bytes, offset : Int32, count : Int32) : Array(Float32)
  Array.new(count) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[offset + index * 4, 4]) }
end

private def white_material(**options) : G2D::Material
  G2D::Material.new(G2D::TextureRegion.new(G2D::Drawing.white), **options)
end

describe G2D::Draw2DUniforms do
  it "lays the block out as the shader reads it" do
    G2D::Draw2DUniforms::PAINT_OFFSET.should eq(144)
    Draw2DShaders::Draw2D::SIZE.should eq(144 + 140 * 4)
  end

  it "packs a draw's transform, region, tint, flags and clip conventions" do
    texture = G2D::Texture.new(G2D::Image.new(8, 4, Bytes.new(8 * 4 * 4, 255_u8)))
    region = G2D::TextureRegion.new(texture, x: 2, y: 1, width: 4, height: 2, rotated: true)
    tint = Garnet::Color.new(1_f32, 0.5_f32, 0.25_f32, 0.75_f32)
    mask = G2D::CoverageMask.new(texture, G2D::MaskMode::Luminance, inverted: true)
    transform = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(3_f32, 5_f32, 0_f32))
    draw = G2D::Draw.new(G2D::Drawing::QUAD, G2D::Material.new(region, tint: tint, mask: mask), transform)
    image = G2D::ImageInfo.new(8, 4, alpha_mode: G2D::AlphaMode::Premultiplied)
    uniforms = G2D::Draw2DUniforms.new(flip_y: -1_f32, zero_to_one_depth: true)
    bytes = uniforms.draw(draw, image, G2D::ImageInfo.new(8, 4), image_bottom_up: true, vertex_tint: true)
    bytes.size.should eq(Draw2DShaders::Draw2D::SIZE)
    floats(bytes, 0, 16).should eq(transform.to_a)
    floats(bytes, 64, 4).should eq([0.25_f32, 0.25_f32, 0.5_f32, 0.5_f32])
    floats(bytes, 80, 4).should eq([1_f32, 0.5_f32, 0.25_f32, 0.75_f32])
    floats(bytes, 96, 4).should eq([1_f32, 1_f32, mask.shader_mode, 0_f32])
    floats(bytes, 112, 4).should eq([1_f32, 0_f32, 1_f32, 0_f32])
    floats(bytes, 128, 4).should eq([-1_f32, 1_f32, 0_f32, 0_f32])
  end

  it "keeps OpenGL's clip conventions by default and encodes screen output on request" do
    draw = G2D::Draw.new(G2D::Drawing::QUAD, white_material)
    bytes = G2D::Draw2DUniforms.new.draw(draw, G2D::ImageInfo.new(1, 1), mask_bottom_up: true, encode_output: true)
    floats(bytes, 96, 4).should eq([0_f32, 0_f32, 0_f32, 0_f32])
    floats(bytes, 112, 4).should eq([0_f32, 1_f32, 0_f32, 1_f32])
    floats(bytes, 128, 4).should eq([1_f32, 0_f32, 0_f32, 0_f32])
  end

  it "packs gradient stops, offsets and the inverse paint transform" do
    stops = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(1, Garnet::Color::BLACK)]
    gradient = G2D::LinearGradient.new(0, 0, 10, 0, stops)
    draw = G2D::Draw.new(G2D::Drawing::QUAD, white_material(gradient: gradient))
    bytes = G2D::Draw2DUniforms.new.draw(draw, G2D::ImageInfo.new(1, 1))
    floats(bytes, 144, 8).should eq([1_f32, gradient.spread.value.to_f32, 2_f32, gradient.interpolation.value.to_f32,
                                     0_f32, 0_f32, 10_f32, 0_f32])
    floats(bytes, 144 + 16 * 4, 8).should eq([1_f32, 1_f32, 1_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32])
    floats(bytes, 144 + 80 * 4, 2).should eq([0_f32, 1_f32])
  end

  it "clears the previous draw's paint" do
    uniforms = G2D::Draw2DUniforms.new
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, white_material(effect: G2D::BlurPass.new(2_f32, true))), G2D::ImageInfo.new(1, 1))
    bytes = uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, white_material), G2D::ImageInfo.new(1, 1))
    floats(bytes, 144, 140).all?(&.zero?).should be_true
  end

  it "packs image effects into the effect slots" do
    uniforms = G2D::Draw2DUniforms.new
    uniforms.paint(white_material(effect: G2D::BlurPass.new(2_f32, true)))[116, 3].should eq([2_f32, 2_f32, 1_f32])
    uniforms.paint(white_material(effect: G2D::Antialias.new))[116].should eq(6_f32)
  end

  it "rejects coverage masks on effects that read the backdrop" do
    texture = G2D::Drawing.white
    material = white_material(mask: G2D::CoverageMask.new(texture), effect: G2D::BloomCombinePass.new(texture, 1_f32))
    expect_raises(ArgumentError, /Bloom passes cannot have a coverage mask/) do
      G2D::Draw2DUniforms.new.paint(material)
    end
  end

  it "binds the same slots on every backend and builds every target" do
    Draw2DShaders::BINDINGS.should eq({"image" => 0, "maskImage" => 1, "draw" => 2, "vertexTint" => 3})
    Draw2DShaders::GL_BLOCKS.should eq({"draw" => "garnet_block2"})
    G2D::Shaders::Draw2DPost::BINDINGS.should eq(Draw2DShaders::BINDINGS)
    G2D::Shaders::Draw2DPost::HLSL_REGISTERS.should eq(Draw2DShaders::HLSL_REGISTERS)
    G2D::Shaders::Draw2DPost::GL_BLOCKS.should eq(Draw2DShaders::GL_BLOCKS)
    G2D::Shaders::Draw2DPost::Draw2D::FIELDS.map { |field| {field.name, field.type, field.offset, field.count} }
      .should eq(Draw2DShaders::Draw2D::FIELDS.map { |field| {field.name, field.type, field.offset, field.count} })
    Draw2DShaders::ENTRIES.map(&.name).should eq(["draw2dVertex", "draw2dFragment", "blendFragment", "displacementFragment",
                                                  "colorMatrixFragment", "blurFragment", "toneMapFragment", "antialiasFragment",
                                                  "bloomThresholdFragment", "bloomCompositeFragment", "colorLutFragment",
                                                  "vignetteFragment", "presentVertex", "presentFragment"])
    G2D::Shaders::Draw2DPost::ENTRIES.map(&.name).should eq(["depthOfFieldFragment", "ssrFragment", "taaFragment",
                                                             "upscaleFragment", "lighting2dFragment"])
    entries = Draw2DShaders::ENTRIES.map(&.as(G2D::Draw2DEntry)) + G2D::Shaders::Draw2DPost::ENTRIES.map(&.as(G2D::Draw2DEntry))
    entries.each do |entry|
      entry.spirv.should_not be_empty
      entry.metal.should contain(entry.metal_function)
      entry.glsl.should start_with("#version 330")
      entry.essl.should start_with("#version 300 es")
    end
  end

  it "rejects gradient and pattern paints on image effects" do
    stops = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(1, Garnet::Color::BLACK)]
    material = white_material(gradient: G2D::LinearGradient.new(0, 0, 10, 0, stops), effect: G2D::Antialias.new)
    expect_raises(ArgumentError, /cannot have a gradient or pattern/) do
      G2D::Draw2DUniforms.new.paint(material)
    end
  end
end

describe G2D::Draw2DFragment do
  it "picks the fragment stage that draws each material" do
    texture = G2D::Drawing.white
    G2D::Draw2DFragment.for(white_material).should eq(G2D::Draw2DFragment::Draw)
    G2D::Draw2DFragment.for(white_material(effect: G2D::Antialias.new)).should eq(G2D::Draw2DFragment::Antialias)
    G2D::Draw2DFragment.for(white_material(effect: G2D::BlurPass.new(2_f32, true))).should eq(G2D::Draw2DFragment::Blur)
    G2D::Draw2DFragment.for(white_material(effect: G2D::BloomCombinePass.new(texture, 1_f32))).should eq(G2D::Draw2DFragment::BloomComposite)
    G2D::Draw2DFragment.for(white_material(effect: G2D::UpscalerPass.new)).should eq(G2D::Draw2DFragment::Upscale)
    expect_raises(ArgumentError, /Unsupported material effect/) do
      G2D::Draw2DFragment.for(white_material(effect: G2D::GaussianBlur.new(2)))
    end
  end

  it "numbers each stage as Draw2DUniforms numbers its effect" do
    uniforms = G2D::Draw2DUniforms.new
    {G2D::BlurPass.new(2_f32, true), G2D::Antialias.new, G2D::ToneMap.new, G2D::UpscalerPass.new}.each do |effect|
      material = white_material(effect: effect)
      uniforms.paint(material)[116].should eq(G2D::Draw2DFragment.for(material).value.to_f32)
    end
  end

  it "has an entry point for every stage, all fragment stages" do
    entries = G2D::Draw2DFragment.values.map(&.entry)
    entries.map(&.name).uniq!.size.should eq(G2D::Draw2DFragment.values.size)
    entries.all?(&.stage.==(:fragment)).should be_true
    G2D::Draw2DFragment::Draw.entry.should eq(Draw2DShaders::DRAW2D_FRAGMENT)
    G2D::Draw2DFragment::SSR.entry.name.should eq("ssrFragment")
  end
end
