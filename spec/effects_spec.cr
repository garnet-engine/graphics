require "spec"
require "../src/garnet-graphics"

it "copies reusable effect chains and color matrices" do
  values = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0].map(&.to_f32)
  matrix = Garnet::Graphics::ColorMatrix.new(values)
  values.clear
  matrix.values.size.should eq(20)
  matrix.values.clear
  matrix.values.size.should eq(20)
  effects = [matrix.as(Garnet::Graphics::ImageEffect)]
  chain = Garnet::Graphics::EffectChain.new(effects)
  effects.clear
  chain.effects.size.should eq(1)
  expect_raises(ArgumentError) { Garnet::Graphics::GaussianBlur.new(-1) }
  Garnet::Graphics::GaussianBlur.new(1, 2, :drawing_units).space.drawing_units?.should be_true
  expect_raises(ArgumentError) { Garnet::Graphics::ColorMatrix.new([Float32::NAN]) }
end

it "records isolated blended groups with ordinary drawing contents" do
  drawing = Garnet::Graphics::Drawing.record do |r|
    r.blend(:multiply) { r.draw_mesh(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white))) }
  end
  group = drawing[0].as(Garnet::Graphics::BlendOp)
  group.mode.should eq(Garnet::Graphics::BlendMode::Multiply)
  group.content.size.should eq(1)
end

private class SpecHDRSource < Garnet::Graphics::NativeTextureSource
end

it "validates Bloom settings, helper drawings, and HDR transient target separation" do
  bloom = Garnet::Graphics::Bloom.new(threshold: 1.2, knee: 0.4, intensity: 0.8, levels: 4, radius: 2.0)
  bloom.threshold.should eq(1.2_f32)
  bloom.knee.should eq(0.4_f32)
  bloom.intensity.should eq(0.8_f32)
  bloom.levels.should eq(4)
  bloom.radius.should eq(2.0_f32)

  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(threshold: -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(knee: -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(intensity: -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(levels: 0) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(levels: 9) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(radius: 0.25) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(radius: 9.0) }
  expect_raises(ArgumentError) { Garnet::Graphics::Bloom.new(threshold: Float32::NAN) }

  tex = Garnet::Graphics::Drawing.white
  tonemap = Garnet::Graphics::ToneMap.new(exposure: 0.5_f32)
  overlay = Garnet::Graphics::Drawing.record { |c| c.draw_image(Garnet::Graphics::TextureRegion.new(tex), 1_f32, 1_f32) }
  drawing = bloom.drawing(tex, tone_map: tonemap, overlay: overlay)
  drawing.size.should eq(2)
  op = drawing[0].as(Garnet::Graphics::EffectsOp)
  op.chain.effects.size.should eq(2)
  op.chain.effects[0].should be_a(Garnet::Graphics::Bloom)
  op.chain.effects[1].should be_a(Garnet::Graphics::ToneMap)

  combine = Garnet::Graphics::BloomCombinePass.new(tex, 0.5_f32)
  mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(tex), effect: combine)
  mat.secondary_texture.should eq(tex)

  # TransientTargets tracks RGBA8 and RGBA16F separately with accurate byte sizes.
  pool = Garnet::Graphics::TransientTargets.new(->(_t : Garnet::Graphics::Texture) { })
  sdr_target = Garnet::Graphics::RenderTarget.new(8, 8, format: Garnet::Graphics::ColorFormat::RGBA8)
  hdr_target = Garnet::Graphics::RenderTarget.new(8, 8, format: Garnet::Graphics::ColorFormat::RGBA16F)
  mark = pool.checkpoint
  sdr_tex = pool.acquire(sdr_target) { Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(8, 8, Bytes.new(8 * 8 * 4))) }
  pool.active_bytes.should eq(8 * 8 * 4)
  pool.release_since(mark)
  pool.idle_bytes.should eq(8 * 8 * 4)
  # Acquiring HDR of same dimensions must not reuse the RGBA8 idle texture.
  allocated_hdr = false
  hdr_info = Garnet::Graphics::ImageInfo.new(8, 8, color_space: Garnet::Graphics::ColorSpace::Linear,
    alpha_mode: Garnet::Graphics::AlphaMode::Premultiplied, format: Garnet::Graphics::ColorFormat::RGBA16F)
  hdr_tex = pool.acquire(hdr_target) do
    allocated_hdr = true
    Garnet::Graphics::Texture.new(Garnet::Graphics::TextureResource.new(hdr_info, SpecHDRSource.new))
  end
  allocated_hdr.should be_true
  hdr_tex.resource.info.format.hdr?.should be_true
  pool.active_bytes.should eq(8 * 8 * 8)
  pool.release_since(mark)
  pool.clear
  _ = sdr_tex
