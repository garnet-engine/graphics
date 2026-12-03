require "json"
require "./materials3d"

module Garnet::Graphics
  # Versioned PBR projected decal asset descriptor (`garnet-decal-v1`, `.decal.json`).
  #
  # Describes the textures and projection parameters for a scene-depth projected
  # box decal supporting Albedo+Alpha, Normal, packed ORM (R=AO, G=Roughness,
  # B=Metallic), separate AO and Emissive channels.
  struct DecalAsset
    SCHEMA = "garnet-decal-v1"

    getter name : String
    getter albedo : String?
    getter normal : String?
    getter orm : String?
    getter occlusion : String?
    getter emissive : String?
    getter size : Garnet::Math::Vec3
    getter tint : Garnet::Color
    getter opacity : Float32
    getter metallic : Float32
    getter roughness : Float32
    getter normal_scale : Float32
    getter occlusion_strength : Float32
    getter emission : Garnet::Color
    getter angle_cutoff : Float32
    getter angle_fade : Float32
    getter depth_fade : Float32
    getter edge_fade : Float32
    getter? orm_packed : Bool
    getter? unlit : Bool
    getter sort_order : Int32

    def initialize(*, @name : String = "",
                   @albedo : String? = nil, @normal : String? = nil, @orm : String? = nil,
                   @occlusion : String? = nil, @emissive : String? = nil,
                   @size : Garnet::Math::Vec3 = Garnet::Math::Vec3.new(1_f32, 1_f32, 1_f32),
                   @tint : Garnet::Color = Garnet::Color::WHITE,
                   opacity : Number = 1_f32,
                   metallic : Number = 0_f32,
                   roughness : Number = 0.8_f32,
                   normal_scale : Number = 1_f32,
                   occlusion_strength : Number = 1_f32,
                   @emission : Garnet::Color = Garnet::Color::BLACK,
                   angle_cutoff : Number = 0.25_f32,
                   angle_fade : Number = 0.2_f32,
                   depth_fade : Number = 0.15_f32,
                   edge_fade : Number = 0.05_f32,
                   @orm_packed : Bool = true,
                   @unlit : Bool = false,
                   @sort_order : Int32 = 0)
      @opacity = opacity.to_f32
      @metallic = metallic.to_f32
      @roughness = roughness.to_f32
      @normal_scale = normal_scale.to_f32
      @occlusion_strength = occlusion_strength.to_f32
      @angle_cutoff = angle_cutoff.to_f32
      @angle_fade = angle_fade.to_f32
      @depth_fade = depth_fade.to_f32
      @edge_fade = edge_fade.to_f32
      validate!
    end

    def validate! : Nil
      validate_size!
      validate_unit_range!("opacity", @opacity)
      validate_unit_range!("metallic", @metallic)
      validate_unit_range!("roughness", @roughness)
      validate_attenuation!
    end

    private def validate_size! : Nil
      valid = {@size.x, @size.y, @size.z}.all? { |dim| dim.finite? && dim > 0 }
      raise ArgumentError.new("Decal size must have positive finite dimensions") unless valid
    end

    private def validate_unit_range!(label : String, value : Float32) : Nil
      unless value.finite? && 0_f32 <= value <= 1_f32
        raise ArgumentError.new("Decal #{label} must be in 0..1")
      end
    end

    private def validate_attenuation! : Nil
      ok = @angle_cutoff.finite? && 0_f32 <= @angle_cutoff < 1_f32 &&
           @angle_fade.finite? && 0_f32 <= @angle_fade <= 1_f32 &&
           @depth_fade.finite? && 0_f32 <= @depth_fade <= 0.5_f32 &&
           @edge_fade.finite? && 0_f32 <= @edge_fade <= 0.5_f32
      raise ArgumentError.new("Decal attenuation parameters are out of range") unless ok
    end

    # Resolves texture IDs via *resolver* and returns a `Material3D` ready to
    # draw on `Mesh3D::UNIT_BOX` at *world_transform*.
    def to_material(world_transform : Garnet::Math::Mat4,
                    &resolver : String -> Texture?) : Material3D
      scaled = world_transform.scale(@size.x, @size.y, @size.z)
      Materials3D.projected_decal(scaled,
        albedo: @albedo.try { |path| resolver.call(path) },
        normal_map: @normal.try { |path| resolver.call(path) },
        orm_map: @orm.try { |path| resolver.call(path) },
        occlusion_map: @occlusion.try { |path| resolver.call(path) },
        emissive_map: @emissive.try { |path| resolver.call(path) },
        tint: @tint, opacity: @opacity, metallic: @metallic, roughness: @roughness,
        normal_scale: @normal_scale, occlusion_strength: @occlusion_strength,
        emission: @emission, angle_cutoff: @angle_cutoff, angle_fade: @angle_fade,
        depth_fade: @depth_fade, edge_fade: @edge_fade, orm_packed: @orm_packed, unlit: @unlit)
    end

    def to_json : String
      JSON.build(indent: 2) do |json|
        json.object do
          json.field "schema", SCHEMA
          json.field "version", 1
          json.field "name", @name unless @name.empty?
          json.field "albedo", @albedo if @albedo
          json.field "normal", @normal if @normal
          json.field "orm", @orm if @orm
          json.field "occlusion", @occlusion if @occlusion
          json.field "emissive", @emissive if @emissive
          json.field "size", [@size.x, @size.y, @size.z]
          json.field "tint", [@tint.red, @tint.green, @tint.blue, @tint.alpha]
          json.field "opacity", @opacity
          json.field "metallic", @metallic
          json.field "roughness", @roughness
          json.field "normal_scale", @normal_scale
          json.field "occlusion_strength", @occlusion_strength
          json.field "emission", [@emission.red, @emission.green, @emission.blue]
          json.field "angle_cutoff", @angle_cutoff
          json.field "angle_fade", @angle_fade
          json.field "depth_fade", @depth_fade
          json.field "edge_fade", @edge_fade
          json.field "orm_packed", @orm_packed
          json.field "unlit", @unlit
          json.field "sort_order", @sort_order
        end
      end
    end

    def self.from_json(text : String) : self
      data = JSON.parse(text).as_h? || raise ArgumentError.new("Decal descriptor must be a JSON object")
      schema = data["schema"]?.try(&.as_s?)
      if schema && schema != SCHEMA
        raise ArgumentError.new("Unsupported decal schema #{schema.inspect}; expected #{SCHEMA.inspect}")
      end
      new(
        name: data["name"]?.try(&.as_s?) || "",
        albedo: data["albedo"]?.try(&.as_s?),
        normal: data["normal"]?.try(&.as_s?),
        orm: data["orm"]?.try(&.as_s?),
        occlusion: data["occlusion"]?.try(&.as_s?),
        emissive: data["emissive"]?.try(&.as_s?),
        size: parse_vec3(data["size"]?, Garnet::Math::Vec3.new(1_f32, 1_f32, 1_f32)),
        tint: parse_color(data["tint"]?, Garnet::Color::WHITE),
        opacity: read_float(data, "opacity", 1_f32),
        metallic: read_float(data, "metallic", 0_f32),
        roughness: read_float(data, "roughness", 0.8_f32),
        normal_scale: read_float(data, "normal_scale", 1_f32),
        occlusion_strength: read_float(data, "occlusion_strength", 1_f32),
        emission: parse_color(data["emission"]?, Garnet::Color::BLACK),
        angle_cutoff: read_float(data, "angle_cutoff", 0.25_f32),
        angle_fade: read_float(data, "angle_fade", 0.2_f32),
        depth_fade: read_float(data, "depth_fade", 0.15_f32),
        edge_fade: read_float(data, "edge_fade", 0.05_f32),
        orm_packed: read_bool(data, "orm_packed", true),
        unlit: read_bool(data, "unlit", false),
        sort_order: data["sort_order"]?.try(&.as_i?) || 0
      )
    end

    private def self.read_float(data : Hash(String, JSON::Any), key : String, default : Float32) : Float32
      raw = data[key]?
      return default unless raw
      if val = raw.as_f?
        val.to_f32
      elsif val = raw.as_i?
        val.to_f32
      else
        raise ArgumentError.new("Expected numeric value for #{key}")
      end
    end

    private def self.read_bool(data : Hash(String, JSON::Any), key : String, default : Bool) : Bool
      raw = data[key]?
      return default unless raw
      bval = raw.as_bool?
      if !bval.nil?
        bval
      else
        raise ArgumentError.new("Expected boolean value for #{key}")
      end
    end

    private def self.parse_vec3(raw : JSON::Any?, default : Garnet::Math::Vec3) : Garnet::Math::Vec3
      return default unless raw
      arr = raw.as_a? || raise ArgumentError.new("Expected 3-element array for vector")
      raise ArgumentError.new("Expected 3-element array for vector") unless arr.size == 3
      Garnet::Math::Vec3.new(to_f32(arr[0]), to_f32(arr[1]), to_f32(arr[2]))
    end

    private def self.parse_color(raw : JSON::Any?, default : Garnet::Color) : Garnet::Color
      return default unless raw
      arr = raw.as_a? || raise ArgumentError.new("Expected RGB or RGBA array for color")
      unless arr.size == 3 || arr.size == 4
        raise ArgumentError.new("Expected 3 or 4 components for color")
      end
      alpha = arr.size == 4 ? to_f32(arr[3]) : 1_f32
      Garnet::Color.new(to_f32(arr[0]), to_f32(arr[1]), to_f32(arr[2]), alpha)
    end

    private def self.to_f32(value : JSON::Any) : Float32
      if num = value.as_f?
        num.to_f32
      elsif num = value.as_i?
        num.to_f32
      else
        raise ArgumentError.new("Expected numeric component")
      end
    end
  end
end
