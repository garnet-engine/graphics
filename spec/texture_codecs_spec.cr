require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

private FIXTURES = File.join(__DIR__, "fixtures", "textures")

private def fixture(name : String) : Bytes
  File.read(File.join(FIXTURES, name)).to_slice
end

# The largest per-channel difference between two RGBA8 buffers.
private def max_difference(a : Bytes, b : Bytes) : Int32
  a.size.should eq(b.size)
  (0...a.size).max_of { |index| (a[index].to_i32 - b[index].to_i32).abs }
end

private def floats(name : String) : Array(Float32)
  bytes = fixture(name)
  Array(Float32).new(bytes.size // 4) { |index| IO::ByteFormat::LittleEndian.decode(Float32, bytes[index * 4, 4]) }
end

describe G::HalfFloat do
  it "rounds floats to the nearest half and back" do
    G::HalfFloat.encode(1_f32).should eq(0x3C00_u16)
    G::HalfFloat.encode(-2_f32).should eq(0xC000_u16)
    G::HalfFloat.encode(65504_f32).should eq(0x7BFF_u16)
    G::HalfFloat.encode(1e6_f32).should eq(0x7C00_u16)
    G::HalfFloat.encode(5.960464477539063e-8_f32).should eq(1_u16)
    G::HalfFloat.encode(Float32::NAN).should eq(0x7E00_u16)
    G::HalfFloat.decode(0x3555_u16).should be_close(0.33325195, 1e-7)
    G::HalfFloat.decode(1_u16).should be_close(5.960464477539063e-8, 1e-12)
    [0.1_f32, 3.75_f32, -1234.5_f32, 0.0001_f32].each do |value|
      G::HalfFloat.decode(G::HalfFloat.encode(value)).should be_close(value, value.abs * 0.001)
    end
  end

  it "box-filters half-float mip chains" do
    level = G::HalfFloat.pack([1_f32, 2_f32, 3_f32, 1_f32, 3_f32, 4_f32, 5_f32, 1_f32])
    chain = G::HalfFloat.mip_chain(level, 2, 1)
    G::HalfFloat.unpack(chain[0]).should eq([2_f32, 3_f32, 4_f32, 1_f32])
  end
end

describe G::TextureFormat do
  it "knows block footprints and level sizes" do
    G::TextureFormat::BC1.level_bytes(40, 24).should eq(10 * 6 * 8)
    G::TextureFormat::BC7.level_bytes(1, 1).should eq(16)
    G::TextureFormat::ASTC6x6.level_bytes(40, 24).should eq(7 * 4 * 16)
    G::TextureFormat::ASTC12x10.block_width.should eq(12)
    G::TextureFormat::ASTC12x10.block_height.should eq(10)
    G::TextureFormat::RGBA16F.level_bytes(3, 2).should eq(48)
    G::TextureFormat.astc?(8, 8).should eq(G::TextureFormat::ASTC8x8)
    G::TextureFormat.astc?(7, 7).should be_nil
    G::TextureFormat::BC5.compressed?.should be_true
    G::TextureFormat::RGBA16F.hdr?.should be_true
    G::TextureFormat::ASTC4x4.astc?.should be_true
    G::TextureFormat::BC4.bc?.should be_true
    G::TextureFormat::BC7.chain_bytes(8, 8, 4).should eq(64 + 16 + 16 + 16)
  end
end

describe G::BCn do
  {"BC1" => G::TextureFormat::BC1, "BC3" => G::TextureFormat::BC3, "BC4" => G::TextureFormat::BC4,
   "BC5" => G::TextureFormat::BC5, "BC7" => G::TextureFormat::BC7}.each do |name, format|
    it "decodes #{name} like the Basis Universal reference decoder" do
      data = G::DDS.read(IO::Memory.new(fixture("#{name}.dds")))
      data.format.should eq(format)
      {data.width, data.height}.should eq({40, 24})
      decoded = data.decoded
      decoded.format.should eq(G::TextureFormat::RGBA8)
      # BC1 and BC3 interpolate their palettes within a step of other decoders.
      max_difference(decoded.levels[0], fixture("#{name}.ref.rgba")).should be <= (format.bc7? || format.bc4? || format.bc5? ? 0 : 1)
      # And stay close to the source image they were encoded from.
      if format.bc7?
        source = fixture("src.rgba")
        error = (0...source.size).sum { |index| (decoded.levels[0][index].to_i32 - source[index]).abs }
        (error / source.size).should be < 16 # the fixture mixes in per-texel noise
      end
    end
  end

  it "decodes every mip level of a chain" do
    data = G::DDS.read(IO::Memory.new(fixture("BC7_mips.dds")))
    data.levels.size.should eq(G.mip_levels(40, 24))
    data.color_space.should eq(G::ColorSpace::SRGB)
    decoded = data.decoded
    {decoded.level_width(2), decoded.level_height(2)}.should eq({10, 6})
    max_difference(decoded.levels[2], fixture("BC7_mips.l2.ref.rgba")).should eq(0)
  end

  it "decodes reserved BC7 blocks to transparent black" do
    texels = Bytes.new(64, 9_u8)
    G::BC7.decode_block(Bytes.new(16), texels)
    texels.all?(&.zero?).should be_true
  end
end

describe G::ASTC do
  {"4x4" => true, "5x4" => true, "6x6" => true, "12x10" => true, "8x8_linear" => false}.each do |name, srgb|
    it "decodes #{name} blocks like the Basis Universal reference decoder" do
      data = G::KTX2.read(IO::Memory.new(fixture("astc_#{name}.ktx2")))
      data.format.astc?.should be_true
      data.color_space.srgb?.should eq(srgb)
      decoded = data.decoded
      # basisu decodes sRGB blocks with the linear endpoint expansion, so
      # the two differ by at most one step. (Its references were unpacked
      # with -transcode_no_deblocking: plain ASTC decoding, unfiltered.)
      max_difference(decoded.levels[0], fixture("astc_#{name}.ref.rgba")).should be <= 1
    end
  end

  it "unquantizes weights and colors as the specification tables do" do
    (0...6).map { |value| G::ASTC.unquantize_weight(value, 4) }.should eq([0, 64, 12, 52, 25, 39])
    (0...6).map { |value| G::ASTC.unquantize_color(value, 4) }.should eq([0, 255, 51, 204, 102, 153])
    (0...4).map { |value| G::ASTC.unquantize_weight(value, 2) }.should eq([0, 21, 43, 64])
    (0...3).map { |value| G::ASTC.unquantize_weight(value, 1) }.should eq([0, 32, 64])
  end

  it "decodes malformed blocks to the error color" do
    texels = Bytes.new(16 * 4)
    G::ASTC::BlockDecoder.new(4, 4, false).decode(Bytes.new(16), texels)
    texels[0, 4].should eq(Bytes[255, 0, 255, 255])
  end

  it "decodes void-extent blocks to their constant color" do
    block = Bytes.new(16)
    IO::ByteFormat::LittleEndian.encode(0xFFFF_FFFF_FFFF_FDFC_u64, block[0, 8])
    IO::ByteFormat::LittleEndian.encode(0xFFFF_8000_4000_FF00_u64, block[8, 8])
    texels = Bytes.new(36 * 4)
    G::ASTC::BlockDecoder.new(6, 6, true).decode(block, texels)
    texels[0, 4].should eq(Bytes[0xFF, 0x40, 0x80, 0xFF])
    texels[35 * 4, 4].should eq(Bytes[0xFF, 0x40, 0x80, 0xFF])
  end
end

describe G::KTX2 do
  it "round-trips every format with and without zlib supercompression" do
    source = G::DDS.read(IO::Memory.new(fixture("BC7_mips.dds")))
    {G::KTX2::Supercompression::Zlib, G::KTX2::Supercompression::None}.each do |scheme|
      io = IO::Memory.new
      G::KTX2.write(io, source, scheme)
      io.to_slice[0, 12].should eq(G::KTX2::IDENTIFIER)
      back = G::KTX2.read(io.rewind)
      back.format.should eq(G::TextureFormat::BC7)
      back.levels.should eq(source.levels)
      back.color_space.should eq(G::ColorSpace::SRGB)
      header = G::KTX2.header(io.rewind)
      header.layout.should eq(G::TextureLayout.new(G::TextureFormat::BC7, source.levels.size))
    end
    half = G::TextureData.new(G::TextureFormat::RGBA16F, 2, 1, [G::HalfFloat.pack([1.5_f32, 0_f32, 9_f32, 1_f32, 0.25_f32, 2_f32, 3_f32, 0.5_f32])],
      color_space: G::ColorSpace::Linear, alpha_mode: G::AlphaMode::Premultiplied)
    io = IO::Memory.new
    G::KTX2.write(io, half, G::KTX2::Supercompression::None)
    back = G::KTX2.read(io.rewind)
    back.format.should eq(G::TextureFormat::RGBA16F)
    back.alpha_mode.should eq(G::AlphaMode::Premultiplied)
    G::HalfFloat.unpack(back.levels[0]).should eq([1.5_f32, 0_f32, 9_f32, 1_f32, 0.25_f32, 2_f32, 3_f32, 0.5_f32])
  end

  it "reads ASTC files written by basisu, with their Vulkan sRGB formats" do
    header = G::KTX2.header(IO::Memory.new(fixture("astc_6x6.ktx2")))
    header.layout.format.should eq(G::TextureFormat::ASTC6x6)
    header.color_space.should eq(G::ColorSpace::SRGB)
    {header.width, header.height}.should eq({40, 24})
    G::KTX2.vk_format(G::TextureFormat::ASTC6x6, G::ColorSpace::SRGB).should eq(166)
    G::KTX2.vk_format(G::TextureFormat::BC5, G::ColorSpace::SRGB).should eq(141)
  end

  it "rejects files it cannot load with clear errors" do
    expect_raises(IO::Error, /Not a KTX2 file/) { G::KTX2.read(IO::Memory.new("PNG".to_slice)) }
    bytes = fixture("astc_4x4.ktx2").dup
    IO::ByteFormat::LittleEndian.encode(2_u32, bytes[44, 4])
    expect_raises(IO::Error, /Zstandard/) { G::KTX2.read(IO::Memory.new(bytes)) }
    IO::ByteFormat::LittleEndian.encode(0_u32, bytes[12, 4])
    expect_raises(IO::Error, /Basis Universal/) { G::KTX2.read(IO::Memory.new(bytes)) }
  end
end

describe G::Radiance do
  it "reads run-length encoded RGBE scanlines into linear half floats" do
    data = G::Radiance.read(IO::Memory.new(fixture("env.hdr")))
    {data.width, data.height}.should eq({37, 21})
    data.format.should eq(G::TextureFormat::RGBA16F)
    data.color_space.should eq(G::ColorSpace::Linear)
    texels = G::HalfFloat.unpack(data.levels[0])
    # ImageMagick's own reading of the file, clamped to the half range.
    expected = floats("env_hdr.f32")
    (37 * 21).times do |pixel|
      3.times do |channel|
        want = {expected[pixel * 3 + channel], G::HalfFloat::MAX}.min
        texels[pixel * 4 + channel].should be_close(want, want.abs * 0.001)
      end
      texels[pixel * 4 + 3].should eq(1_f32)
    end
  end

  it "reads flat and old-style run-length scanlines" do
    io = IO::Memory.new
    io << "#?RADIANCE\nFORMAT=32-bit_rle_rgbe\n\n+Y 2 +X 3\n"
    io.write(Bytes[128, 64, 32, 129, 1, 1, 1, 2]) # bottom row: one pixel, repeated twice
    io.write(Bytes[0, 0, 0, 0, 128, 128, 128, 128, 255, 0, 0, 130])
    data = G::Radiance.read(io.rewind)
    texels = G::HalfFloat.unpack(data.levels[0])
    texels[0, 4].should eq([0_f32, 0_f32, 0_f32, 1_f32])       # top-left
    texels[4, 4].should eq([0.5_f32, 0.5_f32, 0.5_f32, 1_f32]) # 128 * 2^(128 - 136)
    texels[8, 3].should eq([3.984375_f32, 0_f32, 0_f32])       # 255 * 2^-6
    texels[12, 3].should eq([1_f32, 0.5_f32, 0.25_f32])        # bottom row, flipped
    texels[20, 3].should eq([1_f32, 0.5_f32, 0.25_f32])
  end

  it "rejects other formats and orientations" do
    expect_raises(IO::Error, /FORMAT=32-bit_rle_xyze/) do
      G::Radiance.read(IO::Memory.new("#?RADIANCE\nFORMAT=32-bit_rle_xyze\n\n-Y 1 +X 1\n"))
    end
    expect_raises(IO::Error, /orientation/) { G::Radiance.read(IO::Memory.new("#?RGBE\n\n+X 1 -Y 1\n")) }
  end
end

describe G::OpenEXR do
  {"none", "rle", "zips", "zip", "piz"}.each do |compression|
    it "reads #{compression.upcase} half-float scanline images" do
      data = G::OpenEXR.read(IO::Memory.new(fixture("env_#{compression}.exr")))
      {data.width, data.height}.should eq({37, 21})
      data.format.should eq(G::TextureFormat::RGBA16F)
      texels = G::HalfFloat.unpack(data.levels[0])
      expected = floats("env.f32")
      expected.each_with_index do |want, index|
        texels[index].should be_close(want, {want.abs * 0.001, 1e-6}.max)
      end
    end
  end

  it "reads float channels, luminance-only images and larger PIZ chunks" do
    float = G::HalfFloat.unpack(G::OpenEXR.read(IO::Memory.new(fixture("env_float_piz.exr"))).levels[0])
    expected = floats("env.f32")
    (37 * 21).times do |pixel|
      3.times { |channel| float[pixel * 4 + channel].should be_close(expected[pixel * 4 + channel], {expected[pixel * 4 + channel].abs * 0.001, 1e-6}.max) }
      float[pixel * 4 + 3].should eq(1_f32)
    end
    luma = G::HalfFloat.unpack(G::OpenEXR.read(IO::Memory.new(fixture("env_luma_zip.exr"))).levels[0])
    luma[4 * 37 + 0].should eq(luma[4 * 37 + 1])
    luma[4 * 37 + 1].should eq(luma[4 * 37 + 2])
    luma[4 * 37 + 1].should be_close(expected[4 * 37 + 1], 0.002)
    big = G::OpenEXR.read(IO::Memory.new(fixture("big_piz.exr")))
    {big.width, big.height}.should eq({96, 40})
    texels = G::HalfFloat.unpack(big.levels[0])
    reference = floats("big.f32")
    (96 * 40).times do |pixel|
      3.times { |channel| texels[pixel * 4 + channel].should eq(reference[pixel * 3 + channel]) }
    end
  end

  it "rejects tiled files with a clear error" do
    bytes = fixture("env_zip.exr").dup
    bytes[5] |= 0x02
    expect_raises(IO::Error, /Tiled/) { G::OpenEXR.read(IO::Memory.new(bytes)) }
  end
end

describe "precomputed texture loading" do
  it "loads KTX2 files as textures whose renderers get the stored levels" do
    source = Garnet::Content::MemorySource.new(fixture("astc_6x6.ktx2"))
    decoder = G.texture_decoder?(fixture("astc_6x6.ktx2")[0, 12]) || raise "no decoder"
    decoder.should be_a(G::KTX2Decoder)
    texture = G::Texture.load(source, decoder)
    {texture.width, texture.height}.should eq({40, 24})
    texture.format.should eq(G::TextureFormat::ASTC6x6)
    texture.resource.mip_levels.should eq(1)
    texture.resource.gpu_bytes.should eq(7 * 4 * 16)
    native = G.upload_data(texture.resource, &.astc?)
    native.format.should eq(G::TextureFormat::ASTC6x6)
    fallback = G.upload_data(texture.resource) { false }
    fallback.format.should eq(G::TextureFormat::RGBA8)
    max_difference(fallback.levels[0], fixture("astc_6x6.ref.rgba")).should be <= 1
    image = source.open { |io| decoder.decode(io) }
    {image.width, image.height, image.color_space}.should eq({40, 24, G::ColorSpace::SRGB})
  end

  it "loads HDR files as half-float textures and completes their mip chains" do
    bytes = fixture("env_zip.exr")
    decoder = G.texture_decoder?(bytes[0, 12]) || raise "no decoder"
    decoder.should be_a(G::OpenEXRDecoder)
    texture = G::Texture.load(Garnet::Content::MemorySource.new(bytes), decoder, mipmaps: true)
    texture.resource.info.format.should eq(G::ColorFormat::RGBA16F)
    texture.resource.info.color_space.should eq(G::ColorSpace::Linear)
    texture.format.should eq(G::TextureFormat::RGBA16F)
    texture.resource.mip_levels.should eq(G.mip_levels(37, 21))
    data = G.upload_data(texture.resource, &.hdr?)
    data.levels.size.should eq(G.mip_levels(37, 21))
    G.texture_decoder?(fixture("env.hdr")[0, 12]).should be_a(G::RadianceDecoder)
    G.texture_decoder?("\x89PNG\r\n\x1A\n0000".to_slice).should be_nil
  end
end