end

it "validates DepthOfField settings and Frame3D#depth_frame" do
  depth = Garnet::Graphics::Drawing.white
  dof = Garnet::Graphics::DepthOfField.new(depth, focus_distance: 8.0, focus_range: 3.0, near: 0.1, far: 50.0,
    near_radius: 4.0, far_radius: 8.0)
  dof.focus_distance.should eq(8_f32)
  dof.focus_range.should eq(3_f32)
  dof.near.should eq(0.1_f32)
  dof.far.should eq(50_f32)
  dof.near_radius.should eq(4_f32)
  dof.far_radius.should eq(8_f32)
  dof.orthographic?.should be_false

  mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(depth), effect: dof)
  mat.secondary_texture.should eq(depth)

  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 0) }
  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, focus_range: 0) }
  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, near: 0, far: 10) }
  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, near: 10, far: 10) }
  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, near_radius: -1) }
  expect_raises(ArgumentError) { Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, far_radius: 33) }
  # Orthographic allows near == 0
  ortho_dof = Garnet::Graphics::DepthOfField.new(depth, focus_distance: 5, near: 0, far: 20, orthographic: true)
  ortho_dof.orthographic?.should be_true

  # Frame3D#depth_frame keeps opaque/cutout draws and excludes blended draws
  opaque = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, material: Garnet::Graphics::Material3D.new)
  blended = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, material: Garnet::Graphics::Material3D.new(alpha: :blend))
  hdr_target = Garnet::Graphics::RenderTarget.new(32, 24, format: Garnet::Graphics::ColorFormat::RGBA16F)
  frame = Garnet::Graphics::Frame3D.new([opaque, blended], Garnet::Math::Mat4.identity, hdr_target)
  df = frame.depth_frame
  df.output.depth?.should be_true
  df.target.format.rgba8?.should be_true
  df.target.width.should eq(32)
  df.target.height.should eq(24)
  df.size.should eq(1)
end

it "validates SSAO3D settings and Frame3D#ssao" do
  ssao = Garnet::Graphics::SSAO3D.new(radius: 1.2, intensity: 0.8, bias: 0.05, distance: 40.0, samples: 12)
  ssao.radius.should eq(1.2_f32)
  ssao.intensity.should eq(0.8_f32)
  ssao.bias.should eq(0.05_f32)
  ssao.distance.should eq(40_f32)
  ssao.samples.should eq(12)

  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(radius: 0) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(intensity: -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(intensity: 2.5) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(bias: -0.01) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(bias: 1.0) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(distance: -1) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(samples: 2) }
  expect_raises(ArgumentError) { Garnet::Graphics::SSAO3D.new(samples: 64) }

  target = Garnet::Graphics::RenderTarget.new(16, 16)
  frame = Garnet::Graphics::Frame3D.new([] of Garnet::Graphics::Draw3D, Garnet::Math::Mat4.identity, target, ssao: ssao)
  frame.ssao.should eq(ssao)
  expect_raises(ArgumentError) do
    Garnet::Graphics::Frame3D.new([] of Garnet::Graphics::Draw3D, Garnet::Math::Mat4.identity, target,
      output: Garnet::Graphics::Output3D::Depth, ssao: ssao)
  end
end

