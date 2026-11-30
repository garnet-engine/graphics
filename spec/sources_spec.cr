require "spec"
require "../src/garnet-graphics"
require "file/tempfile"

alias C = Garnet::Content

describe "content sources" do
  it "opens independent read-only memory cursors" do
    bytes = Bytes[1, 2, 3]
    source = C::MemorySource.new(bytes)
    bytes[0] = 9
    a = source.open
    b = source.open
    begin
      a.read_byte.should eq(1)
      a.read_byte.should eq(2)
      b.read_byte.should eq(1)
      b.seek(2)
      b.read_byte.should eq(3)
      expect_raises(IO::Error) { a.write_byte(7_u8) }
    ensure
      a.close
      b.close
    end
  end

  it "reopens a file revision and rejects a changed source" do
    File.tempfile("garnet-source") do |file|
      file.write(Bytes[1, 2, 3]); file.flush
      source = C::FileSource.new(file.path)
      source.open do |a|
        source.open do |b|
          a.read_byte.should eq(1)
          a.read_byte.should eq(2)
          b.read_byte.should eq(1)
        end
      end
      File.write(file.path, Bytes[4, 5, 6])
      expect_raises(C::ChangedSource) { source.open { |_| } }
    end
  end

  it "loads texture metadata separately and delegates GPU preparation" do
    info = Garnet::Graphics::ImageInfo.new(1, 1)
    source = C::MemorySource.new(Bytes[255, 0, 0, 255])
    texture = Garnet::Graphics::Texture.load(source, Garnet::Graphics::RGBA8Decoder.new(info))
    texture.width.should eq(1)
    texture.resource.source.same?(source).should be_true
    texture.resource.info.should eq(info)
  end

  it "allows mesh streams to reopen binary content rather than retaining arrays" do
    io = IO::Memory.new
    [1_f32, 2_f32].each { |v| io.write_bytes(v, IO::ByteFormat::LittleEndian) }
    File.tempfile("garnet-stream") do |file|
      file.write(io.to_slice); file.flush
      stream = Garnet::Graphics::Stream(Float32).from_source(C::FileSource.new(file.path), 2)
      stream.to_a.should eq([1_f32, 2_f32])
      stream.source.should be_a(C::FileSource)
    end
  end
end

it "takes an immutable copy of a decoded RGBA slice within one image allocation" do
  pixels = Bytes.new(1024 * 1024, 42_u8)
  before = GC.stats.total_bytes
  image = Garnet::Graphics::Image.new(512, 512, pixels)
  allocated = GC.stats.total_bytes - before
  allocated.should be < (pixels.size + 64 * 1024)
  pixels[0] = 0_u8
  image.pixels[0].should eq(42_u8)
end

it "snapshots packed mesh arrays in one allocation and reads complete little-endian words" do
  indices = Array.new(262144) { |i| (0xabc0000 + i).to_u32 }
  start = GC.stats.total_bytes
  stream = Garnet::Graphics::Stream(UInt32).new(indices)
  (GC.stats.total_bytes - start).should be < (indices.size * 4 + 64 * 1024)
  stream.source.open { |io| io.read_bytes(UInt32, IO::ByteFormat::LittleEndian).should eq(indices.first) }
  stream.to_a.should eq(indices)
  indices[0] = 0_u32
  stream[0].should eq(0xabc0000_u32)
end
