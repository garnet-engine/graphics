require "./mesh3d"
require "./environment3d"

module Garnet::Graphics
  enum Output3D
    Color
    Depth
    Mask
    Velocity
    NormalRoughness
  end

  # What a color `Frame3D` shows: the lit image, or a debug view of the
  # scene for inspecting geometry, materials, overdraw and shadows. Every
  # view other than `Lit` draws each batch with the built-in mesh program
  # (custom `Material3D#program`s are bypassed) and leaves out the frame's
  # outline, edges, SSAO, planar reflection and material outline shells.
  #
  # Renderers set `Shaders::Mesh3D::Draw3D#options` `.w` to the view's value
  # (`Mesh3DUniforms#frame` does this) and change pipeline state for two
  # views: `Wireframe` rasterizes triangle edges as lines (solid where the
  # backend has no line fill mode, such as OpenGL ES), and `Overdraw`
  # draws every batch with additive blending and without the depth test or
  # depth writes, so brighter pixels were shaded more times.
  enum DebugView3D
    # The normal lit image.
    Lit
    # Triangle edges in a flat color.
    Wireframe
    # Unlit base color: texture, tint and vertex color.
    Albedo
    # World-space shading normals (after normal maps), mapped to [0, 1].
    Normals
    # Distance from the eye, white near and fading to black far away.
    Depth
    # Additive shading count, with depth testing off.
    Overdraw
    # Albedo tinted by the cascaded shadow cascade that covers each pixel:
    # red, green and blue for cascades 0 to 2, grey outside every cascade.
    ShadowCascades
    # Static fragment instruction count using ShaderComplexity3D stops.
    ShaderComplexity
    # Per-pixel physical values after applying the packed material map.
    Roughness
    Metallic
    # Wrapped U and V from the mesh set selected by the base material.
    UVs
    # Indirect-light visibility after applying occlusion strength.
    Occlusion
    # Emissive color after applying the material's emission map.
    Emission

    # The draws' `options.w` uniform value.
    def uniform : Float32
      value.to_f32
    end
  end

  class View3DOp < DrawingOp
    getter frame : Frame3D
    getter mesh : Mesh
    getter transform : Garnet::Math::Mat4

    def initialize(@frame, @mesh, @transform)
    end
  end

  class DrawBatch3D
    MAX_INSTANCES         =   32
    STORAGE_MAX_INSTANCES = 4096
    getter draw : Draw3D
    # Instances after the first: most batches are a single draw (every
    # skinned one is), so they don't each carry an array.
    @more : Array(Garnet::Math::Mat4)? = nil

    protected def initialize(@draw)
    end

    # Batches and lookup storage reused from one `collect` to the next, so a
    # frame's batching allocates nothing once warmed up. What `collect`
    # returns stays valid only until it's next called with the same pool.
    class Pool
      @batches = [] of DrawBatch3D
      @used = 0
      getter groups = [] of DrawBatch3D
      getter open = {} of Key => DrawBatch3D

      protected def reset : Nil
        @used = 0
        @groups.clear
        @open.clear
      end

      protected def take(draw : Draw3D) : DrawBatch3D
        if @used < @batches.size
          batch = @batches.unsafe_fetch(@used)
          batch.reuse(draw)
        else
          batch = DrawBatch3D.new(draw)
          @batches << batch
        end
        @used += 1
        batch
      end
    end

    protected def reuse(@draw : Draw3D) : Nil
      @more.try &.clear
    end

    # How many instances the batch draws.
    def size : Int32
      1 + (@more.try(&.size) || 0)
    end

    # Each instance's transform, in order.
    def each_transform(& : Garnet::Math::Mat4, Int32 ->) : Nil
      yield @draw.transform, 0
      @more.try &.each_with_index { |matrix, i| yield matrix, i + 1 }
    end

    def transforms : Array(Garnet::Math::Mat4)
      result = [@draw.transform]
      @more.try { |more| result.concat(more) }
      result
    end

    # Packs all instance model matrices into a contiguous column-major byte
    # buffer (64 bytes per instance) for storage-buffer instancing.
    def pack_instance_matrices : Bytes
      bytes = Bytes.new(size * 64)
      each_transform do |matrix, idx|
        base = idx * 64
        16.times do |f_idx|
          IO::ByteFormat::LittleEndian.encode(matrix.unsafe_fetch(f_idx), bytes[base + f_idx * 4, 4])
        end
      end
      bytes
    end

    protected def add(transform : Garnet::Math::Mat4) : Nil
      (@more ||= Array(Garnet::Math::Mat4).new(4)) << transform
    end

    alias Key = Tuple(Material3D, UInt64, UInt64, UInt64, UInt64, UInt64, UInt64, UInt64)

    # Groups opaque draws that share a mesh and material into instanced
    # batches, wherever they appear among the other opaque draws: with depth
    # testing their order does not change the image. Blended draws keep their
    # order and act as barriers, so nothing is batched across one. Skinned,
    # morphed, velocity-tracked and surface draws are never batched.
    DEPTH_OPAQUE_SINGLE = Material3D.new(double_sided: false)
    DEPTH_OPAQUE_DOUBLE = Material3D.new(double_sided: true)

    def self.collect(draws : Enumerable(Draw3D), pool : Pool? = nil, *,
                     max_instances : Int32 = MAX_INSTANCES,
                     depth_only : Bool = false) : Array(self)
      raise ArgumentError.new("max_instances must be positive") unless max_instances > 0
      if pool
        pool.reset
        groups, open = pool.groups, pool.open
      else
        groups = [] of self
        open = {} of Key => self
      end
      draws.each do |draw|
        if draw.material.alpha.translucent?
          open.clear
          groups << (pool ? pool.take(draw) : new(draw))
        elsif draw.skin || draw.surface || draw.morph_weights || draw.previous_transform
          groups << (pool ? pool.take(draw) : new(draw))
        else
          # A custom vertex program can read the material block and every
          # vertex stream, even with a stock depth fragment.
          minimal = depth_only && !draw.material.alpha.cutout? && !draw.material.vertex
          key = minimal ? depth_key(draw) : key(draw)
          group = open[key]?
          if group && group.size < max_instances
            group.add(draw.transform)
          else
            group = pool ? pool.take(draw) : new(draw)
            groups << group
            open[key] = group
          end
        end
      end
      groups
    end

    # Splits batches around a frame's edge-line pass: opaque draws first (they
    # write the depth the lines are found in), then outline shells and
    # blended draws in their original order.
    def self.edge_phases(batches : Array(self)) : Tuple(Array(self), Array(self))
      batches.partition { |batch| !batch.draw.material.alpha.translucent? && !batch.draw.material.outline? }
    end

    private def self.depth_key(draw : Draw3D) : Key
      mesh = draw.mesh
      material = draw.material.double_sided? ? DEPTH_OPAQUE_DOUBLE : DEPTH_OPAQUE_SINGLE
      {material, mesh.positions.object_id, mesh.indices.object_id, 0_u64, 0_u64, 0_u64, 0_u64, 0_u64}
    end

    private def self.key(draw : Draw3D) : Key
      mesh = draw.mesh
      {draw.material, mesh.positions.object_id, mesh.indices.object_id, mesh.normals.try(&.object_id) || 0_u64,
       mesh.uvs.try(&.object_id) || 0_u64, mesh.colors.try(&.object_id) || 0_u64,
       mesh.tangents.try(&.object_id) || 0_u64, mesh.extra_uvs.empty? ? 0_u64 : mesh.extra_uvs.object_id}
    end
  end

  # A directional shadow view with its own visibility set.
  class Shadow3D
    alias M = Garnet::Math::Mat4
    alias V = Garnet::Math::Vec3
    record PointLight, position : V, near : Float32, range : Float32
    private CUBE_AXES = {
      {V.new(1_f32, 0_f32, 0_f32), V.new(0_f32, 1_f32, 0_f32)},
      {V.new(-1_f32, 0_f32, 0_f32), V.new(0_f32, 1_f32, 0_f32)},
      {V.new(0_f32, 1_f32, 0_f32), V.new(0_f32, 0_f32, -1_f32)},
      {V.new(0_f32, -1_f32, 0_f32), V.new(0_f32, 0_f32, 1_f32)},
      {V.new(0_f32, 0_f32, 1_f32), V.new(0_f32, 1_f32, 0_f32)},
      {V.new(0_f32, 0_f32, -1_f32), V.new(0_f32, 1_f32, 0_f32)},
    }

    getter view_projection : Garnet::Math::Mat4, target : RenderTarget
    getter bias : Float32, strength : Float32
    getter? filtered : Bool
    MAX_CASCADES = 3
    @casters : Array(Draw3D)
    getter? vertex_casters : Bool
    protected property vertex_view : Tuple(Environment3D, V)?
    @cascades : Array(Garnet::Math::Mat4)
    @cascade_splits : Array(Float32)
    @cascade_blend : Float32

    EMPTY_MATS   = [] of M
    EMPTY_SPLITS = [] of Float32

    def initialize(@view_projection, @target, casters : Enumerable(Draw3D), @bias = 0.0015_f32, @strength = 1_f32,
                   @point : PointLight? = nil, *, @filtered = false,
                   cascades : Enumerable(Garnet::Math::Mat4) = EMPTY_MATS,
                   cascade_splits : Enumerable(Float32) = EMPTY_SPLITS,
                   cascade_blend : Float32 = 0.15_f32)
      unless view_projection.all?(&.finite?) && bias.finite? && bias >= 0 && 0 <= strength <= 1 &&
             cascade_blend.finite? && 0 <= cascade_blend <= 0.5_f32
        raise ArgumentError.new("Invalid directional shadow view, bias, or strength")
      end
      @cascades = cascades.same?(EMPTY_MATS) ? EMPTY_MATS : cascades.to_a.dup
      @cascade_splits = cascade_splits.same?(EMPTY_SPLITS) ? EMPTY_SPLITS : cascade_splits.to_a.dup
      @cascade_blend = cascade_blend
      unless @cascades.empty?
        unless (2..MAX_CASCADES).includes?(@cascades.size) && @cascades.all?(&.all?(&.finite?))
          raise ArgumentError.new("Cascaded shadows require 2..#{MAX_CASCADES} finite view-projection matrices")
        end
        unless @cascade_splits.empty? || (@cascade_splits.size == @cascades.size &&
               @cascade_splits.all? { |s| s.finite? && s > 0 } &&
               (1...@cascade_splits.size).all? { |i| @cascade_splits[i] > @cascade_splits[i - 1] })
          raise ArgumentError.new("Cascade splits must be strictly increasing positive distances")
        end
      end
      @casters = filter_casters(casters)
      @vertex_casters = @casters.any?(&.material.vertex)
    end

    private def filter_casters(casters : Enumerable(Draw3D)) : Array(Draw3D)
      if casters.is_a?(Indexable(Draw3D))
        count = 0
        casters.each { |draw| count += 1 if Shadow3D.casts?(draw) }
        return casters.dup if casters.is_a?(Array(Draw3D)) && count == casters.size
        result = Array(Draw3D).new(count)
        casters.each { |draw| result << draw if Shadow3D.casts?(draw) }
        result
      else
        casters.select { |draw| Shadow3D.casts?(draw) }
      end
    end

    private def initialize(@view_projection, @target, *, adopt_casters @casters : Array(Draw3D),
                           @bias = 0.0015_f32, @strength = 1_f32, @filtered = false)
      unless view_projection.all?(&.finite?) && bias.finite? && bias >= 0 && 0 <= strength <= 1
        raise ArgumentError.new("Invalid directional shadow view, bias, or strength")
      end
      @point = nil
      @vertex_casters = @casters.any?(&.material.vertex)
      @cascades = EMPTY_MATS
      @cascade_splits = EMPTY_SPLITS
      @cascade_blend = 0.15_f32
    end

    def cascaded? : Bool
      !@cascades.empty?
    end

    def cascade_count : Int32
      @cascades.size
    end

    def cascade_views : Array(M)
      @cascades.dup
    end

    def cascade_splits : Array(Float32)
      @cascade_splits.dup
    end

    def cascade_blend : Float32
      @cascade_blend
    end

    # Builds a 2- or 3-cascade directional shadow map with PSSM splits and
    # texel-snapped bounding-sphere orthographic projections fitted to *camera_view_projection*.
    def self.cascaded(towards_light : V, camera_view_projection : M, resolution : Int32,
                      casters : Enumerable(Draw3D), *,
                      near : Number, far : Number,
                      cascades : Int32 = 3,
                      lambda : Number = 0.65_f32,
                      splits : Enumerable(Float32)? = nil,
                      bias : Number = 0.0015_f32,
                      strength : Number = 1_f32,
                      filtered : Bool = true,
                      blend : Number = 0.15_f32,
                      depth_padding : Number = 20_f32) : self
      light_dir = towards_light.normalized? || raise ArgumentError.new("Expected a finite nonzero light direction")
      inv_vp = camera_view_projection.inverse? || raise ArgumentError.new("Cascaded shadows require an invertible camera")
      near_f, far_f = near.to_f32, far.to_f32
      lambda_f, blend_f, pad_f = lambda.to_f32, blend.to_f32, depth_padding.to_f32
      unless (2..MAX_CASCADES).includes?(cascades) && resolution > 0 &&
             near_f.finite? && far_f.finite? && 0 <= near_f < far_f &&
             lambda_f.finite? && 0 <= lambda_f <= 1 &&
             blend_f.finite? && 0 <= blend_f <= 0.5_f32 &&
             pad_f.finite? && pad_f >= 0
        raise ArgumentError.new("Invalid cascaded shadow settings")
      end
      split_distances = if custom = splits
                          list = custom.to_a.dup
                          unless list.size == cascades && list.all? { |s| s.finite? && s > near_f } &&
                                 (1...list.size).all? { |i| list[i] > list[i - 1] }
                            raise ArgumentError.new("Cascade splits must be strictly increasing distances past near")
                          end
                          list
                        else
                          log_near = near_f > 0 ? near_f.to_f64 : 0.1_f64
                          Array(Float32).new(cascades) do |i|
                            p = (i + 1).to_f64 / cascades
                            c_log = log_near * (far_f.to_f64 / log_near) ** p
                            c_uni = near_f.to_f64 + (far_f.to_f64 - near_f.to_f64) * p
                            (lambda_f.to_f64 * c_log + (1.0 - lambda_f.to_f64) * c_uni).to_f32
                          end
                        end
      # Unproject the 4 near (z=0) and 4 far (z=1) corners of the camera frustum.
      ndc_xy = [{-1_f32, -1_f32}, {1_f32, -1_f32}, {1_f32, 1_f32}, {-1_f32, 1_f32}]
      unproject = ->(nx : Float32, ny : Float32, nz : Float32) do
        wx, wy, wz, ww = inv_vp.transform(nx, ny, nz, 1_f32)
        V.new(wx / ww, wy / ww, wz / ww)
      end
      near_corners = ndc_xy.map { |nx, ny| unproject.call(nx, ny, 0_f32) }
      far_corners = ndc_xy.map { |nx, ny| unproject.call(nx, ny, 1_f32) }
      up = light_dir.y.abs < 0.99_f32 ? V.new(0_f32, 1_f32, 0_f32) : V.new(0_f32, 0_f32, 1_f32)
      span = far_f - near_f
      prev = near_f
      views = split_distances.map do |split_far|
        t0 = ((prev - near_f) / span).clamp(0_f32, 1_f32)
        t1 = ((split_far - near_f) / span).clamp(0_f32, 1_f32)
        slice = Array(V).new(8)
        4.times do |k|
          ray = far_corners[k] - near_corners[k]
          slice << (near_corners[k] + ray * t0)
          slice << (near_corners[k] + ray * t1)
        end
        cx = slice.sum(&.x) / 8_f32
        cy = slice.sum(&.y) / 8_f32
        cz = slice.sum(&.z) / 8_f32
        center = V.new(cx, cy, cz)
        radius = slice.max_of { |pt| ::Math.sqrt((pt - center).dot(pt - center).to_f64).to_f32 }
        radius = {radius, 0.5_f32}.max
        extent = radius * 2_f32
        back = radius + pad_f
        light_view = M.look_at(center + light_dir * back, center, up)
        # Texel-snap the light-space origin to lock shadow texels in world space.
        texel = extent / resolution.to_f32
        ox, oy, _, _ = light_view.transform(0_f32, 0_f32, 0_f32, 1_f32)
        snap_x = (ox / texel).floor * texel - ox
        snap_y = (oy / texel).floor * texel - oy
        ortho = M.orthographic(extent, extent, 0.1_f32, back + radius + pad_f)
        prev = split_far
        ortho * M.identity.translate(snap_x, snap_y, 0_f32) * light_view
      end
      new(views.first, RenderTarget.new(resolution, resolution), casters, bias.to_f32, strength.to_f32,
        filtered: filtered, cascades: views, cascade_splits: split_distances, cascade_blend: blend_f)
    end

    # Builds a cascaded directional shadow map from explicit cascade view-projection matrices.
    def self.cascaded(views : Enumerable(M), target : RenderTarget, casters : Enumerable(Draw3D), *,
                      splits : Enumerable(Float32)? = nil,
                      bias : Number = 0.0015_f32,
                      strength : Number = 1_f32,
                      filtered : Bool = true,
                      blend : Number = 0.15_f32) : self
      list = views.to_a.dup
      raise ArgumentError.new("Cascaded shadows require 2..#{MAX_CASCADES} views") unless (2..MAX_CASCADES).includes?(list.size)
      new(list.first, target, casters, bias.to_f32, strength.to_f32, filtered: filtered,
        cascades: list, cascade_splits: splits || [] of Float32, cascade_blend: blend.to_f32)
    end

    protected def self.casts?(draw : Draw3D) : Bool
      draw.material.casts_shadow? && !draw.material.alpha.translucent? && !draw.surface
    end

    # :nodoc:
    # Takes *casters* without copying it (filtering it in place), as
    # `Frame3D.adopt` does; the caller must never touch it again.
    def self.adopt(view_projection : M, target : RenderTarget, casters : Array(Draw3D), bias = 0.0015_f32,
                   strength = 1_f32, *, filtered = false) : self
      casters.select! { |draw| casts?(draw) }
      new(view_projection, target, adopt_casters: casters, bias: bias, strength: strength, filtered: filtered)
    end

    def self.point(position : V, range : Float32, resolution : Int32, casters : Enumerable(Draw3D),
                   near : Float32 = 0.05_f32, bias : Float32 = 0.0004_f32, strength : Float32 = 1_f32) : self
      unless position.all?(&.finite?) && near.finite? && range.finite? && 0 < near < range
        raise ArgumentError.new("Invalid point-light shadow volume")
      end
      new(M.identity, RenderTarget.new(resolution, resolution), casters, bias, strength,
        PointLight.new(position, near, range))
    end

    def shader_mode : Float32
      return 2_f32 if @point
      return filtered? ? 5_f32 : 4_f32 if cascaded?
      filtered? ? 3_f32 : 1_f32
    end

    def cascade_uniforms(rect : StaticArray(Float32, 4) = StaticArray[0_f32, 0_f32, 1_f32, 1_f32]) : Array(Float32)
      data = Array(Float32).new(60, 0_f32)
      return data unless cascaded?
      @cascades.each_with_index do |vp, i|
        data[i * 16, 16] = vp.to_a
      end
      @cascade_splits.each_with_index do |split, i|
        data[48 + i] = split
      end
      data[51] = @cascade_blend
      data[52] = @cascades.size.to_f32
      data[53] = @bias
      data[54] = @strength
      data[55] = filtered? ? 1_f32 : 0_f32
      data[56, 4] = rect.to_a
      data
    end

    def shader_transform : M
      if point = @point
        result = M.identity.translate(point.position.x, point.position.y, point.position.z)
        result[3, 0], result[3, 1] = point.near, point.range
        result
      else
        view_projection
      end
    end

    def point? : Bool
      !@point.nil?
    end

    def each_face_projection(& : M ->) : Nil
      if point = @point
        projection = M.perspective((::Math::PI / 2).to_f32, 1_f32, point.near, point.range)
        CUBE_AXES.each do |forward, up|
          yield projection * M.look_at(point.position, point.position + forward, up)
        end
      elsif cascaded?
        @cascades.each { |vp| yield vp }
      else
        yield view_projection
      end
    end

    # Fills *dest* with casters intersecting *projection*'s clip volume without
    # allocating a fresh array per cascade/face.
    def filter_casters_into(projection : M, dest : Array(Draw3D)) : Nil
      dest.clear
      @casters.each do |draw|
        dest << draw if draw.intersects_clip?(projection)
      end
    end

    # Reuse the immutable caster list and light matrices, but never store
    # one camera's clock and eye on a shadow shared by several views.
    def for_view(view : Frame3D) : self
      return self unless vertex_casters?
      copy = dup
      copy.vertex_view = {view.environment, view.eye}
      copy
    end

    def frames : Array(Frame3D)
      if point = @point
        projection = M.perspective((::Math::PI / 2).to_f32, 1_f32, point.near, point.range)
        CUBE_AXES.map do |forward, up|
          frame(projection * M.look_at(point.position, point.position + forward, up))
        end.to_a
      elsif cascaded?
        @cascades.map { |vp| frame(vp) }
      else
        [frame(view_projection)]
      end
    end

    private def frame(projection : M) : Frame3D
      # Single-pass clip test: share @casters with zero allocation if all pass,
      # otherwise allocate once at the first culled draw.
      visible : Array(Draw3D)? = nil
      @casters.each_with_index do |draw, idx|
        if draw.intersects_clip?(projection)
          visible << draw if visible
        elsif visible.nil?
          list = Array(Draw3D).new(@casters.size - 1)
          idx.times { |i| list << @casters.unsafe_fetch(i) }
          visible = list
        end
      end
      environment, eye = @vertex_view || {Environment3D::DEFAULT, V.new}
      Frame3D.adopt(visible || @casters, projection, target, Garnet::Color::WHITE, output: Output3D::Depth,
        environment: environment, eye: eye)
    end
  end

  struct Outline3D
    getter color : Garnet::Color
    getter blur : GaussianBlur

    def initialize(@color, sigma : Float32 = 2_f32)
      unless {color.red, color.green, color.blue, color.alpha}.all?(&.finite?) && 0 <= color.alpha <= 1 && sigma > 0
        raise ArgumentError.new("Invalid 3D outline color or radius")
      end
      @blur = GaussianBlur.new(sigma)
    end
  end

  # Screen-space ink lines drawn from a color frame's depth, as cel-shaded
  # games add inner lines to their silhouette outlines: *contour* lines where
  # a nearer surface overlaps a farther one (an arm over a body, a jaw over a
  # neck) and *crease* lines where a surface folds by more than
  # *crease_angle* degrees (a box's edges, a garment's hem).
  #
  # Widths are in render-target pixels (times `Frame3D#outline_scale`), so a
  # line keeps its weight at any distance; contour and crease lines can weigh
  # differently. *depth_step* is the relative depth jump (of the farther
  # surface's distance) that counts as a contour. A positive *distance* fades
  # lines out by that view distance.
  #
  # The renderer draws the lines over the frame's opaque draws, then draws
  # outline shells (`Material3D#outline_pixels`) and blended draws over them,
  # so shells keep their own silhouette weight and glass stays line-free.
  struct Edges3D
    getter color : Garnet::Color
    getter contour_pixels : Float32, crease_pixels : Float32
    getter crease_angle : Float32, depth_step : Float32, distance : Float32

    def initialize(@color = Garnet::Color.new(0_f32, 0_f32, 0_f32, 1_f32), contour_pixels : Number = 1.5_f32,
                   crease_pixels : Number = 1_f32, crease_angle : Number = 45_f32, depth_step : Number = 0.015_f32,
                   distance : Number = 0_f32)
      @contour_pixels, @crease_pixels = contour_pixels.to_f32, crease_pixels.to_f32
      @crease_angle, @depth_step, @distance = crease_angle.to_f32, depth_step.to_f32, distance.to_f32
      unless {color.red, color.green, color.blue, color.alpha}.all?(&.finite?) && 0 <= color.alpha <= 1 &&
             @contour_pixels.finite? && @crease_pixels.finite? && @contour_pixels >= 0 && @crease_pixels >= 0 &&
             0 < @crease_angle < 180 && 0 < @depth_step < 1 && @distance.finite? && @distance >= 0
        raise ArgumentError.new("Invalid 3D edge line color, width, angle, depth step or distance")
      end
    end

    # Shader settings for one frame: crease and contour sample radii in whole
    # pixels (a crease line spans both sides of the fold, a contour only the
    # far side), the crease angle's cosine and the fade distance. A zero width
    # turns that kind of line off.
    def settings(scale : Float32) : StaticArray(Float32, 4)
      crease = crease_pixels * scale
      contour = contour_pixels * scale
      StaticArray[crease > 0 ? {(crease / 2).round, 1_f32}.max : 0_f32, contour > 0 ? {contour.round, 1_f32}.max : 0_f32,
        crease > 0 ? ::Math.cos(crease_angle * ::Math::PI / 180).to_f32 : -2_f32, distance]
    end

    # Premultiplied line color.
    def premultiplied : StaticArray(Float32, 4)
      StaticArray[color.red * color.alpha, color.green * color.alpha, color.blue * color.alpha, color.alpha]
    end

    # The edge pass's uniform block (`Shaders::Edges3D::EdgeUniforms`) for a
    # *width* × *height* target. *flip_y* maps framebuffer rows to NDC: 1 when
    # rows grow upwards (OpenGL), -1 when they grow downwards (Metal, Vulkan).
    def uniforms(inverse_view_projection : Garnet::Math::Mat4, eye : Garnet::Math::Vec3, scale : Float32,
                 width : Int32, height : Int32, flip_y : Float32) : Shaders::Edges3D::EdgeUniforms
      block = Shaders::Edges3D::EdgeUniforms.new
      block.inverse_view_projection = inverse_view_projection
      block.eye = StaticArray[eye.x, eye.y, eye.z, depth_step]
      block.settings = settings(scale)
      block.color = premultiplied
      block.pixel = StaticArray[1_f32 / width, 1_f32 / height, flip_y, 0_f32]
      block
    end
  end

  # Screen-space horizon ambient occlusion (GTAO) drawn from a color frame's
  # opaque depth with a depth-aware bilateral blur, grounding geometry corners,
  # seams, eaves, and contact shadows before outline shells and blended draws.
  struct SSAO3D
    getter radius : Float32
    getter intensity : Float32
    getter bias : Float32
    getter distance : Float32
    getter samples : Int32

    def initialize(radius : Number = 0.8_f32, intensity : Number = 0.65_f32,
                   bias : Number = 0.04_f32, distance : Number = 0_f32,
                   @samples : Int32 = 8)
      @radius = radius.to_f32
      @intensity = intensity.to_f32
      @bias = bias.to_f32
      @distance = distance.to_f32
      unless @radius.finite? && @radius > 0 &&
             @intensity.finite? && 0 <= @intensity <= 2 &&
             @bias.finite? && 0 <= @bias < 1 &&
             @distance.finite? && @distance >= 0 &&
             4 <= @samples <= 32
        raise ArgumentError.new("Invalid 3D SSAO radius, intensity, bias, distance, or sample count")
      end
    end

    def settings : StaticArray(Float32, 4)
      StaticArray[radius, intensity, bias, distance]
    end

    # The SSAO passes' uniform block (`Shaders::Ssao3D::SsaoUniforms`) for a
    # *width* × *height* target; *flip_y* is as for `Edges3D#uniforms`.
    def uniforms(inverse_view_projection : Garnet::Math::Mat4, eye : Garnet::Math::Vec3,
                 width : Int32, height : Int32, flip_y : Float32) : Shaders::Ssao3D::SsaoUniforms
      block = Shaders::Ssao3D::SsaoUniforms.new
      block.inverse_view_projection = inverse_view_projection
      block.eye = StaticArray[eye.x, eye.y, eye.z, samples.to_f32]
      block.settings = settings
      block.pixel = StaticArray[1_f32 / width, 1_f32 / height, flip_y, 0_f32]
      block
    end
  end

  # World-space clipping half-space `dot(normal, worldPosition) + offset >= 0`.
  # Fragments with `dot(normal, worldPosition) + offset < 0` are discarded,
  # enabling planar reflections (e.g. water clipped to `y >= water_y`).
  struct ClipPlane3D
    getter normal : Garnet::Math::Vec3
    getter offset : Float32

    def initialize(normal : Garnet::Math::Vec3, offset : Number)
      length = ::Math.sqrt(normal.dot(normal).to_f64).to_f32
      offset = offset.to_f32
      unless normal.all?(&.finite?) && length.finite? && length > 0 && offset.finite?
        raise ArgumentError.new("Clip plane requires a finite nonzero normal and finite offset")
      end
      @normal = Garnet::Math::Vec3.new(normal.x / length, normal.y / length, normal.z / length)
      @offset = offset / length
    end

    # Builds a clip plane passing through *point* that keeps the side pointed to by *normal*.
    def self.from_point(point : Garnet::Math::Vec3, normal : Garnet::Math::Vec3) : self
      raise ArgumentError.new("Clip plane point must be finite") unless point.all?(&.finite?)
      unit = normal.normalized? || raise ArgumentError.new("Clip plane requires a finite nonzero normal")
      new(unit, -unit.dot(point))
    end

    # Keeps fragments with `world.y >= y` (e.g. geometry above a horizontal water plane).
    def self.above_y(y : Number) : self
      new(Garnet::Math::Vec3.new(0_f32, 1_f32, 0_f32), -y.to_f32)
    end

    # Keeps fragments with `world.y <= y`.
    def self.below_y(y : Number) : self
      new(Garnet::Math::Vec3.new(0_f32, -1_f32, 0_f32), y.to_f32)
    end

    def to_a : StaticArray(Float32, 4)
      StaticArray[normal.x, normal.y, normal.z, offset]
    end

    # Reflects *point* across this plane.
    def reflect_point(point : Garnet::Math::Vec3) : Garnet::Math::Vec3
      d = 2_f32 * (normal.dot(point) + offset)
      Garnet::Math::Vec3.new(point.x - d * normal.x, point.y - d * normal.y, point.z - d * normal.z)
    end

    # Householder planar reflection matrix `R` across this plane (`R * R == I`).
    def reflection_matrix : Garnet::Math::Mat4
      nx, ny, nz, d = normal.x, normal.y, normal.z, offset
      m = Garnet::Math::Mat4.identity
      m[0, 0] = 1_f32 - 2_f32 * nx * nx
      m[0, 1] = -2_f32 * nx * ny
      m[0, 2] = -2_f32 * nx * nz
      m[0, 3] = -2_f32 * nx * d
      m[1, 0] = -2_f32 * ny * nx
      m[1, 1] = 1_f32 - 2_f32 * ny * ny
      m[1, 2] = -2_f32 * ny * nz
      m[1, 3] = -2_f32 * ny * d
      m[2, 0] = -2_f32 * nz * nx
      m[2, 1] = -2_f32 * nz * ny
      m[2, 2] = 1_f32 - 2_f32 * nz * nz
      m[2, 3] = -2_f32 * nz * d
      m
    end
  end

  record BoundShadow3D, light_index : Int32, settings : Shadow3D

  # Device-independent snapshot. Draw order remains authoritative for blended materials.
  class Frame3D
    include Indexable(Draw3D)

    getter view_projection : Garnet::Math::Mat4
    getter target : RenderTarget
    getter clear : Garnet::Color
    getter environment : Environment3D
    getter eye : Garnet::Math::Vec3
    getter shadow : Shadow3D?
    getter output : Output3D
    # Optional profiler name for this color view, even inside a larger UI
    # pass. Derived auxiliary passes retain their own names.
    getter profile_label : String?

    def profile_label=(label : String?) : String?
      raise ArgumentError.new("A profile label needs a color frame") if label && !output.color?
      raise ArgumentError.new("A profile label cannot be blank") if label.try(&.blank?)
      @profile_label = label
    end

    # The view this frame shows (color frames only). See `DebugView3D`.
    getter debug_view : DebugView3D = DebugView3D::Lit
    # Multiplies every draw's `Material3D#outline_pixels`, so one set of
    # materials keeps the same look across render resolutions and pixel densities.
    getter outline_scale : Float32 = 1_f32
    @outline : Outline3D?
    @edges : Edges3D?
    @ssao : SSAO3D?
    # Optional world-space clipping plane (fragments on the negative side are discarded).
    getter clip_plane : ClipPlane3D?
    # Flips front-face winding for mirrored cameras (such as planar reflections).
    getter? flip_cull : Bool
    MAX_BOUND_SHADOWS = 8
    @shadows : Array(BoundShadow3D)

    def initialize(draws : Enumerable(Draw3D), @view_projection, @target,
                   @clear = Garnet::Color.new(0_f32, 0_f32, 0_f32, 0_f32), *,
                   @environment = Environment3D::DEFAULT, @eye = Garnet::Math::Vec3.new,
                   @shadow = nil, @outline = nil, @output = Output3D::Color,
                   shadows : Enumerable(BoundShadow3D) = [] of BoundShadow3D, outline_scale : Number = 1_f32,
                   @edges : Edges3D? = nil, @ssao : SSAO3D? = nil,
                   @clip_plane : ClipPlane3D? = nil, @flip_cull : Bool = false,
                   debug_view : DebugView3D = DebugView3D::Lit)
      @outline_scale = Frame3D.check_outline_scale(outline_scale)
      raise ArgumentError.new("Debug views need a color frame") if !debug_view.lit? && !output.color?
      @debug_view = debug_view
      raise ArgumentError.new("Edge lines need a color frame") if edges && !output.color?
      raise ArgumentError.new("SSAO needs a color frame") if ssao && !output.color?
      unless view_projection.all?(&.finite?) && eye.all?(&.finite?) && {clear.red, clear.green, clear.blue, clear.alpha}.all?(&.finite?)
        raise ArgumentError.new("3D camera and clear color must be finite")
      end
      raise ArgumentError.new("Depth and mask passes cannot contain auxiliary passes") if !output.color? && (shadow || outline)
      if target.format.hdr? && (output.depth? || output.mask? || outline)
        raise ArgumentError.new("HDR frames require color, velocity or normal-roughness output without a silhouette pass")
      end
      @shadows = shadows.same?(EMPTY_SHADOWS) ? EMPTY_SHADOWS : shadows.to_a.dup
      unless @shadows.empty?
        indices = @shadows.map(&.light_index)
        unless output.color? && !shadow && indices.size <= MAX_BOUND_SHADOWS && indices.uniq.size == indices.size &&
               indices.all? { |index| 0 <= index < environment.light_count }
          raise ArgumentError.new("Bound shadows require unique active light indices and a color frame")
        end
        if @shadows.count(&.settings.cascaded?) > 1
          raise ArgumentError.new("At most one bound shadow may be cascaded")
        end
      end
      @draws = draws.same?(EMPTY_DRAWS) ? EMPTY_DRAWS : draws.to_a.dup
    end

    EMPTY_DRAWS   = [] of Draw3D
    EMPTY_SHADOWS = [] of BoundShadow3D

    # :nodoc:
    # Builds a frame that owns *draws* without copying them. The caller
    # hands the array over and must never modify it again, because the frame
    # may already be in use by a render thread. Draws are 472-byte values,
    # so the copy `.new` makes is significant for large scenes.
    def self.adopt(draws : Array(Draw3D), view_projection : Garnet::Math::Mat4, target : RenderTarget,
                   clear : Garnet::Color = Garnet::Color.new(0_f32, 0_f32, 0_f32, 0_f32), **options) : self
      frame = new(EMPTY_DRAWS, view_projection, target, clear, **options)
      frame.adopt_draws(draws)
      frame
    end

    protected def adopt_draws(@draws : Array(Draw3D)) : Nil
    end

    # Sets `#outline_scale`, for frames built elsewhere (such as by a scene).
    def outline_scale=(scale : Number) : Number
      @outline_scale = Frame3D.check_outline_scale(scale)
    end

    # The silhouette pass around highlighted draws, or `nil` in a debug view.
    def outline : Outline3D?
      @outline if debug_view.lit?
    end

    # Screen-space contour and crease lines over the opaque draws (color
    # frames only), or `nil` in a debug view.
    def edges : Edges3D?
      @edges if debug_view.lit?
    end

    # Screen-space ambient occlusion over the opaque draws (color frames
    # only), or `nil` in a debug view.
    def ssao : SSAO3D?
      @ssao if debug_view.lit?
    end

    # Sets `#debug_view`, for frames built elsewhere (such as by a scene).
    def debug_view=(view : DebugView3D) : DebugView3D
      raise ArgumentError.new("Debug views need a color frame") if !view.lit? && !output.color?
      @debug_view = view
    end

    # Sets `#edges`, for frames built elsewhere (such as by a scene).
    def edges=(edges : Edges3D?) : Edges3D?
      raise ArgumentError.new("Edge lines need a color frame") if edges && !output.color?
      @edges = edges
    end

    # Sets `#ssao`, for frames built elsewhere (such as by a scene).
    def ssao=(ssao : SSAO3D?) : SSAO3D?
      raise ArgumentError.new("SSAO needs a color frame") if ssao && !output.color?
      @ssao = ssao
    end

    # Sets `#clip_plane`, for frames built elsewhere (such as by a scene).
    def clip_plane=(plane : ClipPlane3D?) : ClipPlane3D?
      @clip_plane = plane
    end

    # Sets `#flip_cull`, for mirrored reflection frames.
    def flip_cull=(value : Bool) : Bool
      @flip_cull = value
    end

    # Packed `(nx, ny, nz, offset)` clip plane uniform, or all zeros when disabled.
    def clip_plane_uniform : StaticArray(Float32, 4)
      if plane = @clip_plane
        plane.to_a
      else
        StaticArray[0_f32, 0_f32, 0_f32, 0_f32]
      end
    end

    # Builds a mirrored planar reflection frame across *plane*, clipping
    # fragments on the negative side (`dot(normal, worldPosition) + offset < 0`)
    # and flipping front-face winding so single-sided meshes cull correctly.
    def reflection(plane : ClipPlane3D, target : RenderTarget = @target, *,
                   draws : Enumerable(Draw3D)? = nil, clear : Garnet::Color = @clear,
                   edges : Edges3D? = nil, ssao : SSAO3D? = nil) : self
      raise ArgumentError.new("Reflections need a color frame") unless output.color?
      reflected_vp = view_projection * plane.reflection_matrix
      reflected_eye = plane.reflect_point(eye)
      if custom = draws
        self.class.new(custom, reflected_vp, target, clear, environment: environment, eye: reflected_eye,
          shadow: shadow, shadows: @shadows, outline_scale: outline_scale, edges: edges, ssao: ssao,
          clip_plane: plane, flip_cull: !flip_cull?)
      else
        self.class.adopt(@draws, reflected_vp, target, clear, environment: environment, eye: reflected_eye,
          shadow: shadow, shadows: @shadows, outline_scale: outline_scale, edges: edges, ssao: ssao,
          clip_plane: plane, flip_cull: !flip_cull?)
      end
    end

    # Returns a shallow copy of this frame targeting *new_target* (reusing
    # `@draws` without copying), used for scaled internal upscaler rendering.
    def with_target(new_target : RenderTarget) : self
      copy = self.class.adopt(@draws, view_projection, new_target, clear,
        environment: environment, eye: eye, shadow: shadow, shadows: @shadows,
        outline: @outline, outline_scale: outline_scale, edges: @edges, ssao: @ssao,
        clip_plane: @clip_plane, flip_cull: flip_cull?, debug_view: @debug_view)
      copy_post_state_to(copy)
      copy
    end

    # Returns a shallow copy of this frame with *new_view_projection* (reusing
    # `@draws` without copying), used for sub-pixel TAA jitter.
    def with_view_projection(new_view_projection : Garnet::Math::Mat4) : self
      copy = self.class.adopt(@draws, new_view_projection, @target, clear,
        environment: environment, eye: eye, shadow: shadow, shadows: @shadows,
        outline: @outline, outline_scale: outline_scale, edges: @edges, ssao: @ssao,
        clip_plane: @clip_plane, flip_cull: flip_cull?, debug_view: @debug_view)
      copy_post_state_to(copy)
      copy
    end

    private def copy_post_state_to(other : Frame3D) : Nil
      other.profile_label = @profile_label if @profile_label
      other.previous_view_projection = @previous_view_projection
      other.previous_time = @previous_time
      other.probe_volume = @probe_volume
      other.reflection_probe = @reflection_probe
      other.reflection_probes = @reflection_probes
      other.cluster_grid = @cluster_grid
      other.local_shadow_atlas = @local_shadow_atlas
      other.motion_blur = @motion_blur
      other.planar_reflection = @planar_reflection
      other.ssr = @ssr if output.color?
      other.taa = @taa if output.color?
      other.upscaler = @upscaler if output.color?
    end

    # The multisample count this frame rasterizes with: its target's
    # `RenderTarget#msaa`, except that depth frames (`Output3D::Depth`) always
    # render single-sampled, because a resolve would average the depth their
    # color encodes. Passes that read the frame's depth (`#ssao`, `#edges` and
    # materials that read scene depth) read a single-sampled resolve of it.
    def msaa : Int32
      output.depth? || output.velocity? || output.normal_roughness? ? 1 : target.msaa
    end

    # The inverse of `#view_projection`, from [0, 1]-depth NDC to world space,
    # for reconstructing positions from depth.
    def inverse_view_projection : Garnet::Math::Mat4
      view_projection.inverse? || raise ArgumentError.new("Edge lines need an invertible camera")
    end

    protected def self.check_outline_scale(scale : Number) : Float32
      scale = scale.to_f32
      raise ArgumentError.new("Expected a finite nonnegative 3D outline scale") unless scale.finite? && scale >= 0
      scale
    end

    # The screen-space width of *material*'s outline in this frame, in target pixels.
    def outline_pixels(material : Material3D) : Float32
      output.depth? || !debug_view.lit? ? 0_f32 : material.outline_pixels * outline_scale
    end

    def shadows : Array(BoundShadow3D)
      @shadows.dup
    end

    def draws : Indexable(Draw3D)
      self
    end

    def size : Int32
      @draws.size
    end

    def unsafe_fetch(index : Int) : Draw3D
      @draws.unsafe_fetch(index)
    end

    # Automatic planar reflection pass configuration attached to a `Frame3D`.
    # When set and at least one draw has `Material3D#receives_planar_reflection?`,
    # `Renderer` renders the clipped mirrored reflection pass first and injects
    # that texture into every reflective draw automatically.
    record PlanarReflection, plane : ClipPlane3D, width : Int32 = 512, height : Int32 = 288,
      clear : Garnet::Color? = nil

    setter planar_reflection : PlanarReflection? = nil

    # The planar reflection pass, or `nil` in a debug view.
    def planar_reflection : PlanarReflection?
      @planar_reflection if debug_view.lit?
    end

    # The background seen by refractive draws, before transparency and post
    # processing. Never sample the active render target or another reader.
    def scene_color_source : self?
      return unless output.color? && debug_view.lit? && @draws.any?(&.material.reads_scene_color?)
      draws = @draws.reject { |draw| draw.material.alpha.translucent? || draw.material.reads_scene_color? }
      capture = with_target(RenderTarget.new(target.width, target.height, format: target.format, msaa: target.msaa))
      capture.profile_label = "scene.color_capture"
      capture.adopt_draws(draws)
      capture
    end

    def with_scene_color(texture : Texture) : self
      snapshot = MaterialMap3D.new(texture)
      cache = {} of Material3D => Material3D
      copy = with_target(target)
      copy.adopt_draws(@draws.map(&.bind_scene_color(cache, snapshot)))
      copy
    end

    # Returns a copy of this frame with *texture* bound to every draw whose
    # material has `Material3D#receives_planar_reflection?`.
    def with_reflection_texture(texture : Texture) : self
      replaced = @draws.map do |draw|
        if draw.material.receives_planar_reflection?
          Draw3D.new(draw.mesh, draw.transform, material: draw.material.with_texture(texture),
            surface: draw.surface, skin: draw.skin, highlighted: draw.highlighted?,
            previous_transform: draw.previous_transform, morph_weights: draw.morph_weights)
        else
          draw
        end
      end
      copy = self.class.adopt(replaced, view_projection, target, clear, environment: environment, eye: eye,
        shadow: shadow, shadows: @shadows, output: output, outline: outline, outline_scale: outline_scale,
        edges: edges, ssao: ssao, clip_plane: clip_plane, flip_cull: flip_cull?, debug_view: debug_view)
      copy_post_state_to(copy)
      copy
    end

    def outline_mask : self?
      return unless outline && any? { |draw| draw.highlighted? && !draw.material.alpha.translucent? }
      mask = compact_map do |draw|
        style = draw.material
        next if style.alpha.translucent?
        value = draw.highlighted? ? 1_f32 : 0_f32
        tint = Garnet::Color.new(value, value, value, style.tint.alpha)
        # The mask uses the stock fragment stage. Keep the original program
        # association for vertex draws so physical_maps still resolves its
        # sampler overrides, including displacement textures.
        material = Material3D.new(tint, style.texture, style.sampler, style.alpha, style.cutoff, true,
          style.double_sided?, style.region, outline_pixels: style.outline_pixels, outline_distance: style.outline_distance,
          vertex: style.vertex, parameters: style.vertex ? style.parameters : nil,
          physical: style.vertex ? style.physical : nil, program: style.vertex ? style.program : nil,
          uv_set: style.uv_set)
        Draw3D.new(draw.mesh, draw.transform, material: material, surface: draw.surface, skin: draw.skin,
          previous_transform: draw.previous_transform, morph_weights: draw.morph_weights)
      end
      self.class.new(mask, view_projection, target, output: Output3D::Mask, outline_scale: outline_scale,
        environment: environment, eye: eye, clip_plane: clip_plane, flip_cull: flip_cull?)
    end

    # Previous frame's view-projection matrix for per-pixel velocity/TAA/motion blur.
    property previous_view_projection : Garnet::Math::Mat4? = nil
    # Explicit prior animation clock for custom velocity passes or seeks.
    property previous_time : Float32? = nil
    # Optional 3D SH9 irradiance probe volume for indirect lighting.
    property probe_volume : ProbeVolume3D? = nil
    # Optional single local box-projected reflection probe bound for GPU specular sampling.
    property reflection_probe : ReflectionProbe3D? = nil
    # Optional set of local box-projected reflection probes.
    property reflection_probes : ReflectionProbeSet3D? = nil
    # Optional Forward+ view-frustum cluster grid for extra lights (`> 8`).
    property cluster_grid : ClusterGrid3D? = nil
    # Optional subdivided local shadow atlas for point/spot shadow casters.
    property local_shadow_atlas : LocalShadowAtlas? = nil
    # Optional per-pixel camera/object motion blur post pass.
    property motion_blur : MotionBlur3D? = nil

    # Returns the active local `ReflectionProbe3D` for GPU sampling: prefers
    # `#reflection_probe`, else the highest-priority probe in `#reflection_probes`
    # covering `#eye` (or the highest-priority probe with an environment texture).
    def active_reflection_probe : ReflectionProbe3D?
      if direct = @reflection_probe
        return direct if direct.environment
      end
      if set = @reflection_probes
        chosen = set.select(@eye, 1).first?.try(&.[0])
        return chosen if chosen && chosen.environment
        return set.probes.select(&.environment).max_by?(&.priority)
      end
      nil
    end

    # Builds a depth-only frame (`Output3D::Depth`) for the opaque and cutout
    # draws in this frame, encoded into 24-bit RGB cleared to far depth (1.0).
    # Suitable as the depth input to `DepthOfField` and custom depth shaders.
    def depth_frame(target : RenderTarget = RenderTarget.new(@target.width, @target.height)) : self
      count = 0
      @draws.each { |draw| count += 1 unless draw.material.alpha.translucent? }
      opaque = if count == @draws.size
                 @draws
               else
                 list = Array(Draw3D).new(count)
                 @draws.each { |draw| list << draw unless draw.material.alpha.translucent? }
                 list
               end
      self.class.adopt(opaque, view_projection, target, Garnet::Color::WHITE, output: Output3D::Depth,
        environment: environment, eye: eye, outline_scale: 0_f32, clip_plane: clip_plane, flip_cull: flip_cull?)
    end

    # Builds a screen-space velocity pass (`Output3D::Velocity`) encoding per-pixel
    # UV motion `(du, dv)` from `#previous_view_projection` and each draw's
    # `Draw3D#previous_transform` into a linear `RG16F` or `RGBA16F` target.
    def velocity_frame(target : RenderTarget = RenderTarget.new(@target.width, @target.height, format: ColorFormat::RG16F), *,
                       previous_time : Float32? = @previous_time) : self
      opaque = if @draws.none?(&.material.alpha.translucent?)
                 @draws
               else
                 @draws.reject(&.material.alpha.translucent?)
               end
      velocity_env = previous_time ? environment.with_previous_time(previous_time) : environment
      frame = self.class.adopt(opaque, view_projection, target, Garnet::Color.new(0_f32, 0_f32, 0_f32, 0_f32),
        output: Output3D::Velocity, environment: velocity_env, eye: eye, outline_scale: 0_f32, clip_plane: clip_plane, flip_cull: flip_cull?)
      frame.previous_view_projection = @previous_view_projection || view_projection
      frame.previous_time = previous_time
      frame
    end

    # Builds a normal + roughness prepass (`Output3D::NormalRoughness`) encoding
    # smooth world normals in `.rgb` (`n * 0.5 + 0.5`) and surface roughness in `.a`.
    def normal_roughness_frame(target : RenderTarget = RenderTarget.new(@target.width, @target.height, format: ColorFormat::RGBA16F)) : self
      opaque = if @draws.none?(&.material.alpha.translucent?)
                 @draws
               else
                 @draws.reject(&.material.alpha.translucent?)
               end
      self.class.adopt(opaque, view_projection, target, Garnet::Color.new(0.5_f32, 0.5_f32, 1_f32, 1_f32),
        output: Output3D::NormalRoughness, environment: environment, eye: eye, outline_scale: 0_f32, clip_plane: clip_plane, flip_cull: flip_cull?)
    end
  end
end
