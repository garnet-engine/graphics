require "./shader_parameters"
require "./effects"
require "./lighting2d"

module Garnet::Graphics
  # A compiled custom 2D fragment shader (counterpart to `Fragment3D`).
  #
  # Write a Slang fragment stage that `import garnet.draw2d;` and optionally
  # binds its parameter block at `[[vk::binding(4, 0)]]`:
  #
  # ```slang
  # import garnet.draw2d;
  # struct WaveParams { float time; float amplitude; };
  # [[vk::binding(4, 0)]] ConstantBuffer<WaveParams> wave;
  # [shader("fragment")] float4 waveFragment(Varyings input) : SV_Target { ... }
  # ```
  #
  # Then wrap the generated entry with `Fragment2D.new(entry, WaveParams)` and
  # apply it via `CanvasShaderPass.new(fragment, params)`.
  #
  # `Fragment2D.custom` (or `CanvasShader2D#to_fragment`) also accepts
  # backend-specific shader sources directly when a Slang build is not used.
  class Fragment2D
    getter name : String
    getter metal : String
    getter metal_ios : String
    getter metal_function : String
    getter glsl : String
    getter essl : String
    getter hlsl : String
    getter parameter_size : Int32
    getter parameter_fields : Array(ShaderField)
    @spirv : Bytes

    def self.new(entry, parameters : P.class, *, metal : String? = nil, metal_ios : String? = nil,
                 glsl : String? = nil, essl : String? = nil, hlsl : String? = nil) forall P
      fields = P::FIELDS.map { |field| ShaderField.new(field.name, field.type, field.offset, field.count, field.attributes) }
      new(entry, P::SIZE, fields, metal: metal, metal_ios: metal_ios, glsl: glsl, essl: essl, hlsl: hlsl)
    end

    def self.new(entry, *, metal : String? = nil, metal_ios : String? = nil, glsl : String? = nil, essl : String? = nil,
                 hlsl : String? = nil)
      new(entry, 0, [] of ShaderField, metal: metal, metal_ios: metal_ios, glsl: glsl, essl: essl, hlsl: hlsl)
    end

    # Constructs a `Fragment2D` directly from backend source strings and/or SPIR-V.
    def self.custom(
      name : String,
      *,
      spirv : Bytes = Bytes.empty,
      metal : String = "",
      metal_ios : String = "",
      metal_function : String = "",
      glsl : String = "",
      essl : String = "",
      hlsl : String = "",
      parameter_size : Int32 = 0,
      parameter_fields : Array(ShaderField) = [] of ShaderField,
    ) : self
      allocate_custom(name, spirv, metal, metal_ios.empty? ? metal : metal_ios,
        metal_function.empty? ? name : metal_function, glsl, essl.empty? ? glsl : essl, hlsl,
        parameter_size, parameter_fields)
    end

    protected def self.validate_spirv(name : String, spirv : Bytes) : Nil
      return if spirv.empty?
      if spirv.size < 20 || spirv.size % 4 != 0 ||
         IO::ByteFormat::LittleEndian.decode(UInt32, spirv) != 0x07230203_u32
        raise ArgumentError.new("Invalid SPIR-V in #{name}")
      end
    end

    protected def self.allocate_custom(
      name : String,
      spirv : Bytes,
      metal : String,
      metal_ios : String,
      metal_function : String,
      glsl : String,
      essl : String,
      hlsl : String,
      parameter_size : Int32,
      parameter_fields : Array(ShaderField),
    ) : self
      raise ArgumentError.new("Fragment2D name must not be empty") if name.empty?
      unless parameter_size >= 0 && parameter_size % 16 == 0
        raise ArgumentError.new("Shader parameter size must be a multiple of 16")
      end
      validate_spirv(name, spirv)
      new(name, spirv.dup, metal, metal_ios, metal_function, glsl, essl, hlsl, parameter_size, parameter_fields)
    end

    protected def initialize(
      @name : String,
      @spirv : Bytes,
      @metal : String,
      @metal_ios : String,
      @metal_function : String,
      @glsl : String,
      @essl : String,
      @hlsl : String,
      @parameter_size : Int32,
      @parameter_fields : Array(ShaderField),
    )
    end

    protected def initialize(entry, @parameter_size : Int32, @parameter_fields : Array(ShaderField), *,
                             metal : String?, metal_ios : String?, glsl : String?, essl : String?, hlsl : String?)
      raise ArgumentError.new("#{entry.name} is a #{entry.stage} entry point, not a fragment one") unless entry.stage == :fragment
      spirv = entry.spirv
      raise ArgumentError.new("Invalid SPIR-V in #{entry.name}") if spirv.empty?
      Fragment2D.validate_spirv(entry.name, spirv)
      raise ArgumentError.new("Shader parameter size must be a multiple of 16") unless parameter_size >= 0 && parameter_size % 16 == 0
      @name = entry.name
      @spirv = spirv.dup
      @metal = metal || entry.metal
      @metal_ios = metal_ios || entry.metal_ios
      @metal_function = entry.metal_function
      @glsl = glsl || entry.glsl
      @essl = essl || entry.essl
      @hlsl = hlsl || (entry.responds_to?(:hlsl) ? entry.hlsl : "")
    end

    def spirv : Bytes
      @spirv.dup
    end

    def with_spirv(& : Bytes -> T) : T forall T
      yield @spirv
    end

    def parameter_field?(name : String) : ShaderField?
      @parameter_fields.find(&.name.==(name))
    end

    # Allocates a zero-initialized `ShaderParameters` matching this fragment's block.
    def parameters : ShaderParameters
      ShaderParameters.new(adopt: Bytes.new(@parameter_size))
    end
  end

  # Custom 2D shader effect backed by a `Fragment2D` (or `CanvasShader2D`) and
  # optional secondary/auxiliary textures bound to `maskImage` (slot 1) and
  # `auxImage` (slot 5). Can be attached directly to a `Material` or run as a
  # pass inside an `EffectChain`.
  class CanvasShaderPass < ImageEffect
    getter fragment : Fragment2D
    getter parameters : ShaderParameters?
    getter raw_parameters : Bytes?
    getter secondary : Texture?
    getter aux : Texture?

    def initialize(@fragment : Fragment2D, @parameters : ShaderParameters? = nil, *,
                   @secondary : Texture? = nil, @aux : Texture? = nil)
      @raw_parameters = nil
      if params = @parameters
        unless params.size == @fragment.parameter_size
          raise ArgumentError.new("CanvasShaderPass parameter size mismatch (expected #{@fragment.parameter_size}, got #{params.size})")
        end
      end
    end

    def initialize(shader : CanvasShader2D, *, @secondary : Texture? = nil, @aux : Texture? = nil)
      @fragment = shader.to_fragment
      @parameters = nil
      @raw_parameters = shader.pack_parameters
    end

    # Packed std140 bytes uploaded to `Draw2DUniforms::PARAMS_BINDING` (slot 4).
    def parameter_bytes : Bytes
      if raw = @raw_parameters
        return raw
      end
      if params = @parameters
        return params.bytes
      end
      @fragment.parameter_size > 0 ? Bytes.new(@fragment.parameter_size) : Bytes.empty
    end
  end

  # Distance field channel sampling mode for `MsdfTextEffect`.
  enum MsdfMode
    # Multi-channel RGB median (`median(r, g, b)`).
    Msdf = 0
    # Single-channel signed distance stored in alpha (`a`).
    Sdf = 1
    # Multi-channel RGB median for sharp fill + true SDF in alpha for smooth outlines/shadows.
    Mtsdf = 2
  end

  # Resolution-independent MSDF / SDF / MTSDF glyph rendering stage (`msdfTextFragment`
  # in `shaders/draw2d.slang`). Attach to a `Material` whose texture is an MSDF/MTSDF
  # glyph atlas (sampled with `Filter::Linear`).
  class MsdfTextEffect < ImageEffect
    getter px_range : Float32
    getter mode : MsdfMode
    getter outline_width : Float32
    getter outline_color : Garnet::Color
    getter shadow_offset : Garnet::Math::Vec2
    getter shadow_color : Garnet::Color
    getter shadow_softness : Float32

    def initialize(
      px_range : Number = 4_f32,
      *,
      @mode : MsdfMode = MsdfMode::Mtsdf,
      outline_width : Number = 0_f32,
      @outline_color : Garnet::Color = Garnet::Color::TRANSPARENT,
      @shadow_offset : Garnet::Math::Vec2 = Garnet::Math::Vec2.zero,
      @shadow_color : Garnet::Color = Garnet::Color::TRANSPARENT,
      shadow_softness : Number = 0.5_f32,
    )
      @px_range = px_range.to_f32
      @outline_width = outline_width.to_f32
      @shadow_softness = shadow_softness.to_f32
      raise ArgumentError.new("MsdfTextEffect px_range must be positive") unless @px_range.finite? && @px_range > 0_f32
      raise ArgumentError.new("MsdfTextEffect outline_width must be in 0..0.5") unless @outline_width.finite? && 0_f32 <= @outline_width <= 0.5_f32
      raise ArgumentError.new("MsdfTextEffect shadow_softness must be nonnegative") unless @shadow_softness.finite? && @shadow_softness >= 0_f32
    end
  end
end
