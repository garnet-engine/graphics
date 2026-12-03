require "spec"
require "file_utils"
require "../src/garnet-graphics"

private class FakeProfilingRenderer
  include Garnet::Graphics::DrawingRenderer

  getter fake_timings = Garnet::Graphics::GPUTimings.new

  def gpu_timings : Garnet::Graphics::GPUTimings?
    @fake_timings
  end

  def renderer_backend_name : String
    "fake-gpu"
  end

  def render(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget) : Garnet::Graphics::Texture
    Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(target.width, target.height, Bytes.new(target.width * target.height * 4, 0_u8)))
  end

  private def render_into(draws : Enumerable(Garnet::Graphics::Draw), target : Garnet::Graphics::RenderTarget,
                          destination : Garnet::Graphics::Texture?) : Garnet::Graphics::Texture
    destination || render(draws, target)
  end

  private def render_scene_3d(frame : Garnet::Graphics::Frame3D) : Garnet::Graphics::Texture
    Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(frame.target.width, frame.target.height, Bytes.new(frame.target.width * frame.target.height * 4, 0_u8)))
  end

  private def check : Nil
  end

  private def destroy_transient(texture : Garnet::Graphics::Texture) : Nil
  end
end

describe Garnet::Graphics::FrameProfiler do
  it "records 2D and 3D pass metrics, merges GPU timings, and writes GARNET_RENDER_DUMP JSON" do
    dir = File.join(Dir.tempdir, "garnet-frame-dump-#{Random::Secure.hex(6)}")
    dump_file = File.join(dir, "passes.json")
    begin
      renderer = FakeProfilingRenderer.new
      renderer.frame_profiler.dump_path = dump_file
      renderer.fake_timings.publish([
        Garnet::Graphics::GPUPassTiming.new("scene", 1.25),
        Garnet::Graphics::GPUPassTiming.new("ssao", 0.45),
        Garnet::Graphics::GPUPassTiming.new("2d", 0.30),
      ])

      mesh = Garnet::Graphics::Mesh3D.new(
        Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
        Garnet::Graphics::Stream(UInt32).new([0_u32, 1_u32, 2_u32]),
      )
      material = Garnet::Graphics::Material3D.new(Garnet::Color::WHITE)
      # Two opaque draws of the same mesh+material batch into 1 draw call, 2 instances, 2 triangles.
      frame = Garnet::Graphics::Frame3D.new(
        [
          Garnet::Graphics::Draw3D.new(mesh, Garnet::Math::Mat4.identity, material: material),
          Garnet::Graphics::Draw3D.new(mesh, Garnet::Math::Mat4.identity.translate(2_f32, 0_f32, 0_f32), material: material),
        ],
        Garnet::Math::Mat4.identity,
        Garnet::Graphics::RenderTarget.new(320, 180, format: Garnet::Graphics::ColorFormat::RGBA16F, msaa: 4),
      )

      drawing = Garnet::Graphics::Drawing.record do |canvas|
        canvas.draw_view(frame, Garnet::Math::Rect.new(0_f32, 0_f32, 320_f32, 180_f32))
      end
      renderer.render(drawing, Garnet::Graphics::RenderTarget.new(320, 180), samples: 1)

      dump = renderer.frame_profiler.latest.should_not be_nil
      dump.frame.should eq(1_u64)
      dump.backend.should eq("fake-gpu")
      dump.total_gpu_milliseconds.should eq(2.0)

      scene_pass = dump.passes.find(&.name.==("scene")).should_not be_nil
      scene_pass.width.should eq(320)
      scene_pass.height.should eq(180)
      scene_pass.msaa.should eq(4)
      scene_pass.format.should eq("rgba16f")
      scene_pass.draws.should eq(1)
      scene_pass.instances.should eq(2)
      scene_pass.triangles.should eq(2_i64)
      scene_pass.gpu_milliseconds.should eq(1.25)

      ssao_pass = dump.passes.find(&.name.==("ssao")).should_not be_nil
      ssao_pass.gpu_milliseconds.should eq(0.45)

      File.file?(dump_file).should be_true
      parsed = JSON.parse(File.read(dump_file))
      parsed["version"].should eq(1)
      parsed["backend"].should eq("fake-gpu")
      parsed["totals"]["triangles"].as_i64.should be >= 2_i64
      parsed["passes"].as_a.map(&.["name"].as_s).should contain("scene")
      parsed["passes"].as_a.map(&.["name"].as_s).should contain("2d")
    ensure
      FileUtils.rm_rf(dir)
    end
  end

  it "does no recording when disabled and dump_path is unset" do
    renderer = FakeProfilingRenderer.new
    renderer.frame_profiler.dump_path = nil
    renderer.frame_profiler.enabled = false

    drawing = Garnet::Graphics::Drawing.record do |canvas|
      canvas.draw_image(Garnet::Graphics::TextureRegion.new(Garnet::Graphics::Drawing.white), 16, 16)
    end
    renderer.render(drawing, Garnet::Graphics::RenderTarget.new(32, 32), samples: 1)

    renderer.frame_profiler.latest.should be_nil
    renderer.frame_profiler.frames.should eq(0_u64)
  end
end
