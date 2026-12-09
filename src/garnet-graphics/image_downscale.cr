require "compress/zlib"
require "digest/crc32"
require "./image"
require "./mip_chain"
require "./texture"
require "./texture_data"

module Garnet::Graphics
  class Image
    # Returns a copy of this image downscaled (preserving aspect ratio) so neither
    # dimension exceeds *max_dimension*, or `self` if already within bounds.
    #
    # sRGB images are area-filtered in linear light and re-encoded; linear images
    # are averaged directly. When *normal_map* is true, tangent-space XYZ vectors
    # are averaged in `[-1, 1]` and re-normalized to unit length.
    def downscale(max_dimension : Int32, *, normal_map : Bool = false) : Image
      raise ArgumentError.new("max_dimension must be positive") unless max_dimension > 0
      return self if @width <= max_dimension && @height <= max_dimension
      nw, nh = Image.clamped_dimensions(@width, @height, max_dimension)
      resize(nw, nh, normal_map: normal_map)
    end

    # Computes aspect-preserving dimensions with longest side <= *max_dimension*.
    def self.clamped_dimensions(width : Int32, height : Int32, max_dimension : Int32) : Tuple(Int32, Int32)
      return {width, height} if max_dimension <= 0 || (width <= max_dimension && height <= max_dimension)
      if width >= height
        nw = max_dimension
        nh = {(height.to_f64 * max_dimension / width).round.to_i, 1}.max
      else
        nh = max_dimension
        nw = {(width.to_f64 * max_dimension / height).round.to_i, 1}.max
      end
      {nw, nh}
    end

    # Resizes this RGBA8 image to *target_width* x *target_height* using
    # box/area filtering for downscaling and bilinear sampling for upscaling.
    def resize(target_width : Int32, target_height : Int32, *, normal_map : Bool = false) : Image
      raise ArgumentError.new("Target dimensions must be positive") unless target_width > 0 && target_height > 0
      return self if target_width == @width && target_height == @height
      src = bytes
      stride = @row_stride
      srgb = !normal_map && @color_space.srgb?
      out_bytes = Bytes.new(target_width * target_height * 4)

      target_height.times do |y|
        y0 = (y.to_i64 * @height // target_height).to_i
        y1 = {((y + 1).to_i64 * @height // target_height).to_i, y0 + 1}.max
        y1 = @height if y1 > @height
        target_width.times do |x|
          x0 = (x.to_i64 * @width // target_width).to_i
          x1 = {((x + 1).to_i64 * @width // target_width).to_i, x0 + 1}.max
          x1 = @width if x1 > @width
          dst = (y * target_width + x) * 4
          if normal_map
            filter_normal_box(src, stride, x0, x1, y0, y1, out_bytes, dst)
          elsif srgb
            filter_srgb_box(src, stride, x0, x1, y0, y1, out_bytes, dst)
          else
            filter_linear_box(src, stride, x0, x1, y0, y1, out_bytes, dst)
          end
        end
      end

      space = normal_map ? ColorSpace::Linear : @color_space
      Image.new(target_width, target_height, out_bytes, nil, space, @alpha_mode)
    end

    private def filter_normal_box(src : Bytes, stride : Int32, x0 : Int32, x1 : Int32,
                                  y0 : Int32, y1 : Int32, out_bytes : Bytes, dst : Int32) : Nil
      count = (y1 - y0) * (x1 - x0)
      nx = 0_f32
      ny = 0_f32
      nz = 0_f32
      sa = 0_i32
      (y0...y1).each do |row|
        row_off = row * stride
        (x0...x1).each do |col|
          off = row_off + col * 4
          nx += src[off].to_f32 / 127.5_f32 - 1_f32
          ny += src[off + 1].to_f32 / 127.5_f32 - 1_f32
          nz += src[off + 2].to_f32 / 127.5_f32 - 1_f32
          sa += src[off + 3]
        end
      end
      len = ::Math.sqrt((nx * nx + ny * ny + nz * nz).to_f64).to_f32
      if len > 1e-6_f32
        inv_len = 1_f32 / len
        nx *= inv_len
        ny *= inv_len
        nz *= inv_len
      else
        nx, ny, nz = 0_f32, 0_f32, 1_f32
      end
      out_bytes[dst] = ((nx * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
      out_bytes[dst + 1] = ((ny * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
      out_bytes[dst + 2] = ((nz * 0.5_f32 + 0.5_f32) * 255_f32 + 0.5_f32).floor.clamp(0, 255).to_u8
      out_bytes[dst + 3] = ((sa + count // 2) // count).to_u8
    end

    private def filter_srgb_box(src : Bytes, stride : Int32, x0 : Int32, x1 : Int32,
                                y0 : Int32, y1 : Int32, out_bytes : Bytes, dst : Int32) : Nil
      count = (y1 - y0) * (x1 - x0)
      inv_count = 1_f32 / count
      sr = 0_f32
      sg = 0_f32
      sb = 0_f32
      sa = 0_i32
      (y0...y1).each do |row|
        row_off = row * stride
        (x0...x1).each do |col|
          off = row_off + col * 4
          sr += MipChain.decode_srgb(src[off])
          sg += MipChain.decode_srgb(src[off + 1])
          sb += MipChain.decode_srgb(src[off + 2])
          sa += src[off + 3]
        end
      end
      out_bytes[dst] = MipChain.encode_srgb(sr * inv_count)
      out_bytes[dst + 1] = MipChain.encode_srgb(sg * inv_count)
      out_bytes[dst + 2] = MipChain.encode_srgb(sb * inv_count)
      out_bytes[dst + 3] = ((sa + count // 2) // count).to_u8
    end

    private def filter_linear_box(src : Bytes, stride : Int32, x0 : Int32, x1 : Int32,
                                  y0 : Int32, y1 : Int32, out_bytes : Bytes, dst : Int32) : Nil
      count = (y1 - y0) * (x1 - x0)
      sr = 0_i32
      sg = 0_i32
      sb = 0_i32
      sa = 0_i32
      (y0...y1).each do |row|
        row_off = row * stride
        (x0...x1).each do |col|
          off = row_off + col * 4
          sr += src[off]
          sg += src[off + 1]
          sb += src[off + 2]
          sa += src[off + 3]
        end
      end
      half = count // 2
      out_bytes[dst] = ((sr + half) // count).to_u8
      out_bytes[dst + 1] = ((sg + half) // count).to_u8
      out_bytes[dst + 2] = ((sb + half) // count).to_u8
      out_bytes[dst + 3] = ((sa + half) // count).to_u8
    end
  end

  class TextureData
    # Returns a `TextureData` capped so neither dimension exceeds *max_dimension*,
    # or `self` if already within bounds.
    #
    # When a precomputed mip chain already contains a level within *max_dimension*,
    # drops the top mip levels zero-copy (preserving compressed BCn/ASTC blocks).
    # Otherwise decodes and area-filters to RGBA8.
    def downscale(max_dimension : Int32, *, normal_map : Bool = false) : TextureData
      raise ArgumentError.new("max_dimension must be positive") unless max_dimension > 0
      return self if @width <= max_dimension && @height <= max_dimension

      # Fast zero-copy path: drop top mip levels when the chain already reaches <= max_dimension
      @levels.size.times do |idx|
        lw = level_width(idx)
        lh = level_height(idx)
        if lw <= max_dimension && lh <= max_dimension
          return TextureData.new(@format, lw, lh, @levels[idx..],
            color_space: @color_space, alpha_mode: @alpha_mode)
        end
      end

      # Fallback: decode to RGBA8, downscale, and rebuild mip chain if original had mips
      img = to_image.downscale(max_dimension, normal_map: normal_map)
      base = img.bytes
      new_levels = [base]
      if @levels.size > 1
        new_levels.concat(MipChain.generate(base, img.width, img.height, img.color_space.srgb?, normal_map: normal_map))
      end
      TextureData.new(TextureFormat::RGBA8, img.width, img.height, new_levels,
        color_space: img.color_space, alpha_mode: img.alpha_mode)
    end
  end

  # Wraps any `ImageDecoder` to cap decoded image dimensions at *max_size* on
  # demand without modifying source files on disk.
  #
  # Supports optional *color_space* override and *normal_map* tangent-space vector
  # renormalization during downscaling.
  class DownscalingImageDecoder < ImageDecoder
    getter decoder : ImageDecoder
    getter max_size : Int32
    getter color_space : ColorSpace?
    getter? normal_map : Bool

    def initialize(@decoder : ImageDecoder, @max_size : Int32, *,
                   @color_space : ColorSpace? = nil, @normal_map : Bool = false)
      raise ArgumentError.new("max_size must be nonnegative") if @max_size < 0
    end

    def info(io : IO) : ImageInfo
      describe(io)[0]
    end

    def describe(io : IO) : Tuple(ImageInfo, TextureLayout?)
      base_info, layout = @decoder.describe(io)
      space = @color_space || base_info.color_space
      if @max_size <= 0 || (base_info.width <= @max_size && base_info.height <= @max_size)
        adjusted = ImageInfo.new(base_info.width, base_info.height, base_info.row_stride, space, base_info.alpha_mode, format: base_info.format)
        return {adjusted, layout}
      end

      if pre = layout
        # Check if an existing mip level in the layout satisfies max_size
        pre.levels.times do |idx|
          lw = {base_info.width >> idx, 1}.max
          lh = {base_info.height >> idx, 1}.max
          if lw <= @max_size && lh <= @max_size
            adjusted = ImageInfo.new(lw, lh, nil, space, base_info.alpha_mode, format: base_info.format)
            return {adjusted, TextureLayout.new(pre.format, pre.levels - idx)}
          end
        end
      end

      nw, nh = Image.clamped_dimensions(base_info.width, base_info.height, @max_size)
      {ImageInfo.new(nw, nh, nil, space, base_info.alpha_mode, format: ColorFormat::RGBA8), nil}
    end

    def texture_data(io : IO) : TextureData?
      data = @decoder.texture_data(io) || return nil
      space = @color_space || data.color_space
      if space != data.color_space
        data = TextureData.new(data.format, data.width, data.height, data.levels,
          color_space: space, alpha_mode: data.alpha_mode)
      end
      return data if @max_size <= 0 || (data.width <= @max_size && data.height <= @max_size)
      data.downscale(@max_size, normal_map: @normal_map)
    end

    def decode(io : IO) : Image
      img = @decoder.decode(io)
      space = @color_space || img.color_space
      if space != img.color_space
        img = Image.new(img.width, img.height, img.pixels, img.row_stride, space, img.alpha_mode)
      end
      return img if @max_size <= 0 || (img.width <= @max_size && img.height <= @max_size)
      img.downscale(@max_size, normal_map: @normal_map)
    end
  end

  # Minimal stdlib-only RGBA8 PNG encoder for writing standard glTF/cooked image artifacts.
  module PNG
    private SIGNATURE = Bytes[137, 80, 78, 71, 13, 10, 26, 10]
    private BE        = IO::ByteFormat::BigEndian

    def self.encode(image : Image, io : IO) : Nil
      w = image.width
      h = image.height
      src = image.bytes
      stride = image.row_stride

      io.write(SIGNATURE)

      ihdr = IO::Memory.new(13)
      ihdr.write_bytes(w.to_u32, BE)
      ihdr.write_bytes(h.to_u32, BE)
      ihdr.write_byte(8_u8) # bit depth
      ihdr.write_byte(6_u8) # color type RGBA
      ihdr.write_byte(0_u8) # compression
      ihdr.write_byte(0_u8) # filter
      ihdr.write_byte(0_u8) # interlace
      write_chunk(io, "IHDR", ihdr.to_slice)

      row_bytes = w * 4
      raw = Bytes.new((row_bytes + 1) * h)
      h.times do |y|
        dst_off = y * (row_bytes + 1)
        raw[dst_off] = 0_u8 # filter type None
        src_off = y * stride
        raw[dst_off + 1, row_bytes].copy_from(src[src_off, row_bytes])
      end

      compressed = IO::Memory.new
      Compress::Zlib::Writer.open(compressed, &.write(raw))
      write_chunk(io, "IDAT", compressed.to_slice)
      write_chunk(io, "IEND", Bytes.empty)
    end

    def self.encode(image : Image) : Bytes
      io = IO::Memory.new
      encode(image, io)
      io.to_slice
    end

    private def self.write_chunk(io : IO, kind : String, data : Bytes) : Nil
      type_bytes = kind.to_slice
      io.write_bytes(data.size.to_u32, BE)
      io.write(type_bytes)
      io.write(data) unless data.empty?
      crc = Digest::CRC32.checksum(type_bytes)
      crc = Digest::CRC32.update(data, crc) unless data.empty?
      io.write_bytes(crc, BE)
    end
  end
end
