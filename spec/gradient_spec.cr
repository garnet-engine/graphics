require "spec"
require "../src/garnet-graphics"

alias GradientGraphics = Garnet::Graphics

describe GradientGraphics::Gradient do
  it "copies stops and preserves ordered duplicate stops for hard transitions" do
    stops = [GradientGraphics::GradientStop.new(0, Garnet::Color::WHITE), GradientGraphics::GradientStop.new(0.5, Garnet::Color::WHITE), GradientGraphics::GradientStop.new(0.5, Garnet::Color::BLACK)]
    gradient = GradientGraphics::LinearGradient.new(0, 0, 10, 0, stops)
    stops.clear
    gradient.stops.size.should eq(3)
    gradient.stops.clear
    gradient.stops.size.should eq(3)
  end

  it "rejects invalid stops, geometry and paint transforms" do
    expect_raises(ArgumentError) { GradientGraphics::GradientStop.new(Float64::NAN, Garnet::Color::WHITE) }
    expect_raises(ArgumentError) { GradientGraphics::GradientStop.new(1.1, Garnet::Color::WHITE) }
    expect_raises(ArgumentError) { GradientGraphics::LinearGradient.new(0, 0, 0, 0, [] of GradientGraphics::GradientStop) }
    stops = [GradientGraphics::GradientStop.new(1, Garnet::Color::WHITE), GradientGraphics::GradientStop.new(0, Garnet::Color::WHITE)]
    expect_raises(ArgumentError) { GradientGraphics::LinearGradient.new(0, 0, 10, 0, stops) }
    expect_raises(ArgumentError) { GradientGraphics::RadialGradient.new(0, 0, -1, stops.reverse) }
    expect_raises(ArgumentError) { GradientGraphics::PaintTransform.new(a: Float32::INFINITY) }
  end
end

it "describes two-circle gradients with finite distinct circles and nonnegative radii" do
  stops = [GradientGraphics::GradientStop.new(0, Garnet::Color::BLACK), GradientGraphics::GradientStop.new(1, Garnet::Color::WHITE)]
  paint = GradientGraphics::TwoCircleGradient.new(5, 6, 2, 10, 12, 20, stops)
  paint.radius0.should eq(2)
  paint.x1.should eq(10)
  expect_raises(ArgumentError) { GradientGraphics::TwoCircleGradient.new(0, 0, -1, 0, 0, 2, stops) }
  expect_raises(ArgumentError) { GradientGraphics::TwoCircleGradient.new(0, 0, 1, 0, 0, 1, stops) }
end
