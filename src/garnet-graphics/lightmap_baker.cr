require "garnet-math"
require "garnet-color"
require "./mesh3d"
require "./environment3d"
require "./image"
require "./gi_probes"
require "./lightmap_uv"
require "./ktx2"
require "./texture_decoders"

module Garnet::Graphics
  # Triangle input for offline lightmap and probe baking (world space + lightmap UV2).
  struct BakeTriangle
    getter v0 : Garnet::Math::Vec3
    getter v1 : Garnet::Math::Vec3
    getter v2 : Garnet::Math::Vec3
    getter n0 : Garnet::Math::Vec3
    getter n1 : Garnet::Math::Vec3
    getter n2 : Garnet::Math::Vec3
    getter uv0 : Garnet::Math::Vec2
    getter uv1 : Garnet::Math::Vec2
    getter uv2 : Garnet::Math::Vec2
    getter albedo : Tuple(Float32, Float32, Float32)
    getter emissive : Tuple(Float32, Float32, Float32)

    def initialize(
      @v0 : Garnet::Math::Vec3, @v1 : Garnet::Math::Vec3, @v2 : Garnet::Math::Vec3,
      @n0 : Garnet::Math::Vec3, @n1 : Garnet::Math::Vec3, @n2 : Garnet::Math::Vec3,
      @uv0 : Garnet::Math::Vec2, @uv1 : Garnet::Math::Vec2, @uv2 : Garnet::Math::Vec2,
      @albedo : Tuple(Float32, Float32, Float32) = {0.8_f32, 0.8_f32, 0.8_f32},
      @emissive : Tuple(Float32, Float32, Float32) = {0_f32, 0_f32, 0_f32},
    )
    end

    def bounds : Garnet::Math::Bounds3D
      min_x = {@v0.x, @v1.x, @v2.x}.min
      min_y = {@v0.y, @v1.y, @v2.y}.min
      min_z = {@v0.z, @v1.z, @v2.z}.min
      max_x = {@v0.x, @v1.x, @v2.x}.max
      max_y = {@v0.y, @v1.y, @v2.y}.max
      max_z = {@v0.z, @v1.z, @v2.z}.max
      Garnet::Math::Bounds3D.new(
        Garnet::Math::Vec3.new(min_x, min_y, min_z),
        Garnet::Math::Vec3.new(max_x, max_y, max_z)
      )
    end

    def centroid : Garnet::Math::Vec3
      (@v0 + @v1 + @v2) * (1_f32 / 3_f32)
    end
  end

  # Closest-hit ray intersection record against `BakeBvh`.
  record BakeHit, distance : Float32, triangle_index : Int32, u : Float32, v : Float32,
    position : Garnet::Math::Vec3, normal : Garnet::Math::Vec3

  # Flat binary AABB BVH over `BakeTriangle`s for shadow and bounce rays.
  class BakeBvh
    private struct Node
      getter bounds : Garnet::Math::Bounds3D
      getter left : Int32
      getter right : Int32
      getter start : Int32
      getter count : Int32

      def initialize(@bounds, @left = -1, @right = -1, @start = 0, @count = 0)
      end

      def leaf? : Bool
        @count > 0
      end
    end

    getter triangles : Array(BakeTriangle)
    @order : Array(Int32)
    @nodes = [] of Node

    def initialize(triangles : Indexable(BakeTriangle))
      @triangles = triangles.to_a
      @order = Array(Int32).new(@triangles.size) { |idx| idx }
      build_node(0, @order.size) unless @triangles.empty?
    end

    # Returns true if any triangle intersects the ray `(origin, dir)` in `(0, max_dist)`.
    def any_hit?(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3, max_dist : Float32) : Bool
      return false if @nodes.empty?
      inv = inv_dir(dir)
      stack = StaticArray(Int32, 64).new(0)
      sp = 1
      stack[0] = 0
      while sp > 0
        sp -= 1
        node = @nodes[stack[sp]]
        next unless aabb_hit?(node.bounds, origin, inv, max_dist)
        if node.leaf?
          return true if leaf_any_hit?(node, origin, dir, max_dist)
        else
          stack[sp] = node.left
          sp += 1
          stack[sp] = node.right
          sp += 1
        end
      end
      false
    end

    # Returns the closest triangle hit in `(0, max_dist)`, or `nil`.
    def closest_hit(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3, max_dist : Float32 = 10000_f32) : BakeHit?
      return if @nodes.empty?
      inv = inv_dir(dir)
      best_t = max_dist
      best_idx = -1
      best_u = 0_f32
      best_v = 0_f32
      stack = StaticArray(Int32, 64).new(0)
      sp = 1
      stack[0] = 0
      while sp > 0
        sp -= 1
        node = @nodes[stack[sp]]
        next unless aabb_hit?(node.bounds, origin, inv, best_t)
        if node.leaf?
          node.count.times do |offset|
            tri_idx = @order[node.start + offset]
            if hit = ray_triangle(origin, dir, @triangles[tri_idx], best_t)
              best_t, best_u, best_v = hit
              best_idx = tri_idx
            end
          end
        else
          stack[sp] = node.left
          sp += 1
          stack[sp] = node.right
          sp += 1
        end
      end
      return if best_idx < 0
      tri = @triangles[best_idx]
      w = 1_f32 - best_u - best_v
      normal = (tri.n0 * w + tri.n1 * best_u + tri.n2 * best_v).normalized
      BakeHit.new(best_t, best_idx, best_u, best_v, origin + dir * best_t, normal)
    end

    private def leaf_any_hit?(node : Node, origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3, max_dist : Float32) : Bool
      node.count.times do |offset|
        tri = @triangles[@order[node.start + offset]]
        return true if ray_triangle(origin, dir, tri, max_dist)
      end
      false
    end

    private def build_node(start : Int32, count : Int32) : Int32
      bounds = compute_bounds(start, count)
      node_index = @nodes.size
      if count <= 4
        @nodes << Node.new(bounds, start: start, count: count)
        return node_index
      end
      axis = longest_axis(bounds)
      mid_val = (axis_component(bounds.minimum, axis) + axis_component(bounds.maximum, axis)) * 0.5_f32
      split = partition(start, count, axis, mid_val)
      if split == start || split == start + count
        split = start + count // 2
      end
      @nodes << Node.new(bounds)
      left = build_node(start, split - start)
      right = build_node(split, start + count - split)
      @nodes[node_index] = Node.new(bounds, left: left, right: right)
      node_index
    end

    private def compute_bounds(start : Int32, count : Int32) : Garnet::Math::Bounds3D
      lo = Garnet::Math::Vec3.new(Float32::INFINITY, Float32::INFINITY, Float32::INFINITY)
      hi = Garnet::Math::Vec3.new(-Float32::INFINITY, -Float32::INFINITY, -Float32::INFINITY)
      count.times do |offset|
        tb = @triangles[@order[start + offset]].bounds
        lo = Garnet::Math::Vec3.new({lo.x, tb.minimum.x}.min, {lo.y, tb.minimum.y}.min, {lo.z, tb.minimum.z}.min)
        hi = Garnet::Math::Vec3.new({hi.x, tb.maximum.x}.max, {hi.y, tb.maximum.y}.max, {hi.z, tb.maximum.z}.max)
      end
      Garnet::Math::Bounds3D.new(lo, hi)
    end

    private def longest_axis(bounds : Garnet::Math::Bounds3D) : Int32
      ext = bounds.maximum - bounds.minimum
      if ext.x >= ext.y && ext.x >= ext.z
        0
      elsif ext.y >= ext.z
        1
      else
        2
      end
    end

    private def axis_component(vec : Garnet::Math::Vec3, axis : Int32) : Float32
      case axis
      when 0 then vec.x
      when 1 then vec.y
      else        vec.z
      end
    end

    private def partition(start : Int32, count : Int32, axis : Int32, pivot : Float32) : Int32
      left = start
      right = start + count - 1
      while left <= right
        if axis_component(@triangles[@order[left]].centroid, axis) < pivot
          left += 1
        else
          @order.swap(left, right)
          right -= 1
        end
      end
      left
    end

    private def inv_dir(dir : Garnet::Math::Vec3) : Garnet::Math::Vec3
      Garnet::Math::Vec3.new(
        dir.x.abs > 1e-8_f32 ? 1_f32 / dir.x : 1e8_f32,
        dir.y.abs > 1e-8_f32 ? 1_f32 / dir.y : 1e8_f32,
        dir.z.abs > 1e-8_f32 ? 1_f32 / dir.z : 1e8_f32
      )
    end

    private def aabb_hit?(bounds : Garnet::Math::Bounds3D, origin : Garnet::Math::Vec3,
                          inv : Garnet::Math::Vec3, max_t : Float32) : Bool
      tx1 = (bounds.minimum.x - origin.x) * inv.x
      tx2 = (bounds.maximum.x - origin.x) * inv.x
      tmin = {tx1, tx2}.min
      tmax = {tx1, tx2}.max

      ty1 = (bounds.minimum.y - origin.y) * inv.y
      ty2 = (bounds.maximum.y - origin.y) * inv.y
      tmin = {tmin, {ty1, ty2}.min}.max
      tmax = {tmax, {ty1, ty2}.max}.min

      tz1 = (bounds.minimum.z - origin.z) * inv.z
      tz2 = (bounds.maximum.z - origin.z) * inv.z
      tmin = {tmin, {tz1, tz2}.min}.max
      tmax = {tmax, {tz1, tz2}.max}.min

      tmax >= {0_f32, tmin}.max && tmin < max_t
    end

    private def ray_triangle(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3,
                             tri : BakeTriangle, max_t : Float32) : Tuple(Float32, Float32, Float32)?
      e1 = tri.v1 - tri.v0
      e2 = tri.v2 - tri.v0
      pvec = dir.cross(e2)
      det = e1.dot(pvec)
      return if det.abs < 1e-7_f32
      inv_det = 1_f32 / det
      tvec = origin - tri.v0
      u = tvec.dot(pvec) * inv_det
      return if u < 0_f32 || u > 1_f32
      qvec = tvec.cross(e1)
      v = dir.dot(qvec) * inv_det
      return if v < 0_f32 || u + v > 1_f32
      t = e2.dot(qvec) * inv_det
      return if t <= 1e-4_f32 || t >= max_t
      {t, u, v}
    end
  end

  # Offline lightmap baking settings.
  #
  # With *direct* (the default) texels hold the lights' direct light as well
  # as their bounced light, for scenes that drop those lights at runtime.
  # Without it they hold only bounced light (and *ambient*), for lights that
  # stay in the scene and light surfaces directly every frame. *padding* is
  # the gap in texels between instances (and generated charts) in an atlas.
  struct LightmapSettings
    getter width : Int32
    getter height : Int32
    getter bounces : Int32
    getter samples_per_texel : Int32
    getter ambient : Tuple(Float32, Float32, Float32)
    getter seed : UInt64
    getter denoise_passes : Int32
    getter? direct : Bool
    getter padding : Int32

    def initialize(
      @width : Int32 = 64,
      @height : Int32 = 64,
      @bounces : Int32 = 1,
      @samples_per_texel : Int32 = 16,
      @ambient : Tuple(Float32, Float32, Float32) = {0.05_f32, 0.05_f32, 0.06_f32},
      @seed : UInt64 = 0x9E3779B97F4A7C15_u64,
      @denoise_passes : Int32 = 1,
      *,
      @direct : Bool = true,
      @padding : Int32 = 2,
    )
      raise ArgumentError.new("Lightmap dimensions must be positive") unless @width > 0 && @height > 0
      raise ArgumentError.new("Bounces must be nonnegative") unless @bounces >= 0
      raise ArgumentError.new("samples_per_texel must be positive") unless @samples_per_texel > 0
      raise ArgumentError.new("Lightmap padding must be nonnegative") unless @padding >= 0
    end
  end

  # Linear HDR baked lightmap buffer with RGBA8 tone-mapped preview and Radiance `.hdr` export.
  class LightmapResult
    getter width : Int32
    getter height : Int32
    getter rgb : Array(Float32)
    getter coverage : Array(Bool)

    def initialize(@width : Int32, @height : Int32, @rgb : Array(Float32), @coverage : Array(Bool))
    end

    def texel(x : Int32, y : Int32) : Tuple(Float32, Float32, Float32)
      base = (y * @width + x) * 3
      {@rgb[base], @rgb[base + 1], @rgb[base + 2]}
    end

    def covered_texels : Int32
      @coverage.count(true)
    end

    # Tone-maps linear HDR lightmap texels into an RGBA8 `Image` (Reinhard + sRGB gamma).
    def to_image(exposure : Float32 = 1_f32) : Image
      pixels = Bytes.new(@width * @height * 4)
      (@width * @height).times do |idx|
        r = tone_byte(@rgb[idx * 3] * exposure)
        g = tone_byte(@rgb[idx * 3 + 1] * exposure)
        b = tone_byte(@rgb[idx * 3 + 2] * exposure)
        pixels[idx * 4] = r
        pixels[idx * 4 + 1] = g
        pixels[idx * 4 + 2] = b
        pixels[idx * 4 + 3] = 255_u8
      end
      Image.new(@width, @height, pixels)
    end

    # The linear texels as half-float RGBA (`TextureFormat::RGBA16F`, alpha
    # 1), top row first, for `#to_texture` or a `.ktx2` lightmap asset.
    def to_texture_data : TextureData
      texels = Array(Float32).new(@width * @height * 4) do |index|
        channel = index % 4
        channel == 3 ? 1_f32 : @rgb[(index // 4) * 3 + channel]
      end
      TextureData.new(TextureFormat::RGBA16F, @width, @height, [HalfFloat.pack(texels)], color_space: ColorSpace::Linear)
    end

    # Writes the lightmap as a KTX 2.0 file of half floats.
    def write_ktx2(io : IO) : Nil
      KTX2.write(io, to_texture_data)
    end

    # The lightmap as a linear half-float texture for `Lightmap3D`.
    def to_texture : Texture
      io = IO::Memory.new
      KTX2.write(io, to_texture_data, KTX2::Supercompression::None)
      Texture.load(Content::MemorySource.new(io.to_slice), KTX2Decoder.new)
    end

    private def tone_byte(linear : Float32) : UInt8
      mapped = linear / (1_f32 + {linear, 0_f32}.max)
      gamma = mapped <= 0_f32 ? 0_f32 : mapped ** (1_f32 / 2.2_f32)
      (gamma.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
    end
  end

  # Deterministic CPU lightmap baker using `Mesh3D#uv_set(1)` (falling back to `#uvs`),
  # BVH shadow rays, cosine-weighted multi-bounce indirect GI, seam dilation, and bilateral denoising.
  class LightmapBaker
    private record TexelSample, pos : Garnet::Math::Vec3, normal : Garnet::Math::Vec3

    getter triangles : Array(BakeTriangle)
    getter bvh : BakeBvh

    def initialize(triangles : Indexable(BakeTriangle))
      @triangles = triangles.to_a
      @bvh = BakeBvh.new(@triangles)
    end

    # Extracts world-space `BakeTriangle`s from a list of `(mesh, transform, albedo, emissive)` tuples.
    def self.from_meshes(
      meshes : Indexable(Tuple(Mesh3D, Garnet::Math::Mat4, Tuple(Float32, Float32, Float32), Tuple(Float32, Float32, Float32))),
    ) : self
      tris = [] of BakeTriangle
      meshes.each do |(mesh, transform, albedo, emissive)|
        extract_mesh_triangles(mesh, transform, albedo, emissive, tris)
      end
      new(tris)
    end

    def bake(lights : Indexable(Light3D), settings : LightmapSettings = LightmapSettings.new) : LightmapResult
      w, h = settings.width, settings.height
      total = w * h
      rgb = Array(Float32).new(total * 3, 0_f32)
      coverage = Array(Bool).new(total, false)
      samples = Array(TexelSample?).new(total, nil)

      rasterize_charts(w, h, samples, coverage)
      shade_texels(w, h, samples, lights, settings, rgb)
      dilate_seams(w, h, rgb, coverage)
      settings.denoise_passes.times { bilateral_denoise(w, h, rgb, coverage) }

      LightmapResult.new(w, h, rgb, coverage)
    end

    private def self.extract_mesh_triangles(
      mesh : Mesh3D,
      transform : Garnet::Math::Mat4,
      albedo : Tuple(Float32, Float32, Float32),
      emissive : Tuple(Float32, Float32, Float32),
      target : Array(BakeTriangle),
      rect : StaticArray(Float32, 4) = StaticArray[1_f32, 1_f32, 0_f32, 0_f32],
    ) : Nil
      uv_stream = mesh.uv_set(1) || mesh.uvs
      positions = mesh.positions
      normals = mesh.normals
      indices = mesh.indices
      tri_count = indices.size // 3
      tri_count.times do |tri_idx|
        i0 = indices[tri_idx * 3].to_i
        i1 = indices[tri_idx * 3 + 1].to_i
        i2 = indices[tri_idx * 3 + 2].to_i
        p0 = transform_point(transform, read_vec3(positions, i0))
        p1 = transform_point(transform, read_vec3(positions, i1))
        p2 = transform_point(transform, read_vec3(positions, i2))
        face_n = (p1 - p0).cross(p2 - p0)
        face_n = face_n.length > 1e-6_f32 ? face_n.normalized : Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
        n0 = normals ? transform_normal(transform, read_vec3(normals, i0)) : face_n
        n1 = normals ? transform_normal(transform, read_vec3(normals, i1)) : face_n
        n2 = normals ? transform_normal(transform, read_vec3(normals, i2)) : face_n
        uv0 = atlas_uv(uv_stream ? read_vec2(uv_stream, i0) : Garnet::Math::Vec2.zero, rect)
        uv1 = atlas_uv(uv_stream ? read_vec2(uv_stream, i1) : Garnet::Math::Vec2.new(1_f32, 0_f32), rect)
        uv2 = atlas_uv(uv_stream ? read_vec2(uv_stream, i2) : Garnet::Math::Vec2.new(0_f32, 1_f32), rect)
        target << BakeTriangle.new(p0, p1, p2, n0, n1, n2, uv0, uv1, uv2, albedo, emissive)
      end
    end

    private def self.atlas_uv(uv : Garnet::Math::Vec2, rect : StaticArray(Float32, 4)) : Garnet::Math::Vec2
      Garnet::Math::Vec2.new(uv.x * rect[0] + rect[2], uv.y * rect[1] + rect[3])
    end

    private def self.read_vec3(stream : Stream(Float32), vertex : Int32) : Garnet::Math::Vec3
      Garnet::Math::Vec3.new(stream[vertex * 3], stream[vertex * 3 + 1], stream[vertex * 3 + 2])
    end

    private def self.read_vec2(stream : Stream(Float32), vertex : Int32) : Garnet::Math::Vec2
      Garnet::Math::Vec2.new(stream[vertex * 2], stream[vertex * 2 + 1])
    end

    private def self.transform_point(transform : Garnet::Math::Mat4, point : Garnet::Math::Vec3) : Garnet::Math::Vec3
      x, y, z, _ = transform.transform(point.x, point.y, point.z, 1_f32)
      Garnet::Math::Vec3.new(x, y, z)
    end

    private def self.transform_normal(transform : Garnet::Math::Mat4, normal : Garnet::Math::Vec3) : Garnet::Math::Vec3
      x, y, z, _ = transform.transform(normal.x, normal.y, normal.z, 0_f32)
      dir = Garnet::Math::Vec3.new(x, y, z)
      dir.length > 1e-6_f32 ? dir.normalized : Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
    end

    private def rasterize_charts(width : Int32, height : Int32, samples : Array(TexelSample?),
                                 coverage : Array(Bool)) : Nil
      @triangles.each do |tri|
        x0 = tri.uv0.x * width
        y0 = tri.uv0.y * height
        x1 = tri.uv1.x * width
        y1 = tri.uv1.y * height
        x2 = tri.uv2.x * width
        y2 = tri.uv2.y * height
        min_x = { {x0, x1, x2}.min.floor.to_i, 0 }.max
        max_x = { {x0, x1, x2}.max.ceil.to_i, width - 1 }.min
        min_y = { {y0, y1, y2}.min.floor.to_i, 0 }.max
        max_y = { {y0, y1, y2}.max.ceil.to_i, height - 1 }.min
        denom = (y1 - y2) * (x0 - x2) + (x2 - x1) * (y0 - y2)
        next if denom.abs < 1e-6_f32
        inv_denom = 1_f32 / denom

        (min_y..max_y).each do |row|
          cy = row + 0.5_f32
          (min_x..max_x).each do |col|
            cx = col + 0.5_f32
            w0 = ((y1 - y2) * (cx - x2) + (x2 - x1) * (cy - y2)) * inv_denom
            w1 = ((y2 - y0) * (cx - x2) + (x0 - x2) * (cy - y2)) * inv_denom
            w2 = 1_f32 - w0 - w1
            next if w0 < -1e-4_f32 || w1 < -1e-4_f32 || w2 < -1e-4_f32
            idx = row * width + col
            pos = tri.v0 * w0 + tri.v1 * w1 + tri.v2 * w2
            normal = (tri.n0 * w0 + tri.n1 * w1 + tri.n2 * w2).normalized
            samples[idx] = TexelSample.new(pos, normal)
            coverage[idx] = true
          end
        end
      end
    end

    private def shade_texels(width : Int32, height : Int32, samples : Array(TexelSample?),
                             lights : Indexable(Light3D), settings : LightmapSettings,
                             rgb : Array(Float32)) : Nil
      (width * height).times do |idx|
        sample = samples[idx]
        next unless sample
        dr, dg, db = settings.direct? ? direct_irradiance(sample.pos, sample.normal, lights) : {0_f32, 0_f32, 0_f32}
        ir, ig, ib = if settings.bounces > 0
                       indirect_irradiance(sample.pos, sample.normal, lights, settings, idx.to_u64)
                     else
                       settings.ambient
                     end
        rgb[idx * 3] = dr + ir
        rgb[idx * 3 + 1] = dg + ig
        rgb[idx * 3 + 2] = db + ib
      end
    end

    private def direct_irradiance(pos : Garnet::Math::Vec3, normal : Garnet::Math::Vec3,
                                  lights : Indexable(Light3D)) : Tuple(Float32, Float32, Float32)
      r = 0_f32
      g = 0_f32
      b = 0_f32
      lights.each do |light|
        dir, dist, atten = ProbeVolume3D.light_incident(pos, light)
        ndl = normal.dot(dir)
        next if ndl <= 0_f32 || atten <= 0_f32
        next if @bvh.any_hit?(pos + normal * 0.002_f32, dir, dist)
        scale = light.intensity * atten * ndl
        r += light.color.red * scale
        g += light.color.green * scale
        b += light.color.blue * scale
      end
      {r, g, b}
    end

    private def indirect_irradiance(pos : Garnet::Math::Vec3, normal : Garnet::Math::Vec3,
                                    lights : Indexable(Light3D), settings : LightmapSettings,
                                    texel_id : UInt64) : Tuple(Float32, Float32, Float32)
      r = 0_f32
      g = 0_f32
      b = 0_f32
      rng = settings.seed ^ (texel_id &* 0xBF58476D1CE4E5B9_u64)
      settings.samples_per_texel.times do
        rng, u1 = next_float(rng)
        rng, u2 = next_float(rng)
        dir = cosine_hemisphere(normal, u1, u2)
        sr, sg, sb = trace_bounce(pos + normal * 0.002_f32, dir, lights, settings.ambient, settings.bounces, rng)
        r += sr
        g += sg
        b += sb
      end
      inv = 1_f32 / settings.samples_per_texel
      {r * inv, g * inv, b * inv}
    end

    private def trace_bounce(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3,
                             lights : Indexable(Light3D), ambient : Tuple(Float32, Float32, Float32),
                             depth : Int32, rng : UInt64) : Tuple(Float32, Float32, Float32)
      hit = @bvh.closest_hit(origin, dir)
      return ambient unless hit
      tri = @triangles[hit.triangle_index]
      dr, dg, db = direct_irradiance(hit.position, hit.normal, lights)
      br, bg, bb = if depth > 1
                     rng, u1 = next_float(rng)
                     rng, u2 = next_float(rng)
                     next_dir = cosine_hemisphere(hit.normal, u1, u2)
                     trace_bounce(hit.position + hit.normal * 0.002_f32, next_dir, lights, ambient, depth - 1, rng)
                   else
                     ambient
                   end
      {
        tri.emissive[0] + tri.albedo[0] * (dr + br),
        tri.emissive[1] + tri.albedo[1] * (dg + bg),
        tri.emissive[2] + tri.albedo[2] * (db + bb),
      }
    end

    private def cosine_hemisphere(normal : Garnet::Math::Vec3, u1 : Float32, u2 : Float32) : Garnet::Math::Vec3
      r = ::Math.sqrt(u1.to_f64).to_f32
      phi = (2.0 * ::Math::PI * u2.to_f64).to_f32
      lx = r * ::Math.cos(phi).to_f32
      ly = r * ::Math.sin(phi).to_f32
      lz = ::Math.sqrt({0_f32, 1_f32 - u1}.max.to_f64).to_f32
      up = normal.y.abs < 0.99_f32 ? Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32) : Garnet::Math::Vec3.new(1_f32, 0_f32, 0_f32)
      tangent = up.cross(normal).normalized
      bitangent = normal.cross(tangent)
      (tangent * lx + bitangent * ly + normal * lz).normalized
    end

    private def next_float(state : UInt64) : Tuple(UInt64, Float32)
      z = state &+ 0x9E3779B97F4A7C15_u64
      x = z
      x = (x ^ (x >> 30)) &* 0xBF58476D1CE4E5B9_u64
      x = (x ^ (x >> 27)) &* 0x94D049BB133111EB_u64
      x = x ^ (x >> 31)
      {z, (x >> 40).to_f32 / (1_u64 << 24).to_f32}
    end

    private def dilate_seams(width : Int32, height : Int32, rgb : Array(Float32), coverage : Array(Bool)) : Nil
      height.times do |row|
        width.times do |col|
          idx = row * width + col
          next if coverage[idx]
          sr, sg, sb, count = average_covered_neighbors(col, row, width, height, rgb, coverage)
          next if count == 0
          inv = 1_f32 / count
          rgb[idx * 3] = sr * inv
          rgb[idx * 3 + 1] = sg * inv
          rgb[idx * 3 + 2] = sb * inv
        end
      end
    end

    private def average_covered_neighbors(px : Int32, py : Int32, width : Int32, height : Int32,
                                          rgb : Array(Float32), coverage : Array(Bool)) : Tuple(Float32, Float32, Float32, Int32)
      sr = 0_f32
      sg = 0_f32
      sb = 0_f32
      count = 0
      (-1..1).each do |off_y|
        ny = py + off_y
        next if ny < 0 || ny >= height
        (-1..1).each do |off_x|
          nx = px + off_x
          next if nx < 0 || nx >= width || (off_x == 0 && off_y == 0)
          nidx = ny * width + nx
          next unless coverage[nidx]
          sr += rgb[nidx * 3]
          sg += rgb[nidx * 3 + 1]
          sb += rgb[nidx * 3 + 2]
          count += 1
        end
      end
      {sr, sg, sb, count}
    end

    private def bilateral_denoise(width : Int32, height : Int32, rgb : Array(Float32), coverage : Array(Bool)) : Nil
      src = rgb.dup
      height.times do |row|
        width.times do |col|
          idx = row * width + col
          next unless coverage[idx]
          cr, cg, cb = src[idx * 3], src[idx * 3 + 1], src[idx * 3 + 2]
          sr, sg, sb, wsum = bilateral_tap(col, row, width, height, cr, cg, cb, src, coverage)
          next if wsum <= 0_f32
          rgb[idx * 3] = sr / wsum
          rgb[idx * 3 + 1] = sg / wsum
          rgb[idx * 3 + 2] = sb / wsum
        end
      end
    end

    private def bilateral_tap(px : Int32, py : Int32, width : Int32, height : Int32,
                              cr : Float32, cg : Float32, cb : Float32,
                              src : Array(Float32), coverage : Array(Bool)) : Tuple(Float32, Float32, Float32, Float32)
      sr = 0_f32
      sg = 0_f32
      sb = 0_f32
      wsum = 0_f32
      (-1..1).each do |off_y|
        ny = py + off_y
        next if ny < 0 || ny >= height
        (-1..1).each do |off_x|
          nx = px + off_x
          next if nx < 0 || nx >= width
          nidx = ny * width + nx
          next unless coverage[nidx]
          nr, ng, nb = src[nidx * 3], src[nidx * 3 + 1], src[nidx * 3 + 2]
          diff = (nr - cr) * (nr - cr) + (ng - cg) * (ng - cg) + (nb - cb) * (nb - cb)
          weight = ::Math.exp((-diff * 4.0 - (off_x * off_x + off_y * off_y) * 0.5).to_f64).to_f32
          sr += nr * weight
          sg += ng * weight
          sb += nb * weight
          wsum += weight
        end
      end
      {sr, sg, sb, wsum}
    end
  end

  # One mesh placed in a scene to bake: its world *transform*, diffuse
  # *albedo* and *emissive* light. Its mesh's UV set 1 lays out its
  # lightmap; `LightmapBaker.bake_instances` generates one where the mesh
  # has none (see `LightmapUV`).
  record LightmapInstance, mesh : Mesh3D, transform : Garnet::Math::Mat4 = Garnet::Math::Mat4.identity,
    albedo : Tuple(Float32, Float32, Float32) = {0.8_f32, 0.8_f32, 0.8_f32},
    emissive : Tuple(Float32, Float32, Float32) = {0_f32, 0_f32, 0_f32}

  # A baked lightmap atlas: the lit texels, each instance's rectangle in the
  # atlas and the mesh to draw each instance with (its own, or a copy with
  # generated lightmap UVs).
  #
  # ```
  # bake = Graphics::LightmapBaker.bake_instances(instances, lights, Graphics::LightmapSettings.new(width: 512, height: 512))
  # instances.each_index do |index|
  #   material = base_material.with_lightmap(bake.lightmap(index))
  #   frame.draw(Graphics::Draw3D.new(bake.meshes[index], instances[index].transform, material: material))
  # end
  # ```
  class LightmapBake
    getter result : LightmapResult
    # Per instance: scale u, scale v, offset u, offset v into the atlas.
    getter rects : Array(StaticArray(Float32, 4))
    # Per instance, the mesh whose UV set 1 the rectangle maps.
    getter meshes : Array(Mesh3D)
    @texture : Texture?

    def initialize(@result, @rects, @meshes)
    end

    # The atlas as a linear half-float texture, made once.
    def texture : Texture
      @texture ||= result.to_texture
    end

    # The `Lightmap3D` that lights instance *index*.
    def lightmap(index : Int32, intensity : Number = 1) : Lightmap3D
      Lightmap3D.new(texture, scale_offset: rects[index], intensity: intensity)
    end
  end

  class LightmapBaker
    # Bakes *instances* into one lightmap atlas of `settings.width` by
    # `settings.height` texels.
    #
    # Each instance gets a rectangle sized by its world-space surface area,
    # so texel density is even across the scene, with `settings.padding`
    # texels between rectangles. Meshes without UV set 1 get generated
    # lightmap UVs (`Mesh3D#with_lightmap_uvs`), once per distinct mesh;
    # draw each instance with `LightmapBake#meshes`. Lights are shadowed by
    # and bounce off every instance.
    def self.bake_instances(instances : Indexable(LightmapInstance), lights : Indexable(Light3D),
                            settings : LightmapSettings = LightmapSettings.new) : LightmapBake
      raise ArgumentError.new("Nothing to bake") if instances.empty?
      resolution = {settings.width, settings.height}.min
      generated = [] of Tuple(Mesh3D, Mesh3D)
      meshes = instances.map do |instance|
        mesh = instance.mesh
        found = generated.find { |(original, _)| original.positions.same?(mesh.positions) && original.indices.same?(mesh.indices) }
        if found
          found[1]
        else
          laid_out = mesh.with_lightmap_uvs(resolution: resolution, padding: settings.padding)
          generated << {mesh, laid_out}
          laid_out
        end
      end
      sides = instances.map_with_index do |instance, index|
        side = ::Math.sqrt({surface_area(meshes[index], instance.transform), 1e-12}.max)
        {side, side}
      end
      scale, places = ShelfPack.fit(sides, settings.padding.to_f64 / resolution)
      rects = places.map_with_index do |(u, v), index|
        size = (sides[index][0] * scale).to_f32
        StaticArray[size, size, u.to_f32, v.to_f32]
      end
      triangles = [] of BakeTriangle
      instances.each_with_index do |instance, index|
        extract_mesh_triangles(meshes[index], instance.transform, instance.albedo, instance.emissive, triangles, rects[index])
      end
      LightmapBake.new(new(triangles).bake(lights, settings), rects, meshes.to_a)
    end

    # World-space area of *mesh* under *transform*.
    def self.surface_area(mesh : Mesh3D, transform : Garnet::Math::Mat4) : Float64
      positions = mesh.positions
      indices = mesh.indices
      (indices.size // 3).times.sum(0.0) do |triangle|
        a = transform_point(transform, read_vec3(positions, indices[triangle * 3].to_i))
        b = transform_point(transform, read_vec3(positions, indices[triangle * 3 + 1].to_i))
        c = transform_point(transform, read_vec3(positions, indices[triangle * 3 + 2].to_i))
        (b - a).cross(c - a).length.to_f64 / 2
      end
    end
  end
end
