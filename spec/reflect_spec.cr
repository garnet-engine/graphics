require "spec"
require "../src/garnet-graphics"

@[Garnet::Reflect::Type(id: "spec.fill_brush")]
struct SpecFillBrush
  include Garnet::Reflect::Object

  @[Garnet::Reflect::Field]
  getter gradient : Garnet::Graphics::Gradient = Garnet::Graphics::LinearGradient.new(
    0_f32, 0_f32, 1_f32, 0_f32,
    [
      Garnet::Graphics::GradientStop.new(0_f32, Garnet::Color::BLACK),
      Garnet::Graphics::GradientStop.new(1_f32, Garnet::Color::WHITE),
    ]
  )

  def initialize(@gradient : Garnet::Graphics::Gradient)
  end
end

describe "Garnet::Graphics::Reflect" do
  it "round-trips LinearGradient, RadialGradient, and TwoCircleGradient through JSON and binary" do
    info = SpecFillBrush.reflect_type_info
    (info.field?("gradient") || raise "missing").kind.should eq(Garnet::Reflect::FieldKind::Gradient)

    stops = [
      Garnet::Graphics::GradientStop.new(0_f32, Garnet::Color.new(1_f32, 0_f32, 0_f32, 1_f32)),
      Garnet::Graphics::GradientStop.new(1_f32, Garnet::Color.new(0_f32, 0_f32, 1_f32, 0.5_f32)),
    ]

    gradients = [
      Garnet::Graphics::LinearGradient.new(0_f32, 0_f32, 100_f32, 50_f32, stops, Garnet::Graphics::GradientSpread::Repeat),
      Garnet::Graphics::RadialGradient.new(10_f32, 20_f32, 40_f32, stops, Garnet::Graphics::GradientSpread::Reflect),
      Garnet::Graphics::TwoCircleGradient.new(0_f32, 0_f32, 5_f32, 30_f32, 40_f32, 25_f32, stops),
    ] of Garnet::Graphics::Gradient

    gradients.each do |grad|
      brush = SpecFillBrush.new(grad)
      from_json = SpecFillBrush.reflect_from_json(brush.reflect_to_json)
      from_json.gradient.class.should eq(grad.class)
      from_json.gradient.spread.should eq(grad.spread)
      from_json.gradient.stops.size.should eq(2)

      writer = Garnet::Reflect::BinaryWriter.new
      brush.reflect_write_binary(writer)
      from_bin = SpecFillBrush.reflect_read_binary(Garnet::Reflect::BinaryReader.new(writer.to_slice))
      from_bin.gradient.class.should eq(grad.class)
      from_bin.gradient.stops.should eq(grad.stops)
    end
  end
end
