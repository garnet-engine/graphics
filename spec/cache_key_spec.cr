require "spec"
require "weak_ref"
require "../src/garnet-graphics"

private class CacheKeyProbe
  getter payload = Bytes.new(1024)
end

# Fills an identity-keyed table the way renderer caches do, keeping nothing
# else alive. A helper keeps the objects out of the caller's stack slots.
private def fill(table : Hash(UInt64, WeakRef(CacheKeyProbe)), count : Int32) : Nil
  count.times do
    probe = CacheKeyProbe.new
    table[Garnet::Graphics.cache_key(probe)] = WeakRef.new(probe)
  end
end

describe "Garnet::Graphics.cache_key" do
  it "is stable per object and never equals the raw address" do
    probe = CacheKeyProbe.new
    Garnet::Graphics.cache_key(probe).should eq(Garnet::Graphics.cache_key(probe))
    Garnet::Graphics.cache_key(probe).should_not eq(probe.object_id)
    Garnet::Graphics.cache_key(CacheKeyProbe.new).should_not eq(Garnet::Graphics.cache_key(probe))
  end

  it "doesn't keep keyed objects alive, so cache WeakRefs clear" do
    table = {} of UInt64 => WeakRef(CacheKeyProbe)
    fill(table, 2000)
    4.times { GC.collect }
    alive = table.count { |_, reference| !reference.value.nil? }
    # Raw object_id keys kept all 2000 alive (bdwgc scans Hash storage
    # conservatively); hidden keys leave only conservative stragglers.
    alive.should be < 100
  end

  it "lets the residency ledger drop collected entries" do
    ledger = Garnet::Graphics::Residency.new
    table = {} of UInt64 => WeakRef(CacheKeyProbe)
    fill(table, 1000)
    table.each_key { |key| ledger.touch({1_u8, key}, 1024_i64) }
    # A collection during the fill can reuse an address, so count the keys.
    ledger.bytes.should eq(table.size * 1024)
    4.times { GC.collect }
    table.each { |key, reference| ledger.remove({1_u8, key}) if reference.value.nil? }
    ledger.bytes.should be < 100 * 1024
  end
end
