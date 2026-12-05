require "json"
require "garnet-math"
require "garnet-color"
require "./environment3d"
require "./texture"

module Garnet::Graphics
  # L2 (9-band) RGB Spherical Harmonics for diffuse irradiance probes.
  #
  # Stores 9 coefficients per RGB channel (`27` floats total: `band * 3 + channel`),
  # pre-convolved with the Lambertian cosine lobe so `#evaluate(normal)` produces
  # clamped non-negative linear irradiance directly.
  struct SH9
    # L2 SH basis normalization constants multiplied by Lambertian cosine-lobe A_l factors.
    private C0 = 0.282095_f32
    private C1 = 0.488603_f32
    private C2 = 1.092548_f32
    private C3 = 0.315392_f32
    private C4 = 0.546274_f32

    private A0 = ::Math::PI.to_f32
    private A1 = (2.0 * ::Math::PI / 3.0).to_f32
    private A2 = (::Math::PI / 4.0).to_f32

    getter coeffs : StaticArray(Float32, 27)

    def initialize(@coeffs = StaticArray(Float32, 27).new(0_f32))
    end

    def self.zero : self
      new
    end

    # Builds an SH9 representing uniform ambient irradiance `(r, g, b)`.
    def self.ambient(r : Float32, g : Float32, b : Float32) : self
      arr = StaticArray(Float32, 27).new(0_f32)
      scale = 1_f32 / C0
      arr[0] = r * scale
      arr[1] = g * scale
      arr[2] = b * scale
      new(arr)
    end

    # Projects a directional radiance sample *(dir, r, g, b)* with solid-angle *weight*
    # into L2 irradiance SH coefficients.
    def self.from_direction(dir : Garnet::Math::Vec3, r : Float32, g : Float32, b : Float32,
                            weight : Float32 = 1_f32) : self
      n = dir.normalized
      basis = basis_irradiance(n)
      arr = StaticArray(Float32, 27).new(0_f32)
      9.times do |band|
        w = basis[band] * weight
        arr[band * 3] = r * w
        arr[band * 3 + 1] = g * w
        arr[band * 3 + 2] = b * w
      end
      new(arr)
    end

    # Evaluates the 9 L2 SH basis functions at unit direction *n*.
    def self.basis(n : Garnet::Math::Vec3) : StaticArray(Float32, 9)
      x, y, z = n.x, n.y, n.z
      StaticArray[
        C0,
        C1 * y,
        C1 * z,
        C1 * x,
        C2 * x * y,
        C2 * y * z,
        C3 * (3_f32 * z * z - 1_f32),
        C2 * x * z,
        C4 * (x * x - y * y),
      ]
    end

    # Cosine-convolved basis weights for projecting radiance into irradiance SH.
    def self.basis_irradiance(n : Garnet::Math::Vec3) : StaticArray(Float32, 9)
      b = basis(n)
      StaticArray[
        b[0] * A0,
        b[1] * A1, b[2] * A1, b[3] * A1,
        b[4] * A2, b[5] * A2, b[6] * A2, b[7] * A2, b[8] * A2,
      ]
    end

    # Evaluates diffuse irradiance along surface *normal* (clamped >= 0 per channel).
    def evaluate(normal : Garnet::Math::Vec3) : Tuple(Float32, Float32, Float32)
      b = SH9.basis(normal.normalized)
      r = 0_f32
      g = 0_f32
      bl = 0_f32
      9.times do |band|
        w = b[band]
        r += @coeffs[band * 3] * w
        g += @coeffs[band * 3 + 1] * w
        bl += @coeffs[band * 3 + 2] * w
      end
      {r < 0_f32 ? 0_f32 : r, g < 0_f32 ? 0_f32 : g, bl < 0_f32 ? 0_f32 : bl}
    end

    def +(other : SH9) : SH9
      arr = StaticArray(Float32, 27).new { |idx| @coeffs[idx] + other.coeffs[idx] }
      SH9.new(arr)
    end

    def *(other : Float32) : SH9
      arr = StaticArray(Float32, 27).new { |idx| @coeffs[idx] * other }
      SH9.new(arr)
    end

    def self.lerp(first : SH9, second : SH9, weight : Float32) : SH9
      inv = 1_f32 - weight
      arr = StaticArray(Float32, 27).new { |idx| first.coeffs[idx] * inv + second.coeffs[idx] * weight }
      SH9.new(arr)
    end

    def to_a : Array(Float32)
      Array(Float32).new(27) { |idx| @coeffs[idx] }
    end

    def self.from_a(values : Indexable(Float32)) : self
      raise ArgumentError.new("SH9 requires 27 floats, got #{values.size}") unless values.size == 27
      arr = StaticArray(Float32, 27).new { |idx| values[idx] }
      new(arr)
    end
  end

  # Regular 3D grid of L2 Spherical Harmonics (`SH9`) diffuse irradiance probes
  # with per-probe sky visibility and trilinear interpolation (`garnet-probe-volume-v1`).
  class ProbeVolume3D
    SCHEMA = "garnet-probe-volume-v1"

    private record Serialized,
      schema : String,
      min : Tuple(Float32, Float32, Float32),
      max : Tuple(Float32, Float32, Float32),
      resolution : Tuple(Int32, Int32, Int32),
      probes : Array(Array(Float32)),
      sky_occlusion : Array(Float32) do
      include JSON::Serializable
    end

    getter bounds : Garnet::Math::Bounds3D
    getter nx : Int32
    getter ny : Int32
    getter nz : Int32
    getter probes : Array(SH9)
    getter sky_occlusion : Array(Float32)

    def initialize(@bounds : Garnet::Math::Bounds3D, @nx : Int32, @ny : Int32, @nz : Int32,
                   probes : Array(SH9)? = nil, sky_occlusion : Array(Float32)? = nil)
      raise ArgumentError.new("Probe volume resolution must be >= 1 per axis") unless @nx >= 1 && @ny >= 1 && @nz >= 1
      total = @nx * @ny * @nz
      @probes = probes || Array(SH9).new(total) { SH9.zero }
      @sky_occlusion = sky_occlusion || Array(Float32).new(total, 1_f32)
      raise ArgumentError.new("Probe count mismatch") unless @probes.size == total && @sky_occlusion.size == total
    end

    def probe_count : Int32
      @nx * @ny * @nz
    end

    def index_of(ix : Int32, iy : Int32, iz : Int32) : Int32
      (iz * @ny + iy) * @nx + ix
    end

    # World-space center of probe `(ix, iy, iz)`.
    def probe_position(ix : Int32, iy : Int32, iz : Int32) : Garnet::Math::Vec3
      fx = @nx > 1 ? ix.to_f32 / (@nx - 1) : 0.5_f32
      fy = @ny > 1 ? iy.to_f32 / (@ny - 1) : 0.5_f32
      fz = @nz > 1 ? iz.to_f32 / (@nz - 1) : 0.5_f32
      lo, hi = @bounds.minimum, @bounds.maximum
      Garnet::Math::Vec3.new(
        lo.x + (hi.x - lo.x) * fx,
        lo.y + (hi.y - lo.y) * fy,
        lo.z + (hi.z - lo.z) * fz
      )
    end

    @atlas_texture : Texture? = nil

    def set_probe(ix : Int32, iy : Int32, iz : Int32, sh : SH9, sky : Float32 = 1_f32) : Nil
      idx = index_of(ix, iy, iz)
      @probes[idx] = sh
      @sky_occlusion[idx] = sky.clamp(0_f32, 1_f32)
      @atlas_texture = nil
    end

    # Cached 2D `RGBA16F` atlas (`nx * 7` x `ny * nz`) for GPU SH9 probe sampling.
    def atlas_texture : Texture
      @atlas_texture ||= Texture.new(VolumeTextureData.probe_volume_atlas_2d(self))
    end

    # Trilinearly interpolates the SH9 probe volume at *world_pos* and evaluates diffuse irradiance.
    def sample(world_pos : Garnet::Math::Vec3, normal : Garnet::Math::Vec3) : Tuple(Float32, Float32, Float32)
      sample_sh(world_pos).evaluate(normal)
    end

    # Trilinearly interpolates `SH9` at *world_pos*.
    def sample_sh(world_pos : Garnet::Math::Vec3) : SH9
      x0, x1, tx = grid_coord(world_pos.x, @bounds.minimum.x, @bounds.maximum.x, @nx)
      y0, y1, ty = grid_coord(world_pos.y, @bounds.minimum.y, @bounds.maximum.y, @ny)
      z0, z1, tz = grid_coord(world_pos.z, @bounds.minimum.z, @bounds.maximum.z, @nz)

      c00 = SH9.lerp(@probes[index_of(x0, y0, z0)], @probes[index_of(x1, y0, z0)], tx)
      c10 = SH9.lerp(@probes[index_of(x0, y1, z0)], @probes[index_of(x1, y1, z0)], tx)
      c01 = SH9.lerp(@probes[index_of(x0, y0, z1)], @probes[index_of(x1, y0, z1)], tx)
      c11 = SH9.lerp(@probes[index_of(x0, y1, z1)], @probes[index_of(x1, y1, z1)], tx)

      SH9.lerp(SH9.lerp(c00, c10, ty), SH9.lerp(c01, c11, ty), tz)
    end

    # Trilinearly interpolates sky visibility `[0, 1]` at *world_pos*.
    def sky_occlusion(world_pos : Garnet::Math::Vec3) : Float32
      x0, x1, tx = grid_coord(world_pos.x, @bounds.minimum.x, @bounds.maximum.x, @nx)
      y0, y1, ty = grid_coord(world_pos.y, @bounds.minimum.y, @bounds.maximum.y, @ny)
      z0, z1, tz = grid_coord(world_pos.z, @bounds.minimum.z, @bounds.maximum.z, @nz)

      c00 = lerp_f(@sky_occlusion[index_of(x0, y0, z0)], @sky_occlusion[index_of(x1, y0, z0)], tx)
      c10 = lerp_f(@sky_occlusion[index_of(x0, y1, z0)], @sky_occlusion[index_of(x1, y1, z0)], tx)
      c01 = lerp_f(@sky_occlusion[index_of(x0, y0, z1)], @sky_occlusion[index_of(x1, y0, z1)], tx)
      c11 = lerp_f(@sky_occlusion[index_of(x0, y1, z1)], @sky_occlusion[index_of(x1, y1, z1)], tx)

      lerp_f(lerp_f(c00, c10, ty), lerp_f(c01, c11, ty), tz)
    end

    # Bakes direct + ambient irradiance into every probe, optionally testing shadow rays against *bvh*.
    def bake(lights : Indexable(Light3D), ambient : Garnet::Color = Garnet::Color.new(0.08_f32, 0.08_f32, 0.1_f32, 1_f32),
             bvh : BakeBvh? = nil) : self
      @nz.times do |z_idx|
        @ny.times do |y_idx|
          @nx.times do |x_idx|
            pos = probe_position(x_idx, y_idx, z_idx)
            sh = SH9.ambient(ambient.red, ambient.green, ambient.blue)
            lights.each do |light|
              sh = sh + evaluate_light_sh(pos, light, bvh)
            end
            sky = bvh ? estimate_sky_visibility(pos, bvh) : 1_f32
            set_probe(x_idx, y_idx, z_idx, sh, sky)
          end
        end
      end
      self
    end

    def to_json(json : JSON::Builder) : Nil
      lo, hi = @bounds.minimum, @bounds.maximum
      Serialized.new(
        SCHEMA,
        {lo.x, lo.y, lo.z},
        {hi.x, hi.y, hi.z},
        {@nx, @ny, @nz},
        @probes.map(&.to_a),
        @sky_occlusion
      ).to_json(json)
    end

    def self.from_json(input : String | IO) : self
      data = Serialized.from_json(input)
      raise ArgumentError.new("Unsupported probe volume schema #{data.schema.inspect}") unless data.schema == SCHEMA
      bounds = Garnet::Math::Bounds3D.new(
        Garnet::Math::Vec3.new(data.min[0], data.min[1], data.min[2]),
        Garnet::Math::Vec3.new(data.max[0], data.max[1], data.max[2])
      )
      probes = data.probes.map { |arr| SH9.from_a(arr) }
      new(bounds, data.resolution[0], data.resolution[1], data.resolution[2], probes, data.sky_occlusion)
    end

    private def evaluate_light_sh(pos : Garnet::Math::Vec3, light : Light3D, bvh : BakeBvh?) : SH9
      dir, dist, atten = ProbeVolume3D.light_incident(pos, light)
      return SH9.zero if atten <= 0_f32
      if bvh && bvh.any_hit?(pos + dir * 0.01_f32, dir, dist)
        return SH9.zero
      end
      scale = (light.intensity * atten / ::Math::PI).to_f32
      SH9.from_direction(dir, light.color.red * scale, light.color.green * scale, light.color.blue * scale)
    end

    private def estimate_sky_visibility(pos : Garnet::Math::Vec3, bvh : BakeBvh) : Float32
      dirs = {
        Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32),
        Garnet::Math::Vec3.new(0.6_f32, 0.8_f32, 0_f32).normalized,
        Garnet::Math::Vec3.new(-0.6_f32, 0.8_f32, 0_f32).normalized,
        Garnet::Math::Vec3.new(0_f32, 0.8_f32, 0.6_f32).normalized,
        Garnet::Math::Vec3.new(0_f32, 0.8_f32, -0.6_f32).normalized,
      }
      visible = 0
      dirs.each do |dir|
        visible += 1 unless bvh.any_hit?(pos + dir * 0.01_f32, dir, 1000_f32)
      end
      visible.to_f32 / dirs.size
    end

    def self.light_incident(pos : Garnet::Math::Vec3, light : Light3D) : Tuple(Garnet::Math::Vec3, Float32, Float32)
      if light.directional?
        return {light.vector.normalized, 10000_f32, 1_f32}
      end
      delta = light.vector - pos
      dist = delta.length
      return {Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), 0_f32, 0_f32} if dist <= 1e-5_f32 || dist >= light.range
      dir = delta * (1_f32 / dist)
      ratio = dist / light.range
      window = (1_f32 - ratio * ratio * ratio * ratio).clamp(0_f32, 1_f32)
      atten = (window * window) / (dist * dist + 1_f32)
      if (beam = light.beam) && (cone = light.cone)
        spot_cos = (dir * -1_f32).dot(beam.normalized)
        inner, outer = cone
        spot_t = ((spot_cos - outer) / {inner - outer, 1e-4_f32}.max).clamp(0_f32, 1_f32)
        atten *= spot_t * spot_t * (3_f32 - 2_f32 * spot_t)
      end
      {dir, dist, atten}
    end

    private def grid_coord(val : Float32, lo : Float32, hi : Float32, count : Int32) : Tuple(Int32, Int32, Float32)
      return {0, 0, 0_f32} if count <= 1 || hi <= lo
      u = ((val - lo) / (hi - lo)).clamp(0_f32, 1_f32) * (count - 1)
      i0 = u.floor.to_i.clamp(0, count - 1)
      i1 = {i0 + 1, count - 1}.min
      {i0, i1, u - i0}
    end

    private def lerp_f(first : Float32, second : Float32, weight : Float32) : Float32
      first + (second - first) * weight
    end
  end

  # Local box-projected reflection probe with priority and smooth edge blending.
  struct ReflectionProbe3D
    getter bounds : Garnet::Math::Bounds3D
    getter origin : Garnet::Math::Vec3
    getter blend_distance : Float32
    getter priority : Int32
    getter intensity : Float32
    getter? box_projection : Bool
    getter environment : Texture?
    getter? cubemap_atlas : Bool

    def initialize(
      @bounds : Garnet::Math::Bounds3D,
      origin : Garnet::Math::Vec3? = nil,
      *,
      @blend_distance : Float32 = 1_f32,
      @priority : Int32 = 0,
      @intensity : Float32 = 1_f32,
      @box_projection : Bool = true,
      environment : Texture? = nil,
      cubemap : CubeMapData? = nil,
    )
      @origin = origin || @bounds.center
      raise ArgumentError.new("blend_distance must be nonnegative") unless @blend_distance.finite? && @blend_distance >= 0
      raise ArgumentError.new("intensity must be nonnegative") unless @intensity.finite? && @intensity >= 0
      if cube = cubemap
        @environment = environment || cube.to_texture
        @cubemap_atlas = environment.nil?
      else
        @environment = environment
        @cubemap_atlas = false
      end
    end

    # Applies local AABB box-projection parallax correction to reflection vector *reflect_dir*.
    def parallax_correct(world_pos : Garnet::Math::Vec3, reflect_dir : Garnet::Math::Vec3) : Garnet::Math::Vec3
      dir = reflect_dir.normalized
      return dir unless @box_projection
      lo, hi = @bounds.minimum, @bounds.maximum
      tx = axis_hit(world_pos.x, dir.x, lo.x, hi.x)
      ty = axis_hit(world_pos.y, dir.y, lo.y, hi.y)
      tz = axis_hit(world_pos.z, dir.z, lo.z, hi.z)
      dist = {tx, ty, tz}.min
      return dir unless dist.finite? && dist > 0_f32
      hit = world_pos + dir * dist
      corrected = hit - @origin
      corrected.length > 1e-5_f32 ? corrected.normalized : dir
    end

    # Returns blending weight `[0, 1]` for *world_pos* inside `#bounds`.
    def influence_weight(world_pos : Garnet::Math::Vec3) : Float32
      lo, hi = @bounds.minimum, @bounds.maximum
      dx = {world_pos.x - lo.x, hi.x - world_pos.x}.min
      dy = {world_pos.y - lo.y, hi.y - world_pos.y}.min
      dz = {world_pos.z - lo.z, hi.z - world_pos.z}.min
      edge = {dx, dy, dz}.min
      return 0_f32 if edge <= 0_f32
      return 1_f32 if @blend_distance <= 1e-5_f32
      (edge / @blend_distance).clamp(0_f32, 1_f32)
    end

    private def axis_hit(pos : Float32, dir : Float32, lo : Float32, hi : Float32) : Float32
      return Float32::INFINITY if dir.abs < 1e-6_f32
      t1 = (lo - pos) / dir
      t2 = (hi - pos) / dir
      {t1, t2}.max
    end
  end

  # Evaluates overlapping local `ReflectionProbe3D`s by priority and normalized blend weight.
  class ReflectionProbeSet3D
    getter probes = [] of ReflectionProbe3D

    def add(probe : ReflectionProbe3D) : self
      @probes << probe
      self
    end

    # Returns up to *limit* influencing probes at *world_pos*, ordered by priority descending
    # with normalized blend weights summing to <= 1.
    def select(world_pos : Garnet::Math::Vec3, limit : Int32 = 2) : Array(Tuple(ReflectionProbe3D, Float32))
      hits = [] of Tuple(ReflectionProbe3D, Float32)
      @probes.each do |probe|
        w = probe.influence_weight(world_pos)
        hits << {probe, w} if w > 0_f32
      end
      hits.sort_by! { |(probe, w)| {-probe.priority, -w} }
      selected = hits.first(limit)
      total = selected.sum(0_f32) { |(_, w)| w }
      return selected if total <= 1_f32 || total <= 1e-5_f32
      selected.map { |(probe, w)| {probe, w / total} }
    end
  end
end
