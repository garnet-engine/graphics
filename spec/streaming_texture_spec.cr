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

    it "updates rectangles of the published frame and uploads only those" do
      stream = G::StreamingTexture.new(4, 2, color_space: G::ColorSpace::Linear)
      seen = stream.upload_since(0_u64) { }
      # A 2x1 rectangle from a padded source row.
      stream.update(G::PixelRect.new(1, 1, 2, 1), Bytes[1, 1, 1, 1, 2, 2, 2, 2, 0, 0, 0, 0], stride: 12)
      stream.update(G::PixelRect.new(3, 0, 1, 1), Bytes[3, 3, 3, 3])
      stream.revision.should eq(3_u64)
      rects = [] of G::PixelRect
      frame = Bytes.empty
      seen = stream.upload_since(seen) { |pixels, rect| rects << rect; frame = pixels.dup }
      seen.should eq(3_u64)
      rects.should eq([G::PixelRect.new(1, 1, 2, 1), G::PixelRect.new(3, 0, 1, 1)])
      frame[12, 4].should eq(Bytes[3, 3, 3, 3])
      frame[20, 8].should eq(Bytes[1, 1, 1, 1, 2, 2, 2, 2])
      frame[0, 4].should eq(Bytes.new(4))

      # An uploader that already has the first rectangle gets only the second.
      stream.update(G::PixelRect.new(0, 0, 1, 1), Bytes[4, 4, 4, 4])
      stream.update(G::PixelRect.new(0, 1, 1, 1), Bytes[5, 5, 5, 5])
      rects.clear
      stream.upload_since(4_u64) { |_, rect| rects << rect }.should eq(5_u64)
      rects.should eq([G::PixelRect.new(0, 1, 1, 1)])

      # A renderer from before the rectangles, or behind a whole update, gets the whole frame.
      whole = G::PixelRect.new(0, 0, 4, 2)
      rects.clear
      stream.upload_since(0_u64) { |_, rect| rects << rect }
      rects.should eq([whole])
      stream.update(Bytes.new(32, 9_u8))
      stream.update(G::PixelRect.new(1, 0, 1, 1), Bytes[6, 6, 6, 6])
      rects.clear
      stream.upload_since(5_u64) { |pixels, rect| rects << rect; frame = pixels.dup }
      rects.should eq([whole])
      frame[4, 4].should eq(Bytes[6, 6, 6, 6])
      frame[0, 4].should eq(Bytes.new(4, 9_u8))

      # PixelUpload.region addresses a rectangle of the whole frame.
      region = G::PixelUpload.region(stream.info, frame, G::PixelRect.new(1, 0, 2, 2))
      region.packed.should eq(Bytes[6, 6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9])
      expect_raises(ArgumentError) { stream.update(G::PixelRect.new(3, 1, 2, 1), Bytes.new(8)) }
      expect_raises(ArgumentError) { stream.update(G::PixelRect.new(0, 0, 0, 1), Bytes.new(4)) }
    end

    it "falls back to whole uploads when rectangles cover the frame or history runs out" do
      stream = G::StreamingTexture.new(2, 1)
      seen = stream.upload_since(0_u64) { }
      stream.update(G::PixelRect.new(0, 0, 1, 1), Bytes[1, 1, 1, 1])
      stream.update(G::PixelRect.new(1, 0, 1, 1), Bytes[2, 2, 2, 2])
      rects = [] of G::PixelRect
      stream.upload_since(seen) { |_, rect| rects << rect }
      rects.should eq([G::PixelRect.new(0, 0, 2, 1)])

      big = G::StreamingTexture.new(256, 1)
      seen = big.upload_since(0_u64) { }
      (G::StreamingTexture::HISTORY + 1).times { |x| big.update(G::PixelRect.new(x, 0, 1, 1), Bytes[1, 1, 1, 1]) }
      rects.clear
      big.upload_since(seen) { |_, rect| rects << rect }
      rects.should eq([G::PixelRect.new(0, 0, 256, 1)])
      rects.clear
      big.upload_since(big.revision - 2) { |_, rect| rects << rect }
      rects.should eq([G::PixelRect.new(G::StreamingTexture::HISTORY - 1, 0, 1, 1), G::PixelRect.new(G::StreamingTexture::HISTORY, 0, 1, 1)])

      mipmapped = G::StreamingTexture.new(4, 4, mipmaps: true)
      seen = mipmapped.upload_since(0_u64) { }
      mipmapped.update(G::PixelRect.new(0, 0, 1, 1), Bytes[1, 1, 1, 1])
      rects.clear
      mipmapped.upload_since(seen) { |_, rect| rects << rect }
      rects.should eq([G::PixelRect.new(0, 0, 4, 4)])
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
