require "spec"
require "../src/garnet-graphics"

describe Garnet::Graphics::DiffuseProbe3D do
  it "keeps lighting direction when blurring an equirectangular image" do
    north = [255_u8, 0_u8, 0_u8, 255_u8] * 16
    south = [0_u8, 0_u8, 255_u8, 255_u8] * 16
    image = Garnet::Graphics::Image.new(8, 4, north + south)
    faces = Garnet::Graphics::DiffuseProbe3D.from_equirectangular(image, intensity: 0.5_f32).faces
    faces[2].red.should eq(0.5_f32)
    faces[2].blue.should eq(0_f32)
    faces[3].red.should eq(0_f32)
    faces[3].blue.should eq(0.5_f32)
    faces[0].red.should be_close(0.25_f32, 0.001_f32)
    faces[0].blue.should be_close(0.25_f32, 0.001_f32)
  end

  it "builds a 6-axis hemisphere probe and tints/scales cleanly" do
    sky = Garnet::Color.new(0.4_f32, 0.6_f32, 1.0_f32, 1_f32)
    horizon = Garnet::Color.new(0.8_f32, 0.8_f32, 0.7_f32, 1_f32)
    ground = Garnet::Color.new(0.5_f32, 0.3_f32, 0.2_f32, 1_f32)
    probe = Garnet::Graphics::DiffuseProbe3D.hemisphere(sky, horizon, ground, intensity: 0.5_f32)
    probe.faces[2].blue.should be_close(0.5_f32, 0.001_f32)
    probe.faces[3].red.should be_close(0.25_f32, 0.001_f32)
    probe.faces[0].green.should be_close(0.4_f32, 0.001_f32)
    probe.faces[5].green.should be_close(0.4_f32, 0.001_f32)

    tinted = probe.tinted(Garnet::Color.new(1.0_f32, 0.5_f32, 0.5_f32, 1_f32), 2.0_f32)
    tinted.faces[2].blue.should be_close(0.5_f32, 0.001_f32)
    tinted.faces[3].red.should be_close(0.5_f32, 0.001_f32)
  end

  it "integrates a texture into a probe and enables mipmaps non-destructively" do
    north = [255_u8, 0_u8, 0_u8, 255_u8] * 16
    south = [0_u8, 0_u8, 255_u8, 255_u8] * 16
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(8, 4, north + south))
    texture.mipmaps?.should be_false
    texture.with_mipmaps.mipmaps?.should be_true
    probe = Garnet::Graphics::DiffuseProbe3D.from_texture(texture, intensity: 0.5_f32) || fail("expected probe")
    probe.faces[2].red.should be_close(0.5_f32, 0.001_f32)
    probe.faces[3].blue.should be_close(0.5_f32, 0.001_f32)
  end
end
