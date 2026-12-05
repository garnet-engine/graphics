require "spec"
require "compress/zlib"
require "../src/garnet-graphics"

private def ase_write_string(io : IO, text : String) : Nil
  bytes = text.to_slice
  io.write_bytes(bytes.size.to_u16, IO::ByteFormat::LittleEndian)
  io.write(bytes)
end

private def ase_chunk(chunk_type : UInt16, &) : Bytes
  body = IO::Memory.new
  yield body
  body_bytes = body.to_slice
  out_io = IO::Memory.new
  out_io.write_bytes((6 + body_bytes.size).to_u32, IO::ByteFormat::LittleEndian)
  out_io.write_bytes(chunk_type, IO::ByteFormat::LittleEndian)
  out_io.write(body_bytes)
  out_io.to_slice
end

private def ase_frame(duration_ms : UInt16, chunks : Array(Bytes)) : Bytes
  total = 16 + chunks.sum(&.size)
  io = IO::Memory.new
  io.write_bytes(total.to_u32, IO::ByteFormat::LittleEndian)
  io.write_bytes(Garnet::Graphics::Aseprite::FRAME_MAGIC, IO::ByteFormat::LittleEndian)
  io.write_bytes(chunks.size.to_u16, IO::ByteFormat::LittleEndian)
  io.write_bytes(duration_ms, IO::ByteFormat::LittleEndian)
  io.write(Bytes.new(2, 0_u8))
  io.write_bytes(chunks.size.to_u32, IO::ByteFormat::LittleEndian)
  chunks.each { |chunk| io.write(chunk) }
  io.to_slice
end

private def ase_document(width : UInt16, height : UInt16, depth : UInt16, frames : Array(Bytes), transparent_index : UInt8 = 0_u8) : Bytes
  total = 128 + frames.sum(&.size)
  io = IO::Memory.new
  io.write_bytes(total.to_u32, IO::ByteFormat::LittleEndian)
  io.write_bytes(Garnet::Graphics::Aseprite::FILE_MAGIC, IO::ByteFormat::LittleEndian)
  io.write_bytes(frames.size.to_u16, IO::ByteFormat::LittleEndian)
  io.write_bytes(width, IO::ByteFormat::LittleEndian)
  io.write_bytes(height, IO::ByteFormat::LittleEndian)
  io.write_bytes(depth, IO::ByteFormat::LittleEndian)
  io.write_bytes(1_u32, IO::ByteFormat::LittleEndian)   # flags
  io.write_bytes(100_u16, IO::ByteFormat::LittleEndian) # default speed
  io.write(Bytes.new(8, 0_u8))
  io.write_byte(transparent_index)
  io.write(Bytes.new(3, 0_u8))
  io.write_bytes(256_u16, IO::ByteFormat::LittleEndian)
  io.write(Bytes.new(128 - io.pos.to_i32, 0_u8))
  frames.each { |frame| io.write(frame) }
  io.to_slice
end

private def ase_layer_chunk(name : String, *, visible : Bool = true, type : UInt16 = 0_u16,
                            child_level : UInt16 = 0_u16, blend : UInt16 = 0_u16, opacity : UInt8 = 255_u8) : Bytes
  ase_chunk(Garnet::Graphics::Aseprite::CHUNK_LAYER) do |io|
    io.write_bytes(visible ? 1_u16 : 0_u16, IO::ByteFormat::LittleEndian)
    io.write_bytes(type, IO::ByteFormat::LittleEndian)
    io.write_bytes(child_level, IO::ByteFormat::LittleEndian)
    io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
    io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
    io.write_bytes(blend, IO::ByteFormat::LittleEndian)
    io.write_byte(opacity)
    io.write(Bytes.new(3, 0_u8))
    ase_write_string(io, name)
  end
end

