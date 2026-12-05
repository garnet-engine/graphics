require "garnet-reflect"
require "./gradient"

module Garnet::Reflect
  module Codec
    def self.kind(type : Garnet::Graphics::Gradient.class) : FieldKind
      FieldKind::Gradient
    end

    def self.kind(type : Garnet::Graphics::LinearGradient.class) : FieldKind
      FieldKind::Gradient
    end

    def self.kind(type : Garnet::Graphics::RadialGradient.class) : FieldKind
      FieldKind::Gradient
    end

    def self.kind(type : Garnet::Graphics::TwoCircleGradient.class) : FieldKind
      FieldKind::Gradient
    end

    def self.write_binary(writer : BinaryWriter, value : Garnet::Graphics::Gradient, quant : Quantization? = nil) : Nil
      case value
      when Garnet::Graphics::LinearGradient
        writer.write_u8(0_u8)
        writer.write_f32(value.x0)
        writer.write_f32(value.y0)
        writer.write_f32(value.x1)
        writer.write_f32(value.y1)
      when Garnet::Graphics::RadialGradient
        writer.write_u8(1_u8)
        writer.write_f32(value.x)
        writer.write_f32(value.y)
        writer.write_f32(value.radius)
      when Garnet::Graphics::TwoCircleGradient
        writer.write_u8(2_u8)
        writer.write_f32(value.x0)
        writer.write_f32(value.y0)
        writer.write_f32(value.radius0)
        writer.write_f32(value.x1)
        writer.write_f32(value.y1)
        writer.write_f32(value.radius1)
      else
        raise Error.new("Unsupported Gradient subclass #{value.class}", code: "invalid_variant")
      end
      writer.write_u8(value.spread.value.to_u8)
      writer.write_u8(value.interpolation.value.to_u8)
      t = value.transform
      {t.a, t.b, t.c, t.d, t.e, t.f}.each { |coeff| writer.write_f32(coeff) }
      stops = value.stops
      writer.write_varuint(stops.size.to_u64)
      stops.each do |stop|
        writer.write_f32(stop.offset)
        write_binary(writer, stop.color)
      end
    end

    def self.read_binary(reader : BinaryReader, type : Garnet::Graphics::Gradient.class, quant : Quantization? = nil) : Garnet::Graphics::Gradient
      tag = reader.read_u8
      coords = case tag
               when 0_u8 then {reader.read_f32, reader.read_f32, reader.read_f32, reader.read_f32, 0_f32, 0_f32}
               when 1_u8 then {reader.read_f32, reader.read_f32, reader.read_f32, 0_f32, 0_f32, 0_f32}
               when 2_u8 then {reader.read_f32, reader.read_f32, reader.read_f32, reader.read_f32, reader.read_f32, reader.read_f32}
               else           raise Error.new("Unknown Gradient binary tag #{tag}", code: "invalid_variant")
               end
      spread = Garnet::Graphics::GradientSpread.from_value(reader.read_u8.to_i32)
      interp = Garnet::Graphics::GradientInterpolation.from_value(reader.read_u8.to_i32)
      transform = Garnet::Graphics::PaintTransform.new(
        reader.read_f32, reader.read_f32, reader.read_f32,
        reader.read_f32, reader.read_f32, reader.read_f32
      )
      stop_count = reader.read_varuint.to_i32
      stops = Array(Garnet::Graphics::GradientStop).new(stop_count) do
        Garnet::Graphics::GradientStop.new(reader.read_f32, read_binary(reader, Garnet::Color))
      end
      case tag
      when 0_u8
        Garnet::Graphics::LinearGradient.new(coords[0], coords[1], coords[2], coords[3], stops, spread, transform, interp)
      when 1_u8
        Garnet::Graphics::RadialGradient.new(coords[0], coords[1], coords[2], stops, spread, transform, interp)
      else
        Garnet::Graphics::TwoCircleGradient.new(coords[0], coords[1], coords[2], coords[3], coords[4], coords[5], stops, spread, transform, interp)
      end
    end

    def self.write_json(builder : JSON::Builder, value : Garnet::Graphics::Gradient) : Nil
      builder.object do
        case value
        when Garnet::Graphics::LinearGradient
          builder.field("kind", "linear")
          builder.field("x0", value.x0)
          builder.field("y0", value.y0)
          builder.field("x1", value.x1)
          builder.field("y1", value.y1)
        when Garnet::Graphics::RadialGradient
          builder.field("kind", "radial")
          builder.field("x", value.x)
          builder.field("y", value.y)
          builder.field("radius", value.radius)
        when Garnet::Graphics::TwoCircleGradient
          builder.field("kind", "two_circle")
          builder.field("x0", value.x0)
          builder.field("y0", value.y0)
          builder.field("radius0", value.radius0)
          builder.field("x1", value.x1)
          builder.field("y1", value.y1)
          builder.field("radius1", value.radius1)
        else
          raise Error.new("Unsupported Gradient subclass #{value.class}", code: "invalid_variant")
        end
        builder.field("spread", value.spread.to_s.underscore)
        builder.field("interpolation", value.interpolation.to_s.underscore)
        t = value.transform
        builder.field("transform") do
          builder.array do
            {t.a, t.b, t.c, t.d, t.e, t.f}.each { |coeff| builder.number(coeff) }
          end
        end
        builder.field("stops") do
          builder.array do
            value.stops.each do |stop|
              builder.object do
                builder.field("offset", stop.offset)
                builder.field("color") { write_json(builder, stop.color) }
              end
            end
          end
        end
      end
    end

    def self.read_json(parser : JSON::PullParser, type : Garnet::Graphics::Gradient.class) : Garnet::Graphics::Gradient
      kind = "linear"
      nums = {} of String => Float32
      spread = Garnet::Graphics::GradientSpread::Pad
      interp = Garnet::Graphics::GradientInterpolation::PremultipliedLinear
      transform = Garnet::Graphics::PaintTransform.new
      stops = [] of Garnet::Graphics::GradientStop

      parser.read_object do |key|
        case key
        when "kind"          then kind = parser.read_string
        when "spread"        then spread = read_json(parser, Garnet::Graphics::GradientSpread)
        when "interpolation" then interp = read_json(parser, Garnet::Graphics::GradientInterpolation)
        when "transform"     then transform = read_paint_transform(parser)
        when "stops"         then parser.read_array { stops << read_gradient_stop(parser) }
        when "x0", "x"       then nums["x0"] = read_json(parser, Float32)
        when "y0", "y"       then nums["y0"] = read_json(parser, Float32)
        when "x1", "y1", "radius", "radius0", "radius1"
          nums[key] = read_json(parser, Float32)
        else
          parser.skip
        end
      end

      build_gradient(
        kind,
        nums.fetch("x0", 0_f32), nums.fetch("y0", 0_f32),
        nums.fetch("x1", 0_f32), nums.fetch("y1", 0_f32),
        nums.fetch("radius", 0_f32), nums.fetch("radius0", 0_f32), nums.fetch("radius1", 0_f32),
        stops, spread, transform, interp
      )
    end

    private def self.read_paint_transform(parser : JSON::PullParser) : Garnet::Graphics::PaintTransform
      coeffs = StaticArray[1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32]
      idx = 0
      parser.read_array do
        val = read_json(parser, Float32)
        coeffs[idx] = val if idx < 6
        idx += 1
      end
      Garnet::Graphics::PaintTransform.new(coeffs[0], coeffs[1], coeffs[2], coeffs[3], coeffs[4], coeffs[5])
    end

    private def self.read_gradient_stop(parser : JSON::PullParser) : Garnet::Graphics::GradientStop
      offset = 0_f32
      color = Garnet::Color::WHITE
      parser.read_object do |key|
        case key
        when "offset" then offset = read_json(parser, Float32)
        when "color"  then color = read_json(parser, Garnet::Color)
        else               parser.skip
        end
      end
      Garnet::Graphics::GradientStop.new(offset, color)
    end

    private def self.build_gradient(
      kind : String,
      x0 : Float32,
      y0 : Float32,
      x1 : Float32,
      y1 : Float32,
      radius : Float32,
      radius0 : Float32,
      radius1 : Float32,
      stops : Array(Garnet::Graphics::GradientStop),
      spread : Garnet::Graphics::GradientSpread,
      transform : Garnet::Graphics::PaintTransform,
      interp : Garnet::Graphics::GradientInterpolation,
    ) : Garnet::Graphics::Gradient
      case kind
      when "linear"
        Garnet::Graphics::LinearGradient.new(x0, y0, x1, y1, stops, spread, transform, interp)
      when "radial"
        Garnet::Graphics::RadialGradient.new(x0, y0, radius, stops, spread, transform, interp)
      when "two_circle"
        Garnet::Graphics::TwoCircleGradient.new(x0, y0, radius0, x1, y1, radius1, stops, spread, transform, interp)
      else
        raise Error.new("Unknown Gradient kind #{kind.inspect}", code: "invalid_variant")
      end
    end
  end
end
