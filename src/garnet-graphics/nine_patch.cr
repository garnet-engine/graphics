module Garnet::Graphics
  # Nine-slice (9-patch) stretchable texture panel.
  #
  # Splits *region* into a 3×3 grid using pixel border insets (*left*, *top*,
  # *right*, *bottom* in source region pixels). Corners keep their pixel size
  # (clamped proportionally if the target rectangle is smaller than the border
  # sum), edges stretch along one axis, and the center stretches along both.
  struct NinePatch
    getter region : TextureRegion
    getter left : Int32
    getter top : Int32
    getter right : Int32
    getter bottom : Int32

    def initialize(@region : TextureRegion, @left : Int32, @top : Int32, @right : Int32, @bottom : Int32)
      unless @left >= 0 && @top >= 0 && @right >= 0 && @bottom >= 0
        raise ArgumentError.new("NinePatch borders must be non-negative")
      end
      content_w = @region.rotated ? @region.height : @region.width
      content_h = @region.rotated ? @region.width : @region.height
      if @left + @right > content_w || @top + @bottom > content_h
        raise ArgumentError.new("NinePatch borders exceed region dimensions (#{content_w}x#{content_h})")
      end
    end

    # Builds a `NinePatch` from an `Aseprite::SliceKey`'s 9-patch center rect.
    def self.from_center(region : TextureRegion, center_x : Int32, center_y : Int32,
                         center_width : Int32, center_height : Int32) : self
      content_w = region.rotated ? region.height : region.width
      content_h = region.rotated ? region.width : region.height
      new(
        region,
        center_x,
        center_y,
        content_w - (center_x + center_width),
        content_h - (center_y + center_height),
      )
    end

    # Builds a single 16-vertex, 18-triangle `Mesh` covering `(0, 0)..(width, height)`
    # with texture-space UVs ready to draw with `Material.new(TextureRegion.new(region.texture), ...)`.
    def mesh(width : Number, height : Number) : Mesh
      w = width.to_f32
      h = height.to_f32
      raise ArgumentError.new("NinePatch target dimensions must be positive") unless w.finite? && h.finite? && w > 0_f32 && h > 0_f32

      content_w = (@region.rotated ? @region.height : @region.width).to_f32
      content_h = (@region.rotated ? @region.width : @region.height).to_f32

      lx, rx = clamp_borders(@left.to_f32, @right.to_f32, w)
      ty, by = clamp_borders(@top.to_f32, @bottom.to_f32, h)

      xs = StaticArray[0_f32, lx, w - rx, w]
      ys = StaticArray[0_f32, ty, h - by, h]
      us = StaticArray[0_f32, @left.to_f32 / content_w, (content_w - @right.to_f32) / content_w, 1_f32]
      vs = StaticArray[0_f32, @top.to_f32 / content_h, (content_h - @bottom.to_f32) / content_h, 1_f32]

      positions = Array(Float32).new(32)
      uvs = Array(Float32).new(32)
      4.times do |row|
        4.times do |col|
          positions << xs[col] << ys[row]
          u, v = @region.uv(us[col], vs[row])
          uvs << u << v
        end
      end

      indices = Array(UInt32).new(54)
      3.times do |row|
        3.times do |col|
          tl = (row * 4 + col).to_u32
          tr = tl + 1_u32
          bl = tl + 4_u32
          br = bl + 1_u32
          indices << tl << bl << tr << tr << bl << br
        end
      end

      Mesh.new(Stream(Float32).new(positions), Stream(Float32).new(uvs), Stream(UInt32).new(indices))
    end

    # Returns a `Draw` rendering this 9-patch at `(0, 0)..(width, height)` in one call.
    def draw(width : Number, height : Number, *, sampler : Sampler = Sampler.new,
             tint : Garnet::Color = Garnet::Color::WHITE,
             transform : Garnet::Math::Mat4 = Garnet::Math::Mat4.identity,
             blend : DirectBlend = DirectBlend::SourceOver) : Draw
      Draw.new(mesh(width, height), Material.new(TextureRegion.new(@region.texture), sampler, tint), transform, blend)
    end

    private def clamp_borders(first : Float32, second : Float32, extent : Float32) : Tuple(Float32, Float32)
      sum = first + second
      return {first, second} if sum <= extent || sum <= 0_f32
      scale = extent / sum
      {first * scale, second * scale}
    end
  end
end