private def ase_compressed_cel(layer_index : UInt16, x : Int16, y : Int16, w : UInt16, h : UInt16,
                               pixels : Bytes, *, opacity : UInt8 = 255_u8) : Bytes
  zlib_io = IO::Memory.new
  Compress::Zlib::Writer.open(zlib_io, &.write(pixels))
  ase_chunk(Garnet::Graphics::Aseprite::CHUNK_CEL) do |io|
    io.write_bytes(layer_index, IO::ByteFormat::LittleEndian)
    io.write_bytes(x, IO::ByteFormat::LittleEndian)
    io.write_bytes(y, IO::ByteFormat::LittleEndian)
    io.write_byte(opacity)
    io.write_bytes(2_u16, IO::ByteFormat::LittleEndian) # compressed image
    io.write_bytes(0_i16, IO::ByteFormat::LittleEndian) # z_index
    io.write(Bytes.new(5, 0_u8))
    io.write_bytes(w, IO::ByteFormat::LittleEndian)
    io.write_bytes(h, IO::ByteFormat::LittleEndian)
    io.write(zlib_io.to_slice)
  end
end

private def ase_linked_cel(layer_index : UInt16, x : Int16, y : Int16, target_frame : UInt16) : Bytes
  ase_chunk(Garnet::Graphics::Aseprite::CHUNK_CEL) do |io|
    io.write_bytes(layer_index, IO::ByteFormat::LittleEndian)
    io.write_bytes(x, IO::ByteFormat::LittleEndian)
    io.write_bytes(y, IO::ByteFormat::LittleEndian)
    io.write_byte(255_u8)
    io.write_bytes(1_u16, IO::ByteFormat::LittleEndian) # linked cel
    io.write_bytes(0_i16, IO::ByteFormat::LittleEndian)
    io.write(Bytes.new(5, 0_u8))
    io.write_bytes(target_frame, IO::ByteFormat::LittleEndian)
  end
end

