require "./mesh3d"
require "./shader_parameters"
require "./shaders/*"

module Garnet::Graphics
  # Built-in, data-driven 3D engine materials: Slang fragment programs
  # (`shaders/<name>.slang`) on Garnet's standard lighting, cascaded PCSS
  # shadows, scene depth, planar reflections and wind/interactor uniforms,
  # compiled for every backend by `garnet shaders build`.
  #
  # Games can use these directly through `SceneData` / `Standard3D` or
  # construct them in Crystal without writing shader code. Each program's
  # parameters are a typed struct (for example
  # `Shaders::StylizedLit::StylizedLitParameters`) that the editor can also
  # edit through `Fragment3D#parameter_fields`.
  module Materials3D
    enum FoliageMode
      Grass
      Canopy
      Seaweed
    end

    enum FireParticleKind
      Flame
      Spark
      Smoke
      Ember
    end

    # Stylized PBR-lite lit surface with derivative cotangent TBN, optional
    # 6-layer parallax occlusion mapping, height micro-shadowing, wet
    # shoreline darkening and 16-tap cascaded PCSS soft shadows. Roughness,
    # normal scale and parallax depth come from the physical material
    # (roughness, normal scale, occlusion strength).
    STYLIZED_LIT_PROGRAM = Fragment3D.new(Shaders::StylizedLit::STYLIZED_LIT_FRAGMENT, Shaders::StylizedLit::StylizedLitParameters)

    # HD-2D lit cutout sprite: cylindrical normal wrap so pixel sprites feel
    # volumetric under sun and point lights while keeping crisp ink outlines.
    LIT_SPRITE_PROGRAM = Fragment3D.new(Shaders::LitSprite::LIT_SPRITE_FRAGMENT, Shaders::LitSprite::LitSpriteParameters)

    # Splat-mapped terrain: four atlas layers blended by the splat map (the
    # occlusion map), slope-driven cliffs and an optional wet shoreline.
    TERRAIN_SPLAT_PROGRAM = Fragment3D.new(Shaders::TerrainSplat::TERRAIN_SPLAT_FRAGMENT, Shaders::TerrainSplat::TerrainSplatParameters)

    # Stylized water: scrolling waves, depth-based clarity and foam from the
    # scene depth, and planar reflections from the base texture.
    STYLIZED_WATER_PROGRAM = Fragment3D.new(Shaders::StylizedWater::STYLIZED_WATER_FRAGMENT, Shaders::StylizedWater::StylizedWaterParameters)

    # Wind-swayed foliage cards (grass, canopy, seaweed) with translucency
    # and interactor push.
    FOLIAGE_WIND_PROGRAM = Fragment3D.new(Shaders::FoliageWind::FOLIAGE_WIND_FRAGMENT, Shaders::FoliageWind::FoliageWindParameters)

    # Procedural fire, spark, smoke and ember billboards with soft depth.
    FIRE_PARTICLE_PROGRAM = Fragment3D.new(Shaders::FireParticle::FIRE_PARTICLE_FRAGMENT, Shaders::FireParticle::FireParticleParameters)

    # Volumetric light-shaft ribbons with drifting dust and soft depth.
    LIGHT_SHAFT_PROGRAM = Fragment3D.new(Shaders::LightShaft::LIGHT_SHAFT_FRAGMENT, Shaders::LightShaft::LightShaftParameters)

    def self.stylized_lit(texture : Texture? = nil, *,
                          normal_height_map : Texture? = nil,
                          roughness : Number = 0.65_f32,
                          normal_scale : Number = 1_f32,
                          pom_depth : Number = 0_f32,
                          specular_strength : Number = 0.35_f32,
                          world_variation : Number = 0.08_f32,
                          water_y : Float32? = nil,
                          tint : Garnet::Color = Garnet::Color::WHITE,
                          emission : Garnet::Color = Garnet::Color::BLACK,
                          sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Repeat, Wrap3D::Repeat, anisotropy: 4),
                          alpha : Alpha3D = Alpha3D::Opaque,
                          cutoff : Number = 0.5_f32,
                          double_sided : Bool = true,
                          casts_shadow : Bool = true) : Material3D
      normal_entry = normal_height_map.try { |tex| MaterialMap3D.new(tex, sampler) }
      phys = PhysicalMaterial3D.new(0_f32, roughness, emission,
        normal_map: normal_entry, normal_scale: normal_scale, occlusion_strength: pom_depth.to_f32.clamp(0_f32, 1_f32))
      params = Shaders::StylizedLit::StylizedLitParameters.new
      params.water_y = water_y || 0_f32
      params.wet_line = !water_y.nil?
      params.specular_strength = specular_strength.to_f32
      params.world_variation = world_variation.to_f32
      Material3D.new(tint, texture, sampler, alpha, cutoff, false, double_sided,
        program: STYLIZED_LIT_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: casts_shadow, physical: phys)
    end

    def self.lit_sprite(texture : Texture? = nil, *,
                        region : TextureRegion? = nil,
                        tint : Garnet::Color = Garnet::Color::WHITE,
                        cutoff : Number = 0.45_f32,
                        wrap_amount : Number = 0.55_f32,
                        rim_strength : Number = 0.22_f32,
                        shadow_strength : Number = 0.65_f32,
                        casts_shadow : Bool = true,
                        sampler : Sampler3D = Sampler3D.new(filter: :nearest)) : Material3D
      params = Shaders::LitSprite::LitSpriteParameters.new
      params.wrap_amount = wrap_amount.to_f32
      params.rim_strength = rim_strength.to_f32
      params.shadow_strength = shadow_strength.to_f32
      Material3D.new(tint, texture, sampler, Alpha3D::Cutout, cutoff, false, true,
        region: region, program: LIT_SPRITE_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: casts_shadow)
    end

    def self.terrain_splat(atlas : Texture, splat_map : Texture, *,
                           normal_atlas : Texture? = nil,
                           normal_scale : Number = 0.85_f32,
                           tile_scale : Number = 0.22_f32,
                           cliff_slope : Number = 0.28_f32,
                           water_y : Float32? = nil,
                           tint : Garnet::Color = Garnet::Color::WHITE,
                           sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp, anisotropy: 4)) : Material3D
      splat_entry = MaterialMap3D.new(splat_map, Sampler3D.new(Filter::Linear, Wrap3D::Clamp, Wrap3D::Clamp))
      normal_entry = normal_atlas.try { |tex| MaterialMap3D.new(tex, Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp, anisotropy: 4)) }
      phys = PhysicalMaterial3D.new(0_f32, 0.85_f32, normal_map: normal_entry, normal_scale: normal_scale, occlusion_map: splat_entry)
      params = Shaders::TerrainSplat::TerrainSplatParameters.new
      params.tile_scale = tile_scale.to_f32
      params.cliff_slope = cliff_slope.to_f32
      params.water_y = water_y || 0_f32
      params.wet_line = !water_y.nil?
      Material3D.new(tint, atlas, sampler, Alpha3D::Opaque, 0.5_f32, false, false,
        program: TERRAIN_SPLAT_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: false, physical: phys)
    end

    def self.stylized_water(*,
                            shallow_color : Garnet::Color = Garnet::Color.srgb(0.18_f32, 0.68_f32, 0.64_f32),
                            deep_color : Garnet::Color = Garnet::Color.srgb(0.04_f32, 0.20_f32, 0.34_f32),
                            wave_scale : Number = 1.0_f32,
                            foam_distance : Number = 0.85_f32,
                            reflection_strength : Number = 0.65_f32,
                            clarity : Number = 3.2_f32,
                            reflection_texture : Texture? = nil) : Material3D
      phys = PhysicalMaterial3D.new(0_f32, 0.08_f32, deep_color)
      params = Shaders::StylizedWater::StylizedWaterParameters.new
      params.wave_scale = wave_scale.to_f32
      params.foam_distance = foam_distance.to_f32
      params.reflection_strength = reflection_strength.to_f32
      params.clarity = clarity.to_f32
      Material3D.new(shallow_color, reflection_texture, Sampler3D.new(Filter::Linear, Wrap3D::Clamp, Wrap3D::Clamp),
        Alpha3D::Blend, 0.5_f32, false, true,
        program: STYLIZED_WATER_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: false, physical: phys,
        reads_scene_depth: true, depth_write: false, receives_planar_reflection: true)
    end

    def self.foliage_wind(texture : Texture, mode : FoliageMode = FoliageMode::Grass, *,
                          sway_amplitude : Number = 1.0_f32,
                          translucency : Number = 0.35_f32,
                          tint : Garnet::Color = Garnet::Color::WHITE,
                          cutoff : Number = 0.45_f32,
                          casts_shadow : Bool = true,
                          sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp)) : Material3D
      params = Shaders::FoliageWind::FoliageWindParameters.new
      params.mode = mode.value
      params.sway_amplitude = sway_amplitude.to_f32
      params.translucency = translucency.to_f32
      Material3D.new(tint, texture, sampler, Alpha3D::Cutout, cutoff, false, true,
        program: FOLIAGE_WIND_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: casts_shadow)
    end

    def self.fire_particle(kind : FireParticleKind = FireParticleKind::Flame, *,
                           age : Number = 0.3_f32,
                           seed : Number = 0_f32,
                           intensity : Number = 1.0_f32,
                           soft_depth : Number = 0.45_f32,
                           tint : Garnet::Color = Garnet::Color::WHITE) : Material3D
      alpha_mode = kind.smoke? ? Alpha3D::Blend : Alpha3D::Additive
      params = Shaders::FireParticle::FireParticleParameters.new
      params.kind = kind.value
      params.age = age.to_f32
      params.seed = seed.to_f32
      params.intensity = intensity.to_f32
      Material3D.new(tint, nil, Sampler3D.new, alpha_mode, 0.5_f32, true, true,
        program: FIRE_PARTICLE_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: false,
        soft_depth: soft_depth, reads_scene_depth: true, depth_write: false)
    end

    def self.light_shaft(*,
                         tint : Garnet::Color = Garnet::Color.srgb(1.0_f32, 0.90_f32, 0.68_f32),
                         intensity : Number = 0.24_f32,
                         seed : Number = 0_f32,
                         dust_strength : Number = 0.35_f32,
                         soft_depth : Number = 1.2_f32) : Material3D
      params = Shaders::LightShaft::LightShaftParameters.new
      params.intensity = intensity.to_f32
      params.seed = seed.to_f32
      params.dust_strength = dust_strength.to_f32
      Material3D.new(tint, nil, Sampler3D.new, Alpha3D::Additive, 0.5_f32, true, true,
        program: LIGHT_SHAFT_PROGRAM, parameters: ShaderParameters.new(params), casts_shadow: false,
        soft_depth: soft_depth, reads_scene_depth: true, depth_write: false)
    end
  end
end
