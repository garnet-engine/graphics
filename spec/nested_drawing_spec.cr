require "spec"
require "../src/garnet-graphics"

private class StackDrawingRenderer
  include Garnet::Graphics::DrawingRenderer

  getter submissions = 0

  def render(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget)
    render_into(draws, target, nil)
  end

  private def render_into(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget, destination : Garnet::Graphics::Texture?)
    @submissions += 1
    destination || Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(target.width, target.height, Bytes.new(target.width*target.height*4, 0_u8)))
  end

  private def destroy_transient(texture : Garnet::Graphics::Texture) : Nil
  end

  private def check
  end
end

# UI trees nest a clip per scrolling panel; each level recurses through the
# renderer's drawing dispatcher.
private def nested_clips(depth : Int32) : Garnet::Graphics::Drawing
  drawing = Garnet::Graphics::Drawing.record do |canvas|
    canvas.draw_mesh(Garnet::Graphics::Drawing.quad, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white)))
  end
  depth.times do
    clip = Garnet::Graphics::RectangleClipOp.new(drawing, Garnet::Graphics::RectangleClip.new(8_f32, 8_f32), Garnet::Math::Mat4.identity)
    drawing = Garnet::Graphics::Drawing.adopt([clip.as(Garnet::Graphics::DrawingOp)])
  end
  drawing
end

private class ScissorDrawingRenderer < StackDrawingRenderer
  getter recorded_draws = [] of Garnet::Graphics::Draw

  private def supports_drawing_scissor? : Bool
    true
  end

  private def render_into(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget, destination : Garnet::Graphics::Texture?)
    @recorded_draws = draws.to_a.dup
    super
  end
end

it "renders deeply nested clips on a secondary thread's small stack" do
  # Secondary threads get 512 KB of stack on macOS. The editor renders its UI
  # on one, and an inlined dispatcher used about 80 KB per clip level.
  renderer = StackDrawingRenderer.new
  drawing = nested_clips(24)
  done = Channel(Int32).new(1)
  thread = Thread.new("nested-drawing") do
    renderer.render(drawing, Garnet::Graphics::RenderTarget.new(4, 4))
    done.send(renderer.submissions)
  end
  thread.join
  done.receive.should be > 24
end

it "intersects nested rectangular clips into a single scissored pass and drops empty intersections" do
  renderer = ScissorDrawingRenderer.new
  quad = Garnet::Graphics::Drawing.record do |canvas|
    canvas.draw_mesh(Garnet::Graphics::Drawing.quad, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white)))
  end
  inner = Garnet::Graphics::RectangleClipOp.new(
    quad,
    Garnet::Graphics::RectangleClip.new(10_f32, 10_f32),
    Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(6_f32, 4_f32, 0_f32)))
  outer = Garnet::Graphics::RectangleClipOp.new(
    Garnet::Graphics::Drawing.adopt([inner.as(Garnet::Graphics::DrawingOp)]),
    Garnet::Graphics::RectangleClip.new(12_f32, 12_f32),
    Garnet::Math::Mat4.identity)
  disjoint_inner = Garnet::Graphics::RectangleClipOp.new(
    quad,
    Garnet::Graphics::RectangleClip.new(4_f32, 4_f32),
    Garnet::Math::Mat4.translation(Garnet::Math::Vec3.new(20_f32, 20_f32, 0_f32)))
  disjoint_outer = Garnet::Graphics::RectangleClipOp.new(
    Garnet::Graphics::Drawing.adopt([disjoint_inner.as(Garnet::Graphics::DrawingOp)]),
    Garnet::Graphics::RectangleClip.new(12_f32, 12_f32),
    Garnet::Math::Mat4.identity)
  drawing = Garnet::Graphics::Drawing.adopt([outer.as(Garnet::Graphics::DrawingOp), disjoint_outer.as(Garnet::Graphics::DrawingOp)])
  renderer.render(drawing, Garnet::Graphics::RenderTarget.new(24, 24), samples: 1)
  renderer.submissions.should eq(1)
  renderer.recorded_draws.size.should eq(1)
  renderer.recorded_draws.first.drawing_scissor.should eq(Garnet::Graphics::DrawingScissor.new(6, 4, 12, 12))
end

