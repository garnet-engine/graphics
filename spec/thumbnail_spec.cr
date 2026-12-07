require "spec"
require "../src/garnet-graphics"

private alias Thumb = Garnet::Graphics::Thumbnail

describe Garnet::Graphics::Thumbnail do
  it "box-filters an image to at most the thumbnail size, keeping its aspect" do
    # 128 × 64: the left half red, the right half blue.
    pixels = Bytes.new(128 * 64 * 4) do |index|
      x = (index // 4) % 128
      case index % 4
      when 0 then x < 64 ? 255_u8 : 0_u8
      when 2 then x < 64 ? 0_u8 : 255_u8
      when 3 then 255_u8
      else        0_u8
      end
    end
    bytes = Thumb.encode(Garnet::Graphics::Image.new(128, 64, pixels))
    image = Thumb.decode(bytes) || fail "Not a thumbnail"
    image.width.should eq(64)
    image.height.should eq(32)
    decoded = image.bytes
    decoded[0, 4].should eq(Bytes[255, 0, 0, 255])
    decoded[(63) * 4, 4].should eq(Bytes[0, 0, 255, 255])
  end

  it "keeps small images and rejects other bytes" do
    image = Thumb.decode(Thumb.encode(Garnet::Graphics::Image.new(3, 2, Bytes.new(24, 7_u8)))) || fail "Not a thumbnail"
    {image.width, image.height}.should eq({3, 2})
    Thumb.decode(Bytes[1, 2, 3]).should be_nil
    Thumb.decode("GTHB\x02\x00\x02\x00".to_slice).should be_nil
    expect_raises(ArgumentError) { Thumb.encode(image, 0) }
  end
end

describe "Garnet::Graphics::Thumbnail.render" do
  it "renders 3D draws on the CPU, framed and depth-tested, in their tints" do
    red = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, Garnet::Math::Mat4.identity, Garnet::Color.new(1_f32, 0_f32, 0_f32, 1_f32))
    bytes = Thumb.render([red], 32)
    image = Thumb.decode(bytes) || fail "Not a thumbnail"
    {image.width, image.height}.should eq({32, 32})
    pixels = image.bytes
    center = pixels[(16 * 32 + 16) * 4, 4]
    center[3].should eq(255)
    center[0].should be > 0
    center[1].should eq(0)
    pixels[0, 4].should eq(Bytes[0, 0, 0, 0])
  end

  it "samples material base textures, UV wrapping, and alpha cutout" do
    # 4×4 sRGB texture: green opaque texels with alpha=255
    tex_bytes = Bytes.new(4 * 4 * 4) do |index|
      case index % 4
      when 1 then 255_u8
      when 3 then 255_u8
      else        0_u8
      end
    end
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(4, 4, tex_bytes))
    material = Garnet::Graphics::Material3D.new(texture: texture)
    draw = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, Garnet::Math::Mat4.identity, material: material)
    image = Thumb.decode(Thumb.render([draw], 32)) || fail "Not a thumbnail"
    center = image.bytes[(16 * 32 + 16) * 4, 4]
    center[3].should eq(255)
    center[1].should be > 100
    center[0].should eq(0)
    center[2].should eq(0)

    # Alpha cutout discards transparent texels
    clear_tex = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 0_u8)))
    cutout = Garnet::Graphics::Material3D.new(texture: clear_tex, alpha: Garnet::Graphics::Alpha3D::Cutout, cutoff: 0.5_f32)
    cutout_draw = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, Garnet::Math::Mat4.identity, material: cutout)
    cutout_img = Thumb.decode(Thumb.render([cutout_draw], 16)) || fail "Not a thumbnail"
    cutout_img.bytes.all?(&.zero?).should be_true
  end

  it "renders nothing visible without draws" do
    image = Thumb.decode(Thumb.render([] of Garnet::Graphics::Draw3D, 8)) || fail "Not a thumbnail"
    image.bytes.all?(&.zero?).should be_true
  end
end