describe Garnet::Graphics::Aseprite do
  it "parses binary RGBA .aseprite files with compressed/linked cels, groups, tags, slices, and user data" do
    # Frame 0: base red 2x2 cel on layer 0 + hidden layer 1 + tag + slice + user data
    red_pixels = Bytes[
      200, 0, 0, 255, 200, 0, 0, 255,
      200, 0, 0, 255, 200, 0, 0, 255,
    ]
    green_pixel = Bytes[0, 255, 0, 255]
    blue_pixel = Bytes[0, 0, 255, 255]

    tags_chunk = ase_chunk(Garnet::Graphics::Aseprite::CHUNK_TAGS) do |io|
      io.write_bytes(2_u16, IO::ByteFormat::LittleEndian)
      io.write(Bytes.new(8, 0_u8))
      # Tag 0: idle (0..1 forward)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write_bytes(1_u16, IO::ByteFormat::LittleEndian)
      io.write_byte(0_u8)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write(Bytes.new(10, 0_u8))
      ase_write_string(io, "idle")
      # Tag 1: bounce (0..2 ping-pong)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write_bytes(2_u16, IO::ByteFormat::LittleEndian)
      io.write_byte(2_u8)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write(Bytes.new(10, 0_u8))
      ase_write_string(io, "bounce")
    end

    slice_chunk = ase_chunk(Garnet::Graphics::Aseprite::CHUNK_SLICE) do |io|
      io.write_bytes(1_u32, IO::ByteFormat::LittleEndian) # 1 key
      io.write_bytes(3_u32, IO::ByteFormat::LittleEndian) # 9-patch + pivot
      io.write_bytes(0_u32, IO::ByteFormat::LittleEndian)
      ase_write_string(io, "hitbox")
      io.write_bytes(0_u32, IO::ByteFormat::LittleEndian) # frame 0
      io.write_bytes(0_i32, IO::ByteFormat::LittleEndian)
      io.write_bytes(0_i32, IO::ByteFormat::LittleEndian)
      io.write_bytes(2_u32, IO::ByteFormat::LittleEndian)
      io.write_bytes(2_u32, IO::ByteFormat::LittleEndian)
      # 9-patch center
      io.write_bytes(1_i32, IO::ByteFormat::LittleEndian)
      io.write_bytes(1_i32, IO::ByteFormat::LittleEndian)
      io.write_bytes(1_u32, IO::ByteFormat::LittleEndian)
      io.write_bytes(1_u32, IO::ByteFormat::LittleEndian)
      # pivot
      io.write_bytes(1_i32, IO::ByteFormat::LittleEndian)
      io.write_bytes(2_i32, IO::ByteFormat::LittleEndian)
    end

    user_data_chunk = ase_chunk(Garnet::Graphics::Aseprite::CHUNK_USER_DATA) do |io|
      io.write_bytes(1_u32, IO::ByteFormat::LittleEndian)
      ase_write_string(io, "solid_box")
    end

    frame0 = ase_frame(100_u16, [
      ase_layer_chunk("base", visible: true),
      ase_layer_chunk("hidden_group", visible: false, type: 1_u16, child_level: 0_u16),
      ase_layer_chunk("child_in_hidden", visible: true, child_level: 1_u16),
      ase_compressed_cel(0_u16, 0_i16, 0_i16, 2_u16, 2_u16, red_pixels),
      ase_compressed_cel(2_u16, 0_i16, 0_i16, 1_u16, 1_u16, green_pixel),
      tags_chunk,
      slice_chunk,
      user_data_chunk,
    ])
    frame1 = ase_frame(200_u16, [
      ase_linked_cel(0_u16, 0_i16, 0_i16, 0_u16),
    ])
    frame2 = ase_frame(150_u16, [
      ase_compressed_cel(0_u16, 1_i16, 1_i16, 1_u16, 1_u16, blue_pixel),
    ])

    raw = ase_document(2_u16, 2_u16, 32_u16, [frame0, frame1, frame2])
    doc = Garnet::Graphics::Aseprite::Document.load(Garnet::Content::MemorySource.new(raw))

    doc.width.should eq(2)
    doc.height.should eq(2)
    doc.frames.size.should eq(3)
    doc.layers.map(&.name).should eq(["base", "hidden_group", "child_in_hidden"])

    # Frame 0: child_in_hidden is hidden by parent group -> pixel (0,0) stays red (200,0,0,255)
    img0 = doc.frame_image(0).bytes
    img0[0, 4].should eq(Bytes[200, 0, 0, 255])
    # With include_hidden: true, green overlays (0,0)
    doc.frame_image(0, include_hidden: true).bytes[0, 4].should eq(Bytes[0, 255, 0, 255])

    # Frame 1 links to frame 0's base cel
    doc.frame_image(1).bytes[0, 4].should eq(Bytes[200, 0, 0, 255])

    # Frame 2 places a blue pixel at (1, 1)
    img2 = doc.frame_image(2).bytes
    img2[0, 4].should eq(Bytes[0, 0, 0, 0])
    img2[12, 4].should eq(Bytes[0, 0, 255, 255])

    # Tags, ping-pong expansion, and time sampling
    doc.tag_sequence("bounce").should eq([{0, 100}, {1, 200}, {2, 150}, {1, 200}])
    doc.sample_frame("bounce", 50).should eq(0)
    doc.sample_frame("bounce", 150).should eq(1)
    doc.sample_frame("bounce", 350).should eq(2)
    doc.sample_frame("bounce", 500).should eq(1)

    # Slice with 9-patch, pivot, and attached user data
    slice = doc.slice?("hitbox")
    slice.should_not be_nil
    slice.try(&.user_data.try(&.text)).should eq("solid_box")
    slice.try(&.first_key.try(&.center)).should eq({1, 1, 1, 1})
    slice.try(&.first_key.try(&.pivot)).should eq({1, 2})

    # Pack composited frames into a SpriteAtlas
    atlas = doc.to_atlas(padding: 1)
    atlas.has?("frame_0").should be_true
    atlas.has?("frame_1").should be_true
    atlas.has?("frame_2").should be_true
    atlas["frame_2"].width.should eq(2)
  end

  it "parses 8-bit indexed .aseprite files using the palette chunk and transparent index" do
    palette_chunk = ase_chunk(Garnet::Graphics::Aseprite::CHUNK_PALETTE) do |io|
      io.write_bytes(2_u32, IO::ByteFormat::LittleEndian) # size
      io.write_bytes(0_u32, IO::ByteFormat::LittleEndian) # first
      io.write_bytes(1_u32, IO::ByteFormat::LittleEndian) # last
      io.write(Bytes.new(8, 0_u8))
      # index 0 (transparent)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write(Bytes[0, 0, 0, 255])
      # index 1 (orange)
      io.write_bytes(0_u16, IO::ByteFormat::LittleEndian)
      io.write(Bytes[255, 128, 0, 255])
    end

    frame0 = ase_frame(100_u16, [
      palette_chunk,
      ase_layer_chunk("indexed"),
      ase_compressed_cel(0_u16, 0_i16, 0_i16, 2_u16, 1_u16, Bytes[0_u8, 1_u8]),
    ])

    raw = ase_document(2_u16, 1_u16, 8_u16, [frame0], transparent_index: 0_u8)
    doc = Garnet::Graphics::Aseprite::Document.parse(raw)
    pixels = doc.frame_image(0).bytes
    pixels[0, 4].should eq(Bytes[0, 0, 0, 0])
    pixels[4, 4].should eq(Bytes[255, 128, 0, 255])

    expect_raises(Garnet::Graphics::Error) { Garnet::Graphics::Aseprite::Document.parse("BAD".to_slice) }
  end

  it "parses Aseprite JSON sprite sheet exports (hash and array layouts)" do
    texture = Garnet::Graphics::Texture.new(Garnet::Graphics::Image.new(64, 32, Bytes.new(64 * 32 * 4, 255_u8)))
    json_hash = <<-JSON
      {
        "frames": {
          "hero 0.ase": {
            "frame": {"x": 0, "y": 0, "w": 16, "h": 16},
            "rotated": false,
            "trimmed": true,
            "spriteSourceSize": {"x": 2, "y": 4, "w": 16, "h": 16},
            "sourceSize": {"w": 24, "h": 24},
            "duration": 100
          },
          "hero 1.ase": {
            "frame": {"x": 16, "y": 0, "w": 16, "h": 16},
            "rotated": false,
            "trimmed": false,
            "spriteSourceSize": {"x": 0, "y": 0, "w": 16, "h": 16},
            "sourceSize": {"w": 16, "h": 16},
            "duration": 200
          }
        },
        "meta": {
          "frameTags": [
            {"name": "run", "from": 0, "to": 1, "direction": "forward"}
          ],
          "slices": [
            {
              "name": "panel",
              "keys": [{"frame": 0, "bounds": {"x": 0, "y": 0, "w": 16, "h": 16}, "center": {"x": 4, "y": 4, "w": 8, "h": 8}, "pivot": {"x": 8, "y": 16}}]
            }
          ]
        }
      }
      JSON

    sheet = Garnet::Graphics::Aseprite::SpriteSheet.from_json(json_hash, texture)
    sheet.frames.size.should eq(2)
    sheet.region(0).trim_x.should eq(2)
    sheet.region(0).original_width.should eq(24)
    sheet.sample("run", 50).x.should eq(0)
    sheet.sample("run", 150).x.should eq(16)
    sheet.slice?("panel").try(&.first_key.try(&.center)).should eq({4, 4, 8, 8})
    sheet.slice?("panel").try(&.first_key.try(&.pivot)).should eq({8, 16})

    json_array = <<-JSON
      {
        "frames": [
          {"filename": "a", "frame": {"x": 0, "y": 0, "w": 16, "h": 16}, "duration": 80},
          {"filename": "b", "frame": {"x": 16, "y": 0, "w": 16, "h": 16}, "duration": 80}
        ],
        "meta": {"frameTags": [{"name": "walk", "from": 0, "to": 1, "direction": "reverse"}]}
      }
      JSON
    arr_sheet = Garnet::Graphics::Aseprite::SpriteSheet.from_json(json_array, texture)
    arr_sheet.tag_frames("walk").map(&.name).should eq(["b", "a"])
  end
end
