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
end
