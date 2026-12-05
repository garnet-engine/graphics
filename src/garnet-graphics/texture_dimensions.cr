require "./texture_format"
require "./gi_probes"

module Garnet::Graphics
  # Dimensionality of a GPU texture resource.
  enum TextureDimension
    Texture2D
    Cube
    Array2D
    Texture3D
  end

  # Six-face cubemap texture data (`[+X, -X, +Y, -Y, +Z, -Z]`), supporting
  # optional mip chains for local reflection probes and environment maps.
  class CubeMapData
    FACE_COUNT = 6

    getter size : Int32
    getter format : TextureFormat
    getter color_space : ColorSpace
    # Outer array: 6 faces (`+X, -X, +Y, -Y, +Z, -Z`); inner array: mip levels.
    getter faces : Array(Array(Bytes))

    def initialize(@size : Int32, faces : Indexable(Indexable(Bytes)),
                   @format : TextureFormat = TextureFormat::RGBA8,
                   @color_space : ColorSpace = ColorSpace::Linear)
      raise ArgumentError.new("Cubemap face size must be positive") unless @size > 0
      raise ArgumentError.new("Cubemap requires exactly #{FACE_COUNT} faces") unless faces.size == FACE_COUNT
      levels = faces[0].size
      raise ArgumentError.new("Cubemap faces require at least one mip level") unless levels > 0
      @faces = Array(Array(Bytes)).new(FACE_COUNT) do |face_idx|
        face = faces[face_idx]
        raise ArgumentError.new("All cubemap faces must have #{levels} mip levels") unless face.size == levels
        Array(Bytes).new(levels) do |level|
          dim = {@size >> level, 1}.max
          expected = @format.level_bytes(dim, dim)
          bytes = face[level]
          unless bytes.size.to_i64 == expected
            raise ArgumentError.new("Cubemap face #{face_idx} mip #{level} expected #{expected} bytes, got #{bytes.size}")
          end
          bytes.dup
        end
      end
    end

    def dimension : TextureDimension
      TextureDimension::Cube
    end

    def levels : Int32
      @faces[0].size
    end

    def face(index : Int32, level : Int32 = 0) : Bytes
      @faces[index][level]
    end

    def total_bytes : Int64
      @faces.sum(0_i64) { |chain| chain.sum(0_i64, &.size.to_i64) }
    end

    # Builds a uniform single-mip `RGBA8` cubemap filled with *color*.
    def self.solid(size : Int32, color : Garnet::Color) : self
      r = (color.red.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
      g = (color.green.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
      b = (color.blue.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
      a = (color.alpha.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
      face_bytes = Bytes.new(size * size * 4)
      (size * size).times do |idx|
        off = idx * 4
        face_bytes[off] = r
        face_bytes[off + 1] = g
        face_bytes[off + 2] = b
        face_bytes[off + 3] = a
      end
      faces = Array(Array(Bytes)).new(FACE_COUNT) { [face_bytes] }
      new(size, faces, TextureFormat::RGBA8, ColorSpace::Linear)
    end

    # Packs the 6 faces (`[+X, -X, +Y, -Y, +Z, -Z]`, mip 0) into a `3 × 2` 2D
    # atlas (`size * 3` × `size * 2`) suitable for GPU cubemap sampling on all
    # backends. Supports uncompressed `RGBA8` and `RGBA16F` cubemaps.
    def to_atlas_2d : TextureData
      bpp = case @format
            when .rgba8?    then 4
            when .rgba16_f? then 8
            else
              raise ArgumentError.new("CubeMapData#to_atlas_2d supports RGBA8 and RGBA16F, not #{@format}")
            end
      atlas_w = @size * 3
      atlas_h = @size * 2
      row_stride = atlas_w * bpp
      face_row = @size * bpp
      out = Bytes.new(atlas_h * row_stride)
      FACE_COUNT.times do |slot|
        src = @faces[slot][0]
        tile_x = (slot % 3) * @size
        tile_y = (slot // 3) * @size
        @size.times do |y|
          dst_off = (tile_y + y) * row_stride + tile_x * bpp
          src_off = y * face_row
          out[dst_off, face_row].copy_from(src[src_off, face_row])
        end
      end
      TextureData.new(@format, atlas_w, atlas_h, [out], color_space: @color_space)
    end

    # Wraps `#to_atlas_2d` in a GPU-uploadable `Texture`.
    def to_texture : Texture
      Texture.new(to_atlas_2d)
    end
  end

  # 2D texture array descriptor (`Texture2DArray`) for terrain splat layers,
  # shadow cascade arrays, and decal/sprite atlases.
  class TextureArrayData
    getter width : Int32
    getter height : Int32
    getter layers : Int32
    getter format : TextureFormat
    getter color_space : ColorSpace
    # Outer array: layers; inner array: mip levels.
    getter data : Array(Array(Bytes))

    def initialize(@width : Int32, @height : Int32, layers_data : Indexable(Indexable(Bytes)),
                   @format : TextureFormat = TextureFormat::RGBA8,
                   @color_space : ColorSpace = ColorSpace::SRGB)
      raise ArgumentError.new("Texture array dimensions must be positive") unless @width > 0 && @height > 0
      raise ArgumentError.new("Texture array requires at least one layer") if layers_data.empty?
      @layers = layers_data.size
      mip_count = layers_data[0].size
      raise ArgumentError.new("Texture array layers require at least one mip level") unless mip_count > 0
      @data = Array(Array(Bytes)).new(@layers) do |layer_idx|
        layer = layers_data[layer_idx]
        raise ArgumentError.new("All texture array layers must have #{mip_count} mip levels") unless layer.size == mip_count
        Array(Bytes).new(mip_count) do |level|
          w = {@width >> level, 1}.max
          h = {@height >> level, 1}.max
          expected = @format.level_bytes(w, h)
          bytes = layer[level]
          unless bytes.size.to_i64 == expected
            raise ArgumentError.new("Texture array layer #{layer_idx} mip #{level} expected #{expected} bytes, got #{bytes.size}")
          end
          bytes.dup
        end
      end
    end

    def dimension : TextureDimension
      TextureDimension::Array2D
    end

    def levels : Int32
      @data[0].size
    end

    def slice(layer : Int32, level : Int32 = 0) : Bytes
      @data[layer][level]
    end

    def total_bytes : Int64
      @data.sum(0_i64) { |chain| chain.sum(0_i64, &.size.to_i64) }
    end
  end

  # 3D volume texture descriptor (`Texture3D`) for 3D LUTs, froxel fog,
  # and SH9 irradiance probe volumes.
  class VolumeTextureData
    getter width : Int32
    getter height : Int32
    getter depth : Int32
    getter format : TextureFormat
    getter color_space : ColorSpace
    # Contiguous slices per mip level (outer = mip level, inner = slice bytes concatenated).
    getter levels_data : Array(Bytes)

    def initialize(@width : Int32, @height : Int32, @depth : Int32, levels : Indexable(Bytes),
                   @format : TextureFormat = TextureFormat::RGBA16F,
                   @color_space : ColorSpace = ColorSpace::Linear)
      raise ArgumentError.new("Volume texture dimensions must be positive") unless @width > 0 && @height > 0 && @depth > 0
      raise ArgumentError.new("Volume texture requires at least one mip level") if levels.empty?
      @levels_data = Array(Bytes).new(levels.size) do |level|
        w = {@width >> level, 1}.max
        h = {@height >> level, 1}.max
        d = {@depth >> level, 1}.max
        expected = @format.level_bytes(w, h) * d
        bytes = levels[level]
        unless bytes.size.to_i64 == expected
          raise ArgumentError.new("Volume mip #{level} expected #{expected} bytes, got #{bytes.size}")
        end
        bytes.dup
      end
    end

    def dimension : TextureDimension
      TextureDimension::Texture3D
    end

    def levels : Int32
      @levels_data.size
    end

    def total_bytes : Int64
      @levels_data.sum(0_i64, &.size.to_i64)
    end

    # Packs a `ProbeVolume3D`'s L2 spherical harmonics (`SH9`) into an `RGBA16F`
    # volume texture of dimensions `(nx * 7, ny, nz)` where each probe occupies
    # 7 consecutive RGBA16F texels (28 half-floats = 27 SH9 floats + sky occlusion).
    def self.from_probe_volume(volume : ProbeVolume3D) : self
      texels_per_probe = 7
      w = volume.nx * texels_per_probe
      h = volume.ny
      d = volume.nz
      floats = Array(Float32).new(w * h * d * 4, 0_f32)
      d.times do |grid_z|
        h.times do |grid_y|
          volume.nx.times do |grid_x|
            idx = volume.index_of(grid_x, grid_y, grid_z)
            sh = volume.probes[idx]
            base_float = ((grid_z * h + grid_y) * w + grid_x * texels_per_probe) * 4
            27.times { |band| floats[base_float + band] = sh.coeffs[band] }
            floats[base_float + 27] = volume.sky_occlusion[idx]
          end
        end
      end
      new(w, h, d, [HalfFloat.pack(floats)], TextureFormat::RGBA16F, ColorSpace::Linear)
    end

    # Packs a `ProbeVolume3D` into a 2D `RGBA16F` atlas of size `(nx * 7, ny * nz)`
    # so any backend (including GL 3.3 / WebGL2) can sample SH9 probe grids from
    # a standard 2D texture slot.
    def self.probe_volume_atlas_2d(volume : ProbeVolume3D) : TextureData
      vol = from_probe_volume(volume)
      TextureData.new(TextureFormat::RGBA16F, vol.width, vol.height * vol.depth, [vol.levels_data[0]],
        color_space: ColorSpace::Linear)
    end
  end
end
