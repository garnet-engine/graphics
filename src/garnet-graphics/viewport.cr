module Garnet::Graphics
  # The direction spans the visible near-to-far segment. Hit distances are
  # fractions of that segment, comparable across differently scaled draws.
  record ViewportRay, origin : Garnet::Math::Vec3, direction : Garnet::Math::Vec3 do
    alias Vector = Garnet::Math::Vec3
    alias Matrix = Garnet::Math::Mat4

    def on_plane(point : Vector, normal : Vector) : Vector?
      denominator = normal.dot(direction)
      return if denominator.abs < 1e-8_f32
      distance = normal.dot(point - origin) / denominator
      origin + direction * distance if 0 <= distance <= 1
    end

    # Two-sided triangle hit, including the current skin pose. Singular draws are skipped.
    def hit(draw : Draw3D, limit : Float32 = 1_f32) : Float32?
      inverse = draw.transform.inverse_affine_3d?
      return unless inverse
      local = ViewportRay.new(apply(inverse, origin), apply(inverse, direction, 0_f32))
      return unless draw.skin || intersects?(draw.mesh.bounds, local, limit)
      hit_mesh(draw, local, {limit, 1_f32}.min)
    end

    private def intersects?(bounds : Garnet::Math::Bounds3D, ray : ViewportRay, limit : Float32) : Bool
      near = 0_f32
      far = limit
      3.times do |axis|
        origin, direction = ray.origin[axis], ray.direction[axis]
        min, max = bounds.minimum[axis], bounds.maximum[axis]
        if direction.zero?
          return false unless min <= origin <= max
        else
          a, b = (min - origin) / direction, (max - origin) / direction
          near = {near, {a, b}.min}.max
          far = {far, {a, b}.max}.min
          return false if near > far
        end
      end
      true
    end

    private def hit_mesh(draw : Draw3D, ray : ViewportRay, limit : Float32) : Float32?
      mesh = draw.mesh
      positions = mesh.positions.to_a
      draw.skin.try &.deform!(positions)
      nearest = limit
      hit = false
      mesh.indices.each_slice(3) do |triangle|
        a, b, c = triangle.map do |vertex|
          start = vertex.to_i * 3
          Vector.new(positions[start], positions[start + 1], positions[start + 2])
        end
        if (distance = hit_triangle(ray, a, b, c)) && 0 <= distance <= nearest
          nearest = distance
          hit = true
        end
      end
      nearest if hit
    end

    private def hit_triangle(ray : ViewportRay, a : Vector, b : Vector, c : Vector) : Float32?
      edge, other = b - a, c - a
      perpendicular = ray.direction.cross(other)
      determinant = edge.dot(perpendicular)
      return if determinant.abs < 1e-8_f32
      relative = ray.origin - a
      u = relative.dot(perpendicular) / determinant
      return unless 0 <= u <= 1
      cross = relative.cross(edge)
      v = ray.direction.dot(cross) / determinant
      other.dot(cross) / determinant if 0 <= v && u + v <= 1
    end

    private def apply(matrix : Matrix, value : Vector, w = 1_f32) : Vector
      x, y, z, _ = matrix.transform(value.x, value.y, value.z, w)
      Vector.new(x, y, z)
    end
  end

  # Result of ray-picking a 3D draw: the owning identifier, world-space hit
  # point, and normalized ray distance along `[0, 1]`.
  record ViewportHit(T), owner : T, point : Garnet::Math::Vec3, distance : Float32

  # Top-left logical display rectangle occupied by the rendered target.
  # Pass the image rectangle inside any letterbox or pillarbox margins.
  class ViewportProjection
    alias M = Garnet::Math::Mat4
    alias V = Garnet::Math::Vec3
    getter rect : Garnet::Math::Rect, target : RenderTarget
    @inverse : Array(Array(Float64))

    def initialize(@rect, @target, @view_projection : M)
      unless rect.all?(&.finite?) && rect.width > 0 && rect.height > 0 && @view_projection.all?(&.finite?)
        raise ArgumentError.new("Expected a finite viewport and camera")
      end
      # Pivoted Gauss-Jordan elimination of [view_projection | identity].
      rows = Array.new(4) do |i|
        Array.new(8) { |j| j < 4 ? @view_projection[i, j].to_f64 : (j - 4 == i ? 1.0 : 0.0) }
      end
      4.times do |i|
        pivot = (i...4).max_by { |row| rows[row][i].abs }
        rows.swap(i, pivot)
        divisor = rows[i][i]
        raise ArgumentError.new("Singular viewport projection") if divisor.zero?
        rows[i].map! { |value| value / divisor }
        4.times do |row|
          next if row == i
          factor = rows[row][i]
          8.times { |j| rows[row][j] -= factor * rows[i][j] }
        end
      end
      @inverse = rows.map { |row| row[4, 4] }
    end

    def initialize(rect : Garnet::Math::Rect, frame : Frame3D)
      initialize(rect, frame.target, frame.view_projection)
    end

    # Reports whether the window point (*x*, *y*) lies inside the viewport rectangle.
    def inside?(x : Number, y : Number) : Bool
      rect.x <= x < rect.right && rect.y <= y < rect.top
    end

    # Continuous target-pixel coordinates, excluding the right and bottom edges.
    def target_point(x : Number, y : Number) : Tuple(Float32, Float32)?
      x, y = x.to_f32, y.to_f32
      return unless inside?(x, y)
      {(x - rect.x) / rect.width * target.width, (y - rect.y) / rect.height * target.height}
    end

    def project(point : V) : Tuple(Float32, Float32)?
      x, y, depth, w = @view_projection.transform(point.x, point.y, point.z)
      return unless w > 0 && 0 <= depth <= w
      {rect.x + (x / w + 1) * rect.width * 0.5_f32, rect.y + (1 - y / w) * rect.height * 0.5_f32}
    end

    # Extrapolates outside the rectangle for captured tool drags.
    def ray(x : Number, y : Number) : ViewportRay
      px = 2.0 * (x - rect.x) / rect.width - 1
      py = 1 - 2.0 * (y - rect.y) / rect.height
      near = unproject(px, py, 0.0)
      ViewportRay.new(near, unproject(px, py, 1.0) - near)
    end

    def forward : V
      ray(rect.x + rect.width / 2, rect.y + rect.height / 2).direction.normalized
    end

    # Returns the nearest owner. Equal-depth hits retain enumeration order.
    def pick(draws : Enumerable(Tuple(T, Draw3D)), x : Number, y : Number) : T? forall T
      pick_hit(draws, x, y).try(&.owner)
    end

    # Returns the nearest owner and world-space surface point under (*x*, *y*).
    # Equal-depth hits retain enumeration order.
    def pick_hit(draws : Enumerable(Tuple(T, Draw3D)), x : Number, y : Number) : ViewportHit(T)? forall T
      return unless inside?(x, y)
      pointer = ray(x, y)
      nearest = 1_f32
      selected = nil
      draws.each do |id, draw|
        if distance = pointer.hit(draw, nearest)
          next if !selected.nil? && distance == nearest
          nearest = distance
          selected = id
        end
      end
      return if selected.nil?
      ViewportHit(T).new(selected, pointer.origin + pointer.direction * nearest, nearest)
    end

    # :ditto:
    def inside?(point : Garnet::Math::Vec2) : Bool
      inside?(point.x, point.y)
    end

    # Casts a ray through the window *point*. See `#ray(x, y)`.
    def ray(point : Garnet::Math::Vec2) : ViewportRay
      ray(point.x, point.y)
    end

    # Returns the nearest owner under the window *point*. See `#pick(draws, x, y)`.
    def pick(draws : Enumerable(Tuple(T, Draw3D)), point : Garnet::Math::Vec2) : T? forall T
      pick(draws, point.x, point.y)
    end

    # Returns the nearest owner and world-space surface point under *point*.
    def pick_hit(draws : Enumerable(Tuple(T, Draw3D)), point : Garnet::Math::Vec2) : ViewportHit(T)? forall T
      pick_hit(draws, point.x, point.y)
    end

    private def unproject(x, y, depth) : V
      point = StaticArray(Float64, 4).new do |i|
        row = @inverse[i]
        row[0]*x + row[1]*y + row[2]*depth + row[3]
      end
      raise ArgumentError.new("Viewport clip plane is at infinity") if point[3].zero?
      V.new((point[0]/point[3]).to_f32, (point[1]/point[3]).to_f32, (point[2]/point[3]).to_f32)
    end
  end

  class Recorder
    def draw_view(frame : Frame3D, rect : Garnet::Math::Rect) : Nil
      matrix = @transform.translate(rect.x, rect.y).scale(rect.width, rect.height)
      @operations << View3DOp.new(frame, Drawing::QUAD, matrix)
    end
  end
end
