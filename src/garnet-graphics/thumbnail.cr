require "./image"

module Garnet::Graphics
  # Small RGBA8 previews for tools, such as the bytes an asset importer
  # returns from `Content::Importer#thumbnail`.
  #
  # The format is `GTHB`, the width and height as little-endian 16-bit
  # integers, then top-down straight-alpha RGBA8 rows without padding.
  #
  # ```
  # bytes = Graphics::Thumbnail.encode(image)   # at most 64 × 64
  # preview = Graphics::Thumbnail.decode(bytes) # => Image or nil
  # ```
  module Thumbnail
    MAGIC = "GTHB".to_slice
    # The default longest side, in pixels.
    SIZE = 64

    private SRGB_LUT = StaticArray(Float32, 256).new do |value|
      Garnet::Color.srgb_to_linear(value / 255.0_f32)
    end

    private record RasterMaterial,
      tint : Garnet::Color,
      image : Image?,
      region : TextureRegion?,
      wrap_u : Wrap3D,
      wrap_v : Wrap3D,
      alpha : Alpha3D,
      cutoff : Float32,
      unlit : Bool

    private record RasterVertex,
      pos : Garnet::Math::Vec3,
      u : Float32,
      v : Float32,
      r : Float32,
      g : Float32,
      b : Float32,
      a : Float32

    private record ViewBounds,
      min_x : Float32,
      max_x : Float32,
      min_y : Float32,
      max_y : Float32

    private record Projection,
      cos_y : Float32,
      sin_y : Float32,
      cos_p : Float32,
      sin_p : Float32,
      cx : Float32,
      cy : Float32,
      scale : Float32,
      light : Garnet::Math::Vec3

    # *image* shrunk (box-filtered, keeping its aspect) so its longest side
    # is at most *size* pixels, in the thumbnail format.
    def self.encode(image : Image, size : Int32 = SIZE) : Bytes
      raise ArgumentError.new("Thumbnail size must be 1 to 4096") unless 0 < size <= 4096
      scale = {size / image.width, size / image.height, 1.0}.min
      width = {(image.width * scale).round.to_i, 1}.max
      height = {(image.height * scale).round.to_i, 1}.max
      source = image.bytes
      stride = image.row_stride
      output = Bytes.new(8 + width * height * 4)
      output.copy_from(MAGIC.to_unsafe, 4)
      IO::ByteFormat::LittleEndian.encode(width.to_u16, output[4, 2])
      IO::ByteFormat::LittleEndian.encode(height.to_u16, output[6, 2])
      height.times do |y|
        y0 = y * image.height // height
        y1 = {(y + 1) * image.height // height, y0 + 1}.max
        width.times do |x|
          x0 = x * image.width // width
          x1 = {(x + 1) * image.width // width, x0 + 1}.max
          sums = StaticArray(Int64, 4).new(0_i64)
          (y0...y1).each do |source_y|
            (x0...x1).each do |source_x|
              offset = source_y * stride + source_x * 4
              4.times { |channel| sums[channel] += source[offset + channel] }
            end
          end
          count = (y1 - y0) * (x1 - x0)
          target = 8 + (y * width + x) * 4
          4.times { |channel| output[target + channel] = (sums[channel] // count).to_u8 }
        end
      end
      output
    end

    # A thumbnail of 3D *draws*, rendered on the CPU: the draws' triangles,
    # framed from above and in front, depth-tested and lit by one light,
    # sampling each material's base texture, vertex colours, alpha cutout,
    # and tint on a transparent background. For importers, which run without
    # a GPU.
    def self.render(draws : Enumerable(Draw3D), size : Int32 = SIZE, *,
                    yaw : Float32 = 0.6_f32, pitch : Float32 = 0.45_f32) : Bytes
      raise ArgumentError.new("Thumbnail size must be 1 to 4096") unless 0 < size <= 4096
      pixels = Bytes.new(size * size * 4)
      depth = Array(Float32).new(size * size, Float32::INFINITY)
      cos_y, sin_y = ::Math.cos(yaw).to_f32, ::Math.sin(yaw).to_f32
      cos_p, sin_p = ::Math.cos(pitch).to_f32, ::Math.sin(pitch).to_f32
      if bounds = compute_view_bounds(draws, cos_y, sin_y, cos_p, sin_p)
        extent = {bounds.max_x - bounds.min_x, bounds.max_y - bounds.min_y, 1e-6_f32}.max
        proj = Projection.new(
          cos_y: cos_y, sin_y: sin_y, cos_p: cos_p, sin_p: sin_p,
          cx: (bounds.max_x + bounds.min_x) * 0.5_f32,
          cy: (bounds.max_y + bounds.min_y) * 0.5_f32,
          scale: (size - 2) / extent,
          light: Garnet::Math::Vec3.new(0.4_f32, 0.8_f32, 0.45_f32).normalized,
        )
        rasterize_draws(draws, proj, size, pixels, depth)
      end
      encode_rgba8(size, pixels)
    end

    private def self.compute_view_bounds(draws : Enumerable(Draw3D),
                                         cos_y : Float32, sin_y : Float32,
                                         cos_p : Float32, sin_p : Float32) : ViewBounds?
      min_x = Float32::INFINITY
      max_x = -Float32::INFINITY
      min_y = Float32::INFINITY
      max_y = -Float32::INFINITY
      any = false
      draws.each do |draw|
        next if draw.mesh.indices.size < 3
        any = true
        lo = draw.mesh.bounds.minimum
        hi = draw.mesh.bounds.maximum
        {lo.x, hi.x}.each do |corner_x|
          {lo.y, hi.y}.each do |corner_y|
            {lo.z, hi.z}.each do |corner_z|
              world = draw.transform.transform_point(Garnet::Math::Vec3.new(corner_x, corner_y, corner_z))
              pt = view_point(world, cos_y, sin_y, cos_p, sin_p)
              min_x = pt.x if pt.x < min_x
              max_x = pt.x if pt.x > max_x
              min_y = pt.y if pt.y < min_y
              max_y = pt.y if pt.y > max_y
            end
          end
        end
      end
      return nil unless any && min_x.finite?
      ViewBounds.new(min_x, max_x, min_y, max_y)
    end

    private def self.rasterize_draws(draws : Enumerable(Draw3D), proj : Projection, size : Int32,
                                     pixels : Bytes, depth : Array(Float32)) : Nil
      texture_cache = {} of UInt64 => Image?
      draws.each do |draw|
        mesh = draw.mesh
        indices = mesh.indices
        next if indices.size < 3
        positions = mesh.positions
        material = draw.material
        uvs = mesh.uv_set(material.uv_set) || mesh.uvs
        colors = mesh.colors
        image = uvs ? decode_texture(material.texture, texture_cache) : nil
        raster_mat = RasterMaterial.new(
          tint: material.tint,
          image: image,
          region: material.region,
          wrap_u: material.sampler.wrap_u,
          wrap_v: material.sampler.wrap_v,
          alpha: material.alpha,
          cutoff: material.cutoff,
          unlit: material.unlit?,
        )
        rasterize_mesh(draw.transform, positions, indices, uvs, colors, raster_mat, proj, size, pixels, depth)
      end
    end

    private def self.rasterize_mesh(transform : Garnet::Math::Mat4, positions : Stream(Float32),
                                    indices : Stream(UInt32), uvs : Stream(Float32)?,
                                    colors : Stream(Float32)?, mat : RasterMaterial,
                                    proj : Projection, size : Int32, pixels : Bytes,
                                    depth : Array(Float32)) : Nil
      half = size * 0.5_f32
      (indices.size // 3).times do |triangle|
        i0 = indices[triangle * 3]
        i1 = indices[triangle * 3 + 1]
        i2 = indices[triangle * 3 + 2]
        v0 = build_vertex(transform, positions, uvs, colors, i0)
        v1 = build_vertex(transform, positions, uvs, colors, i1)
        v2 = build_vertex(transform, positions, uvs, colors, i2)
        p0 = view_point(v0.pos, proj.cos_y, proj.sin_y, proj.cos_p, proj.sin_p)
        p1 = view_point(v1.pos, proj.cos_y, proj.sin_y, proj.cos_p, proj.sin_p)
        p2 = view_point(v2.pos, proj.cos_y, proj.sin_y, proj.cos_p, proj.sin_p)
        normal = (p1 - p0).cross(p2 - p0).normalized? || next
        shade = mat.unlit ? 1_f32 : (0.35_f32 + 0.65_f32 * normal.dot(proj.light).abs)
        screen = {
          {(p0.x - proj.cx) * proj.scale + half, (proj.cy - p0.y) * proj.scale + half, p0.z},
          {(p1.x - proj.cx) * proj.scale + half, (proj.cy - p1.y) * proj.scale + half, p1.z},
          {(p2.x - proj.cx) * proj.scale + half, (proj.cy - p2.y) * proj.scale + half, p2.z},
        }
        raster(screen, mat, v0, v1, v2, size, pixels, depth, shade)
      end
    end

    private def self.build_vertex(transform : Garnet::Math::Mat4, positions : Stream(Float32),
                                  uvs : Stream(Float32)?, colors : Stream(Float32)?, index : UInt32) : RasterVertex
      p_off = index * 3
      x, y, z, _ = transform.transform(positions[p_off], positions[p_off + 1], positions[p_off + 2])
      u, v = if uv_stream = uvs
               uv_off = index * 2
               {uv_stream[uv_off], uv_stream[uv_off + 1]}
             else
               {0_f32, 0_f32}
             end
      r, g, b, a = if col_stream = colors
                     c_off = index * 4
                     {col_stream[c_off], col_stream[c_off + 1], col_stream[c_off + 2], col_stream[c_off + 3]}
                   else
                     {1_f32, 1_f32, 1_f32, 1_f32}
                   end
      RasterVertex.new(Garnet::Math::Vec3.new(x, y, z), u, v, r, g, b, a)
    end

    private def self.decode_texture(texture : Texture?, cache : Hash(UInt64, Image?)) : Image?
      resource = texture.try(&.resource) || return
      key = resource.object_id
      return cache[key] if cache.has_key?(key)
      source = resource.source.as?(Content::Source)
      decoder = resource.decoder
      decoded = if source && decoder
                  begin
                    source.open { |io| decoder.decode(io) }
                  rescue
                    nil
                  end
                end
      cache[key] = decoded
    end

    private def self.view_point(pt : Garnet::Math::Vec3, cos_y : Float32, sin_y : Float32,
                                cos_p : Float32, sin_p : Float32) : Garnet::Math::Vec3
      x = pt.x * cos_y - pt.z * sin_y
      z = pt.x * sin_y + pt.z * cos_y
      y = pt.y * cos_p - z * sin_p
      z2 = pt.y * sin_p + z * cos_p
      Garnet::Math::Vec3.new(x, y, z2)
    end

    private def self.encode_rgba8(size : Int32, pixels : Bytes) : Bytes
      output = Bytes.new(8 + pixels.size)
      output.copy_from(MAGIC.to_unsafe, 4)
      IO::ByteFormat::LittleEndian.encode(size.to_u16, output[4, 2])
      IO::ByteFormat::LittleEndian.encode(size.to_u16, output[6, 2])
      output[8, pixels.size].copy_from(pixels)
      output
    end

    # Fills one screen-space triangle with a depth test (nearer is larger z
    # in the tilted view, which looks down -z).
    private def self.raster(points, mat : RasterMaterial, v0 : RasterVertex, v1 : RasterVertex,
                            v2 : RasterVertex, size : Int32, pixels : Bytes,
                            depth : Array(Float32), shade : Float32) : Nil
      ax, ay, az = points[0]
      bx, by, bz = points[1]
      qx, qy, qz = points[2]
      area = (bx - ax) * (qy - ay) - (by - ay) * (qx - ax)
      return if area.abs < 1e-8
      left = {ax, bx, qx}.min.floor.to_i.clamp(0, size - 1)
      right = {ax, bx, qx}.max.ceil.to_i.clamp(0, size - 1)
      top = {ay, by, qy}.min.floor.to_i.clamp(0, size - 1)
      bottom = {ay, by, qy}.max.ceil.to_i.clamp(0, size - 1)
      inv_area = 1_f32 / area

      (top..bottom).each do |y|
        py = y + 0.5_f32
        (left..right).each do |x|
          px = x + 0.5_f32
          w0 = ((bx - px) * (qy - py) - (by - py) * (qx - px)) * inv_area
          w1 = ((qx - px) * (ay - py) - (qy - py) * (ax - px)) * inv_area
          w2 = 1_f32 - w0 - w1
          next if w0 < 0 || w1 < 0 || w2 < 0
          z = -(w0 * az + w1 * bz + w2 * qz)
          index = y * size + x
          next if z >= depth[index]

          r, g, b, a = shade_fragment(mat, v0, v1, v2, w0, w1, w2, shade)
          next if mat.alpha.cutout? && a < mat.cutoff
          next if mat.alpha.translucent? && a < 0.05_f32

          depth[index] = z
          offset = index * 4
          pixels[offset] = linear_to_u8(r)
          pixels[offset + 1] = linear_to_u8(g)
          pixels[offset + 2] = linear_to_u8(b)
          pixels[offset + 3] = 255_u8
        end
      end
    end

    private def self.shade_fragment(mat : RasterMaterial, v0 : RasterVertex, v1 : RasterVertex, v2 : RasterVertex,
                                    w0 : Float32, w1 : Float32, w2 : Float32,
                                    shade : Float32) : Tuple(Float32, Float32, Float32, Float32)
      vr = w0 * v0.r + w1 * v1.r + w2 * v2.r
      vg = w0 * v0.g + w1 * v1.g + w2 * v2.g
      vb = w0 * v0.b + w1 * v1.b + w2 * v2.b
      va = w0 * v0.a + w1 * v1.a + w2 * v2.a
      tr, tg, tb, ta = if image = mat.image
                         u = w0 * v0.u + w1 * v1.u + w2 * v2.u
                         v = w0 * v0.v + w1 * v1.v + w2 * v2.v
                         sample_image(image, u, v, mat.wrap_u, mat.wrap_v, mat.region)
                       else
                         {1_f32, 1_f32, 1_f32, 1_f32}
                       end
      tint = mat.tint
      {
        tint.red * vr * tr * shade,
        tint.green * vg * tg * shade,
        tint.blue * vb * tb * shade,
        tint.alpha * va * ta,
      }
    end

    private def self.sample_image(image : Image, u : Float32, v : Float32,
                                  wrap_u : Wrap3D, wrap_v : Wrap3D,
                                  region : TextureRegion?) : Tuple(Float32, Float32, Float32, Float32)
      wu = wrap_coord(u, wrap_u)
      wv = wrap_coord(v, wrap_v)
      rx, ry, rw, rh = if reg = region
                         {reg.x, reg.y, reg.width, reg.height}
                       else
                         {0, 0, image.width, image.height}
                       end
      fx = (wu * rw - 0.5_f32).clamp(0_f32, (rw - 1).to_f32)
      fy = (wv * rh - 0.5_f32).clamp(0_f32, (rh - 1).to_f32)
      x0 = fx.floor.to_i
      y0 = fy.floor.to_i
      x1 = {x0 + 1, rw - 1}.min
      y1 = {y0 + 1, rh - 1}.min
      tx = fx - x0
      ty = fy - y0

      c00 = fetch_texel(image, rx + x0, ry + y0)
      c10 = fetch_texel(image, rx + x1, ry + y0)
      c01 = fetch_texel(image, rx + x0, ry + y1)
      c11 = fetch_texel(image, rx + x1, ry + y1)
      w00 = (1_f32 - tx) * (1_f32 - ty)
      w10 = tx * (1_f32 - ty)
      w01 = (1_f32 - tx) * ty
      w11 = tx * ty
      {
        c00[0] * w00 + c10[0] * w10 + c01[0] * w01 + c11[0] * w11,
        c00[1] * w00 + c10[1] * w10 + c01[1] * w01 + c11[1] * w11,
        c00[2] * w00 + c10[2] * w10 + c01[2] * w01 + c11[2] * w11,
        c00[3] * w00 + c10[3] * w10 + c01[3] * w01 + c11[3] * w11,
      }
    end

    private def self.wrap_coord(value : Float32, mode : Wrap3D) : Float32
      case mode
      when Wrap3D::Repeat
        value - value.floor
      when Wrap3D::Mirror
        floored = value.floor
        frac = value - floored
        floored.to_i.odd? ? (1_f32 - frac) : frac
      else
        value.clamp(0_f32, 1_f32)
      end
    end

    private def self.fetch_texel(image : Image, x : Int32, y : Int32) : Tuple(Float32, Float32, Float32, Float32)
      cx = x.clamp(0, image.width - 1)
      cy = y.clamp(0, image.height - 1)
      offset = cy * image.row_stride + cx * 4
      bytes = image.bytes
      r_u8 = bytes[offset]
      g_u8 = bytes[offset + 1]
      b_u8 = bytes[offset + 2]
      a = bytes[offset + 3] / 255.0_f32
      if image.color_space.srgb?
        {SRGB_LUT[r_u8], SRGB_LUT[g_u8], SRGB_LUT[b_u8], a}
      else
        {r_u8 / 255.0_f32, g_u8 / 255.0_f32, b_u8 / 255.0_f32, a}
      end
    end

    private def self.linear_to_u8(channel : Float32) : UInt8
      (Garnet::Color.linear_to_srgb(channel.clamp(0_f32, 1_f32)) * 255).round.clamp(0, 255).to_u8
    end

    # The image in thumbnail *bytes*, or nil when they are not a thumbnail.
    def self.decode(bytes : Bytes) : Image?
      return unless bytes.size >= 8 && bytes[0, 4] == MAGIC
      width = IO::ByteFormat::LittleEndian.decode(UInt16, bytes[4, 2]).to_i
      height = IO::ByteFormat::LittleEndian.decode(UInt16, bytes[6, 2]).to_i
      return unless width > 0 && height > 0 && bytes.size == 8 + width * height * 4
      Image.new(width, height, bytes[8, width * height * 4])
    end
  end
end
