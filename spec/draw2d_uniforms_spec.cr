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
    Draw2DShaders::Draw2D::SIZE.should eq(144)
    Draw2DShaders::Draw2D::FIELDS.map(&.name).should eq(%w[transform region tint flags sources target])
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
    uniforms = G2D::Draw2DUniforms.new
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, white_material(gradient: gradient)), G2D::ImageInfo.new(1, 1))
    bytes = uniforms.params
    floats(bytes, 0, 8).should eq([1_f32, gradient.spread.value.to_f32, 2_f32, gradient.interpolation.value.to_f32,
                                   0_f32, 0_f32, 10_f32, 0_f32])
    floats(bytes, 16 * 4, 8).should eq([1_f32, 1_f32, 1_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32])
    floats(bytes, 80 * 4, 4).should eq([0_f32, 1_f32, 0_f32, 0_f32])
  end

  it "clears the previous draw's paint" do
    stops = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(1, Garnet::Color::BLACK)]
    uniforms = G2D::Draw2DUniforms.new
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, white_material(gradient: G2D::LinearGradient.new(0, 0, 10, 0, stops))), G2D::ImageInfo.new(1, 1))
    uniforms.default_paint_params?.should be_false
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, white_material), G2D::ImageInfo.new(1, 1))
    uniforms.default_paint_params?.should be_true
    uniforms.params.all?(&.zero?).should be_true
    uniforms.params(white_material(effect: G2D::ToneMap.new))
    uniforms.default_paint_params?.should be_false
    uniforms.stable_paint_params?.should be_false
  end

  it "caches packed gradient uniforms and only recomputes when the gradient changes" do
    stops_a = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(1, Garnet::Color::BLACK)]
    stops_b = [G2D::GradientStop.new(0, Garnet::Color::BLACK), G2D::GradientStop.new(1, Garnet::Color::WHITE)]
    g1 = G2D::LinearGradient.new(0, 0, 10, 0, stops_a)
    g2 = G2D::LinearGradient.new(0, 0, 10, 0, stops_a)
    g3 = G2D::LinearGradient.new(0, 0, 10, 0, stops_b)
    g1.should eq(g2)
    g1.should_not eq(g3)

    uniforms = G2D::Draw2DUniforms.new
    b1 = uniforms.params(white_material(gradient: g1))
    uniforms.stable_paint_params?.should be_true
    uniforms.default_paint_params?.should be_false

    b2 = uniforms.params(white_material(gradient: g2))
    uniforms.stable_paint_params?.should be_true
    b2.to_unsafe.should eq(b1.to_unsafe)

    b3 = uniforms.params(white_material(gradient: g3))
    uniforms.stable_paint_params?.should be_true
    b3.to_unsafe.should_not eq(b1.to_unsafe)
    b3.should_not eq(b1)

    # Returning to an earlier gradient reuses its cached slice without repacking
    b4 = uniforms.params(white_material(gradient: g1))
    b4.to_unsafe.should eq(b1.to_unsafe)
  end

  it "rejects coverage masks on effects that read the backdrop" do
    texture = G2D::Drawing.white
    material = white_material(mask: G2D::CoverageMask.new(texture), effect: G2D::BloomCombinePass.new(texture, 1_f32))
    expect_raises(ArgumentError, /Bloom passes cannot have a coverage mask/) do
      G2D::Draw2DUniforms.new.params(material)
    end
    lut = G2D::ColorLUT.new(G2D::Texture.new(G2D::ColorLUT.identity_image(2)))
    graded = white_material(mask: G2D::CoverageMask.new(texture), effect: G2D::ColorGrade.new(lut: lut))
    expect_raises(ArgumentError, /Color grade passes cannot have a coverage mask/) do
      G2D::Draw2DUniforms.new.params(graded)
    end
    G2D::Draw2DUniforms.new.params(white_material(mask: G2D::CoverageMask.new(texture), effect: G2D::ColorGrade.new(tone_map: G2D::ToneMap.new)))
  end

  it "binds the same slots on every backend and builds every target" do
    shared = {"image" => 0, "maskImage" => 1, "draw" => 2, "vertexTint" => 3, "auxImage" => 5}
    programs = [Draw2DShaders::BINDINGS, G2D::Shaders::Draw2DPost::BINDINGS]
    programs.each do |bindings|
      bindings.reject { |_, binding| binding == G2D::Draw2DUniforms::PARAMS_BINDING }.should eq(shared)
    end
    G2D::Draw2DUniforms::PARAMS_BINDING.should eq(4)
    Draw2DShaders::BINDINGS.select { |_, binding| binding == 4 }.keys.should eq(%w[paint blend displacement colorMatrix blur
      toneMap bloomThreshold bloomComposite colorLut vignette colorGrade msdfText])
    G2D::Shaders::Draw2DPost::BINDINGS.select { |_, binding| binding == 4 }.keys.should eq(%w[depthOfFieldParams ssr taa upscale lighting2d motionBlur])
    Draw2DShaders::GL_BLOCKS.values.uniq!.should eq(["garnet_block2", "garnet_block4"])
    # One root signature: every program's registers are among Draw2D's.
    registers = Draw2DShaders::HLSL_REGISTERS.map { |register| register[1..] }.uniq!
    registers.should eq([{:cbv, 4, 0}, {:srv, 0, 0}, {:sampler, 0, 0}, {:srv, 1, 0}, {:sampler, 1, 0}, {:cbv, 2, 0}, {:srv, 3, 0}, {:sampler, 3, 0}, {:srv, 5, 0}, {:sampler, 5, 0}])
    G2D::Shaders::Draw2DPost::HLSL_REGISTERS.each do |register|
      registers.should contain(register[1..])
    end
    G2D::Shaders::Draw2DPost::Draw2D::FIELDS.map { |field| {field.name, field.type, field.offset, field.count} }
      .should eq(Draw2DShaders::Draw2D::FIELDS.map { |field| {field.name, field.type, field.offset, field.count} })
    Draw2DShaders::ENTRIES.map(&.name).should eq(["draw2dVertex", "draw2dFragment", "blendFragment", "displacementFragment",
                                                  "colorMatrixFragment", "blurFragment", "toneMapFragment", "antialiasFragment",
                                                  "bloomThresholdFragment", "bloomCompositeFragment", "colorLutFragment",
                                                  "vignetteFragment", "colorGradeFragment", "msdfTextFragment", "presentVertex", "presentFragment"])
    G2D::Shaders::Draw2DPost::ENTRIES.map(&.name).should eq(["depthOfFieldFragment", "ssrFragment", "taaFragment",
                                                             "upscaleFragment", "lighting2dFragment", "motionBlurFragment"])
    entries = Draw2DShaders::ENTRIES.map(&.as(G2D::Draw2DEntry)) + G2D::Shaders::Draw2DPost::ENTRIES.map(&.as(G2D::Draw2DEntry))
    entries.each do |entry|
      entry.spirv.should_not be_empty
      entry.metal.should contain(entry.metal_function)
      entry.glsl.should start_with("#version 330")
      entry.essl.should start_with("#version 300 es")
    end
  end

  it "packs a two-circle gradient's start circle beside its paint rows" do
    stops = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(0.5, Garnet::Color::BLACK),
             G2D::GradientStop.new(1, Garnet::Color.new(1_f32, 0_f32, 0_f32, 0.5_f32))]
    gradient = G2D::TwoCircleGradient.new(1, 2, 3, 4, 5, 6, stops)
    material = white_material(gradient: gradient)
    uniforms = G2D::Draw2DUniforms.new
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, material), G2D::ImageInfo.new(1, 1))
    params = uniforms.params
    params.size.should eq(Draw2DShaders::Draw2DPaint::SIZE)
    floats(params, 0, 28).should eq([3_f32, 0_f32, 3_f32, 0_f32, 4_f32, 5_f32, 6_f32, 3_f32, 1_f32, 0_f32, 0_f32, 1_f32,
                                     0_f32, 1_f32, 0_f32, 2_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32,
                                     1_f32, 0_f32, 0_f32, 0.5_f32])
    floats(params, 80 * 4, 4).should eq([0_f32, 0.5_f32, 1_f32, 0_f32])
  end

  it "packs an image pattern into the paint block" do
    texture = G2D::Texture.new(G2D::Image.new(4, 2, Bytes.new(4 * 2 * 4, 255_u8)))
    pattern = G2D::ImagePattern.new(G2D::TextureRegion.new(texture))
    material = G2D::Material.new(pattern)
    uniforms = G2D::Draw2DUniforms.new
    uniforms.draw(G2D::Draw.new(G2D::Drawing::QUAD, material), G2D::ImageInfo.new(4, 2))
    floats(uniforms.params, 0, 96).all?(&.zero?).should be_true
    floats(uniforms.params, 96 * 4, 20).should eq([4_f32, 2_f32, pattern.extend_x.value.to_f32, pattern.extend_y.value.to_f32,
                                                   1_f32, 0_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32,
                                                   4_f32, 2_f32, 0_f32, 0_f32, 4_f32, 2_f32, 1_f32, 0_f32])
  end

  it "packs each effect's own parameter block" do
    uniforms = G2D::Draw2DUniforms.new
    params = ->(effect : G2D::ImageEffect) { uniforms.params(white_material(effect: effect)) }
    floats(params.call(G2D::ToneMap.new(exposure: 2_f32, mode: G2D::ToneMap::Mode::ACES)), 0, 2).should eq([2_f32, 2_f32])
    floats(params.call(G2D::ToneMap.new(exposure: 1.5_f32, mode: G2D::ToneMap::Mode::AGX)), 0, 2).should eq([1.5_f32, 3_f32])
    vignette = params.call(G2D::Vignette.new(intensity: 0.5, smoothness: 0.25, roundness: 0.75, color: Garnet::Color.new(0.1_f32, 0.2_f32, 0.3_f32)))
    vignette.size.should eq(Draw2DShaders::VignetteParams::SIZE)
    floats(vignette, 0, 6).should eq([0.1_f32, 0.2_f32, 0.3_f32, 0.5_f32, 0.25_f32, 0.75_f32])
    floats(params.call(G2D::BlurPass.new(3_f32, true)), 0, 3).should eq([3_f32, 1_f32, 0_f32])
    floats(params.call(G2D::BlurPass.new(2_f32, false, 0.125)), 0, 3).should eq([2_f32, 0_f32, 0.125_f32])
    floats(params.call(G2D::BloomExtractPass.new(1.5_f32, 0.5_f32, downsample: true)), 0, 3).should eq([1.5_f32, 0.5_f32, 1_f32])
    floats(params.call(G2D::BloomExtractPass.new(1.5_f32, 0.5_f32)), 0, 3).should eq([1.5_f32, 0.5_f32, 0_f32])
    params.call(G2D::Antialias.new).should be_empty
    coefficients = Array.new(20, &.to_f32)
    floats(params.call(G2D::ColorMatrix.new(coefficients)), 0, 20).should eq(coefficients)
    lut = G2D::ColorLUT.new(G2D::Texture.new(G2D::ColorLUT.identity_image(4)), 0.5)
    floats(params.call(lut), 0, 3).should eq([4_f32, 0.5_f32, 1_f32])
    taa = G2D::TAAPass.new(G2D::Drawing.white, G2D::TAA3D.new, 0.25_f32, -0.5_f32)
    floats(params.call(taa), 16, 2).should eq([0.25_f32, -0.5_f32])
    grade = G2D::ColorGrade.new(tone_map: G2D::ToneMap.new(exposure: 2_f32, mode: G2D::ToneMap::Mode::Filmic), lut: lut,
      vignette: G2D::Vignette.new(intensity: 0.5, smoothness: 0.25, roundness: 0.75, color: Garnet::Color.new(0.1_f32, 0.2_f32, 0.3_f32)))
    graded = params.call(grade)
    graded.size.should eq(Draw2DShaders::ColorGradeParams::SIZE)
    floats(graded, 0, 12).should eq([1_f32, 2_f32, 1_f32, 0.5_f32, 4_f32, 1_f32, 0.5_f32, 0.25_f32, 0.1_f32, 0.2_f32, 0.3_f32, 0.75_f32])
    floats(params.call(G2D::ColorGrade.new(vignette: G2D::Vignette.new)), 0, 6).all?(&.zero?).should be_true
    bloomed = G2D::ColorGrade.new(tone_map: G2D::ToneMap.new, bloom: G2D::Drawing.white, bloom_intensity: 0.2)
    floats(params.call(bloomed), 48, 1).should eq([0.2_f32])
    floats(params.call(G2D::ColorGrade.new(tone_map: G2D::ToneMap.new)), 48, 1).should eq([0_f32])
  end

  it "packs SSR's matrices column by column and 2D lights per field" do
    uniforms = G2D::Draw2DUniforms.new
    vp = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(1_f32, 2_f32, 3_f32))
    inverse = Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(-1_f32, -2_f32, -3_f32))
    ssr = G2D::SSRPass.new(G2D::Drawing.white, G2D::SSR3D.new, vp, inverse, Garnet::Math::Vec3.new(4_f32, 5_f32, 6_f32))
    bytes = uniforms.params(white_material(effect: ssr))
    floats(bytes, 0, 16).should eq(vp.to_a)
    floats(bytes, 64, 16).should eq(inverse.to_a)
    floats(bytes, 128, 3).should eq([4_f32, 5_f32, 6_f32])
    lighting = G2D::Lighting2D.new
    lighting.add_light(G2D::Light2D.point(Garnet::Math::Vec2.new(10_f32, 20_f32), radius: 30_f32))
    pass = G2D::Lighting2DPass.new(lighting, 320, 240)
    lights = uniforms.params(white_material(effect: pass))
    floats(lights, 0, 4).should eq([1_f32, 0_f32, 320_f32, 240_f32])
    floats(lights, 48, 3).should eq([10_f32, 20_f32, 30_f32])
  end

  it "rejects gradient and pattern paints on image effects" do
    stops = [G2D::GradientStop.new(0, Garnet::Color::WHITE), G2D::GradientStop.new(1, Garnet::Color::BLACK)]
    material = white_material(gradient: G2D::LinearGradient.new(0, 0, 10, 0, stops), effect: G2D::Antialias.new)
    expect_raises(ArgumentError, /cannot have a gradient or pattern/) do
      G2D::Draw2DUniforms.new.params(material)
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
    G2D::Draw2DFragment.for(white_material(effect: G2D::ColorGrade.new(tone_map: G2D::ToneMap.new))).should eq(G2D::Draw2DFragment::ColorGrade)
    expect_raises(ArgumentError, /Unsupported material effect/) do
      G2D::Draw2DFragment.for(white_material(effect: G2D::GaussianBlur.new(2)))
    end
  end

  it "has a shader for every stage, all fragment stages" do
    shaders = G2D::Draw2DFragment.values.map(&.shader)
    shaders.map(&.name).uniq!.size.should eq(G2D::Draw2DFragment.values.size)
    shaders.all?(&.stage.==(:fragment)).should be_true
    G2D::Draw2DFragment::Draw.shader.should eq(Draw2DShaders::DRAW2D_FRAGMENT)
    G2D::Draw2DFragment::SSR.shader.should eq(G2D::Shaders::Draw2DPost::SSR_FRAGMENT)
    G2D::Draw2DFragment::ColorGrade.shader.should eq(Draw2DShaders::COLOR_GRADE_FRAGMENT)
  end
end
