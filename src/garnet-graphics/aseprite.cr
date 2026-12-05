require "compress/zlib"
require "json"
require "./image"
require "./sprite_atlas"

module Garnet::Graphics
  # Pure-Crystal Aseprite loader supporting both native binary `.ase`/`.aseprite`
  # documents (with full layer/cel/palette compositing, tags, slices, and user data)
  # and Aseprite's exported JSON sprite-sheet metadata (array or hash format).
  module Aseprite
    FILE_MAGIC  = 0xA5E0_u16
    FRAME_MAGIC = 0xF1FA_u16

    CHUNK_OLD_PALETTE_4  = 0x0004_u16
    CHUNK_OLD_PALETTE_11 = 0x0011_u16
    CHUNK_LAYER          = 0x2004_u16
    CHUNK_CEL            = 0x2005_u16
    CHUNK_TAGS           = 0x2018_u16
    CHUNK_PALETTE        = 0x2019_u16
    CHUNK_USER_DATA      = 0x2020_u16
    CHUNK_SLICE          = 0x2022_u16

    enum ColorDepth : UInt16
      Indexed   =  8
      Grayscale = 16
      RGBA      = 32
    end

    enum LoopDirection : UInt8
      Forward         = 0
      Reverse         = 1
      PingPong        = 2
      PingPongReverse = 3

      def self.parse_name(name : String?) : self
        case name.try(&.downcase)
        when "reverse"          then Reverse
        when "pingpong"         then PingPong
        when "pingpong_reverse" then PingPongReverse
        else                         Forward
        end
      end
    end

    enum LayerType : UInt16
      Normal  = 0
      Group   = 1
      Tilemap = 2
    end

    enum BlendMode : UInt16
      Normal     =  0
      Multiply   =  1
      Screen     =  2
      Overlay    =  3
      Darken     =  4
      Lighten    =  5
      Difference = 10
      Addition   = 16
    end

    record RGBA, r : UInt8, g : UInt8, b : UInt8, a : UInt8

    record UserData, text : String? = nil, color : RGBA? = nil

    record Layer,
      index : Int32,
      name : String,
      type : LayerType,
      flags : UInt16,
      child_level : UInt16,
      blend_mode : UInt16,
      opacity : UInt8,
      user_data : UserData? = nil do
      def visible? : Bool
        (flags & 1_u16) != 0
      end

      def editable? : Bool
        (flags & 2_u16) != 0
      end

      def group? : Bool
        type.group?
      end
    end

    record Cel,
      layer_index : Int32,
      x : Int16,
      y : Int16,
      opacity : UInt8,
      cel_type : UInt16,
      z_index : Int16,
      width : UInt16 = 0_u16,
      height : UInt16 = 0_u16,
      pixels : Bytes = Bytes.empty,
      linked_frame : UInt16? = nil,
      user_data : UserData? = nil

    record Frame, index : Int32, duration_ms : Int32, cels : Array(Cel)

    record Tag,
      name : String,
      from_frame : Int32,
      to_frame : Int32,
      direction : LoopDirection = LoopDirection::Forward,
      repeat : Int32 = 0,
      user_data : UserData? = nil do
      # Returns the ordered frame indices for one loop cycle of this tag.
      def frame_indices : Array(Int32)
        forward = (from_frame..to_frame).to_a
        case direction
        in .forward?
          forward
        in .reverse?
          forward.reverse
        in .ping_pong?
          forward.size <= 2 ? forward : forward + forward[1...-1].reverse
        in .ping_pong_reverse?
          rev = forward.reverse
          rev.size <= 2 ? rev : rev + rev[1...-1].reverse
        end
      end
    end

    record SliceKey,
      frame : Int32,
      x : Int32,
      y : Int32,
      width : Int32,
      height : Int32,
      center : Tuple(Int32, Int32, Int32, Int32)? = nil,
      pivot : Tuple(Int32, Int32)? = nil

    record SliceData,
      name : String,
      keys : Array(SliceKey),
      user_data : UserData? = nil do
      def first_key : SliceKey?
        keys.first?
      end
    end

    # Parsed binary `.ase` / `.aseprite` document.
    class Document
      getter width : Int32
      getter height : Int32
      getter color_depth : ColorDepth
      getter transparent_index : UInt8
      getter palette : Array(RGBA)
      getter layers : Array(Layer)
      getter frames : Array(Frame)
      getter tags : Array(Tag)
      getter slices : Array(SliceData)

      def initialize(@width : Int32, @height : Int32, @color_depth : ColorDepth,
                     @transparent_index : UInt8, @palette : Array(RGBA), @layers : Array(Layer),
                     @frames : Array(Frame), @tags : Array(Tag), @slices : Array(SliceData))
      end

      def self.load(source : Content::Source) : self
        bytes = source.open(&.getb_to_end)
        parse(bytes)
      end

      def self.parse(bytes : Bytes) : self
        BinaryParser.new(bytes).parse
      end

      def tag?(name : String) : Tag?
        @tags.find { |tag| tag.name == name }
      end

      def slice?(name : String) : SliceData?
        @slices.find { |slice| slice.name == name }
      end

      # Returns `{frame_index, duration_ms}` pairs for one playback cycle of *tag_name*.
      def tag_sequence(tag_name : String) : Array(Tuple(Int32, Int32))
        tag = tag?(tag_name) || raise KeyError.new("Unknown Aseprite tag: #{tag_name}")
        tag.frame_indices.map do |idx|
          frame = @frames[idx]
          {idx, frame.duration_ms}
        end
      end

      # Returns the frame index active at *elapsed_ms* inside *tag_name* (looping).
      def sample_frame(tag_name : String, elapsed_ms : Number) : Int32
        sequence = tag_sequence(tag_name)
        raise Error.new("Aseprite tag #{tag_name.inspect} has no frames") if sequence.empty?
        total = sequence.sum { |(_, dur)| {dur, 1}.max }
        target = elapsed_ms.to_i64 % total
        target += total if target < 0
        cursor = 0_i64
        sequence.each do |(idx, dur)|
          cursor += {dur, 1}.max
          return idx if target < cursor
        end
        sequence.last[0]
      end

      # Composites frame *frame_index* into an RGBA8 `Garnet::Graphics::Image`.
      def frame_image(frame_index : Int32, *, include_hidden : Bool = false) : Image
        raise IndexError.new("Frame index out of range: #{frame_index}") unless 0 <= frame_index < @frames.size
        canvas = Bytes.new(@width * @height * 4, 0_u8)
        visibility = compute_layer_visibility(include_hidden)
        ordered = ordered_cels(@frames[frame_index])
        ordered.each do |cel|
          next unless 0 <= cel.layer_index < @layers.size
          next unless visibility[cel.layer_index]
          layer = @layers[cel.layer_index]
          next if layer.group?
          resolved = resolve_cel(cel)
          next unless resolved && resolved.width > 0 && resolved.height > 0
          composite_cel(canvas, resolved, layer)
        end
        Image.new(@width, @height, canvas)
      end

      # Composites every frame and packs them into a `SpriteAtlas` keyed `"frame_0"`, `"frame_1"`, ...
      def to_atlas(*, width : Int32? = nil, max_height : Int32? = nil, padding : Int32 = 1) : SpriteAtlas
        images = {} of String => Image
        @frames.size.times do |idx|
          images["frame_#{idx}"] = frame_image(idx)
        end
        cols = ::Math.sqrt(@frames.size.to_f64).ceil.to_i32
        cols = 1 if cols < 1
        rows = (@frames.size + cols - 1) // cols
        cell_w = @width + padding * 2
        cell_h = @height + padding * 2
        atlas_w = width || (cols * cell_w)
        atlas_h = max_height || (rows * cell_h + cell_h)
        SpriteAtlas.pack(images, width: atlas_w, max_height: atlas_h, padding: padding)
      end

      private def compute_layer_visibility(include_hidden : Bool) : Array(Bool)
        return Array(Bool).new(@layers.size, true) if include_hidden
        result = Array(Bool).new(@layers.size, false)
        stack = [] of Tuple(UInt16, Bool)
        @layers.each_with_index do |layer, idx|
          while !stack.empty? && stack.last[0] >= layer.child_level
            stack.pop
          end
          parent_visible = stack.empty? ? true : stack.last[1]
          vis = parent_visible && layer.visible?
          result[idx] = vis
          stack << {layer.child_level, vis} if layer.group?
        end
        result
      end

      private def ordered_cels(frame : Frame) : Array(Cel)
        frame.cels.sort_by { |cel| {cel.layer_index + cel.z_index.to_i32, cel.z_index.to_i32, cel.layer_index} }
      end

      private def resolve_cel(cel : Cel) : Cel?
        if linked = cel.linked_frame
          idx = linked.to_i32
          return unless 0 <= idx < @frames.size
          target = @frames[idx].cels.find { |candidate| candidate.layer_index == cel.layer_index }
          return unless target
          Cel.new(cel.layer_index, cel.x, cel.y, cel.opacity, target.cel_type, cel.z_index,
            target.width, target.height, target.pixels, nil, cel.user_data)
        else
          cel
        end
      end

      private def composite_cel(canvas : Bytes, cel : Cel, layer : Layer) : Nil
        combined_opacity = ((cel.opacity.to_i32 * layer.opacity.to_i32) + 127) // 255
        return if combined_opacity <= 0
        cw = cel.width.to_i32
        ch = cel.height.to_i32
        ox = cel.x.to_i32
        oy = cel.y.to_i32

        ch.times do |cel_y|
          dy = oy + cel_y
          next unless 0 <= dy < @height
          cw.times do |cel_x|
            dx = ox + cel_x
            next unless 0 <= dx < @width
            sr, sg, sb, sa = read_cel_pixel(cel.pixels, cel_y * cw + cel_x)
            next if sa == 0_u8
            eff_a = ((sa.to_i32 * combined_opacity) + 127) // 255
            next if eff_a == 0
            blend_pixel(canvas, (dy * @width + dx) * 4, sr, sg, sb, eff_a, layer.blend_mode)
          end
        end
      end

      private def read_cel_pixel(pixels : Bytes, pixel_index : Int32) : Tuple(UInt8, UInt8, UInt8, UInt8)
        case @color_depth
        in .rgba?
          base = pixel_index * 4
          return {0_u8, 0_u8, 0_u8, 0_u8} if base + 3 >= pixels.size
          {pixels[base], pixels[base + 1], pixels[base + 2], pixels[base + 3]}
        in .grayscale?
          base = pixel_index * 2
          return {0_u8, 0_u8, 0_u8, 0_u8} if base + 1 >= pixels.size
          v = pixels[base]
          {v, v, v, pixels[base + 1]}
        in .indexed?
          return {0_u8, 0_u8, 0_u8, 0_u8} if pixel_index >= pixels.size
          entry = pixels[pixel_index]
          return {0_u8, 0_u8, 0_u8, 0_u8} if entry == @transparent_index
          rgba = @palette[entry.to_i32]? || RGBA.new(0_u8, 0_u8, 0_u8, 255_u8)
          {rgba.r, rgba.g, rgba.b, rgba.a}
        end
      end

      private def blend_pixel(canvas : Bytes, dst : Int32, sr : UInt8, sg : UInt8, sb : UInt8, sa : Int32, mode : UInt16) : Nil
        dr = canvas[dst].to_i32
        dg = canvas[dst + 1].to_i32
        db = canvas[dst + 2].to_i32
        da = canvas[dst + 3].to_i32

        br, bg, bb = blend_rgb(dr, dg, db, sr.to_i32, sg.to_i32, sb.to_i32, mode)
        if da == 0
          canvas[dst] = sr
          canvas[dst + 1] = sg
          canvas[dst + 2] = sb
          canvas[dst + 3] = sa.to_u8
          return
        end

        inv_sa = 255 - sa
        out_a = sa + (da * inv_sa + 127) // 255
        return if out_a == 0
        # Porter-Duff source-over using blended color for overlapping coverage.
        src_r = (br * da + sr.to_i32 * (255 - da) + 127) // 255
        src_g = (bg * da + sg.to_i32 * (255 - da) + 127) // 255
        src_b = (bb * da + sb.to_i32 * (255 - da) + 127) // 255
        canvas[dst] = ((src_r * sa + dr * da * inv_sa // 255) // out_a).clamp(0, 255).to_u8
        canvas[dst + 1] = ((src_g * sa + dg * da * inv_sa // 255) // out_a).clamp(0, 255).to_u8
        canvas[dst + 2] = ((src_b * sa + db * da * inv_sa // 255) // out_a).clamp(0, 255).to_u8
        canvas[dst + 3] = out_a.clamp(0, 255).to_u8
      end

      private def blend_rgb(dr : Int32, dg : Int32, db : Int32, sr : Int32, sg : Int32, sb : Int32, mode : UInt16) : Tuple(Int32, Int32, Int32)
        case mode
        when BlendMode::Multiply.value
          {(dr * sr) // 255, (dg * sg) // 255, (db * sb) // 255}
        when BlendMode::Screen.value
          {255 - ((255 - dr) * (255 - sr)) // 255, 255 - ((255 - dg) * (255 - sg)) // 255, 255 - ((255 - db) * (255 - sb)) // 255}
        when BlendMode::Darken.value
          { {dr, sr}.min, {dg, sg}.min, {db, sb}.min }
        when BlendMode::Lighten.value
          { {dr, sr}.max, {dg, sg}.max, {db, sb}.max }
        when BlendMode::Difference.value
          {(dr - sr).abs, (dg - sg).abs, (db - sb).abs}
        when BlendMode::Addition.value
          { {dr + sr, 255}.min, {dg + sg, 255}.min, {db + sb, 255}.min }
        else
          {sr, sg, sb}
        end
      end
    end

    # Parsed Aseprite JSON sprite-sheet export (`aseprite -b --sheet --data`).
    class SpriteSheet
      record SheetFrame,
        name : String,
        region : TextureRegion,
        duration_ms : Int32

      getter texture : Texture
      getter frames : Array(SheetFrame)
      getter tags : Array(Tag)
      getter slices : Array(SliceData)

      def initialize(@texture : Texture, @frames : Array(SheetFrame), @tags : Array(Tag), @slices : Array(SliceData))
      end

      def self.load(source : Content::Source, texture : Texture) : self
        source.open { |io| from_json(io, texture) }
      end

      def self.from_json(input : IO | String, texture : Texture) : self
        doc = JSON.parse(input)
        frames = parse_json_frames(doc["frames"], texture)
        meta = doc["meta"]?
        tags = parse_json_tags(meta.try(&.["frameTags"]?))
        slices = parse_json_slices(meta.try(&.["slices"]?))
        new(texture, frames, tags, slices)
      end

      def region(index : Int32) : TextureRegion
        @frames[index].region
      end

      def tag?(name : String) : Tag?
        @tags.find { |tag| tag.name == name }
      end

      def slice?(name : String) : SliceData?
        @slices.find { |slice| slice.name == name }
      end

      # Returns all `SheetFrame`s for *tag_name* expanded according to the tag's direction.
      def tag_frames(name : String) : Array(SheetFrame)
        tag = tag?(name) || raise KeyError.new("Unknown Aseprite tag: #{name}")
        tag.frame_indices.map { |idx| @frames[idx] }
      end

      # Samples the active `TextureRegion` of *tag_name* at *elapsed_ms* milliseconds.
      def sample(tag_name : String, elapsed_ms : Number) : TextureRegion
        seq = tag_frames(tag_name)
        raise Error.new("Aseprite tag #{tag_name.inspect} has no frames") if seq.empty?
        total = seq.sum { |frame| {frame.duration_ms, 1}.max }
        target = elapsed_ms.to_i64 % total
        target += total if target < 0
        cursor = 0_i64
        seq.each do |frame|
          cursor += {frame.duration_ms, 1}.max
          return frame.region if target < cursor
        end
        seq.last.region
      end

      private def self.parse_json_frames(node : JSON::Any, texture : Texture) : Array(SheetFrame)
        if arr = node.as_a?
          arr.map_with_index { |entry, idx| parse_sheet_frame(entry["filename"]?.try(&.as_s?) || "frame_#{idx}", entry, texture) }
        elsif hash = node.as_h?
          hash.map { |name, entry| parse_sheet_frame(name, entry, texture) }
        else
          raise Error.new("Aseprite JSON frames must be an array or object")
        end
      end

      private def self.parse_sheet_frame(name : String, entry : JSON::Any, texture : Texture) : SheetFrame
        rect = entry["frame"]
        rotated = entry["rotated"]?.try(&.as_bool?) || false
        source_size = entry["sourceSize"]?
        sprite_rect = entry["spriteSourceSize"]?
        region = TextureRegion.new(
          texture,
          x: rect["x"].as_i,
          y: rect["y"].as_i,
          width: rect["w"].as_i,
          height: rect["h"].as_i,
          rotated: rotated,
          original_width: source_size.try(&.["w"].as_i),
          original_height: source_size.try(&.["h"].as_i),
          trim_x: sprite_rect.try(&.["x"].as_i) || 0,
          trim_y: sprite_rect.try(&.["y"].as_i) || 0
        )
        SheetFrame.new(name, region, entry["duration"]?.try(&.as_i?) || 100)
      end

      private def self.parse_json_tags(node : JSON::Any?) : Array(Tag)
        return [] of Tag unless node
        (node.as_a? || [] of JSON::Any).map do |entry|
          Tag.new(
            name: entry["name"].as_s,
            from_frame: entry["from"].as_i,
            to_frame: entry["to"].as_i,
            direction: LoopDirection.parse_name(entry["direction"]?.try(&.as_s?)),
            repeat: entry["repeat"]?.try(&.as_s?.try(&.to_i32?)) || entry["repeat"]?.try(&.as_i?) || 0
          )
        end
      end

      private def self.parse_json_slices(node : JSON::Any?) : Array(SliceData)
        return [] of SliceData unless node
        (node.as_a? || [] of JSON::Any).map do |entry|
          keys = (entry["keys"]?.try(&.as_a?) || [] of JSON::Any).map do |key|
            bounds = key["bounds"]
            center = key["center"]?.try { |rect| {rect["x"].as_i, rect["y"].as_i, rect["w"].as_i, rect["h"].as_i} }
            pivot = key["pivot"]?.try { |point| {point["x"].as_i, point["y"].as_i} }
            SliceKey.new(key["frame"].as_i, bounds["x"].as_i, bounds["y"].as_i, bounds["w"].as_i, bounds["h"].as_i, center, pivot)
          end
          SliceData.new(entry["name"].as_s, keys)
        end
      end
    end

    # Binary `.ase`/`.aseprite` decoder.
    private class BinaryParser
      @palette = Array(RGBA).new(256, RGBA.new(0_u8, 0_u8, 0_u8, 255_u8))
      @layers = [] of Layer
      @frames = [] of Frame
      @tags = [] of Tag
      @slices = [] of SliceData
      @last_target = :none
      @pending_tag_user_data = 0

      def initialize(@bytes : Bytes)
        @io = IO::Memory.new(@bytes)
      end

      def parse : Document
        raise Error.new("Truncated Aseprite header") if @bytes.size < 128
        _file_size = read_u32
        magic = read_u16
        raise Error.new("Invalid Aseprite file magic") unless magic == FILE_MAGIC
        frame_count = read_u16.to_i32
        width = read_u16.to_i32
        height = read_u16.to_i32
        depth_raw = read_u16
        depth = ColorDepth.from_value?(depth_raw) || raise Error.new("Unsupported Aseprite color depth: #{depth_raw}")
        _flags = read_u32
        default_speed = read_u16.to_i32
        @io.seek(8, IO::Seek::Current) # reserved zeros
        transparent_index = read_u8
        @io.seek(3, IO::Seek::Current) # ignore 3 bytes
        _num_colors = read_u16
        @io.seek(128) # end of 128-byte header

        frame_count.times do |frame_index|
          @frames << parse_frame(frame_index, default_speed)
        end

        Document.new(width, height, depth, transparent_index, @palette, @layers, @frames, @tags, @slices)
      end

      private def parse_frame(frame_index : Int32, default_speed : Int32) : Frame
        raise Error.new("Truncated Aseprite frame header") if @io.pos + 16 > @bytes.size
        frame_start = @io.pos
        frame_bytes = read_u32
        magic = read_u16
        raise Error.new("Invalid Aseprite frame magic") unless magic == FRAME_MAGIC
        old_chunks = read_u16.to_u32
        duration = read_u16.to_i32
        duration = default_speed if duration == 0
        @io.seek(2, IO::Seek::Current)
        new_chunks = read_u32
        chunk_count = new_chunks > 0 ? new_chunks : old_chunks

        cels = [] of Cel
        chunk_count.times do
          parse_chunk(cels)
        end
        @io.seek(frame_start + frame_bytes) if frame_start + frame_bytes <= @bytes.size
        Frame.new(frame_index, duration, cels)
      end

      private def parse_chunk(cels : Array(Cel)) : Nil
        raise Error.new("Truncated Aseprite chunk header") if @io.pos + 6 > @bytes.size
        chunk_start = @io.pos
        chunk_size = read_u32
        raise Error.new("Invalid Aseprite chunk size") if chunk_size < 6 || chunk_start + chunk_size > @bytes.size
        chunk_type = read_u16
        chunk_end = chunk_start + chunk_size

        dispatch_chunk(chunk_type, chunk_end, cels)
        @io.seek(chunk_end)
      end

      private def dispatch_chunk(chunk_type : UInt16, chunk_end : Int64, cels : Array(Cel)) : Nil
        case chunk_type
        when CHUNK_OLD_PALETTE_4  then parse_old_palette(scale_6bit: false)
        when CHUNK_OLD_PALETTE_11 then parse_old_palette(scale_6bit: true)
        when CHUNK_PALETTE        then parse_palette
        when CHUNK_LAYER          then parse_layer
        when CHUNK_CEL            then parse_cel(chunk_end, cels)
        when CHUNK_TAGS           then parse_tags
        when CHUNK_SLICE          then parse_slice
        when CHUNK_USER_DATA      then parse_user_data(cels)
        end
      end

      private def parse_old_palette(scale_6bit : Bool) : Nil
        packets = read_u16
        index = 0
        packets.times do
          index += read_u8.to_i32
          count = read_u8.to_i32
          count = 256 if count == 0
          count.times do
            r = read_u8
            g = read_u8
            b = read_u8
            if scale_6bit
              r = ((r.to_i32 * 255) // 63).to_u8
              g = ((g.to_i32 * 255) // 63).to_u8
              b = ((b.to_i32 * 255) // 63).to_u8
            end
            ensure_palette_size(index + 1)
            @palette[index] = RGBA.new(r, g, b, 255_u8)
            index += 1
          end
        end
      end

      private def parse_palette : Nil
        new_size = read_u32.to_i32
        first = read_u32.to_i32
        last = read_u32.to_i32
        @io.seek(8, IO::Seek::Current)
        ensure_palette_size({new_size, last + 1}.max)
        (first..last).each do |idx|
          flags = read_u16
          r = read_u8
          g = read_u8
          b = read_u8
          a = read_u8
          @palette[idx] = RGBA.new(r, g, b, a)
          read_string if (flags & 1_u16) != 0
        end
      end

      private def parse_layer : Nil
        flags = read_u16
        type_raw = read_u16
        type = LayerType.from_value?(type_raw) || LayerType::Normal
        child_level = read_u16
        @io.seek(4, IO::Seek::Current) # default width/height
        blend_mode = read_u16
        opacity = read_u8
        @io.seek(3, IO::Seek::Current)
        name = read_string
        @layers << Layer.new(@layers.size, name, type, flags, child_level, blend_mode, opacity)
        @last_target = :layer
      end

      private def parse_cel(chunk_end : Int64, cels : Array(Cel)) : Nil
        layer_index = read_u16.to_i32
        x = read_i16
        y = read_i16
        opacity = read_u8
        cel_type = read_u16
        z_index = read_i16
        @io.seek(5, IO::Seek::Current)

        cel = case cel_type
              when 0_u16
                w = read_u16
                h = read_u16
                remaining = (chunk_end - @io.pos).to_i32
                raw = Bytes.new(remaining)
                @io.read_fully(raw) if remaining > 0
                Cel.new(layer_index, x, y, opacity, cel_type, z_index, w, h, raw)
              when 1_u16
                linked = read_u16
                Cel.new(layer_index, x, y, opacity, cel_type, z_index, linked_frame: linked)
              when 2_u16
                w = read_u16
                h = read_u16
                remaining = (chunk_end - @io.pos).to_i32
                compressed = Bytes.new(remaining)
                @io.read_fully(compressed) if remaining > 0
                pixels = Compress::Zlib::Reader.open(IO::Memory.new(compressed), &.getb_to_end)
                Cel.new(layer_index, x, y, opacity, cel_type, z_index, w, h, pixels)
              else
                Cel.new(layer_index, x, y, opacity, cel_type, z_index)
              end
        cels << cel
        @last_target = :cel
      end

      private def parse_tags : Nil
        count = read_u16.to_i32
        @io.seek(8, IO::Seek::Current)
        count.times do
          from_frame = read_u16.to_i32
          to_frame = read_u16.to_i32
          dir = LoopDirection.from_value?(read_u8) || LoopDirection::Forward
          repeat = read_u16.to_i32
          @io.seek(6, IO::Seek::Current)
          @io.seek(4, IO::Seek::Current) # deprecated RGB + extra byte
          name = read_string
          @tags << Tag.new(name, from_frame, to_frame, dir, repeat)
        end
        @last_target = :tags
        @pending_tag_user_data = 0
      end

      private def parse_slice : Nil
        key_count = read_u32.to_i32
        flags = read_u32
        @io.seek(4, IO::Seek::Current)
        name = read_string
        has_nine_patch = (flags & 1_u32) != 0
        has_pivot = (flags & 2_u32) != 0
        keys = Array(SliceKey).new(key_count) do
          frame = read_u32.to_i32
          x = read_i32
          y = read_i32
          w = read_u32.to_i32
          h = read_u32.to_i32
          center = has_nine_patch ? {read_i32, read_i32, read_u32.to_i32, read_u32.to_i32} : nil
          pivot = has_pivot ? {read_i32, read_i32} : nil
          SliceKey.new(frame, x, y, w, h, center, pivot)
        end
        @slices << SliceData.new(name, keys)
        @last_target = :slice
      end

      private def parse_user_data(cels : Array(Cel)) : Nil
        flags = read_u32
        text = (flags & 1_u32) != 0 ? read_string : nil
        color = (flags & 2_u32) != 0 ? RGBA.new(read_u8, read_u8, read_u8, read_u8) : nil
        data = UserData.new(text, color)
        attach_user_data(data, cels)
      end

      private def attach_user_data(data : UserData, cels : Array(Cel)) : Nil
        case @last_target
        when :layer
          @layers[-1] = @layers[-1].copy_with(user_data: data) unless @layers.empty?
        when :cel
          cels[-1] = cels[-1].copy_with(user_data: data) unless cels.empty?
        when :slice
          @slices[-1] = @slices[-1].copy_with(user_data: data) unless @slices.empty?
        when :tags
          if @pending_tag_user_data < @tags.size
            @tags[@pending_tag_user_data] = @tags[@pending_tag_user_data].copy_with(user_data: data)
            @pending_tag_user_data += 1
          end
        end
      end

      private def ensure_palette_size(needed : Int32) : Nil
        while @palette.size < needed
          @palette << RGBA.new(0_u8, 0_u8, 0_u8, 255_u8)
        end
      end

      private def read_u8 : UInt8
        @io.read_byte || raise Error.new("Unexpected end of Aseprite file")
      end

      private def read_u16 : UInt16
        @io.read_bytes(UInt16, IO::ByteFormat::LittleEndian)
      end

      private def read_i16 : Int16
        @io.read_bytes(Int16, IO::ByteFormat::LittleEndian)
      end

      private def read_u32 : UInt32
        @io.read_bytes(UInt32, IO::ByteFormat::LittleEndian)
      end

      private def read_i32 : Int32
        @io.read_bytes(Int32, IO::ByteFormat::LittleEndian)
      end

      private def read_string : String
        len = read_u16.to_i32
        buf = Bytes.new(len)
        @io.read_fully(buf) if len > 0
        String.new(buf)
      end
    end
  end

  # Default `Content::Importer` for Aseprite documents (`.ase`, `.aseprite`).
  # Validates the binary file on import and renders a frame-0 thumbnail.
  class AsepriteImporter < Content::Importer
    def kind : String
      "spritesheet"
    end

    def extensions : Array(String)
      [".ase", ".aseprite"]
    end

    def import(source : Content::Source, settings : JSON::Any, output : IO) : Nil
      bytes = source.open(&.getb_to_end)
      Aseprite::Document.load(Content::MemorySource.new(bytes))
      output.write(bytes)
    end

    def thumbnail(source : Content::Source, settings : JSON::Any) : Bytes?
      doc = Aseprite::Document.load(source)
      return if doc.frames.empty?
      Thumbnail.encode(doc.frame_image(0))
    rescue
      nil
    end
  end

  ASEPRITE_IMPORTER = AsepriteImporter.new
  Content::Importer.register(ASEPRITE_IMPORTER)
end
