require "./draw"
require "./shader_complexity3d"

module Garnet::Graphics
  enum Alpha3D
    Opaque
    Cutout
    Blend
    Additive
    Multiply

    # True for alpha modes drawn in the translucent phase without opaque shadow casting.
    def translucent? : Bool
      blend? || additive? || multiply?
    end
  end

  enum Wrap3D
    Clamp
    Repeat
    Mirror
  end

  # How a 3D material samples a texture.
  #
  # *filter* sets both the minification (*min*) and magnification (*mag*)
  # filters unless they are given. *mip* blends between mip levels of a
  # texture created with `mipmaps: true`; on a texture without mip levels it
  # samples the full-size level. *anisotropy* (1..16) is clamped to the
  # device maximum. *lod_bias*, *min_lod* and *max_lod* shift and clamp the
  # sampled mip level.
  #
  # ```
  # atlas = Graphics::Texture.new(image, mipmaps: true)
  # material = Graphics::Material3D.new(texture: atlas, sampler: Graphics::Sampler3D.trilinear(anisotropy: 8))
  # ```
  struct Sampler3D
    # Upper `max_lod` that leaves every mip level reachable.
    MAX_LOD = 1000_f32

    getter min : Filter, mag : Filter, mip : MipFilter
    getter wrap_u : Wrap3D, wrap_v : Wrap3D
    getter anisotropy : Int32
    getter lod_bias : Float32, min_lod : Float32, max_lod : Float32

    def initialize(filter : Filter = Filter::Linear, @wrap_u = Wrap3D::Clamp, @wrap_v = Wrap3D::Clamp, *,
                   min : Filter? = nil, mag : Filter? = nil, @mip = MipFilter::None, @anisotropy = 1,
                   lod_bias : Number = 0_f32, min_lod : Number = 0_f32, max_lod : Number = MAX_LOD)
      @min = min || filter
      @mag = mag || filter
      @lod_bias, @min_lod, @max_lod = lod_bias.to_f32, min_lod.to_f32, max_lod.to_f32
      Graphics.check_anisotropy(anisotropy)
      unless @lod_bias.finite? && @min_lod.finite? && @max_lod.finite? && 0 <= @min_lod <= @max_lod
        raise ArgumentError.new("Expected finite LOD values with 0 <= min_lod <= max_lod")
      end
    end

    # Linear minification and magnification, blended between mip levels.
    def self.trilinear(wrap_u : Wrap3D = Wrap3D::Clamp, wrap_v : Wrap3D = Wrap3D::Clamp, *,
                       anisotropy : Int32 = 1, lod_bias : Number = 0_f32) : self
      new(Filter::Linear, wrap_u, wrap_v, mip: MipFilter::Linear, anisotropy: anisotropy, lod_bias: lod_bias)
    end

    # The magnification filter; kept for code written before `min`/`mag`.
    def filter : Filter
      mag
    end

    # True when sampling reads mip levels below the full-size one.
    def mipmapped? : Bool
      !mip.none?
    end

    # This sampler as used on a texture with *levels* mip levels: without
    # levels to blend it samples only the full-size level.
    def for_levels(levels : Int32) : self
      return self if levels > 1 || mip.none?
      self.class.new(mag, wrap_u, wrap_v, min: min, mag: mag, anisotropy: anisotropy)
    end
  end

  # A fragment program for 3D meshes, compiled from a Slang fragment entry
  # point that imports `garnet.mesh3d` (or `garnet.lighting`). Every renderer
  # pairs it with the shared `Shaders::Mesh3D::MESH3D_VERTEX` stage.
  #
  # Build one from a module that `garnet shaders build` generated, with the
  # program's parameter struct when it declares one at binding 9:
  #
  # ```slang
  # import garnet.lighting;
  # struct GlowParameters { [Color] float3 color; [Range(0, 4)] float strength; };
  # [[vk::binding(9, 0)]] ConstantBuffer<GlowParameters> parameters;
  # [shader("fragment")] float4 glowFragment(Varyings input) : SV_Target { ... }
  # ```
  #
  # ```
  # GLOW = Graphics::Fragment3D.new(Shaders::Glow::GLOW_FRAGMENT, Shaders::Glow::GlowParameters)
  # ```
  #
  # *metal*, *metal_ios*, *glsl*, *essl* and *hlsl* replace one backend's
  # generated source by hand-written code, for language-specific features. A
  # replacement keeps the generated interface: the same entry point name
  # (`metal_function` for Metal, `main` for HLSL), varyings, bindings and
  # blocks; start from the generated file. HLSL must also keep the generated
  # input signature, which declares every varying so Direct3D links it to
  # `mesh3dVertex`.
  class Fragment3D
    # Shader reserves binding 6 (emissiveMap) for the opaque scene.
    getter? reads_scene_color : Bool
    getter? reads_scene_depth : Bool
    # The entry point name, which Vulkan pipelines select in `#spirv`.
    getter name : String
    getter metal : String, metal_ios : String, metal_function : String
    getter glsl : String, essl : String
    # HLSL shader model 5.1 for Direct3D 12, empty for modules generated
    # before HLSL output existed (rebuild them with `garnet shaders build`).
    getter hlsl : String
    # Bytes of the parameter block at binding 9, or 0 without one.
    getter parameter_size : Int32
    getter parameter_fields : Array(ShaderField)
    @spirv : Bytes
    @complexity : ShaderComplexity3D::Counter

    def self.new(entry, parameters : P.class, *, metal : String? = nil, metal_ios : String? = nil,
                 glsl : String? = nil, essl : String? = nil, hlsl : String? = nil, reads_scene_color : Bool = false, reads_scene_depth : Bool = false) forall P
      fields = P::FIELDS.map { |field| ShaderField.new(field.name, field.type, field.offset, field.count, field.attributes) }
      new(entry, P::SIZE, fields, metal: metal, metal_ios: metal_ios, glsl: glsl, essl: essl, hlsl: hlsl, reads_scene_color: reads_scene_color, reads_scene_depth: reads_scene_depth)
    end

    def self.new(entry, *, metal : String? = nil, metal_ios : String? = nil, glsl : String? = nil, essl : String? = nil,
                 hlsl : String? = nil, reads_scene_color : Bool = false, reads_scene_depth : Bool = false)
      new(entry, 0, [] of ShaderField, metal: metal, metal_ios: metal_ios, glsl: glsl, essl: essl, hlsl: hlsl, reads_scene_color: reads_scene_color, reads_scene_depth: reads_scene_depth)
    end

    protected def initialize(entry, @parameter_size : Int32, @parameter_fields : Array(ShaderField), *,
                             metal : String?, metal_ios : String?, glsl : String?, essl : String?, hlsl : String?, @reads_scene_color : Bool = false, @reads_scene_depth : Bool = false)
      raise ArgumentError.new("#{entry.name} is a #{entry.stage} entry point, not a fragment one") unless entry.stage == :fragment
      spirv = entry.spirv
      if spirv.size < 20 || spirv.size % 4 != 0 || IO::ByteFormat::LittleEndian.decode(UInt32, spirv) != 0x07230203_u32
        raise ArgumentError.new("Invalid SPIR-V in #{entry.name}")
      end
      raise ArgumentError.new("Shader parameter size must be a multiple of 16") unless parameter_size >= 0 && parameter_size % 16 == 0
      @name = entry.name
      @spirv = spirv.dup
      @complexity = ShaderComplexity3D::Counter.new(@name, @spirv)
      @metal = metal || entry.metal
      @metal_ios = metal_ios || entry.metal_ios
      @metal_function = entry.metal_function
      @glsl = glsl || entry.glsl
      @essl = essl || entry.essl
      @hlsl = hlsl || (entry.responds_to?(:hlsl) ? entry.hlsl : "")
    end

    # Static instruction count for this entry in the embedded SPIR-V.
    def instruction_count : Int32?
      @complexity.count
    end

    def spirv : Bytes
      @spirv.dup
    end

    # Calls the block with the SPIR-V words without copying them; the block must not keep or change them.
    def with_spirv(& : Bytes -> T) : T forall T
      yield @spirv
    end

    # The field named *name*, or nil.
    def parameter_field?(name : String) : ShaderField?
      parameter_fields.find(&.name.==(name))
    end

    # Zeroed parameters for this program, or nil when it takes none.
    def default_parameters : ShaderParameters?
      ShaderParameters.zeroed(parameter_size) if parameter_size > 0
    end
  end

  # A custom vertex program for 3D meshes, compiled from a Slang vertex entry
  # point that imports `garnet.mesh3d` and outputs `Varyings`. Pairs with either
  # the built-in `mesh3dFragment` or a custom `Fragment3D` on `Material3D#vertex`.
  class Vertex3D
    getter name : String
    getter metal : String, metal_ios : String, metal_function : String
    getter glsl : String, essl : String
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

    protected def initialize(entry, @parameter_size : Int32, @parameter_fields : Array(ShaderField), *,
                             metal : String?, metal_ios : String?, glsl : String?, essl : String?, hlsl : String?)
      raise ArgumentError.new("#{entry.name} is a #{entry.stage} entry point, not a vertex one") unless entry.stage == :vertex
      spirv = entry.spirv
      if spirv.size < 20 || spirv.size % 4 != 0 || IO::ByteFormat::LittleEndian.decode(UInt32, spirv) != 0x07230203_u32
        raise ArgumentError.new("Invalid SPIR-V in #{entry.name}")
      end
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
      parameter_fields.find(&.name.==(name))
    end

    def default_parameters : ShaderParameters?
      ShaderParameters.zeroed(parameter_size) if parameter_size > 0
    end
  end

  # One blend-shape / morph target delta stream attached to a `Mesh3D` for
  # GPU or CPU morph deformation.
  struct MorphTarget3D
    getter position_deltas : Stream(Float32)
    getter normal_deltas : Stream(Float32)?

    def initialize(@position_deltas : Stream(Float32), @normal_deltas : Stream(Float32)? = nil)
      unless @position_deltas.size > 0 && @position_deltas.size % 3 == 0 && @position_deltas.all?(&.finite?)
        raise ArgumentError.new("MorphTarget3D requires finite XYZ position deltas")
      end
      if nd = @normal_deltas
        unless nd.size == @position_deltas.size && nd.all?(&.finite?)
          raise ArgumentError.new("MorphTarget3D normal deltas must match position deltas")
        end
      end
    end

    def vertex_count : Int32
      @position_deltas.size // 3
    end
  end

  # A texture a `PhysicalMaterial3D` samples, with its sampler and the mesh
  # UV set (0-3, see `Mesh3D#uv_set`) it reads. A lightmap-style occlusion
  # map uses `uv_set: 1`; a mesh without that set falls back to set 0.
  struct MaterialMap3D
    getter texture : Texture
    getter sampler : Sampler3D
    getter uv_set : Int32

    def initialize(@texture, @sampler = Sampler3D.new, *, @uv_set = 0)
      Material3D.check_uv_set(uv_set)
    end
  end

  # Baked diffuse lighting for a `Material3D`: a linear (usually
  # `TextureFormat::RGBA16F`) texture of irradiance that replaces the
  # frame's ambient light and diffuse probe for the surface, sampled from
  # the mesh's UV set *uv_set* (1, `TEXCOORD_1`, by default; a mesh without
  # it falls back to set 0).
  #
  # Several instances usually share one lightmap atlas: *scale_offset*
  # (scale u, scale v, offset u, offset v) maps the mesh's lightmap UVs to
  # this instance's rectangle. *intensity* scales the baked light. Real-time
  # lights still add their direct light, so bake with
  # `LightmapSettings#direct?` off for lights that stay in the scene, or
  # leave those lights out of the frame. `LightmapBaker.bake_instances`
  # packs the atlas and returns a `Lightmap3D` per instance.
  struct Lightmap3D
    getter texture : Texture
    getter sampler : Sampler3D
    getter uv_set : Int32
    getter scale_offset : StaticArray(Float32, 4)
    getter intensity : Float32

    def initialize(@texture, @sampler = Sampler3D.new, *, @uv_set = 1,
                   scale_offset : Indexable(Number) = {1, 1, 0, 0}, intensity : Number = 1)
      Material3D.check_uv_set(uv_set)
      raise ArgumentError.new("Expected four lightmap scale and offset values") unless scale_offset.size == 4
      @scale_offset = StaticArray(Float32, 4).new { |index| scale_offset[index].to_f32 }
      @intensity = intensity.to_f32
      unless @scale_offset.all?(&.finite?) && @intensity.finite? && @intensity >= 0
        raise ArgumentError.new("Expected finite lightmap scale, offset and a nonnegative intensity")
      end
      raise ArgumentError.new("Lightmaps must use a linear color space") unless texture.resource.info.color_space.linear?
    end
  end

  # Sparse overrides for the four secondary samplers in garnet.mesh3d.
  # A custom fragment may sample arbitrary color or data at these bindings.
  # Keep them separate so switching back to built-in lighting always uses
  # the validated PBR maps. Slot 0 remains Material3D#texture.
  class ShaderMaps3D
    getter slot3 : MaterialMap3D?, slot4 : MaterialMap3D?, slot5 : MaterialMap3D?, slot6 : MaterialMap3D?

    def initialize(*, @slot3 = nil, @slot4 = nil, @slot5 = nil, @slot6 = nil)
    end

    def_equals_and_hash @slot3, @slot4, @slot5, @slot6
  end

  struct PhysicalMaterial3D
    getter shader_maps : ShaderMaps3D?
    getter metallic : Float32, roughness : Float32, emission : Garnet::Color

    getter metallic_roughness_map : MaterialMap3D?, normal_map : MaterialMap3D?,
      occlusion_map : MaterialMap3D?, emissive_map : MaterialMap3D?
    getter normal_scale : Float32, occlusion_strength : Float32

    def initialize(metallic : Number = 0_f32, roughness : Number = 0.5_f32, @emission = Garnet::Color::BLACK, *,
                   @metallic_roughness_map = nil, @normal_map = nil, @occlusion_map = nil,
                   @emissive_map = nil, normal_scale : Number = 1_f32, occlusion_strength : Number = 1_f32,
                   @shader_maps = nil)
      metallic, roughness = metallic.to_f32, roughness.to_f32
      normal_scale, occlusion_strength = normal_scale.to_f32, occlusion_strength.to_f32
      @metallic, @roughness, @normal_scale, @occlusion_strength = metallic, roughness, normal_scale, occlusion_strength
      unless normal_scale.finite? && 0 <= occlusion_strength <= 1
        raise ArgumentError.new("Invalid normal scale or occlusion strength")
      end
      {metallic_roughness_map, normal_map, occlusion_map}.each do |map|
        if map && !map.texture.resource.info.color_space.linear?
          raise ArgumentError.new("Physical data maps must use a linear color space")
        end
      end
      unless 0 <= metallic <= 1 && 0 <= roughness <= 1 &&
             {emission.red, emission.green, emission.blue}.all? { |channel| channel.finite? && channel >= 0 }
        raise ArgumentError.new("Expected metallic and roughness in 0..1 and finite nonnegative emission")
      end
    end
  end

  # How a 3D draw looks. A positive *outline_pixels* turns the draw into an
  # outline shell: the vertex stage pushes each vertex out across the screen,
  # along its projected normal, by that many render-target pixels (times the
  # frame's `Frame3D#outline_scale`), whatever its distance. The width stays
  # constant on screen instead of shrinking with distance. A positive
  # *outline_distance* keeps that width only up to that view distance, then
  # thins it in proportion like a world-space line, so far, small objects
  # aren't swamped by their outline.
  #
  # Build the shell as an inverted hull: the surface's own positions with
  # reversed winding, normals averaged across coincident vertices (so hard
  # edges don't split) and an unlit single-sided material. The length of each
  # object-space normal scales that vertex's width, so 0.5 draws a half-width
  # line and a zero normal none. Meshes without normals are not pushed out.
  #
  # ```
  # ink = Graphics::Material3D.new(tint: Color.hex("#1a1014"), unlit: true, double_sided: false,
  #   outline_pixels: 2, outline_distance: 30)
  # ```
  class Material3D
    EMPTY_MAPS = Tuple(MaterialMap3D?, MaterialMap3D?, MaterialMap3D?, MaterialMap3D?).new(nil, nil, nil, nil)
    getter tint : Garnet::Color
    getter texture : Texture?
    getter region : TextureRegion?
    getter sampler : Sampler3D
    getter alpha : Alpha3D
    getter cutoff : Float32
    getter? unlit : Bool, double_sided : Bool, casts_shadow : Bool
    getter program : Fragment3D?
    # Optional custom vertex shader replacing `mesh3dVertex`.
    getter vertex : Vertex3D?
    getter physical : PhysicalMaterial3D?
    # The values of *program*'s parameter block; nil when it declares none.
    getter parameters : ShaderParameters?
    # Screen-space outline width in render-target pixels; 0 draws the mesh as is.
    getter outline_pixels : Float32
    # View distance beyond which the outline thins with distance; 0 never thins.
    getter outline_distance : Float32
    # World-space fade distance for soft depth-feathered blended draws; 0 disables built-in feathering.
    getter soft_depth : Float32
    # Whether this translucent draw binds the opaque scene depth texture for custom shaders or soft feathering.
    @reads_scene_depth : Bool

    def reads_scene_depth? : Bool
      @reads_scene_depth || @program.try(&.reads_scene_depth?) || false
    end

    # Whether this material writes to the depth buffer. Defaults to `!alpha.translucent?`.
    getter? depth_write : Bool
    # Whether `Renderer` automatically injects the frame's planar reflection texture into this material's base texture.
    getter? receives_planar_reflection : Bool
    # The mesh UV set (0-3, see `Mesh3D#uv_set`) the base texture samples.
    # A mesh without that set falls back to set 0.
    getter uv_set : Int32
    # Baked diffuse light replacing ambient and probe light; see `Lightmap3D`.
    getter lightmap : Lightmap3D?
    @cached_hash : UInt64 = 0_u64

    def initialize(@tint = Garnet::Color::WHITE, @texture = nil, @sampler = Sampler3D.new,
                   @alpha = Alpha3D::Opaque, cutoff : Number = 0.5_f32, @unlit = false, @double_sided = true,
                   @region = nil, @program = nil, @parameters = nil,
                   @casts_shadow = true, @physical = nil, outline_pixels : Number = 0_f32,
                   outline_distance : Number = 0_f32, soft_depth : Number = 0_f32,
                   reads_scene_depth : Bool = false, depth_write : Bool? = nil,
                   @receives_planar_reflection = false, @uv_set = 0, @lightmap = nil,
                   @vertex : Vertex3D? = nil)
      Material3D.check_uv_set(uv_set)
      cutoff = cutoff.to_f32
      @cutoff = cutoff
      @outline_pixels = outline_pixels.to_f32
      @outline_distance = outline_distance.to_f32
      @soft_depth = soft_depth.to_f32
      @reads_scene_depth = reads_scene_depth || @soft_depth > 0
      @depth_write = depth_write.nil? ? !@alpha.translucent? : depth_write
      unless @outline_pixels.finite? && @outline_pixels >= 0 && @outline_distance.finite? && @outline_distance >= 0
        raise ArgumentError.new("Expected a finite nonnegative 3D outline width and distance")
      end
      unless @soft_depth.finite? && @soft_depth >= 0
        raise ArgumentError.new("Expected a finite nonnegative soft depth fade distance")
      end
      if reads_scene_depth? && !@alpha.translucent?
        raise ArgumentError.new("Scene depth sampling requires a translucent Alpha3D mode")
      end
      unless {tint.red, tint.green, tint.blue, tint.alpha, cutoff}.all?(&.finite?) &&
             0 <= tint.alpha <= 1 && 0 <= cutoff <= 1
        raise ArgumentError.new("Expected finite 3D material values and alpha and cutoff in 0..1")
      end
      check_parameters
      @texture ||= region.try(&.texture)
      if atlas = region
        raise ArgumentError.new("3D region must refer to the material's texture") unless @texture.not_nil!.resource.same?(atlas.texture.resource)
      end
      @cached_hash = compute_hash
    end

    # Unknown custom programs have no count, even when the debug renderer
    # substitutes the stock program to draw them.
    def fragment_instructions : Int32?
      if custom = @program
        custom.instruction_count
      else
        ShaderComplexity3D.standard
      end
    end

    protected getter cached_hash : UInt64

    def clone : self
      self
    end

    def hash(hasher)
      @cached_hash.hash(hasher)
    end

    def ==(other : self) : Bool
      return true if same?(other)
      return false unless @cached_hash == other.cached_hash
      @tint == other.tint &&
        @texture == other.texture &&
        @region == other.region &&
        @sampler == other.sampler &&
        @alpha == other.alpha &&
        @cutoff == other.cutoff &&
        @unlit == other.unlit? &&
        @double_sided == other.double_sided? &&
        @casts_shadow == other.casts_shadow? &&
        @program == other.program &&
        @vertex == other.vertex &&
        @physical == other.physical &&
        @parameters == other.parameters &&
        @outline_pixels == other.outline_pixels &&
        @outline_distance == other.outline_distance &&
        @soft_depth == other.soft_depth &&
        @reads_scene_depth == other.@reads_scene_depth &&
        @depth_write == other.depth_write? &&
        @receives_planar_reflection == other.receives_planar_reflection? &&
        @uv_set == other.uv_set &&
        @lightmap == other.lightmap
    end

    private def compute_hash : UInt64
      hasher = Crystal::Hasher.new
      hasher = @tint.hash(hasher)
      hasher = @texture.hash(hasher)
      hasher = @region.hash(hasher)
      hasher = @sampler.hash(hasher)
      hasher = @alpha.hash(hasher)
      hasher = @cutoff.hash(hasher)
      hasher = @unlit.hash(hasher)
      hasher = @double_sided.hash(hasher)
      hasher = @casts_shadow.hash(hasher)
      hasher = @program.hash(hasher)
      hasher = @vertex.hash(hasher)
      hasher = @physical.hash(hasher)
      hasher = @parameters.hash(hasher)
      hasher = @outline_pixels.hash(hasher)
      hasher = @outline_distance.hash(hasher)
      hasher = @soft_depth.hash(hasher)
      hasher = @reads_scene_depth.hash(hasher)
      hasher = @depth_write.hash(hasher)
      hasher = @receives_planar_reflection.hash(hasher)
      hasher = @uv_set.hash(hasher)
      hasher = @lightmap.hash(hasher)
      hasher.result
    end

    # :nodoc:
    def self.check_uv_set(set : Int32) : Nil
      unless 0 <= set < Mesh3D::MAX_UV_SETS
        raise ArgumentError.new("Expected a UV set in 0...#{Mesh3D::MAX_UV_SETS}, not #{set}")
      end
    end

    # The UV set each physical map samples (metallic-roughness, normal,
    # occlusion, emissive); 0 for absent maps.
    def physical_uv_sets : StaticArray(Float32, 4)
      maps = physical_maps
      StaticArray(Float32, 4).new { |index| (maps[index].try(&.uv_set) || 0).to_f32 }
    end

    private def check_parameters : Nil
      size = program.try(&.parameter_size) || 0
      size = vertex.try(&.parameter_size) || 0 if size == 0
      if values = parameters
        raise ArgumentError.new("Shader parameters need a program that declares them") if size == 0
        owner_name = (program.try(&.parameter_size).try { |s| s > 0 ? program.not_nil!.name : nil }) || vertex.not_nil!.name
        raise ArgumentError.new("#{owner_name} takes #{size} bytes of parameters, not #{values.size}") unless values.size == size
      elsif size > 0
        @parameters = program.try(&.default_parameters) || vertex.try(&.default_parameters)
      end
    end

    def reads_scene_color? : Bool
      @program.try(&.reads_scene_color?) || false
    end

    # Only the transient color draw sees this override. Keep all ordinary
    # PBR inputs for debug views and any later switch to the stock shader.
    def with_scene_color(snapshot : MaterialMap3D) : self
      return self unless reads_scene_color?
      style = physical || PhysicalMaterial3D.new
      maps = style.shader_maps
      bound = ShaderMaps3D.new(slot3: maps.try(&.slot3), slot4: maps.try(&.slot4), slot5: maps.try(&.slot5), slot6: snapshot)
      updated = PhysicalMaterial3D.new(style.metallic, style.roughness, style.emission,
        metallic_roughness_map: style.metallic_roughness_map, normal_map: style.normal_map,
        occlusion_map: style.occlusion_map, emissive_map: style.emissive_map, normal_scale: style.normal_scale,
        occlusion_strength: style.occlusion_strength, shader_maps: bound)
      self.class.new(tint, texture, sampler, alpha, cutoff, unlit?, double_sided?, region: region, program: program,
        parameters: parameters, casts_shadow: casts_shadow?, physical: updated, outline_pixels: outline_pixels,
        outline_distance: outline_distance, soft_depth: soft_depth, reads_scene_depth: @reads_scene_depth,
        depth_write: depth_write?, receives_planar_reflection: receives_planar_reflection?, uv_set: uv_set,
        lightmap: lightmap, vertex: vertex)
    end

    def with_texture(texture : Texture) : self
      self.class.new(tint, texture, sampler, alpha, cutoff, unlit?, double_sided?, program: program, parameters: parameters,
        casts_shadow: casts_shadow?, physical: physical, outline_pixels: outline_pixels,
        outline_distance: outline_distance, soft_depth: soft_depth, reads_scene_depth: @reads_scene_depth,
        depth_write: depth_write?, receives_planar_reflection: receives_planar_reflection?, uv_set: uv_set,
        lightmap: lightmap, vertex: vertex)
    end

    # This material drawn by fragment *program* with *parameters* (its defaults when nil).
    def with_program(program : Fragment3D?, parameters : ShaderParameters? = nil) : self
      self.class.new(tint, texture, sampler, alpha, cutoff, unlit?, double_sided?, region: region, program: program,
        parameters: parameters, casts_shadow: casts_shadow?, physical: physical, outline_pixels: outline_pixels,
        outline_distance: outline_distance, soft_depth: soft_depth, reads_scene_depth: @reads_scene_depth,
        depth_write: depth_write?, receives_planar_reflection: receives_planar_reflection?, uv_set: uv_set,
        lightmap: lightmap, vertex: vertex)
    end

    # This material deformed by custom vertex shader *vertex*.
    def with_vertex(vertex : Vertex3D?) : self
      self.class.new(tint, texture, sampler, alpha, cutoff, unlit?, double_sided?, region: region, program: program,
        parameters: parameters, casts_shadow: casts_shadow?, physical: physical, outline_pixels: outline_pixels,
        outline_distance: outline_distance, soft_depth: soft_depth, reads_scene_depth: @reads_scene_depth,
        depth_write: depth_write?, receives_planar_reflection: receives_planar_reflection?, uv_set: uv_set,
        lightmap: lightmap, vertex: vertex)
    end

    # This material lit by *lightmap* (nil removes it), as for each
    # instance of a baked `LightmapBake`.
    def with_lightmap(lightmap : Lightmap3D?) : self
      self.class.new(tint, texture, sampler, alpha, cutoff, unlit?, double_sided?, region: region, program: program,
        parameters: parameters, casts_shadow: casts_shadow?, physical: physical, outline_pixels: outline_pixels,
        outline_distance: outline_distance, soft_depth: soft_depth, reads_scene_depth: @reads_scene_depth,
        depth_write: depth_write?, receives_planar_reflection: receives_planar_reflection?, uv_set: uv_set,
        lightmap: lightmap, vertex: vertex)
    end

    # True when the vertex stage draws this material as a screen-space outline shell.
    def outline? : Bool
      outline_pixels > 0
    end

    def physical_maps : Tuple(MaterialMap3D?, MaterialMap3D?, MaterialMap3D?, MaterialMap3D?)
      if style = physical
        overrides = style.shader_maps if @program
        {overrides.try(&.slot3) || style.metallic_roughness_map,
         overrides.try(&.slot4) || style.normal_map,
         overrides.try(&.slot5) || style.occlusion_map,
         overrides.try(&.slot6) || style.emissive_map}
      else
        EMPTY_MAPS
      end
    end

    def physical_uniforms : StaticArray(Float32, 12)
      if style = physical
        e = style.emission
        maps = physical_maps.map { |map| map ? 1_f32 : 0_f32 }
        StaticArray[1_f32, style.metallic, style.roughness, style.normal_scale,
          e.red, e.green, e.blue, style.occlusion_strength, maps[0], maps[1], maps[2], maps[3]]
      else
        StaticArray(Float32, 12).new(0_f32)
      end
    end

    def uv_transform : StaticArray(Float32, 8)
      if atlas = region
        a, b = atlas.uv(0_f32, 0_f32)
        x, y = atlas.uv(1_f32, 0_f32)
        u, v = atlas.uv(0_f32, 1_f32)
        StaticArray[x - a, u - a, a, 0_f32, y - b, v - b, b, 0_f32]
      else
        StaticArray[1_f32, 0_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32]
      end
    end
  end

  record Surface3D, drawing : Drawing, target : RenderTarget

  class SkinBinding3D
    getter joints : Stream(Float32), weights : Stream(Float32), maximum_joint : UInt32
    protected getter active_joints : Array(Int32)

    def initialize(joints : Indexable(UInt32), weights : Indexable(Float32))
      unless joints.size > 0 && joints.size == weights.size && joints.size % 4 == 0
        raise ArgumentError.new("Skinning needs four joint/weight pairs per vertex")
      end
      @maximum_joint = joints.max
      @joints = Stream(Float32).new(joints.map(&.to_f32))
      normalized = [] of Float32
      weights.each_slice(4, reuse: true) do |row|
        sum = row.sum
        unless sum.finite? && sum > 0 && row.all? { |weight| weight.finite? && weight >= 0 }
          raise ArgumentError.new("Expected finite nonnegative skin weights with a positive sum")
        end
        row.each { |weight| normalized << weight / sum }
      end
      @weights = Stream(Float32).new(normalized)
      @active_joints = joints.each_with_index.compact_map { |joint, index| joint.to_i if normalized[index] > 0 }.to_a.uniq
    end
  end

  class SkinPose3D
    MAX_JOINTS = 128
    getter binding : SkinBinding3D

    def initialize(@binding, matrices : Enumerable(Garnet::Math::Mat4))
      @matrices = matrices.to_a.dup
      check
    end

    # Takes *matrices* without copying it, so several bindings posed by the
    # same skeleton (a character's layers) can share one palette built fresh
    # each frame. The caller must not change it afterwards.
    def self.adopt(binding : SkinBinding3D, matrices : Array(Garnet::Math::Mat4)) : self
      new(binding, matrices, adopt: true)
    end

    protected def initialize(@binding, @matrices : Array(Garnet::Math::Mat4), *, adopt : Bool)
      check
    end

    private def check : Nil
      unless binding.maximum_joint < @matrices.size <= MAX_JOINTS && @matrices.all?(&.affine_3d?)
        raise ArgumentError.new("Skin palette must contain all referenced joints, up to #{MAX_JOINTS} affine matrices")
      end
    end

    def intersects_clip?(bounds : Garnet::Math::Bounds3D, object_clip : Garnet::Math::Mat4) : Bool
      # Each skinned point is a convex combination of positions transformed
      # by its weighted joints. Cull only when one plane excludes every box.
      outside = 0b111111
      binding.active_joints.each do |joint|
        outside &= bounds.clip_outside_mask(object_clip * @matrices[joint])
        return true if outside == 0
      end
      false
    end

    # Apply the same four weighted joint transforms used by the vertex shader.
    def deform!(positions : Array(Float32)) : Nil
      unless positions.size.to_i64 * 4 == binding.joints.size.to_i64 * 3
        raise ArgumentError.new("Skin binding does not match the position count")
      end
      joints = binding.joints.to_a
      weights = binding.weights.to_a
      (positions.size // 3).times do |vertex|
        offset = vertex * 3
        x, y, z = positions[offset], positions[offset + 1], positions[offset + 2]
        result = StaticArray(Float32, 3).new(0_f32)
        4.times do |slot|
          index = vertex * 4 + slot
          next if weights[index].zero?
          point = @matrices[joints[index].to_i].transform(x, y, z)
          3.times { |axis| result[axis] += weights[index] * point[axis] }
        end
        3.times { |axis| positions[offset + axis] = result[axis] }
      end
    end

    def packed_matrices : Array(Float32)
      @matrices.flat_map(&.to_a)
    end

    # Yields each joint matrix with its index.
    def each_matrix(& : Garnet::Math::Mat4, Int32 ->) : Nil
      @matrices.each_with_index { |matrix, index| yield matrix, index }
    end

    # Yields each packed float with its index without allocating.
    def each_matrix_value(& : Int32, Float32 ->) : Nil
      @matrices.each_with_index do |matrix, m|
        16.times { |k| yield m * 16 + k, matrix.unsafe_fetch(k) }
      end
    end
  end

  # Indexed triangle geometry in XYZ object coordinates.
  struct Mesh3D
    PLANE = new(Stream(Float32).new([0_f32, 0_f32, 0_f32, 0_f32, -1_f32, 0_f32,
                                     1_f32, 0_f32, 0_f32, 1_f32, -1_f32, 0_f32]), Stream(UInt32).new([0_u32, 1_u32, 2_u32, 2_u32, 1_u32, 3_u32]),
      uvs: Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 0_f32, 1_f32, 1_f32]))

    # Unit box `[-0.5, 0.5]^3` with outward CCW winding, UVs and normals (used by projected decals).
    UNIT_BOX = new(
      Stream(Float32).new([
        # +Z
        -0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32,
        # -Z
        0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32,
        # +X
        0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32,
        # -X
        -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32,
        # +Y
        -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32,
        # -Y
        -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32,
      ]),
      Stream(UInt32).new([
        0_u32, 1_u32, 2_u32, 0_u32, 2_u32, 3_u32,
        4_u32, 5_u32, 6_u32, 4_u32, 6_u32, 7_u32,
        8_u32, 9_u32, 10_u32, 8_u32, 10_u32, 11_u32,
        12_u32, 13_u32, 14_u32, 12_u32, 14_u32, 15_u32,
        16_u32, 17_u32, 18_u32, 16_u32, 18_u32, 19_u32,
        20_u32, 21_u32, 22_u32, 20_u32, 22_u32, 23_u32,
      ]),
      uvs: Stream(Float32).new([
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
        0_f32, 0_f32, 0_f32, 1_f32, 1_f32, 1_f32, 1_f32, 0_f32,
      ]),
      normals: Stream(Float32).new([
        0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32,
        0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32,
        1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32,
        -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32,
        0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32, 0_f32,
        0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32, 0_f32, -1_f32, 0_f32,
      ]))

    getter positions : Stream(Float32)
    getter indices : Stream(UInt32)
    getter uvs : Stream(Float32)?
    getter normals : Stream(Float32)?
    # Optional linear RGBA per vertex, multiplied into the material colour.
    # Custom fragment programs receive it as `vertexColor`.
    getter colors : Stream(Float32)?
    # UV sets after the first (`TEXCOORD_1` onward), for lightmaps, detail
    # masks and painted second layouts. `uv_set(0)` is `uvs`; `uv_set(n)` is
    # `extra_uvs[n - 1]`. Renderers upload them as extra vertex streams only
    # for meshes that have them; `Material3D#uv_set` and
    # `MaterialMap3D#uv_set` pick the set each texture samples, and custom
    # fragment programs read them as `texcoord1`-`texcoord3`.
    getter extra_uvs : Array(Stream(Float32))
    # Optional per-vertex MikkTSpace tangents (`tx, ty, tz, handedness` ±1.0).
    # When supplied, 3D normal mapping uses this exact TBN basis instead of
    # screen-space derivatives.
    getter tangents : Stream(Float32)?
    # Optional blend-shape / morph targets (up to `MAX_MORPH_TARGETS`).
    getter morph_targets : Array(MorphTarget3D)
    getter bounds : Garnet::Math::Bounds3D

    # Most UV sets a mesh carries, counting `uvs`.
    MAX_UV_SETS = 4
    # Most GPU morph targets supported per mesh.
    MAX_MORPH_TARGETS = 8

    def initialize(@positions, @indices, @uvs = nil, @normals = nil, @colors = nil,
                   extra_uvs : Enumerable(Stream(Float32)) = [] of Stream(Float32),
                   @tangents : Stream(Float32)? = nil,
                   morph_targets : Enumerable(MorphTarget3D) = [] of MorphTarget3D)
      @extra_uvs = extra_uvs.to_a
      @morph_targets = morph_targets.to_a
      unless positions.size > 0 && positions.size % 3 == 0
        raise ArgumentError.new("3D mesh requires finite XYZ positions")
      end
      minimum = StaticArray(Float32, 3).new(Float32::INFINITY)
      maximum = StaticArray(Float32, 3).new(-Float32::INFINITY)
      positions.each_with_index do |value, index|
        raise ArgumentError.new("3D mesh requires finite XYZ positions") unless value.finite?
        axis = index % 3
        minimum[axis] = value if value < minimum[axis]
        maximum[axis] = value if value > maximum[axis]
      end
      @bounds = Garnet::Math::Bounds3D.new(
        Garnet::Math::Vec3.new(minimum[0], minimum[1], minimum[2]),
        Garnet::Math::Vec3.new(maximum[0], maximum[1], maximum[2]))
      unless indices.size > 0 && indices.size % 3 == 0 && indices.all? { |index| index < positions.size // 3 }
        raise ArgumentError.new("3D mesh requires complete triangles with valid indices")
      end
      if uv = uvs
        raise ArgumentError.new("Expected one finite UV pair per vertex") unless uv.size == vertex_count * 2 && uv.all?(&.finite?)
      end
      if normal = normals
        raise ArgumentError.new("Expected one finite normal per vertex") unless normal.size == positions.size && normal.all?(&.finite?)
      end
      if color = colors
        raise ArgumentError.new("Expected one finite RGBA colour per vertex") unless color.size == vertex_count * 4 && color.all?(&.finite?)
      end
      if tangent = @tangents
        raise ArgumentError.new("Expected one finite XYZW tangent per vertex") unless tangent.size == vertex_count * 4 && tangent.all?(&.finite?)
      end
      unless @extra_uvs.empty?
        raise ArgumentError.new("Extra UV sets need a first UV set") unless uvs
        raise ArgumentError.new("A 3D mesh holds at most #{MAX_UV_SETS} UV sets") if @extra_uvs.size >= MAX_UV_SETS
        @extra_uvs.each do |set|
          raise ArgumentError.new("Expected one finite UV pair per vertex") unless set.size == vertex_count * 2 && set.all?(&.finite?)
        end
      end
      unless @morph_targets.empty?
        raise ArgumentError.new("A 3D mesh holds at most #{MAX_MORPH_TARGETS} morph targets") if @morph_targets.size > MAX_MORPH_TARGETS
        @morph_targets.each do |target|
          raise ArgumentError.new("MorphTarget3D vertex count must match mesh vertex count") unless target.vertex_count == vertex_count
        end
      end
    end

    # Number of UV sets, counting `uvs` (0 when the mesh has none).
    def uv_set_count : Int32
      uvs ? 1 + extra_uvs.size : 0
    end

    # UV set *index* (0 is `uvs`), or nil when the mesh doesn't have it.
    def uv_set(index : Int32) : Stream(Float32)?
      return uvs if index == 0
      index > 0 ? extra_uvs[index - 1]? : nil
    end

    # The same mesh with new positions (and normals/tangents), keeping indices,
    # UV sets, colours and morph targets. Used by CPU skinning and morph deformation.
    def with_positions(positions : Stream(Float32), normals : Stream(Float32)? = @normals,
                       tangents : Stream(Float32)? = @tangents) : Mesh3D
      Mesh3D.new(positions, indices, uvs, normals, colors, extra_uvs, tangents, morph_targets)
    end

    # Evaluates weighted morph targets on the CPU, returning a deformed `Mesh3D`
    # (used as fallback when a renderer does not evaluate morphs on the GPU).
    def apply_morphs(weights : Indexable(Float32)) : Mesh3D
      return self if @morph_targets.empty? || weights.empty?
      count = {weights.size, @morph_targets.size}.min
      active = false
      count.times { |idx| active = true if weights[idx] != 0_f32 }
      return self unless active

      pos = positions.to_a
      norm = normals.try(&.to_a)
      count.times do |t_idx|
        w = weights[t_idx]
        next if w == 0_f32
        target = @morph_targets[t_idx]
        pd = target.position_deltas
        pos.size.times { |i| pos[i] += pd[i] * w }
        if norm && (nd = target.normal_deltas)
          norm.size.times { |i| norm[i] += nd[i] * w }
        end
      end
      if norm
        vertex_count.times do |v_idx|
          nx, ny, nz = norm[v_idx * 3], norm[v_idx * 3 + 1], norm[v_idx * 3 + 2]
          len = ::Math.sqrt((nx * nx + ny * ny + nz * nz).to_f64).to_f32
          if len > 1e-6_f32
            inv = 1_f32 / len
            norm[v_idx * 3] = nx * inv
            norm[v_idx * 3 + 1] = ny * inv
            norm[v_idx * 3 + 2] = nz * inv
          end
        end
      end
      Mesh3D.new(Stream(Float32).new(pos), indices, uvs, norm.try { |n| Stream(Float32).new(n) },
        colors, extra_uvs, tangents)
    end

    # Packs all morph target position and normal deltas into a contiguous GPU
    # storage buffer: per target `t`, `vertex_count` vec4 position deltas followed
    # by `vertex_count` vec4 normal deltas (32 bytes per vertex per target).
    def pack_morph_deltas : Bytes
      return Bytes.empty if @morph_targets.empty?
      vcount = vertex_count
      bytes = Bytes.new(@morph_targets.size * vcount * 32)
      @morph_targets.each_with_index do |target, t_idx|
        pd = target.position_deltas
        nd = target.normal_deltas
        t_base = t_idx * vcount * 32
        vcount.times do |v_idx|
          off = t_base + v_idx * 32
          IO::ByteFormat::LittleEndian.encode(pd[v_idx * 3], bytes[off, 4])
          IO::ByteFormat::LittleEndian.encode(pd[v_idx * 3 + 1], bytes[off + 4, 4])
          IO::ByteFormat::LittleEndian.encode(pd[v_idx * 3 + 2], bytes[off + 8, 4])
          IO::ByteFormat::LittleEndian.encode(0_f32, bytes[off + 12, 4])
          if nd
            IO::ByteFormat::LittleEndian.encode(nd[v_idx * 3], bytes[off + 16, 4])
            IO::ByteFormat::LittleEndian.encode(nd[v_idx * 3 + 1], bytes[off + 20, 4])
            IO::ByteFormat::LittleEndian.encode(nd[v_idx * 3 + 2], bytes[off + 24, 4])
          end
          IO::ByteFormat::LittleEndian.encode(0_f32, bytes[off + 28, 4])
        end
      end
      bytes
    end

    # Maximum width of the GPU morph delta atlas texture (vertices wrap onto
    # multiple rows so large meshes stay within every GPU's 2D texture limits).
    MORPH_ATLAS_WIDTH = 1024

    @morph_atlas_texture : Texture? = nil

    # Dimensions `{atlas_width, rows_per_target, total_rows}` of `#morph_atlas_texture`,
    # or `{0, 0, 0}` when the mesh has no morph targets.
    def morph_atlas_dimensions : Tuple(Int32, Int32, Int32)
      return {0, 0, 0} if @morph_targets.empty?
      vcount = vertex_count
      width = {vcount, MORPH_ATLAS_WIDTH}.min
      rows_per_target = (vcount + width - 1) // width
      total_rows = @morph_targets.size * rows_per_target * 2
      {width, rows_per_target, total_rows}
    end

    # Lazily packs all morph target position and normal deltas into an `RGBA16F`
    # 2D atlas texture uploaded once per `Mesh3D` and sampled in the vertex
    # shader by `SV_VulkanVertexID`. For each target `t`, rows
    # `[t * 2 * rows_per_target, (t * 2 + 1) * rows_per_target)` store
    # `(dx, dy, dz, has_normals)` and the next `rows_per_target` rows store
    # `(dnx, dny, dnz, 0)`.
    def morph_atlas_texture : Texture?
      return if @morph_targets.empty?
      @morph_atlas_texture ||= begin
        vcount = vertex_count
        width, rows_per_target, total_rows = morph_atlas_dimensions
        floats = Array(Float32).new(width * total_rows * 4, 0_f32)
        @morph_targets.each_with_index do |target, t_idx|
          pd = target.position_deltas
          nd = target.normal_deltas
          has_n = nd ? 1_f32 : 0_f32
          pos_row_base = (t_idx * 2) * rows_per_target
          norm_row_base = (t_idx * 2 + 1) * rows_per_target
          vcount.times do |v_idx|
            x = v_idx % width
            local_y = v_idx // width
            p_off = ((pos_row_base + local_y) * width + x) * 4
            floats[p_off] = pd[v_idx * 3]
            floats[p_off + 1] = pd[v_idx * 3 + 1]
            floats[p_off + 2] = pd[v_idx * 3 + 2]
            floats[p_off + 3] = has_n
            if nd
              n_off = ((norm_row_base + local_y) * width + x) * 4
              floats[n_off] = nd[v_idx * 3]
              floats[n_off + 1] = nd[v_idx * 3 + 1]
              floats[n_off + 2] = nd[v_idx * 3 + 2]
            end
          end
        end
        data = TextureData.new(TextureFormat::RGBA16F, width, total_rows, [HalfFloat.pack(floats)],
          color_space: ColorSpace::Linear)
        Texture.new(data)
      end
    end

    def vertex_count : Int32
      positions.size // 3
    end

    def upload_bytes : Int64
      morph_floats = @morph_targets.sum(0_i64) { |t| t.position_deltas.size.to_i64 + (t.normal_deltas.try(&.size) || 0) }
      (positions.size.to_i64 + indices.size + (uvs.try(&.size) || 0) + (normals.try(&.size) || 0) + (colors.try(&.size) || 0) +
        (tangents.try(&.size) || 0) + extra_uvs.sum(0_i64, &.size) + morph_floats) * 4
    end
  end

  # One triangle draw with an affine object-to-world transform.
  struct Draw3D
    getter mesh : Mesh3D
    getter transform : Garnet::Math::Mat4
    # Previous frame's object-to-world transform for per-pixel motion vectors
    # (defaults to `#transform` when nil).
    getter previous_transform : Garnet::Math::Mat4?
    getter material : Material3D
    getter surface : Surface3D?
    getter skin : SkinPose3D?
    # Optional blend-shape weights matching `mesh.morph_targets`.
    getter morph_weights : Array(Float32)?
    getter? highlighted : Bool

    # :nodoc:
    # A screen-space image requires no mesh UVs. Retain the validated draw,
    # including its pose and morph weights, without duplicating the streams.
    def bind_scene_color(cache : Hash(Material3D, Material3D), snapshot : MaterialMap3D) : self
      return self unless @material.reads_scene_color?
      copy = self
      copy.scene_color_material = cache[@material] ||= @material.with_scene_color(snapshot)
      copy
    end

    protected def scene_color_material=(@material : Material3D)
    end

    def initialize(mesh, transform = Garnet::Math::Mat4.identity, color : Garnet::Color = Garnet::Color::WHITE)
      unless color.alpha == 1_f32 && {color.red, color.green, color.blue}.all?(&.finite?)
        raise ArgumentError.new("3D draw requires a finite opaque color")
      end
      initialize(mesh, transform, material: Material3D.new(tint: color))
    end

    def initialize(@mesh, @transform = Garnet::Math::Mat4.identity, *, @material : Material3D, @surface = nil, @skin = nil,
                   @highlighted = false, @previous_transform : Garnet::Math::Mat4? = nil,
                   morph_weights : Enumerable(Float32)? = nil)
      raise ArgumentError.new("3D draw requires a finite affine transform") unless transform.affine_3d?
      if prev = @previous_transform
        raise ArgumentError.new("3D draw previous_transform must be a finite affine transform") unless prev.affine_3d?
      end
      raise ArgumentError.new("A textured 3D draw needs UVs") if (material.texture || surface || material.physical_maps.any?(&.itself) || material.lightmap) && !mesh.uvs
      raise ArgumentError.new("Choose either a 2D surface or a texture for a 3D draw") if material.texture && surface
      if pose = skin
        raise ArgumentError.new("Skin binding does not match the vertex count") unless pose.binding.joints.size == mesh.vertex_count * 4
      end
      if weights = morph_weights
        arr = weights.to_a.dup
        if arr.size > mesh.morph_targets.size
          raise ArgumentError.new("Morph weights count (#{arr.size}) exceeds mesh morph targets (#{mesh.morph_targets.size})")
        end
        raise ArgumentError.new("Morph weights must be finite") unless arr.all?(&.finite?)
        @morph_weights = arr
      end
    end

    def intersects_clip?(view_projection : Garnet::Math::Mat4) : Bool
      # A custom shader can move the entire mesh into the clip volume.
      # Without a displacement bound, only the GPU can safely reject it.
      return true if material.vertex
      object_clip = view_projection * transform
      if pose = skin
        pose.intersects_clip?(mesh.bounds, object_clip)
      else
        mesh.bounds.intersects_clip?(object_clip)
      end
    end

    def color : Garnet::Color
      material.tint
    end
  end
end
