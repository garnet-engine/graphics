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