it "builds normalized ClipPlane3D reflection matrices and mirrored Frame3D reflections" do
  plane = Garnet::Graphics::ClipPlane3D.above_y(2.5_f32)
  plane.normal.should eq(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32))
  plane.offset.should eq(-2.5_f32)

  # Reflecting (1, 4.5, -3) across y = 2.5 yields (1, 0.5, -3)
  p = Garnet::Math::Vec3.new(1_f32, 4.5_f32, -3_f32)
  r = plane.reflect_point(p)
  r.x.should be_close(1_f32, 1e-5_f32)
  r.y.should be_close(0.5_f32, 1e-5_f32)
  r.z.should be_close(-3_f32, 1e-5_f32)

  mat = plane.reflection_matrix
  tx, ty, tz, _ = mat.transform(p.x, p.y, p.z, 1_f32)
  tx.should be_close(r.x, 1e-5_f32)
  ty.should be_close(r.y, 1e-5_f32)
  tz.should be_close(r.z, 1e-5_f32)

  # Reflection is an involution (R * R == I)
  r2 = plane.reflect_point(r)
  r2.y.should be_close(p.y, 1e-5_f32)

  # Non-unit normals are normalized along with offset
  scaled = Garnet::Graphics::ClipPlane3D.new(Garnet::Math::Vec3.new(0_f32, 4_f32, 0_f32), -10_f32)
  scaled.normal.y.should be_close(1_f32, 1e-5_f32)
  scaled.offset.should be_close(-2.5_f32, 1e-5_f32)
  expect_raises(ArgumentError) { Garnet::Graphics::ClipPlane3D.new(Garnet::Math::Vec3.new(0_f32, 0_f32, 0_f32), 0_f32) }

  target = Garnet::Graphics::RenderTarget.new(32, 32)
  eye = Garnet::Math::Vec3.new(0_f32, 5_f32, 4_f32)
  frame = Garnet::Graphics::Frame3D.new([] of Garnet::Graphics::Draw3D, Garnet::Math::Mat4.identity, target, eye: eye)
  refl = frame.reflection(plane)
  refl.clip_plane.should eq(plane)
  refl.flip_cull?.should be_true
  refl.eye.y.should be_close(0_f32, 1e-5_f32)
end

