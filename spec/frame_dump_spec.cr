require "spec"
require "file_utils"
require "../src/garnet-graphics"

private class FakeProfilingRenderer
  include Garnet::Graphics::DrawingRenderer

  getter velocity_times = [] of Tuple(Float32, Float32)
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
    if frame.output.velocity?
      @velocity_times << {frame.environment.time, frame.environment.uniforms(frame.eye)[91]}
    end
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

  it "reads the latest frame without allocating and builds dumps on demand" do
    profiler = Garnet::Graphics::FrameProfiler.new("fake", dump_path: nil)
    profiler.latest.should be_nil
    profiler.enabled = true
    timings = Garnet::Graphics::GPUTimings.new
    timings.publish([Garnet::Graphics::GPUPassTiming.new("scene", 2.0), Garnet::Graphics::GPUPassTiming.new("bloom", 0.5)])
    profiler.begin_frame
    profiler.record_pass(Garnet::Graphics::RenderPassDump.new("scene", 64, 64, 1, "rgba8", 3, 4, 5_i64, 1.0))
    profiler.record_pass(Garnet::Graphics::RenderPassDump.new("2d", 64, 64, 1, "rgba8", 1, 1, 2_i64, 0.5))
    profiler.end_frame(timings).should be_true
    profiler.end_frame(timings).should be_false
    profiler.latest_frame.should eq(1_u64)
    profiler.latest_gpu_milliseconds.should eq(2.5)
    profiler.latest_cpu_milliseconds.should be >= 0.0
    passes = [] of {String, Float64?}
    profiler.each_latest_pass { |pass| passes << {pass.name, pass.gpu_milliseconds} }
    passes.should eq([{"scene", 2.0}, {"2d", nil}, {"bloom", 0.5}])
    dump = profiler.latest.should_not be_nil
    # Built once per frame: a second call returns the same copy.
    profiler.latest.should_not(be_nil).passes.should be(dump.passes)
    dump.passes.map(&.name).should eq(["scene", "2d", "bloom"])

    # The next frame reuses the buffers; the earlier dump keeps its copy.
    profiler.begin_frame
    profiler.record_pass(Garnet::Graphics::RenderPassDump.new("2d", 64, 64, 1, "rgba8", 1, 1, 2_i64, 0.5))
    profiler.end_frame
    dump.passes.size.should eq(3)
    profiler.latest.should_not(be_nil).passes.map(&.name).should eq(["2d"])
    profiler.latest_gpu_milliseconds.should be_nil

    profiler.clear
    profiler.latest.should be_nil
    profiler.frames.should eq(2_u64)
    profiler.each_latest_pass { raise "no passes after clear" }
  end

  it "records frames without allocating once its buffers have grown" do
    profiler = Garnet::Graphics::FrameProfiler.new("fake", dump_path: nil)
    profiler.enabled = true
    timings = Garnet::Graphics::GPUTimings.new
    timings.publish([Garnet::Graphics::GPUPassTiming.new("scene", 1.0), Garnet::Graphics::GPUPassTiming.new("ssao", 0.25),
                     Garnet::Graphics::GPUPassTiming.new("2d", 0.5)])
    mesh = Garnet::Graphics::Mesh3D.new(
      Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 0_f32, 1_f32, 0_f32]),
      Garnet::Graphics::Stream(UInt32).new([0_u32, 1_u32, 2_u32]),
    )
    material = Garnet::Graphics::Material3D.new(Garnet::Color::WHITE)
    draws = Array.new(6) { |index| Garnet::Graphics::Draw3D.new(mesh, Garnet::Math::Mat4.identity.translate(index.to_f32, 0_f32, 0_f32), material: material) }
    frame = Garnet::Graphics::Frame3D.new(draws, Garnet::Math::Mat4.identity, Garnet::Graphics::RenderTarget.new(64, 64))
    gpu_total = 0.0
    triangles = 0_i64
    record = -> do
      profiler.begin_frame
      count, instances, tris = profiler.stats_3d(frame)
      profiler.record_pass(Garnet::Graphics::RenderPassDump.new("scene", 64, 64, 1, "rgba8", count, instances, tris, 0.1))
      profiler.record_pass(Garnet::Graphics::RenderPassDump.new("2d", 64, 64, 1, "rgba8", 2, 2, 4_i64, 0.1))
      profiler.end_frame(timings)
      profiler.each_latest_pass { |pass| triangles += pass.triangles }
      gpu_total += profiler.latest_gpu_milliseconds || 0.0
      nil
    end
    10.times { record.call }
    before = GC.stats.total_bytes
    1000.times { record.call }
    allocated = GC.stats.total_bytes - before
    allocated.should eq(0)
    profiler.frames.should eq(1010_u64)
    triangles.should eq(1010_i64 * 10)
    gpu_total.should be_close(1010 * 1.75, 1e-6)
  end
