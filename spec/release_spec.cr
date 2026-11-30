require "spec"
require "../src/garnet-graphics"

module ReleaseSpec
  class Handle
    getter? closed = false

    def close : Nil
      @closed = true
    end
  end

  record TextureEntry, native : Handle
  record BufferEntry, handle : Handle

  # A renderer double that keeps the real ResidentCache bookkeeping.
  class FakeRenderer
    include Garnet::Graphics::ResidentCache
    getter finishes = 0
    getter presents = 0
    @closed = false
    @textures = {} of UInt64 => TextureEntry
    @floats = {} of UInt64 => BufferEntry
    @indices = {} of UInt64 => BufferEntry

    def cache(texture : Garnet::Graphics::Texture) : Handle
      handle = Handle.new
      @textures[Garnet::Graphics.cache_key(texture.resource)] = TextureEntry.new(handle)
      cache_texture(texture.resource)
      handle
    end

    def cache(stream : Garnet::Graphics::Stream(Float32)) : Handle
      handle = Handle.new
      @floats[Garnet::Graphics.cache_key(stream)] = BufferEntry.new(handle)
      cache_stream(stream)
      handle
    end

    def cache(stream : Garnet::Graphics::Stream(UInt32)) : Handle
      handle = Handle.new
      @indices[Garnet::Graphics.cache_key(stream)] = BufferEntry.new(handle)
      cache_stream(stream)
      handle
    end

    def present : Nil
      release_cycle { @presents += 1 }
    end

    def collect
    end

    private def render_storage_active? : Bool
      false
    end

    private def finish_cache_release : Nil
      @finishes += 1
    end

    private def discard_cached_buffer(handle) : Nil
      handle.close
    end

    private def release_cached_texture(native) : Nil
      native.close
    end

    private def check : Nil
    end
  end
end

describe "Garnet::Graphics::ResidentCache#release" do
  it "frees a released texture only after a whole present has completed" do
    renderer = ReleaseSpec::FakeRenderer.new
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(4, 4, Bytes.new(64)))
    handle = renderer.cache(texture)
    renderer.cached_resource_bytes.should eq(64)
    renderer.release(texture)
    renderer.pending_releases.should eq(1)
    # The present that is starting may still draw it.
    renderer.present
    handle.closed?.should be_false
    # One more full present: now the GPU has finished with every frame that saw it.
    renderer.present
    handle.closed?.should be_true
    renderer.finishes.should eq(1)
    renderer.pending_releases.should eq(0)
    renderer.cached_resource_bytes.should eq(0)
    renderer.released_bytes.should eq(64)
  end

  it "releases a mesh's buffers and reports the bytes as native pressure" do
    renderer = ReleaseSpec::FakeRenderer.new
    mesh = Garnet::Graphics::Mesh.new(Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32]),
      Garnet::Graphics::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32]),
      Garnet::Graphics::Stream(UInt32).new([0_u32, 1_u32, 2_u32]))
    handles = [renderer.cache(mesh.positions), renderer.cache(mesh.uvs), renderer.cache(mesh.indices)]
    Garnet::GCRuntime.take_native_pressure
    renderer.release(mesh)
    2.times { renderer.present }
    handles.all?(&.closed?).should be_true
    Garnet::GCRuntime.take_native_pressure.should eq(24 + 24 + 12)
  end

  it "accepts releases from another thread" do
    renderer = ReleaseSpec::FakeRenderer.new
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16)))
    handle = renderer.cache(texture)
    Thread.new { renderer.release(texture) }.join
    2.times { renderer.present }
    handle.closed?.should be_true
  end

  it "ignores releases of resources that were never cached" do
    renderer = ReleaseSpec::FakeRenderer.new
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(2, 2, Bytes.new(16)))
    renderer.release(texture)
    2.times { renderer.present }
    renderer.released_bytes.should eq(0)
    renderer.finishes.should eq(1)
  end
end