it "validates scene-depth sampling and soft_depth on Material3D" do
  soft = Garnet::Graphics::Material3D.new(alpha: :blend, soft_depth: 1.5)
  soft.soft_depth.should eq(1.5_f32)
  soft.reads_scene_depth?.should be_true

  custom = Garnet::Graphics::Material3D.new(alpha: :blend, reads_scene_depth: true)
  custom.soft_depth.should eq(0_f32)
  custom.reads_scene_depth?.should be_true

  # Preserved across with_texture
  cloned = soft.with_texture(Garnet::Graphics::Drawing.white)
  cloned.soft_depth.should eq(1.5_f32)
  cloned.reads_scene_depth?.should be_true

  # Requires Alpha3D::Blend and nonnegative finite soft_depth
  expect_raises(ArgumentError) { Garnet::Graphics::Material3D.new(alpha: :opaque, reads_scene_depth: true) }
  expect_raises(ArgumentError) { Garnet::Graphics::Material3D.new(alpha: :cutout, soft_depth: 0.5) }
  expect_raises(ArgumentError) { Garnet::Graphics::Material3D.new(alpha: :blend, soft_depth: -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::Material3D.new(alpha: :blend, soft_depth: Float32::NAN) }
end

it "builds frustum-fitted and explicit cascaded directional shadows" do
  m = Garnet::Math::Mat4
  v = Garnet::Math::Vec3
  light_dir = v.new(0.2_f32, 1_f32, 0.3_f32)
  camera_vp = m.perspective((::Math::PI / 3).to_f32, 1.5_f32, 0.5_f32, 80_f32) *
              m.look_at(v.new(0_f32, 8_f32, 10_f32), v.new(0_f32, 0_f32, -20_f32))
  caster = Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE, m.identity)

  csm = Garnet::Graphics::Shadow3D.cascaded(light_dir, camera_vp, 256, [caster], near: 0.5, far: 80.0)
  csm.cascaded?.should be_true
  csm.cascade_count.should eq(3)
  csm.cascade_views.size.should eq(3)
  csm.frames.size.should eq(3)
  csm.shader_mode.should eq(5_f32)
  csm.cascade_splits.size.should eq(3)
  csm.cascade_splits[0].should be > 0.5_f32
  csm.cascade_splits[1].should be > csm.cascade_splits[0]
  csm.cascade_splits[2].should be_close(80_f32, 1e-3_f32)

  uniforms = csm.cascade_uniforms
  uniforms.size.should eq(60)
  uniforms[52].should eq(3_f32)
  uniforms[55].should eq(1_f32)

  # Texel snapping locks the light-space world origin to integer texel steps.
  csm.cascade_views.each do |vp|
    ox, oy, _, _ = vp.transform(0_f32, 0_f32, 0_f32, 1_f32)
    tx = (ox * 0.5_f32) * 256_f32
    ty = (oy * 0.5_f32) * 256_f32
    (tx - tx.round).abs.should be < 1e-3_f32
    (ty - ty.round).abs.should be < 1e-3_f32
  end

  # Explicit 2-cascade overload, unfiltered
  v0 = m.orthographic(6_f32, 6_f32, 0.1_f32, 30_f32) * m.look_at(v.new(0_f32, 10_f32, 0_f32), v.new(0_f32, 0_f32, 0_f32), v.new(0_f32, 0_f32, -1_f32))
  v1 = m.orthographic(24_f32, 24_f32, 0.1_f32, 60_f32) * m.look_at(v.new(0_f32, 20_f32, 0_f32), v.new(0_f32, 0_f32, 0_f32), v.new(0_f32, 0_f32, -1_f32))
  explicit = Garnet::Graphics::Shadow3D.cascaded([v0, v1], Garnet::Graphics::RenderTarget.new(128, 128), [caster], filtered: false)
  explicit.cascaded?.should be_true
  explicit.cascade_count.should eq(2)
  explicit.shader_mode.should eq(4_f32)
  explicit.frames.size.should eq(2)

  # Validation
  expect_raises(ArgumentError) { Garnet::Graphics::Shadow3D.cascaded(light_dir, camera_vp, 128, [caster], near: 0.5, far: 80.0, cascades: 1) }
  expect_raises(ArgumentError) { Garnet::Graphics::Shadow3D.cascaded(light_dir, camera_vp, 128, [caster], near: 0.5, far: 80.0, cascades: 4) }
  expect_raises(ArgumentError) { Garnet::Graphics::Shadow3D.cascaded(v.new(0_f32, 0_f32, 0_f32), camera_vp, 128, [caster], near: 0.5, far: 80.0) }
  expect_raises(ArgumentError) { Garnet::Graphics::Shadow3D.cascaded([v0], Garnet::Graphics::RenderTarget.new(64, 64), [caster]) }

  # At most one bound shadow may be cascaded
  env = Garnet::Graphics::Environment3D.new(lights: [
    Garnet::Graphics::Light3D.directional(v.new(0_f32, 1_f32, 0_f32)),
    Garnet::Graphics::Light3D.directional(v.new(1_f32, 1_f32, 0_f32)),
  ])
  expect_raises(ArgumentError) do
    Garnet::Graphics::Frame3D.new([] of Garnet::Graphics::Draw3D, camera_vp, Garnet::Graphics::RenderTarget.new(16, 16),
      environment: env, shadows: [
        Garnet::Graphics::BoundShadow3D.new(0, explicit),
        Garnet::Graphics::BoundShadow3D.new(1, explicit),
      ])
  end
end

