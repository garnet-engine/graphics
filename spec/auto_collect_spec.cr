require "spec"
require "../src/garnet-graphics"

module AutoCollectSpec
  class FakeRenderer
    include Garnet::Graphics::ResidentCache
    getter collections = 0
    property? storage_active = false
    @closed = false
    @textures = {} of UInt64 => Nil
    @floats = {} of UInt64 => Nil
    @indices = {} of UInt64 => Nil

    def collect
      @collections += 1
    end

    def present
      auto_collect
    end

    def with_scope(&)
      @storage_active = true
      begin
        yield
      ensure
        @storage_active = false
        trim_resident_storage
      end
    end

    def record_stream(stream : Garnet::Graphics::Stream(Float32)) : Nil
      cache_stream(stream)
    end

    private def render_storage_active? : Bool
      @storage_active
    end

    private def finish_cache_release : Nil
    end

    private def check : Nil
    end
  end

  class PageAlignedRenderer < FakeRenderer
    private def stream_gpu_bytes(logical_bytes : Int64) : Int64
      return 0_i64 if logical_bytes <= 0
      ((logical_bytes + 16_383_i64) // 16_384_i64) * 16_384_i64
    end
  end
end

describe Garnet::Graphics::ResidentCache do
  it "sweeps dead cache entries from present once the interval elapses" do
    renderer = AutoCollectSpec::FakeRenderer.new
    renderer.auto_collect_interval.should eq(2.seconds)
    renderer.auto_collect_interval = 30.milliseconds
    renderer.present
    renderer.present
    renderer.collections.should eq(0)
    sleep 40.milliseconds
    renderer.present
    renderer.collections.should eq(1)
    renderer.present
    renderer.collections.should eq(1)
  end

  it "runs deferred auto_collect when exiting render_scope if present happened inside with_frame_targets" do
    renderer = AutoCollectSpec::FakeRenderer.new
    renderer.auto_collect_interval = 20.milliseconds
    renderer.with_scope { renderer.present }
    renderer.collections.should eq(0)
    sleep 30.milliseconds
    renderer.with_scope do
      renderer.present
      # Must not collect while render_scope is active.
      renderer.collections.should eq(0)
    end
    # Runs immediately when the outermost scope exits.
    renderer.collections.should eq(1)
  end

  it "accounts for backend page-aligned stream GPU bytes in residency tracking" do
    renderer = AutoCollectSpec::PageAlignedRenderer.new
    tiny = Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 1_f32, 1_f32])
    renderer.record_stream(tiny)
    renderer.cached_resource_bytes.should eq(16_384_i64)
  end

  it "tracks newly synthesized ephemeral meshes in DrawBatcher2D.batch" do
    tex = Garnet::Graphics::Drawing.white
    mat = Garnet::Graphics::Material.new(Garnet::Graphics::TextureRegion.new(tex))
    draws = [
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, mat),
      Garnet::Graphics::Draw.new(Garnet::Graphics::Drawing::QUAD, mat),
    ]
    ephemeral = [] of Garnet::Graphics::Mesh
    batched = Garnet::Graphics::DrawBatcher2D.batch(draws, ephemeral)
    batched.size.should eq(1)
    ephemeral.size.should eq(1)
    ephemeral.first.positions.same?(batched.first.mesh.positions).should be_true
    ephemeral.first.positions.same?(Garnet::Graphics::Drawing::QUAD.positions).should be_false

    # Unmerged single draws are NOT marked ephemeral.
    single_ephemeral = [] of Garnet::Graphics::Mesh
    single = Garnet::Graphics::DrawBatcher2D.batch([draws.first], single_ephemeral)
    single.size.should eq(1)
    single_ephemeral.should be_empty
  end

  it "can be turned off" do
    renderer = AutoCollectSpec::FakeRenderer.new
    renderer.auto_collect_interval = nil
    renderer.present
    sleep 5.milliseconds
    renderer.present
    renderer.collections.should eq(0)
    expect_raises(ArgumentError) { renderer.auto_collect_interval = -1.second }
  end
end
