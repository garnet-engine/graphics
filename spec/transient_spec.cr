require "spec"
require "../src/garnet-graphics"

it "reuses scoped scratch targets while enforcing idle and active byte budgets" do
  destroyed = [] of Garnet::Graphics::Texture
  pool = Garnet::Graphics::TransientTargets.new(->(texture : Garnet::Graphics::Texture) { destroyed << texture; nil }, 64_i64, 128_i64)
  target = Garnet::Graphics::RenderTarget.new(4, 4)
  allocations = 0
  allocate = -> {
    allocations += 1
    Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(4, 4, Bytes.new(64, 0_u8)))
  }
  a = pool.acquire(target) { allocate.call }
  b = pool.acquire(target) { allocate.call }
  a.resource.same?(b.resource).should be_false
  expect_raises(Garnet::Graphics::TransientBudgetExceeded) { pool.acquire(target) { allocate.call } }
  pool.release_since(0, keep: b)
  pool.active_bytes.should eq(64)
  pool.idle_bytes.should eq(64)
  c = pool.acquire(target) { allocate.call }
  c.resource.same?(a.resource).should be_true
  allocations.should eq(2)
  pool.release_since(0)
  pool.idle_bytes.should eq(64)
  destroyed.size.should eq(1)
  pool.clear
  destroyed.size.should eq(2)
  pool.idle_bytes.should eq(0)
end

it "leaves a scratch scope recoverable after allocation failure" do
  pool = Garnet::Graphics::TransientTargets.new(->(_texture : Garnet::Graphics::Texture) { nil })
  expect_raises(IO::Error) { pool.acquire(Garnet::Graphics::RenderTarget.new(2, 2)) { raise IO::Error.new("allocation failed") } }
  pool.active_bytes.should eq(0)
  pool.idle_bytes.should eq(0)
  pool.clear
end

it "raises typed graphics errors rooted in Garnet::Error" do
  pool = Garnet::Graphics::TransientTargets.new(->(_texture : Garnet::Graphics::Texture) { nil })
  pool.acquire(Garnet::Graphics::RenderTarget.new(2, 2)) do
    Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16, 0_u8)))
  end
  expect_raises(Garnet::Graphics::Error, "active scratch storage") { pool.clear }
  {Garnet::Graphics::ClosedError, Garnet::Graphics::BackendError,
   Garnet::Graphics::IncompatibleDevice, Garnet::Graphics::TransientBudgetExceeded}.each do |type|
    type.new.should be_a(Garnet::Graphics::Error)
  end
  Garnet::Graphics::Error.new.should be_a(Garnet::Error)
end

private class HiDpiMockRenderer
  include Garnet::Graphics::DrawingRenderer

  getter rendered_extents = [] of Tuple(Int32, Int32)

  def render(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget) : Garnet::Graphics::Texture
    @rendered_extents << {target.width, target.height}
    # Logical GPU-sized texture metadata without allocating gigabytes of CPU pixels.
    Garnet::Graphics::StorageImage.new(target.width, target.height, target.format).to_texture
  end

  def render_into(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget, destination : Garnet::Graphics::Texture?) : Garnet::Graphics::Texture
    destination || render(draws, target)
  end

  def readback(texture : Garnet::Graphics::Texture) : Garnet::Graphics::Image
    Garnet::Graphics::Image.new(1, 1, Bytes.new(4, 0_u8))
  end

  private def destroy_transient(texture : Garnet::Graphics::Texture) : Nil
  end

  private def check : Nil
  end
end

it "steps 2x drawing supersampling down to 1x on HiDPI targets so post-processing never exceeds the transient budget" do
  renderer = HiDpiMockRenderer.new
  drawing = Garnet::Graphics::Drawing.record do |canvas|
    chain = Garnet::Graphics::EffectChain.new([
      Garnet::Graphics::ToneMap.new,
      Garnet::Graphics::Vignette.new(intensity: 0.3_f32),
    ] of Garnet::Graphics::ImageEffect)
    canvas.effects(chain) do
      canvas.draw_mesh(Garnet::Graphics::Drawing::QUAD, Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white)))
    end
  end

  # Maximized 16" Retina framebuffer (3456x2234): 2x supersampled HDR would require > 512MB,
  # so DrawingRenderer steps down to native 1x without raising TransientBudgetExceeded.
  output = renderer.render(drawing, Garnet::Graphics::RenderTarget.new(3456, 2234), samples: 2)
  output.width.should eq(3456)
  output.height.should eq(2234)
  renderer.rendered_extents.all? { |ext| ext[0] <= 3456 && ext[1] <= 2234 }.should be_true

  # Standard 1280x720 window still uses full 2x supersampling (2560x1440 internal target).
  renderer.rendered_extents.clear
  small_out = renderer.render(drawing, Garnet::Graphics::RenderTarget.new(1280, 720), samples: 2)
  small_out.width.should eq(1280)
  small_out.height.should eq(720)
  renderer.rendered_extents.any? { |ext| ext[0] == 2560 && ext[1] == 1440 }.should be_true
end