it "builds and validates 3D ColorLUT strip images and parameters" do
  identity = Garnet::Graphics::ColorLUT.identity_image(16)
  identity.width.should eq(256)
  identity.height.should eq(16)
  identity.color_space.should eq(Garnet::Graphics::ColorSpace::SRGB)
  # Check corners: (0,0,0), (1,0,0), (0,1,0), (0,0,1), (1,1,1)
  at = ->(x : Int32, y : Int32) do
    offset = (y * identity.width + x) * 4
    {identity.pixels[offset], identity.pixels[offset + 1], identity.pixels[offset + 2], identity.pixels[offset + 3]}
  end
  at.call(0, 0).should eq({0_u8, 0_u8, 0_u8, 255_u8})
  at.call(15, 0).should eq({255_u8, 0_u8, 0_u8, 255_u8})
  at.call(0, 15).should eq({0_u8, 255_u8, 0_u8, 255_u8})
  at.call(15 * 16, 0).should eq({0_u8, 0_u8, 255_u8, 255_u8})
  at.call(255, 15).should eq({255_u8, 255_u8, 255_u8, 255_u8})

  lut_tex = Garnet::Graphics::Texture.new(identity)
  effect = Garnet::Graphics::ColorLUT.new(lut_tex, 0.75)
  effect.size.should eq(16)
  effect.intensity.should eq(0.75_f32)
  effect.srgb_input?.should be_true
  mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white), effect: effect)
  mat.secondary_texture.should eq(lut_tex)

  linear_img = Garnet::Graphics::ColorLUT.build_image(8, color_space: :linear) { |r, g, b| {b, r, g} }
  linear_img.width.should eq(64)
  linear_img.height.should eq(8)
  linear_lut = Garnet::Graphics::ColorLUT.new(Garnet::Graphics::Texture.new(linear_img))
  linear_lut.srgb_input?.should be_false

  # Validation
  bad_shape = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(16, 16, Bytes.new(16 * 16 * 4, 255_u8)))
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.new(bad_shape) }
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.new(lut_tex, -0.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.new(lut_tex, 1.1) }
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.new(lut_tex, Float32::NAN) }
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.identity_image(1) }
  expect_raises(ArgumentError) { Garnet::Graphics::ColorLUT.identity_image(128) }
end

it "validates BackdropBlur and records BackdropBlurOp and ProgressiveBlurOp" do
  uniform = Garnet::Graphics::BackdropBlur.new(6.0)
  uniform.sigma.should eq(6.0_f32)
  uniform.progressive?.should be_false
  uniform.steps.should eq(1)

  prog = Garnet::Graphics::BackdropBlur.progressive(5.0, 0.0, 0.0, 0.75, 0.0, normalized: true, steps: 3)
  prog.progressive?.should be_true
  prog.normalized?.should be_true
  prog.steps.should eq(3)
  prog.start_strength.should eq(1.0_f32)
  prog.end_strength.should eq(0.0_f32)

  expect_raises(ArgumentError) { Garnet::Graphics::BackdropBlur.new(-1.0) }
  expect_raises(ArgumentError) { Garnet::Graphics::BackdropBlur.new(33.0) }
  expect_raises(ArgumentError) { Garnet::Graphics::BackdropBlur.new(4.0, steps: 0) }
  expect_raises(ArgumentError) { Garnet::Graphics::BackdropBlur.new(4.0, steps: 5) }
  expect_raises(ArgumentError) { Garnet::Graphics::BackdropBlur.new(4.0, start_strength: 1.5) }

  drawing = Garnet::Graphics::Drawing.record do |r|
    r.backdrop_blur(uniform, 200, 80)
    r.progressive_blur(prog, 200, 80) do
      r.draw_mesh(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white)))
    end
  end
  drawing.size.should eq(2)
  bop = drawing[0].as(Garnet::Graphics::BackdropBlurOp)
  bop.blur.should eq(uniform)
  bop.width.should eq(200_f32)
  bop.height.should eq(80_f32)

  pop = drawing[1].as(Garnet::Graphics::ProgressiveBlurOp)
  pop.blur.should eq(prog)
  pop.content.size.should eq(1)
end
