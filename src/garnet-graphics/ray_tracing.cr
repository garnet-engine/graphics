require "garnet-math"
require "garnet-color"
require "./mesh3d"
require "./environment3d"
require "./image"
require "./lightmap_baker"

module Garnet::Graphics
  # Hardware-capability-ready ray tracing acceleration structures (BLAS/TLAS),
  # ray queries, and a deterministic CPU reference path tracer for shadows,
  # reflections, and multi-bounce GI.
  module RayTracing
    # Bottom-Level Acceleration Structure (BLAS) over a single `Mesh3D` in object space.
    class Blas
      getter bvh : BakeBvh
      getter bounds : Garnet::Math::Bounds3D

      def initialize(mesh : Mesh3D)
        tris = [] of BakeTriangle
        pos = mesh.positions
        norms = mesh.normals
        uvs = mesh.uvs
        idx = mesh.indices
        (idx.size // 3).times do |tri|
          i0 = idx[tri * 3].to_i
          i1 = idx[tri * 3 + 1].to_i
          i2 = idx[tri * 3 + 2].to_i
          p0 = read_v3(pos, i0)
          p1 = read_v3(pos, i1)
          p2 = read_v3(pos, i2)
          face = (p1 - p0).cross(p2 - p0)
          face = face.length > 1e-6_f32 ? face.normalized : Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
          n0 = norms ? read_v3(norms, i0).normalized : face
          n1 = norms ? read_v3(norms, i1).normalized : face
          n2 = norms ? read_v3(norms, i2).normalized : face
          uv0 = uvs ? read_v2(uvs, i0) : Garnet::Math::Vec2.zero
          uv1 = uvs ? read_v2(uvs, i1) : Garnet::Math::Vec2.zero
          uv2 = uvs ? read_v2(uvs, i2) : Garnet::Math::Vec2.zero
          tris << BakeTriangle.new(p0, p1, p2, n0, n1, n2, uv0, uv1, uv2)
        end
        @bvh = BakeBvh.new(tris)
        @bounds = mesh.bounds
      end

      private def read_v3(stream : Stream(Float32), vertex : Int32) : Garnet::Math::Vec3
        Garnet::Math::Vec3.new(stream[vertex * 3], stream[vertex * 3 + 1], stream[vertex * 3 + 2])
      end

      private def read_v2(stream : Stream(Float32), vertex : Int32) : Garnet::Math::Vec2
        Garnet::Math::Vec2.new(stream[vertex * 2], stream[vertex * 2 + 1])
      end
    end

    # Placed geometry instance in a `Tlas` with world transform, visibility mask, and surface shading.
    struct Instance
      getter blas : Blas
      getter transform : Garnet::Math::Mat4
      getter inverse_transform : Garnet::Math::Mat4
      getter mask : UInt32
      getter albedo : Tuple(Float32, Float32, Float32)
      getter emissive : Tuple(Float32, Float32, Float32)
      getter metallic : Float32
      getter roughness : Float32

      def initialize(
        @blas : Blas,
        @transform : Garnet::Math::Mat4 = Garnet::Math::Mat4.identity,
        *,
        @mask : UInt32 = 0xFF_u32,
        @albedo : Tuple(Float32, Float32, Float32) = {0.8_f32, 0.8_f32, 0.8_f32},
        @emissive : Tuple(Float32, Float32, Float32) = {0_f32, 0_f32, 0_f32},
        @metallic : Float32 = 0_f32,
        @roughness : Float32 = 0.6_f32,
      )
        @inverse_transform = @transform.inverse? || raise ArgumentError.new("TLAS instance transform must be invertible")
      end
    end

    # Closest-hit intersection record returned by `Tlas#closest_hit`.
    record RayHit, distance : Float32, instance_index : Int32, triangle_index : Int32,
      position : Garnet::Math::Vec3, normal : Garnet::Math::Vec3

    # Top-Level Acceleration Structure (TLAS) supporting masked closest-hit and any-hit ray queries.
    class Tlas
      getter instances = [] of Instance

      def add(instance : Instance) : self
        @instances << instance
        self
      end

      def any_hit?(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3,
                   max_dist : Float32 = 10000_f32, *, mask : UInt32 = 0xFF_u32) : Bool
        @instances.each do |inst|
          next if (inst.mask & mask) == 0_u32
          local_o, local_d, scale = transform_ray(inst.inverse_transform, origin, dir)
          return true if inst.blas.bvh.any_hit?(local_o, local_d, max_dist * scale)
        end
        false
      end

      def closest_hit(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3,
                      max_dist : Float32 = 10000_f32, *, mask : UInt32 = 0xFF_u32) : RayHit?
        best_dist = max_dist
        best_hit : RayHit? = nil
        @instances.each_with_index do |inst, idx|
          next if (inst.mask & mask) == 0_u32
          local_o, local_d, scale = transform_ray(inst.inverse_transform, origin, dir)
          hit = inst.blas.bvh.closest_hit(local_o, local_d, best_dist * scale)
          next unless hit
          world_dist = hit.distance / scale
          next unless world_dist < best_dist
          best_dist = world_dist
          wx, wy, wz, _ = inst.transform.transform(hit.position.x, hit.position.y, hit.position.z, 1_f32)
          nx, ny, nz, _ = inst.transform.transform(hit.normal.x, hit.normal.y, hit.normal.z, 0_f32)
          world_n = Garnet::Math::Vec3.new(nx, ny, nz)
          world_n = world_n.length > 1e-6_f32 ? world_n.normalized : Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32)
          best_hit = RayHit.new(world_dist, idx, hit.triangle_index, Garnet::Math::Vec3.new(wx, wy, wz), world_n)
        end
        best_hit
      end

      private def transform_ray(inv : Garnet::Math::Mat4, origin : Garnet::Math::Vec3,
                                dir : Garnet::Math::Vec3) : Tuple(Garnet::Math::Vec3, Garnet::Math::Vec3, Float32)
        ox, oy, oz, _ = inv.transform(origin.x, origin.y, origin.z, 1_f32)
        dx, dy, dz, _ = inv.transform(dir.x, dir.y, dir.z, 0_f32)
        vec = Garnet::Math::Vec3.new(dx, dy, dz)
        scale = {vec.length, 1e-6_f32}.max
        {Garnet::Math::Vec3.new(ox, oy, oz), vec * (1_f32 / scale), scale}
      end
    end

    # Deterministic CPU reference path tracer for GI, mirror/glossy reflections, and soft shadows.
    class PathTracer
      getter tlas : Tlas
      getter lights : Array(Light3D)
      getter sky_color : Tuple(Float32, Float32, Float32)

      def initialize(@tlas : Tlas, @lights : Array(Light3D) = [] of Light3D,
                     @sky_color : Tuple(Float32, Float32, Float32) = {0.2_f32, 0.3_f32, 0.45_f32})
      end

      def render(width : Int32, height : Int32, eye : Garnet::Math::Vec3,
                 inverse_vp : Garnet::Math::Mat4, *, max_bounces : Int32 = 2,
                 samples_per_pixel : Int32 = 4, seed : UInt64 = 0x517CC1B727220A95_u64) : Image
        pixels = Bytes.new(width * height * 4)
        height.times do |row|
          width.times do |col|
            idx = row * width + col
            r, g, b = shade_pixel(col, row, width, height, eye, inverse_vp, max_bounces, samples_per_pixel,
              seed ^ (idx.to_u64 &* 0x9E3779B97F4A7C15_u64))
            pixels[idx * 4] = tonemap_u8(r)
            pixels[idx * 4 + 1] = tonemap_u8(g)
            pixels[idx * 4 + 2] = tonemap_u8(b)
            pixels[idx * 4 + 3] = 255_u8
          end
        end
        Image.new(width, height, pixels)
      end

      def trace(origin : Garnet::Math::Vec3, dir : Garnet::Math::Vec3, depth : Int32,
                rng : UInt64) : Tuple(Float32, Float32, Float32)
        hit = @tlas.closest_hit(origin, dir)
        return @sky_color unless hit
        inst = @tlas.instances[hit.instance_index]
        dr, dg, db = direct_light(hit.position, hit.normal)
        br, bg, bb = if depth > 0
                       bounce_radiance(hit, dir, inst, depth, rng)
                     else
                       {0_f32, 0_f32, 0_f32}
                     end
        {
          inst.emissive[0] + inst.albedo[0] * (dr + br),
          inst.emissive[1] + inst.albedo[1] * (dg + bg),
          inst.emissive[2] + inst.albedo[2] * (db + bb),
        }
      end

      private def shade_pixel(col : Int32, row : Int32, width : Int32, height : Int32,
                              eye : Garnet::Math::Vec3, inverse_vp : Garnet::Math::Mat4,
                              max_bounces : Int32, spp : Int32, rng : UInt64) : Tuple(Float32, Float32, Float32)
        sr, sg, sb = 0_f32, 0_f32, 0_f32
        spp.times do
          rng, jx = next_f(rng)
          rng, jy = next_f(rng)
          ndc_x = ((col + jx) / width) * 2_f32 - 1_f32
          ndc_y = 1_f32 - ((row + jy) / height) * 2_f32
          fx, fy, fz, fw = inverse_vp.transform(ndc_x, ndc_y, 1_f32, 1_f32)
          inv_w = fw.abs > 1e-6_f32 ? 1_f32 / fw : 1_f32
          far_pt = Garnet::Math::Vec3.new(fx * inv_w, fy * inv_w, fz * inv_w)
          dir = (far_pt - eye).normalized
          r, g, b = trace(eye, dir, max_bounces, rng)
          sr += r
          sg += g
          sb += b
        end
        inv = 1_f32 / spp
        {sr * inv, sg * inv, sb * inv}
      end

      private def direct_light(pos : Garnet::Math::Vec3, normal : Garnet::Math::Vec3) : Tuple(Float32, Float32, Float32)
        r, g, b = 0_f32, 0_f32, 0_f32
        @lights.each do |light|
          dir, dist, atten = ProbeVolume3D.light_incident(pos, light)
          ndl = normal.dot(dir)
          next if ndl <= 0_f32 || atten <= 0_f32
          next if @tlas.any_hit?(pos + normal * 0.002_f32, dir, dist)
          scale = light.intensity * atten * ndl
          r += light.color.red * scale
          g += light.color.green * scale
          b += light.color.blue * scale
        end
        {r, g, b}
      end

      private def bounce_radiance(hit : RayHit, incoming : Garnet::Math::Vec3, inst : Instance,
                                  depth : Int32, rng : UInt64) : Tuple(Float32, Float32, Float32)
        rng, u1 = next_f(rng)
        rng, u2 = next_f(rng)
        next_dir = if inst.metallic > 0.5_f32 && inst.roughness < 0.25_f32
                     (incoming - hit.normal * (2_f32 * incoming.dot(hit.normal))).normalized
                   else
                     cosine_dir(hit.normal, u1, u2)
                   end
        trace(hit.position + hit.normal * 0.002_f32, next_dir, depth - 1, rng)
      end

      private def cosine_dir(normal : Garnet::Math::Vec3, u1 : Float32, u2 : Float32) : Garnet::Math::Vec3
        r = ::Math.sqrt(u1.to_f64).to_f32
        phi = (2.0 * ::Math::PI * u2.to_f64).to_f32
        lx = r * ::Math.cos(phi).to_f32
        ly = r * ::Math.sin(phi).to_f32
        lz = ::Math.sqrt({0_f32, 1_f32 - u1}.max.to_f64).to_f32
        up = normal.y.abs < 0.99_f32 ? Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32) : Garnet::Math::Vec3.new(1_f32, 0_f32, 0_f32)
        t = up.cross(normal).normalized
        b = normal.cross(t)
        (t * lx + b * ly + normal * lz).normalized
      end

      private def next_f(state : UInt64) : Tuple(UInt64, Float32)
        z = state &+ 0x9E3779B97F4A7C15_u64
        x = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9_u64
        x = (x ^ (x >> 27)) &* 0x94D049BB133111EB_u64
        x = x ^ (x >> 31)
        {z, (x >> 40).to_f32 / (1_u64 << 24).to_f32}
      end

      private def tonemap_u8(linear : Float32) : UInt8
        mapped = linear / (1_f32 + {linear, 0_f32}.max)
        gamma = mapped <= 0_f32 ? 0_f32 : mapped ** (1_f32 / 2.2_f32)
        (gamma.clamp(0_f32, 1_f32) * 255_f32).round.to_u8
      end
    end
  end
end
