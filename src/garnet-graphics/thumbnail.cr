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
    # in each material's tint on a transparent background. For importers,
    # which run without a GPU.
    def self.render(draws : Enumerable(Draw3D), size : Int32 = SIZE) : Bytes
      raise ArgumentError.new("Thumbnail size must be 1 to 4096") unless 0 < size <= 4096
      triangles = [] of Tuple(Garnet::Math::Vec3, Garnet::Math::Vec3, Garnet::Math::Vec3, Garnet::Color)
      draws.each do |draw|
        mesh = draw.mesh
        positions = mesh.positions
        indices = mesh.indices
        tint = draw.material.tint
        point = ->(index : UInt32) do
          x, y, z, _ = draw.transform.transform(positions[index * 3], positions[index * 3 + 1], positions[index * 3 + 2])
          Garnet::Math::Vec3.new(x, y, z)
        end
        (indices.size // 3).times do |triangle|
          triangles << {point.call(indices[triangle * 3]), point.call(indices[triangle * 3 + 1]), point.call(indices[triangle * 3 + 2]), tint}
        end
      end
      pixels = Bytes.new(size * size * 4)
      depth = Array(Float32).new(size * size, Float32::INFINITY)
      unless triangles.empty?
        # View from the front-right and above: rotate about Y, then tilt.
        yaw, pitch = 0.6_f32, 0.45_f32
        view = ->(p : Garnet::Math::Vec3) do
          x = p.x * ::Math.cos(yaw) - p.z * ::Math.sin(yaw)
          z = p.x * ::Math.sin(yaw) + p.z * ::Math.cos(yaw)
          y = p.y * ::Math.cos(pitch) - z * ::Math.sin(pitch)
          z2 = p.y * ::Math.sin(pitch) + z * ::Math.cos(pitch)
          Garnet::Math::Vec3.new(x.to_f32, y.to_f32, z2.to_f32)
        end
        viewed = triangles.map { |(a, b, c, tint)| {view.call(a), view.call(b), view.call(c), tint} }
        xs = viewed.flat_map { |(a, b, c, _)| [a.x, b.x, c.x] }
        ys = viewed.flat_map { |(a, b, c, _)| [a.y, b.y, c.y] }
        extent = {xs.max - xs.min, ys.max - ys.min, 1e-6_f32}.max
        scale = (size - 2) / extent
        cx, cy = (xs.max + xs.min) / 2, (ys.max + ys.min) / 2
        light = Garnet::Math::Vec3.new(0.4_f32, 0.8_f32, 0.45_f32).normalized
        viewed.each do |(a, b, c, tint)|
          normal = (b - a).cross(c - a).normalized? || next
          shade = 0.35_f32 + 0.65_f32 * normal.dot(light).abs
          screen = {a, b, c}.map { |point| {(point.x - cx) * scale + size / 2, (cy - point.y) * scale + size / 2, point.z} }
          raster(screen, size, pixels, depth, tint, shade)
        end
      end
      output = Bytes.new(8 + pixels.size)
      output.copy_from(MAGIC.to_unsafe, 4)
      IO::ByteFormat::LittleEndian.encode(size.to_u16, output[4, 2])
      IO::ByteFormat::LittleEndian.encode(size.to_u16, output[6, 2])
      output[8, pixels.size].copy_from(pixels)
      output
    end

    # Fills one screen-space triangle with a depth test (nearer is larger z
    # in the tilted view, which looks down -z).
    private def self.raster(points, size : Int32, pixels : Bytes, depth : Array(Float32), tint : Garnet::Color, shade : Float32) : Nil
      first, second, third = points
      ax, ay, az = first
      bx, by, bz = second
      qx, qy, qz = third
      area = (bx - ax) * (qy - ay) - (by - ay) * (qx - ax)
      return if area.abs < 1e-8
      left = {ax, bx, qx}.min.floor.to_i.clamp(0, size - 1)
      right = {ax, bx, qx}.max.ceil.to_i.clamp(0, size - 1)
      top = {ay, by, qy}.min.floor.to_i.clamp(0, size - 1)
      bottom = {ay, by, qy}.max.ceil.to_i.clamp(0, size - 1)
      color = {tint.red, tint.green, tint.blue}.map { |channel| (Garnet::Color.linear_to_srgb((channel * shade).clamp(0_f32, 1_f32)) * 255).round.clamp(0, 255).to_u8 }
      (top..bottom).each do |y|
        (left..right).each do |x|
          px, py = x + 0.5, y + 0.5
          w0 = ((bx - px) * (qy - py) - (by - py) * (qx - px)) / area
          w1 = ((qx - px) * (ay - py) - (qy - py) * (ax - px)) / area
          w2 = 1 - w0 - w1
          next if w0 < 0 || w1 < 0 || w2 < 0
          z = -(w0 * az + w1 * bz + w2 * qz).to_f32
          index = y * size + x
          next if z >= depth[index]
          depth[index] = z
          offset = index * 4
          pixels[offset] = color[0]
          pixels[offset + 1] = color[1]
          pixels[offset + 2] = color[2]
          pixels[offset + 3] = 255_u8
        end
      end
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
