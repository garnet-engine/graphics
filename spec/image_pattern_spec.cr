require "spec"
require "../src/garnet-graphics"

alias PatternGraphics = Garnet::Graphics

describe PatternGraphics::ImagePattern do
  it "uses original atlas extent as the default tile and retains the region resource" do
    texture = PatternGraphics::Texture.new(PatternGraphics::Image.new(4, 2, Bytes.new(32, 255_u8)))
    region = PatternGraphics::TextureRegion.new(texture, width: 2, height: 1, rotated: true, original_width: 3, original_height: 4, trim_x: 1, trim_y: 1)
    pattern = PatternGraphics::ImagePattern.new(region)
    pattern.width.should eq(3_f32)
    pattern.height.should eq(4_f32)
    material = PatternGraphics::Material.new(pattern)
    material.region.should eq(region)
    material.pattern.should eq(pattern)
    material.region.texture.resource.same?(texture.resource).should be_true
  end

  it "rejects invalid tile extents" do
    region = PatternGraphics::TextureRegion.new(PatternGraphics::Drawing.white)
    expect_raises(ArgumentError) { PatternGraphics::ImagePattern.new(region, width: 0) }
    expect_raises(ArgumentError) { PatternGraphics::ImagePattern.new(region, height: Float64::NAN) }
  end
end
