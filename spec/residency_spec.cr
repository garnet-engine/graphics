require "spec"
require "weak_ref"
require "../src/garnet-graphics"

it "accounts resident allocations and evicts least recently used cache entries" do
  budget = Garnet::Graphics::Residency.new(100_i64)
  budget.touch({0_u8, 1_u64}, 60_i64)
  budget.touch({1_u8, 2_u64}, 40_i64)
  budget.touch({0_u8, 1_u64}, 60_i64)
  budget.touch({2_u8, 3_u64}, 40_i64)
  evicted = [] of Tuple(UInt8, UInt64)
  budget.trim { |key| evicted << key }
  evicted.should eq([{1_u8, 2_u64}])
  budget.bytes.should eq(100)
  budget.remove({0_u8, 1_u64})
  budget.bytes.should eq(40)
  budget.limit = 0_i64
  budget.trim { |key| evicted << key }
  budget.bytes.should eq(0)
end

it "keys caches without keeping the keyed objects alive" do
  keys = {} of UInt64 => Int32
  refs = [] of WeakRef(Garnet::Graphics::Stream(Float32))
  500.times do |i|
    stream = Garnet::Graphics::Stream(Float32).new(Array(Float32).new(1024, 1_f32))
    keys[Garnet::Graphics.cache_key(stream)] = i
    refs << WeakRef.new(stream)
  end
  GC.collect
  GC.collect
  # Conservative stack scanning may pin a stray object or two; a key that is
  # the object's address would pin all of them.
  refs.count { |ref| !ref.value.nil? }.should be < 10
end
