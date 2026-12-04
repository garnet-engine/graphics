require "spec"
require "../src/garnet-graphics"

private alias FG = Garnet::Graphics

private class HDRSource < FG::NativeTextureSource
end

# Records each pass the planner draws: its effect (nil for plain draws) and
# target size.
private class PassRecorder
  include Garnet::Graphics::DrawingRenderer

  getter passes = [] of Tuple(FG::ImageEffect?, Int32, Int32)

  def render(draws : Enumerable(FG::Draw), target : FG::RenderTarget)
    render_into(draws, target, nil)
  end

  private def render_into(draws : Enumerable(FG::Draw), target : FG::RenderTarget, destination : FG::Texture?)
    draws.each { |draw| @passes << {draw.material.effect, target.width, target.height} }
    destination || FG::Texture.new(FG::TextureResource.new(
      FG::ImageInfo.new(target.width, target.height, format: target.format), HDRSource.new))
  end

  private def destroy_transient(texture : FG::Texture) : Nil
  end

  private def check
  end

  def effects : Array(FG::ImageEffect)
    passes.compact_map(&.[0])
  end
end

# A half-float texture, so the chain renders its content in HDR.
private def hdr_source : FG::Texture
  info = FG::ImageInfo.new(4, 4, color_space: FG::ColorSpace::Linear, format: FG::ColorFormat::RGBA16F)
  FG::Texture.new(FG::TextureResource.new(info, HDRSource.new))
end

private def run_chain(effects : Array(FG::ImageEffect), size : Int32 = 64, fuse : Bool = true) : PassRecorder
  source = hdr_source
  drawing = FG::Drawing.record do |canvas|
    canvas.effects(FG::EffectChain.new(effects, fuse_color_grade: fuse)) do
      canvas.draw_image(FG::TextureRegion.new(source), size.to_f32, size.to_f32)
    end
  end
  recorder = PassRecorder.new
  recorder.render(drawing, FG::RenderTarget.new(size, size))
  recorder
end

describe "Effect pass planning" do
  it "thresholds while downsampling and downsamples in each level's horizontal blur" do
    bloom = FG::Bloom.new(threshold: 1, intensity: 0.6, levels: 3, radius: 1.5)
    recorder = run_chain([bloom] of FG::ImageEffect)
    effects = recorder.effects
    extract = effects.select(FG::BloomExtractPass)
    extract.size.should eq(1)
    extract[0].as(FG::BloomExtractPass).downsample?.should be_true
    # The content renders supersampled; the threshold draws straight into
    # the first level, half its size.
    full = recorder.passes[0][1]
    recorder.passes.find! { |pass| pass[0].is_a?(FG::BloomExtractPass) }[1..].should eq({full // 2, full // 2})
    blurs = recorder.passes.select { |pass| pass[0].is_a?(FG::BlurPass) }
    blurs.size.should eq(6)
    blurs.map { |pass| {pass[1], pass[0].as(FG::BlurPass).horizontal?, pass[0].as(FG::BlurPass).spacing} }.should eq([
      {full // 2, true, 0_f32}, {full // 2, false, 0_f32},
      {full // 4, true, 4_f32 / full}, {full // 4, false, 0_f32},
      {full // 8, true, 8_f32 / full}, {full // 8, false, 0_f32},
    ])
    # No downsampling copies between the bloom's passes: the content, one
    # threshold, two blurs per level and three composites. Thresholding at
    # full size and copying down to each level took three passes more.
    first = recorder.passes.index!(&.[0])
    last = recorder.passes.rindex!(&.[0])
    first.should eq(1)
    (last - first + 1).should eq(10)
    recorder.passes[first..last].count(&.[0].nil?).should eq(0)
    combines = effects.select(FG::BloomCombinePass).map(&.as(FG::BloomCombinePass).intensity)
    combines.should eq([1_f32, 1_f32, 0.6_f32 / 3])
  end

  it "fuses a bloom's composite into the grade after it" do
    tone_map = FG::ToneMap.new(exposure: 1.5)
    vignette = FG::Vignette.new(intensity: 0.4)
    bloom = FG::Bloom.new(intensity: 0.9, levels: 2)
    effects = run_chain([bloom, tone_map, vignette] of FG::ImageEffect).effects
    effects.count(&.is_a?(FG::BloomCombinePass)).should eq(1) # the level recombine only
    grade = effects.last.as(FG::ColorGrade)
    grade.tone_map.should be(tone_map)
    grade.vignette.should be(vignette)
    grade.bloom.should_not be_nil
    grade.bloom_intensity.should eq(0.9_f32 / 2)
    effects.none?(FG::ToneMap).should be_true
  end

  it "keeps the bloom composite apart from a grade with a LUT" do
    lut = FG::ColorLUT.new(FG::Texture.new(FG::ColorLUT.identity_image(4)), 0.5)
    effects = run_chain([FG::Bloom.new(levels: 1), FG::ToneMap.new, lut] of FG::ImageEffect).effects
    effects.select(FG::BloomCombinePass).size.should eq(1)
    grade = effects.last.as(FG::ColorGrade)
    grade.lut.should be(lut)
    grade.bloom.should be_nil
  end

  it "draws every step apart when a chain turns fusion off" do
    tone_map = FG::ToneMap.new
    lut = FG::ColorLUT.new(FG::Texture.new(FG::ColorLUT.identity_image(4)), 0.5)
    vignette = FG::Vignette.new(intensity: 0.3)
    effects = run_chain([FG::Bloom.new(levels: 1), tone_map, lut, vignette] of FG::ImageEffect, fuse: false).effects
    effects.none?(FG::ColorGrade).should be_true
    effects.last(3).should eq([tone_map, lut, vignette] of FG::ImageEffect)
    effects.count(&.is_a?(FG::BloomCombinePass)).should eq(1)
    FG::EffectChain.new([tone_map] of FG::ImageEffect).fuse_color_grade?.should be_true
    FG::EffectChain.new([tone_map] of FG::ImageEffect, fuse_color_grade: false).fuse_color_grade?.should be_false
  end

  it "validates fused grade and pass settings" do
    lut = FG::ColorLUT.new(FG::Texture.new(FG::ColorLUT.identity_image(4)), 0.5)
    expect_raises(ArgumentError) { FG::ColorGrade.new(lut: lut, bloom: FG::Drawing.white, bloom_intensity: 1) }
    expect_raises(ArgumentError) { FG::ColorGrade.new(tone_map: FG::ToneMap.new, bloom: FG::Drawing.white, bloom_intensity: -1) }
    expect_raises(ArgumentError) { FG::BlurPass.new(1_f32, true, -0.5) }
    grade = FG::ColorGrade.new(vignette: FG::Vignette.new(intensity: 0.5), bloom: FG::Drawing.white, bloom_intensity: 0.25)
    FG::Material.new(FG::TextureRegion.new(FG::Drawing.white), effect: grade).secondary_texture.should eq(FG::Drawing.white)
  end
end
