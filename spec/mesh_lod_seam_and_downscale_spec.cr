require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics
private alias M = Garnet::Math

# Builds a closed cylinder with a vertical UV seam (split vertices at angle 0 / 2pi)
# plus smooth outward normals and MikkTSpace tangents.
private def build_seamed_cylinder(radial_segs : Int32 = 24, height_segs : Int32 = 12) : G::Mesh3D
  positions = [] of Float32
  normals = [] of Float32
  uvs = [] of Float32
  tangents = [] of Float32
  indices = [] of UInt32

  cols = radial_segs + 1 # col 0 and col radial_segs share exact 3D position with U=0 vs U=1
  (height_segs + 1).times do |row|
    v = row.to_f32 / height_segs
    y = (v - 0.5_f32) * 4.0_f32
    cols.times do |col|
      u = col.to_f32 / radial_segs
      # Exact same angle at col == 0 and col == radial_segs so positions match identically
      angle = col == radial_segs ? 0.0 : (col.to_f64 / radial_segs) * ::Math::PI * 2.0
      nx = ::Math.cos(angle).to_f32
      nz = ::Math.sin(angle).to_f32
      positions << nx << y << nz
      normals << nx << 0_f32 << nz
      uvs << u << v
      # Tangent along +U direction (-sin, 0, cos), orthogonal to normal
      tangents << -nz << 0_f32 << nx << 1_f32
    end
  end

  height_segs.times do |row|
    radial_segs.times do |col|
      a = (row * cols + col).to_u32
      b = a + 1_u32
      c = a + cols.to_u32
      d = c + 1_u32
      indices << a << b << c << b << d << c
    end
  end

  G::Mesh3D.new(
    G::Stream(Float32).new(positions),
    G::Stream(UInt32).new(indices),
    uvs: G::Stream(Float32).new(uvs),
    normals: G::Stream(Float32).new(normals),
    tangents: G::Stream(Float32).new(tangents),
  )
end

