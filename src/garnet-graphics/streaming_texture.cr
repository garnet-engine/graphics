require "./texture"
require "./pixel_upload"

module Garnet::Graphics
  # An integer pixel rectangle: *x*, *y* is its top-left corner.
  record PixelRect, x : Int32, y : Int32, width : Int32, height : Int32 do
    def area : Int64
      width.to_i64 * height
    end
  end

  # CPU pixels a game rewrites every frame (a software rasterizer, video or
  # an emulator screen), drawable on every backend.
  #
  # Write a whole frame with `#update` (or fill the back buffer with
  # `#write`), or change part of the published frame with
  # `#update(rect, pixels)`, then draw `#texture` or `#region` like any texture. The game
  # never touches a renderer: when a renderer prepares the texture to draw a
  # frame, on its own thread, it uploads the most recently published pixels
  # once per revision into a GPU texture it owns and caches like any other
  # texture (`ResidentCache#release` frees it).
  #
  # The pixels are double-buffered: `#update` copies into a back buffer and
  # publishes it by swapping it with the front buffer the renderer uploads
  # from, under a lock that is only held for the swap and for the upload
  # copy. This is safe with a pipelined render thread: a frame is never torn,
  # and a frame drawn after newer pixels were published shows the newer ones.
  # Write from one thread at a time.
  #
  # Rectangle updates copy into the published frame under the same lock and
  # are remembered (the last `HISTORY` of them), so a renderer uploads only
  # the rectangles published since its copy: an editor canvas can keep one
  # large texture and re-upload its dirty tiles. A renderer that fell further
  # behind, a mipmapped stream, or rectangles that together cover the
  # texture upload the whole frame instead.
  #
  # ```
  # screen = Graphics::StreamingTexture.new(320, 200)
  # world.schedule.add(:prepare_render) do |w, _|
  #   screen.update(raycaster.pixels)
  #   w.resource(Scene::RenderQueue).submit(Graphics::Drawing.record do |canvas|
  #     canvas.scale(320, 200)
  #     canvas.draw_mesh(Graphics::Drawing::QUAD, Graphics::Material.new(screen.region))
  #   end)
  # end
  # ```
  class StreamingTexture
    getter info : ImageInfo
    @texture : Texture?
    @front : Bytes
    @back : Bytes
    @revision = 1_u64
    # Uploaders older than this revision need the whole frame: every
    # revision after it was a rectangle update still in `@dirty`.
    @whole_revision = 1_u64
    @dirty = Deque(Tuple(UInt64, PixelRect)).new
    @lock = Thread::Mutex.new
    @io_surface : Pointer(Void) = Pointer(Void).null
    @io_surface_plane : Int32 = 0
    @io_surface_keepalive : Proc(Nil)? = nil

    # Most rectangle updates remembered for partial uploads.
    HISTORY = 64

    # Creates a *width* by *height* RGBA8 texture, initially transparent black.
    #
    # With *mipmaps*, renderers allocate a full mip chain and regenerate it
    # on the GPU each time they upload a newer revision, so drawing it
    # minified with a mip filter averages instead of aliasing. That costs a
    # mip generation per published frame on top of the upload.
    def initialize(width : Int32, height : Int32, *, color_space : ColorSpace = ColorSpace::SRGB,
                   alpha_mode : AlphaMode = AlphaMode::Straight, mipmaps : Bool = false,
                   format : ColorFormat = ColorFormat::RGBA8)
      @info = ImageInfo.new(width, height, color_space: color_space, alpha_mode: alpha_mode, format: format)
      @front = Bytes.new(@info.row_stride * height)
      @back = Bytes.new(@info.row_stride * height)
      @texture = Texture.new(TextureResource.new(@info, StreamingSource.new(self), mipmaps: mipmaps))
    end

    # Whether renderers keep a mip chain for this texture.
    def mipmaps? : Bool
      texture.mipmaps?
    end

    # The texture to draw. Every renderer that draws it keeps its own copy.
    def texture : Texture
      @texture.not_nil!
    end

    def width : Int32
      @info.width
    end

    def height : Int32
      @info.height
    end

    # The whole texture as a region.
    def region : TextureRegion
      TextureRegion.new(texture)
    end

    # Number of frames published, counting the initial blank one.
    def revision : UInt64
      @lock.synchronize { @revision }
    end

    # Copies a whole frame of top-down RGBA8 *pixels* (rows *stride* bytes
    # apart, tightly packed by default) and publishes it.
    def update(pixels : Bytes, stride : Int32? = nil) : Nil
      upload = PixelUpload.new(@info, pixels, 0, 0, width, height, stride)
      row = upload.row
      if upload.stride == row
        @back.copy_from(pixels[0, @back.size])
      else
        height.times { |y| @back[y * row, row].copy_from(pixels[y * upload.stride, row]) }
      end
      publish
    end

    # Copies top-down RGBA8 *pixels* (rows *stride* bytes apart, tightly
    # packed by default) into *rect* of the published frame and publishes
    # it. The rest of the frame keeps its pixels.
    def update(rect : PixelRect, pixels : Bytes, stride : Int32? = nil) : Nil
      upload = PixelUpload.new(@info, pixels, rect.x, rect.y, rect.width, rect.height, stride)
      row, pitch = upload.row, @info.row_stride
      bpp = @info.format.bytes_per_pixel
      @lock.synchronize do
        rect.height.times do |y|
          @front[(rect.y + y) * pitch + rect.x * bpp, row].copy_from(pixels[y * upload.stride, row])
        end
        @revision &+= 1
        if rect.area == width.to_i64 * height
          @whole_revision = @revision
          @dirty.clear
        else
          @dirty << {@revision, rect}
          @whole_revision = @dirty.shift[0] if @dirty.size > HISTORY
        end
      end
    end

    # Yields the back buffer (top-down, tightly packed RGBA8) and publishes
    # it when the block returns. It holds stale pixels (the frame published
    # two whole updates ago, without later rectangle updates), so overwrite
    # every pixel.
    def write(& : Bytes ->) : Nil
      yield @back
      publish
    end

    # Publishes a zero-copy platform `IOSurface` plane (macOS/iOS) without copying
    # pixels into the CPU back buffer. *owner* is retained until replaced so the
    # backing `CVPixelBuffer` stays alive while the GPU reads it.
    def update_iosurface(io_surface : Pointer(Void), plane : Int32 = 0, *, keepalive : Proc(Nil)? = nil) : Nil
      @lock.synchronize do
        @io_surface = io_surface
        @io_surface_plane = plane
        @io_surface_keepalive = keepalive
        @revision &+= 1
        @whole_revision = @revision
        @dirty.clear
      end
    end

    # Whether the most recently published frame is backed by a zero-copy `IOSurface`.
    def has_iosurface? : Bool
      @lock.synchronize { !@io_surface.null? }
    end

    # :nodoc:
    # Renderer side: if a newer `IOSurface` revision was published since *uploaded*,
    # yields `(io_surface, plane)` while holding the lock and returns the new revision.
    def iosurface_since(uploaded : UInt64, & : Pointer(Void), Int32 ->) : UInt64
      @lock.synchronize do
        return uploaded if uploaded == @revision || @io_surface.null?
        yield @io_surface, @io_surface_plane
        @revision
      end
    end

    private def publish : Nil
      @lock.synchronize do
        @io_surface = Pointer(Void).null
        @io_surface_keepalive = nil
        @front, @back = @back, @front
        @revision &+= 1
        @whole_revision = @revision
        @dirty.clear
      end
    end

    # :nodoc:
    # Renderer side: if the published pixels are newer than *uploaded*,
    # yields them (the whole tightly packed frame) with each rectangle to
    # upload while holding the lock, and returns the revision now uploaded.
    # An uploader may ignore the rectangle and upload the whole frame.
    def upload_since(uploaded : UInt64, & : Bytes, PixelRect ->) : UInt64
      @lock.synchronize do
        return uploaded if uploaded == @revision
        whole = PixelRect.new(0, 0, width, height)
        if uploaded < @whole_revision || mipmaps? || dirty_area(uploaded) >= whole.area
          yield @front, whole
        else
          @dirty.each { |(revision, rect)| yield @front, rect if revision > uploaded }
        end
        @revision
      end
    end

    private def dirty_area(uploaded : UInt64) : Int64
      @dirty.sum(0_i64) { |(revision, rect)| revision > uploaded ? rect.area : 0_i64 }
    end
  end

  # :nodoc:
  # The texture source of a `StreamingTexture`; renderers allocate and
  # refresh a GPU copy for it.
  class StreamingSource < NativeTextureSource
    getter stream : StreamingTexture

    def initialize(@stream)
    end
  end
end