end

private alias ClockG = Garnet::Graphics

describe "velocity clock history" do
  it "carries an explicit clock through scaled and jittered frames without changing the original environment" do
    camera = Garnet::Math::Mat4.identity
    target = ClockG::RenderTarget.new(16, 16)
    frame = ClockG::Frame3D.new([] of ClockG::Draw3D, camera, target, environment: ClockG::Environment3D.new(time: 2_f32))
    frame.previous_time = 0_f32
    copy = frame.with_target(ClockG::RenderTarget.new(8, 8)).with_view_projection(camera)
    velocity = copy.velocity_frame
    velocity.environment.uniforms(frame.eye)[91].should eq(0_f32)
    velocity.environment.scene_uniforms[0].should eq(2_f32)
    frame.environment.uniforms(frame.eye)[91].should eq(2_f32)
    expect_raises(ArgumentError) { frame.velocity_frame(previous_time: Float32::NAN) }
  end

  it "pairs clocks for TAA and standalone motion blur and resets on camera cuts" do
    renderer = FakeProfilingRenderer.new
    target = ClockG::RenderTarget.new(16, 16)
    [2_f32, 3_f32, 4_f32, 5_f32, 6_f32].each_with_index do |time, index|
      frame = ClockG::Frame3D.new([] of ClockG::Draw3D, Garnet::Math::Mat4.identity, target,
        environment: ClockG::Environment3D.new(time: time))
      frame.taa = ClockG::TAA3D.new if index < 2
      frame.motion_blur = ClockG::MotionBlur3D.new(0.5_f32) if index > 0
      renderer.reset_taa_history if index == 4
      renderer.render(frame)
    end
    renderer.velocity_times.should eq([{2_f32, 2_f32}, {3_f32, 2_f32}, {4_f32, 3_f32}, {5_f32, 4_f32}, {6_f32, 6_f32}])
  end
end

describe Garnet::Graphics::FrameProfiler do
  it "attributes a labelled color view inside the editor separately from its container and auxiliary passes" do
    renderer = FakeProfilingRenderer.new
    renderer.frame_profiler.enabled = true
    name = "material.preview.17"
    renderer.fake_timings.publish([
      Garnet::Graphics::GPUPassTiming.new(name, 0.25),
      Garnet::Graphics::GPUPassTiming.new("editor.ui", 1.75),
    ])
    target = Garnet::Graphics::RenderTarget.new(64, 64)
    frame = Garnet::Graphics::Frame3D.new([Garnet::Graphics::Draw3D.new(Garnet::Graphics::Mesh3D::PLANE)],
      Garnet::Math::Mat4.identity, target)
    Garnet::Graphics::FrameProfiler.pass_name_for_3d(frame, "editor.ui").should eq("editor.ui")
    expect_raises(ArgumentError, /blank/) { frame.profile_label = "  " }
    expect_raises(ArgumentError, /color frame/) { frame.depth_frame.profile_label = name }
    frame.profile_label = name
    frame.depth_frame.profile_label.should be_nil
    frame.velocity_frame.profile_label.should be_nil
    frame.normal_roughness_frame.profile_label.should be_nil
    view = frame.with_target(target).with_view_projection(frame.view_projection)
    drawing = Garnet::Graphics::Drawing.record do |canvas|
      canvas.draw_view(view, Garnet::Math::Rect.new(0_f32, 0_f32, 64_f32, 64_f32))
    end
    renderer.with_pass_hint("editor.ui") { renderer.render(drawing, target, samples: 1) }
    passes = renderer.frame_profiler.latest.should_not(be_nil).passes
    passes.map(&.name).should eq([name, "editor.ui"])
    passes.map(&.gpu_milliseconds).should eq([0.25, 1.75])
    passes.first.triangles.should eq(2)
  end
end
