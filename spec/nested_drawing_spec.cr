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