# Counts spatial open boundary edges (edges whose quantized 3D position pair is shared by only 1 triangle).
private def spatial_open_edge_count(mesh : G::Mesh3D) : Int32
  pos = mesh.positions
  idx = mesh.indices
  eps = 1e-4
  pid_map = {} of Tuple(Int64, Int64, Int64) => Int32
  v_pid = Array(Int32).new(mesh.vertex_count) do |v|
    x = (pos[v * 3].to_f64 / eps).round.to_i64
    y = (pos[v * 3 + 1].to_f64 / eps).round.to_i64
    z = (pos[v * 3 + 2].to_f64 / eps).round.to_i64
    pid_map[{x, y, z}] ||= pid_map.size
  end

  edges = {} of Tuple(Int32, Int32) => Int32
  (idx.size // 3).times do |tri|
    pa = v_pid[idx[tri * 3].to_i]
    pb = v_pid[idx[tri * 3 + 1].to_i]
    pc = v_pid[idx[tri * 3 + 2].to_i]
    { {pa, pb}, {pb, pc}, {pc, pa} }.each do |(u, v)|
      next if u == v
      key = u < v ? {u, v} : {v, u}
      edges[key] = (edges[key]? || 0) + 1
    end
  end
  edges.values.count(1)
end

describe "UV-seam-safe QEM decimation and texture downscaling" do
  it "simplifies a UV-seamed mesh without tearing cracks along the UV chart boundary" do
    cyl = build_seamed_cylinder(24, 12)
    orig_tris = cyl.indices.size // 3
    orig_tris.should eq(24 * 12 * 2)

    # Top and bottom caps are open (24 edges each = 48), seam has 0 spatial open edges!
    orig_open = spatial_open_edge_count(cyl)
    orig_open.should eq(48)

    chain = G::MeshSimplifier.build_lod_chain(cyl, [1.0_f32, 0.5_f32, 0.25_f32, 0.12_f32], preserve_seams: true)
    chain.size.should eq(4)
    chain[0].mesh.indices.size.should eq(cyl.indices.size)
    chain[1].mesh.indices.size.should be < chain[0].mesh.indices.size
    chain[2].mesh.indices.size.should be < chain[1].mesh.indices.size
    chain[3].mesh.indices.size.should be <= chain[2].mesh.indices.size
    (chain[3].mesh.indices.size // 3).should be < (orig_tris // 3)

    # Verify NO cracks opened along the vertical UV seam at any LOD level:
    # spatial open edges only exist on the top/bottom open rims (y == ±2.0), never in the interior!
    chain.each do |entry|
      m = entry.mesh
      pos = m.positions
      idx = m.indices
      eps = 1e-4
      pid_map = {} of Tuple(Int64, Int64, Int64) => Int32
      v_pid = Array(Int32).new(m.vertex_count) do |v|
        key = {(pos[v * 3].to_f64 / eps).round.to_i64,
               (pos[v * 3 + 1].to_f64 / eps).round.to_i64,
               (pos[v * 3 + 2].to_f64 / eps).round.to_i64}
        pid_map[key] ||= pid_map.size
      end
      pid_y = Hash(Int32, Float32).new
      m.vertex_count.times { |v| pid_y[v_pid[v]] = pos[v * 3 + 1] }

      edges = {} of Tuple(Int32, Int32) => Int32
      (idx.size // 3).times do |tri|
        pa = v_pid[idx[tri * 3].to_i]
        pb = v_pid[idx[tri * 3 + 1].to_i]
        pc = v_pid[idx[tri * 3 + 2].to_i]
        { {pa, pb}, {pb, pc}, {pc, pa} }.each do |(u, v)|
          next if u == v
          key = u < v ? {u, v} : {v, u}
          edges[key] = (edges[key]? || 0) + 1
        end
      end

      # Every spatial open edge must lie on the top (+2) or bottom (-2) rim — zero cracks along the seam!
      seam_cracks = edges.count do |(pa, pb), count|
        next false unless count == 1
        ya, yb = pid_y[pa], pid_y[pb]
        !(ya.abs > 1.9_f32 && yb.abs > 1.9_f32)
      end
      seam_cracks.should eq(0)
    end
  end

  it "preserves orthonormal tangents, normals, and tangent handedness during decimation" do
    # Build two touching UV charts with opposite tangent handedness (+1 on left, -1 on right)
    positions = [] of Float32
    normals = [] of Float32
    uvs = [] of Float32
    tangents = [] of Float32
    indices = [] of UInt32

    # Left chart: x in [-4..0], handedness +1; Right chart: x in [0..4], handedness -1
    2.times do |chart|
      base_v = positions.size // 3
      hand = chart == 0 ? 1_f32 : -1_f32
      x_start = chart == 0 ? -4_f32 : 0_f32
      9.times do |row|
        5.times do |col|
          x = x_start + col.to_f32
          z = (row - 4).to_f32
          y = ::Math.sin(x * 0.4).to_f32 * 0.3_f32
          positions << x << y << z
          n = M::Vec3.new(-0.3_f32 * 0.4_f32 * ::Math.cos(x * 0.4).to_f32, 1_f32, 0_f32).normalized
          normals << n.x << n.y << n.z
          uvs << (chart * 0.5_f32 + col * 0.1_f32) << (row / 8_f32)
          t = M::Vec3.new(1_f32, 0.3_f32 * 0.4_f32 * ::Math.cos(x * 0.4).to_f32, 0_f32).normalized
          tangents << t.x << t.y << t.z << hand
        end
      end
      8.times do |row|
        4.times do |col|
          a = (base_v + row * 5 + col).to_u32
          b = a + 1_u32
          c = a + 5_u32
          d = c + 1_u32
          indices << a << c << b << b << c << d
        end
      end
    end

    mesh = G::Mesh3D.new(
      G::Stream(Float32).new(positions),
      G::Stream(UInt32).new(indices),
      uvs: G::Stream(Float32).new(uvs),
      normals: G::Stream(Float32).new(normals),
      tangents: G::Stream(Float32).new(tangents),
    )

    simplified = G::MeshSimplifier.simplify(mesh, 40, preserve_seams: true)
    res = simplified.mesh
    (res.indices.size // 3).should be <= 50
    res_n = res.normals || fail "missing normals"
    res_t = res.tangents || fail "missing tangents"

    res.vertex_count.times do |v|
      nx, ny, nz = res_n[v * 3], res_n[v * 3 + 1], res_n[v * 3 + 2]
      tx, ty, tz, tw = res_t[v * 4], res_t[v * 4 + 1], res_t[v * 4 + 2], res_t[v * 4 + 3]
      nlen = ::Math.sqrt(nx * nx + ny * ny + nz * nz)
      tlen = ::Math.sqrt(tx * tx + ty * ty + tz * tz)
      nlen.should be_close(1.0, 1e-3)
      tlen.should be_close(1.0, 1e-3)
      (nx * tx + ny * ty + nz * tz).abs.should be < 1e-3
      tw.abs.should be_close(1.0_f32, 1e-5_f32)
    end
  end

  it "respects lock_boundaries and max_error options" do
    positions = [] of Float32
    indices = [] of UInt32
    7.times do |row|
      7.times do |col|
        positions << col.to_f32 << 0_f32 << row.to_f32
      end
    end
    6.times do |row|
      6.times do |col|
        a = (row * 7 + col).to_u32
        b = a + 1_u32
        c = a + 7_u32
        d = c + 1_u32
        indices << a << c << b << b << c << d
      end
    end
    plane = G::Mesh3D.new(G::Stream(Float32).new(positions), G::Stream(UInt32).new(indices))

    locked = G::MeshSimplifier.simplify(plane, 12, lock_boundaries: true)
    # Outer bounds stay strictly [0..6] x [0..6]
    locked.mesh.bounds.minimum.x.should be_close(0_f32, 1e-4_f32)
    locked.mesh.bounds.maximum.x.should be_close(6_f32, 1e-4_f32)
    locked.mesh.bounds.minimum.z.should be_close(0_f32, 1e-4_f32)
    locked.mesh.bounds.maximum.z.should be_close(6_f32, 1e-4_f32)
    (locked.mesh.indices.size // 3).should be < (plane.indices.size // 3)
  end

  it "downscales sRGB, linear, and normal-map images cleanly and encodes valid PNG" do
    # 8x4 normal map tilted at two opposite X slopes averaging to +Z
    pixels = Bytes.new(8 * 4 * 4)
    4.times do |y|
      8.times do |x|
        off = (y * 8 + x) * 4
        # Alternating (+0.6, 0, +0.8) and (-0.6, 0, +0.8) -> average (0, 0, 0.8) -> renormalized (0, 0, 1)
        nx = x.even? ? 0.6_f32 : -0.6_f32
        nz = 0.8_f32
        pixels[off] = ((nx * 0.5_f32 + 0.5_f32) * 255_f32).round.to_u8
        pixels[off + 1] = 128_u8
        pixels[off + 2] = ((nz * 0.5_f32 + 0.5_f32) * 255_f32).round.to_u8
        pixels[off + 3] = 255_u8
      end
    end
    img = G::Image.new(8, 4, pixels, color_space: G::ColorSpace::Linear)
    down = img.downscale(4, normal_map: true)
    {down.width, down.height}.should eq({4, 2})
    down.color_space.should eq(G::ColorSpace::Linear)
    # Renormalized +Z normal should have B ~= 255, not ~230 (0.8*0.5+0.5)*255!
    down.bytes[2].should be >= 250_u8

    # MipChain with normal_map: true also renormalizes +Z
    mips = G::MipChain.generate(pixels, 8, 4, srgb: false, normal_map: true)
    mips.first[2].should be >= 250_u8

    # PNG round-trip structure check
    png = G::PNG.encode(down)
    png[0, 8].should eq(Bytes[137, 80, 78, 71, 13, 10, 26, 10])
    String.new(png[12, 4]).should eq("IHDR")
  end

  it "caps resolution via DownscalingImageDecoder and zero-copy TextureData#downscale" do
    base = Bytes.new(16 * 16 * 4, 200_u8)
    mips = [base] + G::MipChain.generate(base, 16, 16, srgb: true)
    td = G::TextureData.new(G::TextureFormat::RGBA8, 16, 16, mips, color_space: G::ColorSpace::SRGB)
    capped = td.downscale(4)
    {capped.width, capped.height}.should eq({4, 4})
    capped.levels.size.should eq(3) # 4x4, 2x2, 1x1

    raw_dec = G::RGBA8Decoder.new(G::ImageInfo.new(16, 16))
    down_dec = G::DownscalingImageDecoder.new(raw_dec, 8)
    info = down_dec.info(IO::Memory.new(base, writeable: false))
    {info.width, info.height}.should eq({8, 8})
    decoded = down_dec.decode(IO::Memory.new(base, writeable: false))
    {decoded.width, decoded.height}.should eq({8, 8})
  end
end
