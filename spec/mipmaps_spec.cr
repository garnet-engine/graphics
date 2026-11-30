require "spec"
require "../src/garnet-graphics"
require "./release_spec"

alias MipG = Garnet::Graphics

describe "Garnet::Graphics mipmaps" do
  it "counts a full mip chain's levels and bytes" do
    MipG.mip_levels(1, 1).should eq(1)
    MipG.mip_levels(1024, 1024).should eq(11)
    MipG.mip_levels(2048, 1024).should eq(12)
    MipG.mip_levels(1000, 3).should eq(10)
    MipG.mip_chain_bytes(4, 2).should eq(4 * (8 + 2 + 1))
    MipG.mip_chain_bytes(1024, 1024).should eq(4_i64 * 1_398_101)
    MipG.mip_chain_bytes(1024, 1024, 1).should eq(4_i64 * 1024 * 1024)
  end

  it "keeps mipmaps opt-in on textures and streaming textures" do
    image = MipG::Image.new(8, 4, Bytes.new(128), color_space: :linear)
    plain = MipG::Texture.new(image)
    plain.mipmaps?.should be_false
    plain.resource.mip_levels.should eq(1)
    plain.resource.gpu_bytes.should eq(128)
    mipped = MipG::Texture.new(image, mipmaps: true)
    mipped.mipmaps?.should be_true
    mipped.resource.mip_levels.should eq(4)
    mipped.resource.gpu_bytes.should eq(4 * (32 + 8 + 2 + 1))
    loaded = MipG::Texture.load(Garnet::Content::MemorySource.new(Bytes.new(128)), MipG::RGBA8Decoder.new(MipG::ImageInfo.new(8, 4)), mipmaps: true)
    loaded.resource.mip_levels.should eq(4)
    MipG::StreamingTexture.new(4, 4).mipmaps?.should be_false
    MipG::StreamingTexture.new(4, 4, mipmaps: true).texture.resource.mip_levels.should eq(3)
  end

  it "counts the mip chain in the residency ledger and releases it" do
    renderer = ReleaseSpec::FakeRenderer.new
    texture = MipG::Texture.new(MipG::Image.new(4, 4, Bytes.new(64)), mipmaps: true)
    renderer.cache(texture)
    renderer.cached_resource_bytes.should eq(64 + 16 + 4)
    renderer.release(texture)
    2.times { renderer.present }
    renderer.cached_resource_bytes.should eq(0)
    renderer.released_bytes.should eq(84)
  end

  it "averages linear images as stored and sRGB images in linear light" do
    pixels = Bytes.new(2 * 2 * 4)
    4.times { |i| pixels[i * 4, 4].copy_from(i.even? ? Bytes[255, 255, 255, 255] : Bytes[0, 0, 0, 0]) }
    linear = MipG::MipChain.generate(pixels, 2, 2, srgb: false)
    linear.size.should eq(1)
    linear[0].to_a.should eq([128, 128, 128, 128])
    srgb = MipG::MipChain.generate(pixels, 2, 2, srgb: true)
    # Half of linear white encodes to sRGB 188; alpha stays linear.
    srgb[0].to_a.should eq([188, 188, 188, 128])
  end

  it "halves odd and non-square extents down to one texel" do
    pixels = Bytes.new(5 * 3 * 4, 100_u8)
    levels = MipG::MipChain.generate(pixels, 5, 3, srgb: false)
    levels.map(&.size).should eq([2 * 1 * 4, 1 * 1 * 4])
    levels.each { |level| level.all? { |value| value == 100 }.should be_true }
  end
end

describe "Garnet::Graphics sampler options" do
  it "defaults to the previous single-filter behaviour" do
    sampler = MipG::Sampler3D.new(:nearest, :repeat)
    sampler.min.should eq(MipG::Filter::Nearest)
    sampler.mag.should eq(MipG::Filter::Nearest)
    sampler.filter.should eq(MipG::Filter::Nearest)
    sampler.mip.should eq(MipG::MipFilter::None)
    sampler.anisotropy.should eq(1)
    sampler.wrap_u.should eq(MipG::Wrap3D::Repeat)
    MipG::Sampler3D.new.should eq(MipG::Sampler3D.new(min: :linear, mag: :linear, mip: :none))
  end

  it "builds trilinear anisotropic samplers and validates their ranges" do
    sampler = MipG::Sampler3D.trilinear(anisotropy: 8)
    {sampler.min, sampler.mag, sampler.mip, sampler.anisotropy}.should eq({MipG::Filter::Linear, MipG::Filter::Linear, MipG::MipFilter::Linear, 8})
    sampler.mipmapped?.should be_true
    MipG::Sampler3D.new(min: :linear, mag: :nearest, mip: :nearest, lod_bias: -0.5, min_lod: 1, max_lod: 4).max_lod.should eq(4_f32)
    expect_raises(ArgumentError) { MipG::Sampler3D.new(anisotropy: 0) }
    expect_raises(ArgumentError) { MipG::Sampler3D.new(anisotropy: 17) }
    expect_raises(ArgumentError) { MipG::Sampler3D.new(min_lod: 3, max_lod: 2) }
    expect_raises(ArgumentError) { MipG::Sampler3D.new(lod_bias: Float32::NAN) }
    two_d = MipG::Sampler.trilinear(anisotropy: 4)
    {two_d.filter, two_d.mip, two_d.anisotropy}.should eq({MipG::Filter::Linear, MipG::MipFilter::Linear, 4})
    expect_raises(ArgumentError) { MipG::Sampler.new(anisotropy: 32) }
  end

  it "degrades a mip filter to the full-size level on textures without mips" do
    sampler = MipG::Sampler3D.trilinear(:repeat, anisotropy: 4)
    sampler.for_levels(11).should eq(sampler)
    plain = sampler.for_levels(1)
    plain.mip.should eq(MipG::MipFilter::None)
    {plain.min, plain.mag, plain.wrap_u, plain.anisotropy}.should eq({MipG::Filter::Linear, MipG::Filter::Linear, MipG::Wrap3D::Repeat, 4})
  end
end
