require "spec"
require "../src/garnet-graphics"

module AutoCollectSpec
  class FakeRenderer
    include Garnet::Graphics::ResidentCache
    getter collections = 0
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

    private def render_storage_active? : Bool
      false
    end

    private def finish_cache_release : Nil
    end

    private def check : Nil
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