it "preserves intersected drawing scissors in flatten_simple_2d?" do
  renderer = ScissorDrawingRenderer.new
  mesh = Garnet::Graphics::Drawing.quad
  material = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white))
  inner = Garnet::Graphics::Drawing.record(&.draw_mesh(mesh, material))
  inner_clip = Garnet::Graphics::RectangleClipOp.new(
    inner,
    Garnet::Graphics::RectangleClip.new(100_f32, 100_f32),
    Garnet::Math::Mat4.identity.translate(20_f32, 40_f32),
  )
  outer_clip = Garnet::Graphics::RectangleClipOp.new(
    Garnet::Graphics::Drawing.adopt([inner_clip.as(Garnet::Graphics::DrawingOp)]),
    Garnet::Graphics::RectangleClip.new(80_f32, 80_f32),
    Garnet::Math::Mat4.identity.translate(10_f32, 50_f32),
  )
  drawing = Garnet::Graphics::Drawing.adopt([outer_clip.as(Garnet::Graphics::DrawingOp)])
  draws = renderer.flatten_simple_2d?(drawing, 200, 200).should_not be_nil
  draws.size.should eq(1)
  draws.first.drawing_scissor.should eq(Garnet::Graphics::DrawingScissor.new(20, 50, 90, 130))
end

it "keeps outer draws unclipped and clips nested LayerOp inside RectangleClipOp" do
  renderer = ScissorDrawingRenderer.new
  quad = Garnet::Graphics::Drawing.record do |canvas|
    canvas.draw_mesh(Garnet::Graphics::Drawing.quad, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white)))
  end
  # A top bar emitted before the scroll clip, plus a scroll clip containing both a
  # regular draw and a masked LayerOp (e.g. a rounded-clip TextField inside a ScrollView).
  masked_child = Garnet::Graphics::LayerOp.new(quad, 1_f32, quad)
  clip_content = Garnet::Graphics::Drawing.adopt([
    Garnet::Graphics::PictureOp.new(quad).as(Garnet::Graphics::DrawingOp),
    masked_child.as(Garnet::Graphics::DrawingOp),
  ])
  scroll_clip = Garnet::Graphics::RectangleClipOp.new(
    clip_content,
    Garnet::Graphics::RectangleClip.new(100_f32, 100_f32),
    Garnet::Math::Mat4.identity.translate(0_f32, 50_f32),
  )
  drawing = Garnet::Graphics::Drawing.adopt([
    Garnet::Graphics::PictureOp.new(quad).as(Garnet::Graphics::DrawingOp),
    scroll_clip.as(Garnet::Graphics::DrawingOp),
  ])
  renderer.render(drawing, Garnet::Graphics::RenderTarget.new(200, 200), samples: 1)
  # The final submission must keep the outer top bar draw (unclipped) separate from
  # the clipped subtree draw (scissored strictly to y=[50..150]).
  renderer.recorded_draws.size.should eq(2)
  renderer.recorded_draws[0].drawing_scissor.should be_nil
  renderer.recorded_draws[1].drawing_scissor.should eq(Garnet::Graphics::DrawingScissor.new(0, 50, 100, 150))
end

it "bounds scratch storage across many separately clipped masked controls" do
  renderer = ScissorDrawingRenderer.new
  bytes = 64_i64 * 64 * 4
  renderer.transient_active_limit = 5 * bytes
  quad = nested_clips(0)
  masked = Garnet::Graphics::LayerOp.new(quad, 1_f32, quad)
  content = Garnet::Graphics::Drawing.adopt([masked.as(Garnet::Graphics::DrawingOp)])
  siblings = Array(Garnet::Graphics::DrawingOp).new(32) do |i|
    Garnet::Graphics::RectangleClipOp.new(content, Garnet::Graphics::RectangleClip.new(8_f32, 8_f32),
      Garnet::Math::Mat4.identity.translate((i % 8) * 8_f32, (i // 8) * 8_f32))
  end
  drawing = Garnet::Graphics::Drawing.adopt(siblings)
  renderer.render(drawing, Garnet::Graphics::RenderTarget.new(64, 64), samples: 1)
  renderer.transient_active_bytes.should eq(0)
  renderer.transient_peak_active_bytes.should be <= 5 * bytes
  renderer.transient_reuses.should be > 30
end
