require "spec"
require "../src/garnet-graphics"

module GraphicsStreamingSpec
  alias G = Garnet::Graphics

  describe G::StreamingTexture do
    it "publishes whole frames and hands each revision to an uploader once" do
      stream = G::StreamingTexture.new(2, 1)
      stream.texture.resource.source.should be_a(G::StreamingSource)
      stream.texture.resource.source.as(G::StreamingSource).stream.should be(stream)
      stream.region.width.should eq(2)
      stream.revision.should eq(1_u64)
      uploaded = [] of Bytes
      seen = stream.upload_since(0_u64) { |pixels| uploaded << pixels.dup }
      seen.should eq(1_u64)
      uploaded.should eq([Bytes.new(8)])
      stream.upload_since(seen) { raise "unchanged revisions are not uploaded" }.should eq(seen)

      stream.update(Bytes[1, 2, 3, 4, 5, 6, 7, 8])
      seen = stream.upload_since(seen) { |pixels| uploaded << pixels.dup }
      seen.should eq(2_u64)
      uploaded.last.should eq(Bytes[1, 2, 3, 4, 5, 6, 7, 8])

      # A padded source row; the back buffer is the frame from two updates ago.
      stream.update(Bytes[9, 9, 9, 9, 8, 8, 8, 8, 0, 0], stride: 10)
      stream.write do |pixels|
        pixels.should eq(Bytes[1, 2, 3, 4, 5, 6, 7, 8])
        pixels.fill(7_u8)
      end
      stream.revision.should eq(4_u64)
      stream.upload_since(seen) { |pixels| uploaded << pixels.dup }.should eq(4_u64)
      uploaded.last.should eq(Bytes.new(8, 7_u8))
      expect_raises(ArgumentError) { stream.update(Bytes.new(4)) }
    end

    it "never hands a torn frame to an uploader on another thread" do
      stream = G::StreamingTexture.new(64, 64)
      done = Atomic(Bool).new(false)
      torn = Atomic(Int32).new(0)
      uploads = Atomic(Int32).new(0)
      reader = Thread.new do
        seen = 0_u64
        # The writer may finish before this thread first runs (thread start
        # is slow on Windows), so read once more after it is done.
        loop do
          finished = done.get
          seen = stream.upload_since(seen) do |pixels|
            first = pixels[0]
            torn.add(1) unless pixels.all?(first)
            uploads.add(1)
          end
          break if finished
          Thread.yield
        end
      end
      frame = Bytes.new(64 * 64 * 4)
      200.times do |index|
        frame.fill((index % 251).to_u8)
        stream.update(frame)
      end
      done.set(true)
      reader.join
      torn.get.should eq(0)
      uploads.get.should be > 0
      stream.revision.should eq(201_u64)
    end
  end
end
