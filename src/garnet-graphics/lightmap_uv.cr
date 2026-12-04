require "garnet-math"
require "./mesh3d"

module Garnet::Graphics
  # Packs rectangles into the unit square on shelves, tallest first. Used to
  # lay out lightmap charts and lightmap atlases.
  module ShelfPack
    # Places rectangles of *sizes* (width, height, in the units of the
    # square's side) with *padding* around each, and returns each one's
    # top-left corner, or nil when they don't fit.
    def self.pack(sizes : Array(Tuple(Float64, Float64)), padding : Float64) : Array(Tuple(Float64, Float64))?
      order = (0...sizes.size).to_a.sort_by! { |index| {-sizes[index][1], index} }
      places = Array(Tuple(Float64, Float64)).new(sizes.size, {0.0, 0.0})
      x = 0.0
      y = 0.0
      shelf = 0.0
      order.each do |index|
        width = sizes[index][0] + padding * 2
        height = sizes[index][1] + padding * 2
        return if width > 1.0
        if x + width > 1.0
          y += shelf
          x = 0.0
          shelf = 0.0
        end
        return if y + height > 1.0
        places[index] = {x + padding, y + padding}
        x += width
        shelf = {shelf, height}.max
      end
      places
    end

    # The largest scale (units of the square per input unit) at which
    # *sizes* fit, shrinking by 3% steps from a first guess based on the
    # total area. Returns the scale and the corners.
    def self.fit(sizes : Array(Tuple(Float64, Float64)), padding : Float64) : Tuple(Float64, Array(Tuple(Float64, Float64)))
      raise ArgumentError.new("Padding #{padding} leaves no room in the square") unless padding * 2 < 1.0
      area = sizes.sum(0.0) { |(width, height)| width * height }
      longest = sizes.max_of? { |(width, height)| {width, height}.max } || 1.0
      scale = {::Math.sqrt(0.9 / {area, 1e-12}.max), (1.0 - padding * 2) / {longest, 1e-12}.max}.min
      400.times do
        scaled = sizes.map { |(width, height)| {width * scale, height * scale} }
        if places = pack(scaled, padding)
          return {scale, places}
        end
        scale *= 0.97
      end
      raise ArgumentError.new("Cannot pack #{sizes.size} charts with padding #{padding}")
    end
  end

  # Generates lightmap UVs: a second UV layout in which no two triangles
  # overlap, as a `LightmapBaker` and `Lightmap3D` need.
  #
  # `Mesh3D#with_lightmap_uvs` is the usual entry point. Triangles are
  # grouped into charts: connected triangles (sharing an edge between
  # equal positions) that face the same axis (±X, ±Y or ±Z). Each chart is
  # projected flat onto that axis' plane, keeping its world-space
  # proportions, and the charts are packed on shelves into the unit square
  # with *padding* texels between them at a *resolution*-texel lightmap, so
  # filtering and seam dilation never bleed across charts. Vertices on chart
  # borders are split, so the mesh gains vertices but keeps its triangles,
  # order and every other vertex attribute.
  #
  # Generated layouts suit static architecture and props. Skinned meshes
  # need their own layout from the modelling tool, since splitting vertices
  # changes the vertex count a `SkinBinding3D` describes.
  module LightmapUV
    # Returns *mesh* with generated lightmap UVs in UV set 1. A mesh without
    # UVs also gets them as set 0.
    def self.generate(mesh : Mesh3D, *, resolution : Int32 = 256, padding : Int32 = 2) : Mesh3D
      raise ArgumentError.new("Lightmap resolution must be positive") unless resolution > 0
      raise ArgumentError.new("Lightmap padding must be nonnegative") unless padding >= 0
      positions = mesh.positions.to_a
      indices = mesh.indices.to_a
      triangles = indices.size // 3
      axes = Array(Int32).new(triangles) { |triangle| facing_axis(positions, indices, triangle) }
      charts = chart_triangles(positions, indices, axes)

      # Each chart's projected corners, relative to its own bounds.
      chart_uvs = [] of Array(Tuple(Float64, Float64))
      sizes = [] of Tuple(Float64, Float64)
      charts.each do |chart|
        axis = axes[chart[0]]
        points = [] of Tuple(Float64, Float64)
        chart.each do |triangle|
          3.times { |corner| points << project(positions, indices[triangle * 3 + corner].to_i, axis) }
        end
        min_u = points.min_of(&.[0])
        min_v = points.min_of(&.[1])
        chart_uvs << points.map { |(u, v)| {u - min_u, v - min_v} }
        sizes << {points.max_of(&.[0]) - min_u, points.max_of(&.[1]) - min_v}
      end
      scale, places = ShelfPack.fit(sizes, padding.to_f64 / resolution)

      # Split vertices per chart and write the new layout.
      remap = [] of Int32
      new_indices = Array(UInt32).new(indices.size, 0_u32)
      lightmap = [] of Float32
      charts.each_with_index do |chart, chart_index|
        local = {} of Int32 => Int32
        origin = places[chart_index]
        chart.each_with_index do |triangle, position|
          3.times do |corner|
            source = indices[triangle * 3 + corner].to_i
            u, v = chart_uvs[chart_index][position * 3 + corner]
            target = local[source]? || begin
              remap << source
              lightmap << (origin[0] + u * scale).to_f32 << (origin[1] + v * scale).to_f32
              local[source] = remap.size - 1
            end
            new_indices[triangle * 3 + corner] = target.to_u32
          end
        end
      end
      rebuild(mesh, remap, new_indices, lightmap)
    end

    # The axis (0 +X, 1 -X, 2 +Y, 3 -Y, 4 +Z, 5 -Z) a triangle faces most.
    private def self.facing_axis(positions : Array(Float32), indices : Array(UInt32), triangle : Int32) : Int32
      a = vertex(positions, indices[triangle * 3].to_i)
      b = vertex(positions, indices[triangle * 3 + 1].to_i)
      c = vertex(positions, indices[triangle * 3 + 2].to_i)
      normal = (b - a).cross(c - a)
      x, y, z = normal.x.abs, normal.y.abs, normal.z.abs
      if x >= y && x >= z
        normal.x >= 0 ? 0 : 1
      elsif y >= z
        normal.y >= 0 ? 2 : 3
      else
        normal.z >= 0 ? 4 : 5
      end
    end

    private def self.vertex(positions : Array(Float32), index : Int32) : Garnet::Math::Vec3
      Garnet::Math::Vec3.new(positions[index * 3], positions[index * 3 + 1], positions[index * 3 + 2])
    end

    # Projects a vertex onto the plane of *axis*, oriented so charts are not
    # mirrored (u to the right and v down, seen from outside).
    private def self.project(positions : Array(Float32), index : Int32, axis : Int32) : Tuple(Float64, Float64)
      x, y, z = positions[index * 3].to_f64, positions[index * 3 + 1].to_f64, positions[index * 3 + 2].to_f64
      case axis
      when 0 then {-z, -y}
      when 1 then {z, -y}
      when 2 then {x, z}
      when 3 then {x, -z}
      when 4 then {x, -y}
      else        {-x, -y}
      end
    end

    # Groups triangles into charts: flood fill across edges shared by equal
    # positions between triangles that face the same axis.
    private def self.chart_triangles(positions : Array(Float32), indices : Array(UInt32), axes : Array(Int32)) : Array(Array(Int32))
      welded = weld(positions)
      edges = {} of Tuple(Int32, Int32) => Array(Int32)
      triangles = axes.size
      triangles.times do |triangle|
        3.times do |corner|
          a = welded[indices[triangle * 3 + corner]]
          b = welded[indices[triangle * 3 + (corner + 1) % 3]]
          (edges[{ {a, b}.min, {a, b}.max }] ||= [] of Int32) << triangle
        end
      end
      chart_of = Array(Int32).new(triangles, -1)
      charts = [] of Array(Int32)
      triangles.times do |seed|
        next unless chart_of[seed] < 0
        chart = [seed]
        chart_of[seed] = charts.size
        queue = [seed]
        until queue.empty?
          triangle = queue.shift
          3.times do |corner|
            a = welded[indices[triangle * 3 + corner]]
            b = welded[indices[triangle * 3 + (corner + 1) % 3]]
            edges[{ {a, b}.min, {a, b}.max }].each do |neighbour|
              next unless chart_of[neighbour] < 0 && axes[neighbour] == axes[seed]
              chart_of[neighbour] = charts.size
              chart << neighbour
              queue << neighbour
            end
          end
        end
        charts << chart
      end
      charts
    end

    # The first vertex index at each distinct position, per vertex.
    private def self.weld(positions : Array(Float32)) : Array(Int32)
      first = {} of Tuple(Float32, Float32, Float32) => Int32
      Array(Int32).new(positions.size // 3) do |index|
        key = {positions[index * 3], positions[index * 3 + 1], positions[index * 3 + 2]}
        first[key] ||= index
      end
    end

    # *mesh* with vertex *remap*[i] copied to vertex i and the lightmap UVs
    # added as set 1.
    private def self.rebuild(mesh : Mesh3D, remap : Array(Int32), indices : Array(UInt32), lightmap : Array(Float32)) : Mesh3D
      copy = ->(stream : Stream(Float32), width : Int32) do
        values = stream.to_a
        Stream(Float32).new(remap.flat_map { |source| values[source * width, width] })
      end
      layout = Stream(Float32).new(lightmap)
      uvs = mesh.uvs.try { |stream| copy.call(stream, 2) } || layout
      extra = mesh.extra_uvs.map { |stream| copy.call(stream, 2) }
      if extra.empty?
        extra << layout
      else
        extra[0] = layout
      end
      Mesh3D.new(copy.call(mesh.positions, 3), Stream(UInt32).new(indices), uvs,
        mesh.normals.try { |stream| copy.call(stream, 3) }, mesh.colors.try { |stream| copy.call(stream, 4) }, extra)
    end
  end

  struct Mesh3D
    # This mesh with generated lightmap UVs in UV set 1 (see `LightmapUV`),
    # or itself when it already has a set 1.
    def with_lightmap_uvs(*, resolution : Int32 = 256, padding : Int32 = 2) : Mesh3D
      uv_set(1) ? self : LightmapUV.generate(self, resolution: resolution, padding: padding)
    end
  end
end
