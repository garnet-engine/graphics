# Garnet Graphics

Generic resource descriptors and value descriptions, independent of native backends. Requires Crystal 1.19.1 or newer. Byte acquisition uses [garnet-content](../content/README.md); format decoding is separate from source access and GPU preparation.

```crystal
require "garnet-graphics"
alias G = Garnet::Graphics

# Raw RGBA bytes with known metadata; encoded files use an image decoder.
source = Garnet::Content::FileSource.new("texture.rgba")
info = G::ImageInfo.new(256, 256)
texture = G::Texture.load(source, G::RGBA8Decoder.new(info))
region = G::TextureRegion.new(texture, 0, 0, 64, 64)

# Runs on the renderer's owner. A cache hit neither opens nor decodes the source.
native = texture.to_gpu(renderer)
```

For PNG/JPEG and other supported encoded images:

```crystal
require "garnet-graphics-stb"
texture = G::Texture.load(
  Garnet::Content::FileSource.new("characters.png"), G::STBDecoder.new)
```

With `garnet-graphics-stb` required, `G::Texture.load(source)` uses a default `STBDecoder`. Asset loaders across Garnet follow this `X.load(source : Garnet::Content::Source, ...)` convention; `TileMap.load(source, palette)` is the tile map's.

`Texture.load` borrows a newly opened IO to read metadata, then closes it. `TextureResource` retains that metadata, the source, and the decoder configuration—not decoded pixels. A new descriptor identifies a new content version. Reuse one descriptor for an atlas; regions share its native realization.

## Ownership and memory

`Content::Source#open` returns a fresh cursor; the opening consumer closes it. Decoders borrow readers and leave them open. Renderer preparation closes readers on success/failure and retains temporary decode/upload bytes only for the operation. Memory sources intentionally retain immutable bytes for replay; file sources retain a path and revision. Eviction therefore does not imply every resource has a CPU copy available.

`Image` is explicitly CPU-accessible RGBA8 data, suitable for decoding, inspection, or readback. `Texture.new(image)` is an explicit retained-memory convenience. For low-retention disk-backed assets use `Texture.load(FileSource, decoder)` instead. Constructors defensively copy memory input; private mutable arrays can be used to build replacement content, but no published allocation exposes writable storage.

`Texture`, `TextureRegion`, `Mesh`, `Material`, `Sampler`, `Draw` and `RenderTarget` are value descriptions. Copies retain shared resource identities. Editing a local `Draw` does not change another draw. Mutable IO cursors, component stores, decoder sessions and renderer caches remain execution-owned.

## Errors

Graphics and renderer failures raise `Garnet::Graphics::Error`, a
`Garnet::Error`. Its subclasses are `ClosedError` (a renderer, device or host
used after `close`), `BackendError` (native API failures and missing device
capabilities), `IncompatibleDevice` (a resource from another device) and
`TransientBudgetExceeded`. Renderer misuse, such as calls from outside the
owner thread or readback during a render pass, raises `Graphics::Error`
itself. Invalid arguments still raise `ArgumentError`.

## Mesh streams

`Stream(T)` is now a scalar source descriptor, with count and little-endian representation. It supports UInt8, UInt32 and Float32. Array construction chooses retained memory explicitly; `from_source(source, count)` can use disk/archive content without retaining an array. Construction from a source is lazy; mesh validation and GPU preparation read it as needed.

```crystal
positions = G::Stream(Float32).from_source(
  Garnet::Content::FileSource.new("positions.f32"), 6)
uvs = G::Stream(Float32).new([0_f32, 0_f32, 1_f32, 0_f32, 0_f32, 1_f32])
indices = G::Stream(UInt32).new([0_u32, 1_u32, 2_u32])
mesh = G::Mesh.new(positions, uvs, indices)

edited = positions.to_a
edited[2] = 2_f32
changed = mesh.with_positions(G::Stream(Float32).new(edited))
# Old positions are unchanged; UV/index descriptors and native caches are shared.
```

Enumerate or call `to_a` for bulk access; scalar indexing opens a reader and skips to the requested value. Do not use repeated indexing as a bulk file-read strategy. Supplied bytes must match the declared count. Mesh construction validates matching XY/UV pairs, finite values and UInt32 triangle indices.

An optional `VertexTint` on a mesh stores one packed linear `0xRRGGBBAA`
light color per vertex, plus an optional dark color. Renderers interpolate the
channels and apply `(rgb * light.rgb + (alpha - rgb) * dark.rgb) * light.a`
to premultiplied RGB. Output alpha is multiplied by light alpha. Dark alpha is
unused. Geometry-only clips ignore vertex tint.

Each `Draw` also carries a `DirectBlend` value. SourceOver is the default.
Additive sums premultiplied components, Multiply uses the destination RGB as
its source factor, and Screen uses one minus source RGB as its destination
factor. Alpha uses source-over outside additive draws. `BlendOp` remains the
interface for isolated group blending and its distinct formulas.

## Native content and output

`NativeTextureSource` permits backend-specific retained GPU content without a fake IO interface. `Texture#to_gpu(renderer)` delegates to the concrete renderer's `prepare`. Compatible native content is reused directly; unsupported imports fail explicitly.

```crystal
output = renderer.render(draws, G::RenderTarget.new(512, 512))
output.to_gpu(renderer) # retained GPU allocation, no readback/re-upload
image = renderer.readback(output) # explicit CPU acquisition
```

Each render creates a new logical output. Old versions remain valid while retained. Closing the producing device explicitly ends the native resources' validity.

### Streaming CPU pixels

`Graphics::StreamingTexture` is the backend-neutral way to show pixels the
game rewrites every frame (a software renderer, video, an emulator screen).
The game never touches a renderer: it publishes frames on its own thread and
draws `#texture` or `#region` like any other texture, in `RenderQueue`
drawings, sprites or materials.

```crystal
screen = Graphics::StreamingTexture.new(320, 200)
screen.update(pixels)                 # copy a whole RGBA8 frame (optional stride:)
screen.write { |back| fill(back) }    # or fill the back buffer in place
screen.update(Graphics::PixelRect.new(256, 0, 256, 256), tile, stride: tile_row_bytes) # or change one rectangle
canvas.draw_mesh(Graphics::Drawing::QUAD, Graphics::Material.new(screen.region))
```

When a renderer (OpenGL, OpenGL ES, Metal, Vulkan or Direct3D 12) prepares the texture for a frame,
on its owner thread, it allocates a GPU texture once, caches it like a decoded
texture (`release` frees it, `collect` sweeps it after the stream is
collected) and uploads the most recently published frame, once per revision.
Frames are double-buffered under a lock held only for the publish swap and the
upload copy, so a pipelined render thread never sees a torn frame; a frame
drawn after newer pixels were published shows the newer ones. Publish from one
thread at a time. `#write` yields stale pixels (the frame from two whole
publishes ago), so overwrite every pixel.

`#update(rect, pixels, stride)` copies into one rectangle of the published
frame (under the same lock) and keeps the rest. The stream remembers the last
`StreamingTexture::HISTORY` rectangles, so each renderer uploads only the
rectangles published since its own copy, with a sub-image copy per
rectangle. Editor canvases keep one large texture and re-upload its dirty
tiles this way. A renderer that fell further behind, rectangles that together
cover the texture, and mipmapped streams upload the whole frame.

`StreamingTexture.new(w, h, mipmaps: true)` keeps a mip chain that the
renderer regenerates on the GPU each time it uploads a newer revision (one
mip generation per published frame).

### Publishing a dynamic texture revision

OpenGL (including GLES), Metal and Vulkan expose the same owner-thread calls
for code that drives a renderer directly. A drawing or sprite referencing a dynamic texture samples its current contents
when rendered. Upload all texels before first use. To publish a particular
frame, pin the texture after uploading it and record the returned handle.

```crystal
live = renderer.dynamic_texture(width, height)
renderer.update_texture(live, pixels_a)
frame_a = renderer.pin_texture(live)
drawing = Graphics::Drawing.record do |canvas|
  canvas.draw_image(Graphics::TextureRegion.new(frame_a), width.to_f32, height.to_f32)
end
renderer.update_texture(live, pixels_b)
```

Each pin allocates a renderer-owned texture and copies the full RGBA8 image on
the GPU, preserving top-down orientation, color space and alpha mode. The
pinned texture accepts no further uploads and stays valid while retained and
the renderer is open. OpenGL orders the copy with subsequent uploads on the
same context. Metal and Vulkan reuse their existing synchronous command
submission so the copy completes before return. Ordinary updates keep using the
original allocation and incur no snapshot cost.

## Initial graphics profile

RGBA8 images, sRGB/linear input, straight/premultiplied alpha, top-left rows, explicit byte stride; clockwise-packed atlas regions with trim metadata; XY/UV triangle meshes; unlit tint, nearest/linear sampling with optional mipmaps (see [Mipmaps and minification](#mipmaps-and-minification)); copied `Mat4` placement. Render targets produce linear premultiplied RGBA8. Sampling clamps to the whole texture, so linear-filtered atlas regions need gutters. Trim metadata does not automatically reposition meshes.

Custom shaders, arbitrary vertex layouts, clipping and vector painting remain subsequent profiles. Concrete renderers consume clip-space coordinates after transform; the optional scene producer supplies its view mapping.

Run `scripts/check-graphics unit`, `scene`, `decoder`, `gpu`, `build`, or `card` from the workspace. The script resolves local shard sources without dependency downloads. Decoder/card builds need the STB archive (`make -C LibSTBImage/src/lib_stb_image/ext`). GPU tests require an actual desktop context and do not silently skip on failure. See [OpenGL usage](../renderer-gl/README.md) and [Metal usage](../renderer-metal/README.md).

### Numbers and vectors

Recorder transforms (`translate`, `scale`, `rotate`, `draw_image`, `layer`
opacity), `TextureRegion#uv`, `Material3D` cutoff, `PhysicalMaterial3D`
factors, light ranges/intensities/angles and `ViewportProjection` points
accept any `Number`. `Recorder#translate`/`#scale` and
`ViewportProjection#inside?`/`#ray`/`#pick` also accept a
`Garnet::Math::Vec2`.

## Mixed drawing and composition

`Graphics::Drawing.record` builds an immutable ordered snapshot using `draw(primitive)`, `draw_mesh`, `draw_image`, scoped `save`, transforms, and scoped `layer(opacity:, mask:, mask_mode:, inverted:)`. Masks passed directly to the recorder are drawings in the same picture coordinate space. `garnet-vector` adds fill/stroke/clip recording; `garnet-scene` extracts mixed ECS subtrees into this same description.

`draw(existing_drawing)` instances a retained drawing under the recorder's current transform. Its neutral `PictureOp` preserves internal composition, including layers and masks. This is also the operation used by scene `Picture` components for reusable drawings and loaded SVG documents.

All concrete renderers implement `render(drawing, target, samples: 2)` alongside the existing `render(draws, target)`. Drawings use top-left pixel units; legacy Draw arrays retain clip-space transforms. `samples` is 1 or 2 per axis. Group opacity, alpha/luminance/inverted masks, and viewport outputs execute as GPU passes. A `Material` may carry a `CoverageMask`, sampled with the mesh's original normalized UVs; ordinary materials keep their previous behavior. `MaskMode::Luminance` computes coverage from linear premultiplied RGB with Rec.709 coefficients. `MaskMode::LuminanceSRGB` first recovers straight RGB, encodes it to sRGB, then multiplies luminance by alpha; fully transparent pixels contribute zero. Both modes support inversion after coverage calculation. CPU readback remains explicit.

The current shared planner elides identity groups and otherwise uses full-size intermediate targets. It preserves order and output versions. Vector preparation and pass planning are shared code; native texture binding and mask shaders live in each backend. Each backend remains usable without ECS or vector modules. Blur/color-matrix effects and isolated blend groups extend this planner as described below; pass pooling and richer filter profiles remain future work.

## Gradient paints

`LinearGradient`, centered `RadialGradient`, and `TwoCircleGradient` are immutable descriptions usable on any `Material`, including ordinary textured meshes. The gradient multiplies the sampled premultiplied texture color; tint and mask then apply as usual. Vector fills/strokes use a white texture with the same material.

```crystal
stops = [
  G::GradientStop.new(0, Garnet::Color.new(1_f32, 0_f32, 0_f32, 1_f32)),
  G::GradientStop.new(1, Garnet::Color.new(0_f32, 0_f32, 1_f32, 1_f32)),
]
paint = G::LinearGradient.new(0, 0, 200, 0, stops, spread: :reflect)
material = G::Material.new(G::TextureRegion.new(G::Drawing.white), gradient: paint)
# With garnet-vector:
drawing = G::Drawing.record { |d| d.fill(Garnet::Vector::Path.rect(0, 0, 400, 100), paint) }
```

Coordinates are geometry-local XY, independent of mesh UVs and atlas regions. `PaintTransform` maps local coordinates into paint coordinates: `x' = a*x + c*y + e`, `y' = b*x + d*y + f`. Pass it as `transform:` to a gradient. For example, `PaintTransform.new(a: 0.5_f32)` doubles a radial gradient's horizontal extent. Scene transforms subsequently move geometry and paint together.

Stops must be ordered, have normalized offsets and colors, and contain at least one entry. Input and returned stop arrays are copied. Duplicate offsets make hard transitions, with the last stop at an exact offset winning. Interpolation defaults to premultiplied **linear** RGBA. Pass `interpolation: :linear_rgb` or `interpolation: :srgb` for straight-alpha interpolation in those color spaces, as used by SVG gradients. Stop colors are always supplied in straight linear RGBA; renderers perform any encoding before interpolation and return premultiplied linear output. First/last colors extend outside the stop range. `spread:` is `:pad` (default), `:repeat` or `:reflect`, applied to the gradient parameter before stop lookup. Coincident linear endpoints and nonpositive radial radii are rejected. `RadialGradient.new(x, y, radius, stops)` is centered; `TwoCircleGradient` supplies focal and general two-circle forms.

GL/GLES, Metal and Vulkan evaluate gradients in their fragment shaders with up to **16 stops per draw**, rejecting larger descriptions explicitly. The core description has no backend stop limit. These are small uniform descriptions, not rasterized gradient textures; no image-sized CPU allocation or readback is involved. Vulkan uses a separate uniform buffer so draw push constants remain within the existing 112-byte layout. Gradient uniform caching and unrestricted precision/coordinate ranges are not part of this first profile.

## Image-pattern paints

`ImagePattern` retains a `TextureRegion` and describes a tile in geometry-local coordinates. It can paint vector fills/strokes or ordinary meshes. Use `Material.new(pattern)` for meshes; the material obtains its region and sampler from the pattern. Optional tint, gradient and mask modulation work as with other materials.

```crystal
pattern = G::ImagePattern.new(G::TextureRegion.new(texture), width: 32, height: 32,
  transform: G::PaintTransform.new(e: -10_f32, f: -20_f32),
  extend_x: :repeat, extend_y: :transparent, sampler: G::Sampler.new(:linear))
drawing = G::Drawing.record do |d|
  d.fill(Garnet::Vector::Path.round_rect(10, 20, 240, 32, 8), pattern)
end
```

The tile starts at paint coordinate `(0, 0)`; `width`/`height` default to the region's original untrimmed dimensions. `PaintTransform` maps local coordinates into that space independently of mesh UVs, and scene transforms move geometry and paint together. Each axis supports `:repeat` (default), `:reflect`, `:pad` (extend the edge), or `:transparent` (no repetition). Negative coordinates obey the same addressing rules. Tile extents must be positive and finite.

Atlas rotation is decoded and trimmed margins remain transparent within the original tile. Nearest filtering is the default. Linear filtering fetches and addresses each texel independently, interpolating premultiplied linear RGBA. This keeps atlas neighbors and transparent texel colors from bleeding into the pattern, including across repeated seams. Mipmaps and anisotropic filtering are not implemented; strongly minified patterns can alias.

A texture returned by `renderer.render` or `scene.render_to_texture` is also valid pattern content. Compatible native textures are reused directly without readback or re-upload, and the pattern retains that captured version. To update an `ImagePattern`, supply a new texture version. For live scene sources, use the scene `Pattern` component described below.

## Drawing-backed patterns

`PatternMapping(width, height, transform:, extend_x:, extend_y:, sampler:)` contains the same placement options as `ImagePattern`, independently of content. `ImagePattern.new(region, mapping)` applies it to an image. `Recorder#draw_pattern(content, target, primitive, mapping)` applies a drawing tile to any primitive:

```crystal
tile = G::Drawing.record do |d|
  d.fill(Garnet::Vector::Path.circle(8, 8, 5), Garnet::Color::WHITE)
end
geometry = Garnet::Vector::Shape.new(
  Garnet::Vector::Path.round_rect(0, 0, 240, 80, 12), Garnet::Color::WHITE)
drawing = G::Drawing.record do |d|
  d.draw_pattern(tile, G::RenderTarget.new(16, 16), geometry, G::PatternMapping.new(32, 32))
end
```

The target specifies raster resolution and source drawing coordinates; mapping specifies how large the tile appears on the destination geometry. Omitting mapping uses the target dimensions as the tile size. The planner renders the source to a GPU texture and then applies the existing image-pattern path. Source drawings may contain vectors, meshes, images, layers, masks and further patterns. Consumer tint, gradient modulation, material mask and geometry transforms are retained; the original source image/pattern is replaced. Use white geometry paint for an unmodulated tile.

`PatternOp` is the immutable operation emitted by the recorder and by [scene pattern extraction](../scene/README.md). It contains a drawing snapshot rather than entity references. Each use currently renders a fresh tile with the normal drawing antialiasing profile. Tile pooling, shared-use caching and automatic resolution selection remain future work. This provides nested vector-pattern composition without requiring an SVG or Lottie module.

## Two-circle gradients

`TwoCircleGradient.new(x0, y0, radius0, x1, y1, radius1, stops, ...)` sweeps between two finite, distinct circles with nonnegative radii. It uses the same stop, interpolation, spread and paint-transform APIs as other gradients. A zero initial radius gives a focal gradient; shrinking and displaced circles are supported. A point selects the largest parameter whose interpolated circle has nonnegative radius; points outside the swept cone are transparent. Spread applies after that geometric selection. The existing centered `RadialGradient` remains a convenience description. Shader arithmetic uses Float32; almost-degenerate cones use a linear solve.

## Group effects and blending

Composition intermediates use renderer-owned scoped scratch targets. Published
render results remain distinct immutable versions and are never returned to the
scratch pool. Ordered segments retire their intermediate inputs after submission,
so a long list of isolated siblings does not retain all its scratch images at once.
For lists of clipped masks, the renderer also composites accumulated
siblings under memory pressure. It applies each scissor before combining
the draws and releases only intermediates owned by that pass.

`transient_idle_budget` defaults to 128 MiB, while `transient_active_limit`
defaults to 512 MiB. Set either in bytes on the renderer. The idle budget trims
immediately; exceeding the active limit raises `TransientBudgetExceeded` and
unwinds acquired scratch targets. Budgets count nominal RGBA8 texture bytes,
not driver overhead, published output versions, or imported asset storage.
Counters expose `transient_allocations`, `transient_reuses`,
`transient_active_bytes`, `transient_peak_active_bytes` and `transient_idle_bytes`.
`evict`/`close` discard idle scratch targets on the device owner. GL deletion waits
for completion; Metal/Vulkan currently complete submissions synchronously.
Custom renderer implementations of `DrawingRenderer` provide private
`render_into(draws, target, destination)` and `destroy_transient(texture)` hooks;
the mutable destination hook is internal and must not publish reused targets.

Uploaded source textures and scalar streams also use a nominal byte budget:
`resident_cache_budget` defaults to 2 GiB on desktop (256 MiB on mobile/web). Least recently used entries are
evicted at outer render boundaries and during collection; the setter trims
immediately outside rendering. `cached_resource_bytes` reports cache ownership
and `cache_evictions` counts budget evictions. Budget changes inside rendering
are rejected. Evicted mesh buffers are retired after submission completion;
dropping texture cache ownership preserves separately retained native texture
references. Source descriptions remain reusable and reload on the next cache
miss. Driver overhead, user-retained native/output references and scratch storage
are separate from this cache budget.

```crystal
chain = Garnet::Graphics::EffectChain.new([
  Garnet::Graphics::GaussianBlur.new(3).as(Garnet::Graphics::ImageEffect),
])
drawing = Garnet::Graphics::Drawing.record do |r|
  r.blend(:screen) do
    r.effects(chain) do
      r.draw(vector_shape)
      r.draw_mesh(mesh, material)
      r.draw_image(region, 32_f32, 32_f32)
    end
  end
end
```

`EffectChain` copies its ordered array of immutable effects. `EffectsOp` processes a group's combined output, regardless of the primitive types inside it. `ColorMatrix` accepts twenty finite Float32 coefficients in row-major 4×5 order, operating on straight linear RGBA with a constant final column; it clamps and premultiplies the result. `GaussianBlur` accepts horizontal/vertical standard deviations from 0 to 32. Its default `BlurSpace::OutputPixels` remains constant under drawing transforms. `BlurSpace::DrawingUnits` scales with the drawing and is intended for format adapters whose blur lives in document coordinates. A rotated anisotropic drawing-unit kernel cannot be represented by the current two screen-axis passes and raises; uniform blur under rotation remains valid. The separable kernel is truncated at three sigma, uses transparent pixels beyond the output boundary, and adjusts for antialias supersampling. Zero sigma skips that axis. Effects are clipped to the explicit render target; reserve target space when a glow or blur should extend beyond content bounds.

`blend(mode) { ... }` / `BlendOp` creates an isolated group and blends its rendered result with preceding siblings in its containing drawing. The original sixteen `BlendMode` values are normal, multiply, screen, overlay, darken, lighten, color dodge/burn, hard/soft light, difference, exclusion, hue, saturation, color and luminosity. Their formulas follow [W3C compositing and blending](https://www.w3.org/TR/compositing-1/#blending), evaluated in **linear RGB**, followed by premultiplied source-over composition. `Additive` additionally performs saturating addition of premultiplied color and alpha (Porter-Duff plus). This is an explicit engine color-space choice; it does not claim CSS's complete color-management behavior. Children inside an isolated group cannot see the outer backdrop. Plain nested pictures retain their existing nonisolated ordering.

Recorder nesting specifies ordering: for example, place effects inside a masked layer and that layer inside a blend group to filter, mask/apply opacity, then blend. Scene `Effects`, `Layer`/`Mask`/`Clip`, and `Blend` components apply in that order to an entity subtree. All intermediate images remain GPU textures. Filters and blend captures currently use full-target passes with no pooling, bounds cropping or persistent effect cache; performance optimization is deferred. Custom filter shaders, displacement, morphology, backdrop filters, extended Porter–Duff operators and HDR targets remain outside this profile.

### Backdrop displacement

Record `canvas.displace(x, y) { ... }` with a drawing for the displacement
map. Linear straight red and green encode signed X/Y offsets with a neutral
midpoint of 0.5, and alpha controls coverage. Strength is in output pixels.
The operation samples the preceding drawing with a shifted UV, then
interpolates premultiplied results over its coverage. Drawing-unit bases are
also available through `DisplacementOp` for rotated or scaled particle views.

## Mipmaps and minification

A texture drawn much smaller than its size puts many texels on each pixel.
Sampling only the full-size level then picks a few of them per pixel, so thin
detail (1-px ink lines in a 2048² character atlas drawn 40 px tall) flickers
or drops out. Create the texture with `mipmaps: true` and sample it with a mip
filter:

```crystal
# A linear-space detail atlas (height, AO, redness, ink) decoded in Crystal.
image = G::Image.new(2048, 2048, rgba_bytes, color_space: :linear)
atlas = G::Texture.new(image, mipmaps: true)   # or Texture.load(source, decoder, mipmaps: true)
trilinear = G::Sampler3D.trilinear(anisotropy: 8)  # min/mag/mip linear, clamped to the device maximum
material = G::Material3D.new(texture: atlas, sampler: trilinear, program: character_shading)
# Physical data maps take the same sampler: G::MaterialMap3D.new(atlas, trilinear)
```

- **Generation.** Renderers allocate `Graphics.mip_levels(w, h)` =
  `floor(log2(max(w, h))) + 1` levels and fill them on upload: OpenGL with
  `glGenerateMipmap`, Metal with a blit encoder's `generateMipmapsForTexture`,
  Vulkan with a `vkCmdBlitImage` chain, or on the CPU (`Graphics::MipChain`)
  when the device cannot linearly blit RGBA8. Linear images are averaged as
  stored. sRGB images use sRGB formats, so every backend averages them in
  linear light; a black/white sRGB checker minifies to the same grey as its
  linear-space equivalent, not a darker one.
- **Memory.** The chain adds about a third. `TextureResource#gpu_bytes` and
  the resident cache budget (`cached_resource_bytes`) count it; `release`
  and `collect` free it with the texture.
- **Sampling.** `Sampler3D.new(min:, mag:, mip:, anisotropy:, lod_bias:,
  min_lod:, max_lod:)` or `Sampler3D.trilinear(wrap_u, wrap_v, anisotropy:)`.
  `filter` (the first argument) still sets `min` and `mag` together. `mip:
  :none` (the default) samples only the full-size level, so existing
  materials draw as before even on mipmapped textures. A mip filter on a
  texture without mipmaps samples its full-size level, without error.
  `anisotropy` (1..16) is clamped to `renderer.max_anisotropy`: OpenGL 4.6 or
  `GL_EXT/ARB_texture_filter_anisotropic`, Metal 16, Vulkan
  `maxSamplerAnisotropy` when the `samplerAnisotropy` feature exists (1
  otherwise). OpenGL ES ignores `lod_bias`, and Metal applies it on
  macOS/iOS 26 and newer.
- **2D.** `Sampler.new(:linear, mip: :linear, anisotropy: 4)` or
  `Sampler.trilinear` does the same for sprites and `Material`s drawing a
  mipmapped texture. Image patterns always sample the full-size level.

## Compressed and HDR textures

Textures can come precomputed: GPU block-compressed or half-float levels
stored in a KTX2 file, or an HDR environment map. `Texture.load` takes them
like any image; the decoder describes a `TextureLayout` (the stored
`TextureFormat` and level count), and renderers upload the stored levels
instead of decoding to RGBA8.

```crystal
texture = G::Texture.load(Content::FileSource.new("rock.ktx2"), G::KTX2Decoder.new)
texture.format             # => TextureFormat::BC7
texture.resource.gpu_bytes # BC7 bytes of every stored level
sky = G::Texture.load(Content::FileSource.new("harbor.exr"), G::OpenEXRDecoder.new)
environment = G::Environment3D.new(specular_environment: G::SpecularEnvironment3D.new(sky))
```

- **Formats.** `TextureFormat` covers `RGBA8`, `RGBA16F` (half floats, for
  HDR), the desktop BCn formats (`BC1`, `BC3`, `BC4`, `BC5`, `BC7`) and
  every 2D ASTC LDR block size (`ASTC4x4` to `ASTC12x12`). Whether color is
  sRGB stays the texture's `ColorSpace`; BC4 and BC5 sample as (r, 0, 0, 1)
  and (r, g, 0, 1).
- **KTX2.** `KTX2.read`/`KTX2.write` handle single 2D images with mips,
  stored plain or with ZLIB supercompression (what the texture importer
  writes). Zstandard and Basis Universal (BasisLZ/UASTC) payloads raise
  `IO::Error`; import their source images instead. `DDS.read` reads BCn
  DDS files (the importer converts `basisu` output with it).
- **HDR.** `Radiance` (`.hdr`) and `OpenEXR` (`.exr`: single-part
  scanline files, `NONE`, `RLE`, `ZIPS`, `ZIP` or `PIZ`, half, float or
  uint channels, RGB(A) or luminance) read to linear `RGBA16F` texels.
  `RadianceDecoder` and `OpenEXRDecoder` load them as textures, usable as a
  `SpecularEnvironment3D` map or a skybox; values above 1 reach HDR render
  targets intact. With `mipmaps: true` the chain is box-filtered on the CPU
  in linear values.
- **Sniffing.** `Graphics.texture_decoder?(first_bytes)` picks the decoder
  for KTX2, EXR and Radiance data, so image decoders such as `STBDecoder`
  read those files under any name.
- **Device support.** Each renderer's `supports?(format)` reports what its
  device samples natively. A format it lacks is decoded to RGBA8 on the CPU
  (`TextureData#decoded`, with `BCn` and `ASTC` decoders that match the
  Basis Universal reference decoder) rather than failing: BC7 on macOS
  OpenGL, ASTC on desktop Vulkan and Intel Macs.
- **Mips and memory.** Compressed textures keep the mip chain they were
  imported with (renderers cannot generate compressed levels);
  `TextureResource#gpu_bytes` counts their compressed size.

## Depth-tested scenes

`Mesh3D` carries indexed XYZ triangles, optional UVs and optional normals.
Extra UV sets (`extra_uvs`, from glTF `TEXCOORD_1` onward, up to
`Mesh3D::MAX_UV_SETS` sets in all) ride along for lightmaps, detail masks and
painted second layouts; `uv_set(n)` reads set *n* and `uv_set_count` counts
them. Every renderer (OpenGL, OpenGL ES, Metal, Vulkan, Direct3D 12) uploads
the extra sets as vertex inputs 6-8 only for meshes that have them; other
meshes bind nothing new (OpenGL) or the shared zero stream that already
stands in for missing colours. `Material3D#uv_set` picks the set the base
texture samples and `MaterialMap3D#uv_set` the set of each physical map, so
a lightmap-style occlusion map reads `uv_set: 1`:

```crystal
ao = Graphics::MaterialMap3D.new(baked_occlusion, uv_set: 1)
material = Graphics::Material3D.new(texture: albedo, physical: Graphics::PhysicalMaterial3D.new(occlusion_map: ao))
```

A material that asks for a set the mesh lacks samples set 0.

### Lightmaps

`Material3D#lightmap` (a `Lightmap3D`) lights a surface with baked
irradiance from a linear texture. The lightmap replaces the frame's ambient
light and diffuse probe for that surface in the built-in program and in
every bundled custom program that lights through `garnetIndirect`. It is
sampled from UV set 1 by default (`uv_set:`), through a scale and offset
(`scale_offset:`) into a shared atlas. Real-time lights still add their
direct light on top.

Lightmap UVs must not overlap. A model can bring its own: glTF
`TEXCOORD_1`, unwrapped in the modelling tool, which is the import
requirement for skinned meshes and for anything you want laid out by hand.
Any other mesh gets a generated layout. `Mesh3D#with_lightmap_uvs` (see
`LightmapUV`) groups triangles into charts by the axis they face, projects
each chart flat, packs the charts with padding and splits vertices on chart
borders. `LightmapBaker.bake_instances` does this for each distinct mesh,
packs one rectangle per instance by surface area, bakes the atlas and hands
back what to draw:

```crystal
instances = [Graphics::LightmapInstance.new(floor), Graphics::LightmapInstance.new(crate, crate_transform)]
bake = Graphics::LightmapBaker.bake_instances(instances, lights, Graphics::LightmapSettings.new(width: 512, height: 512, direct: false))
bake.result.write_ktx2(File.open("level.lightmap.ktx2", "w")) # an RGBA16F asset
instances.each_index do |index|
  material = base_material.with_lightmap(bake.lightmap(index))
  frame.draw(Graphics::Draw3D.new(bake.meshes[index], instances[index].transform, material: material))
end
```

Bake with `direct: false` for lights that stay in the frame, so they don't
count twice. A lightmapped draw needs UVs (set 0 or 1).

`with_positions` returns the mesh with new positions (and
normals) and keeps every other stream, which is what CPU skinning and morphs
use.
`Material3D` defines linear tint, an optional texture/atlas region, sampling
and wrap, culling and opaque/cutout/blended alpha. `Frame3D` adds the target,
view-projection, environment and optional light shadow maps.

Render a 3D color frame to `RenderTarget.new(width, height, format: ColorFormat::RGBA16F)`
to preserve values above one through opaque and translucent draws. Use
`ToneMap.new(exposure: gain).drawing(hdr_texture, overlay: hud)` to produce
a regular RGBA8 drawing for presentation and readback. The tone mapper uses a
Reinhard curve in linear space. The HUD is composited at display brightness.
Keep silhouette passes on RGBA8 frames.

Pass `msaa: 4` (or 2 or 8) to `RenderTarget.new` to multisample a 3D frame:
`Frame3D.new(draws, camera, RenderTarget.new(1280, 720, msaa: 4))`. The
renderer rasterizes into multisampled color and depth attachments and resolves
them into the single-sampled texture it returns, so the result composes like
any other. SSAO, edge lines and materials that read scene depth (soft
particles) sample a single-sampled resolve of the depth. Depth frames
(`Output3D::Depth`, such as shadow maps and `Frame3D#depth_frame`) always
render single-sampled, because a resolve would average their encoded depth;
`Frame3D#msaa` reports the count a frame renders with. Renderers lower a count
their device lacks to the largest supported one. The default, 1, keeps the
single-sampled path. 2D drawing ignores the setting.

`Light3D.spot(position, direction, range, inner:, outer:)` adds a local cone
light on GL/GLES, Metal and Vulkan. Use radians for the inner and outer half
angles and point the direction outward from the light. Spot, point and
directional lights share the view's eight-light budget.
OpenGL/GLES, Metal and Vulkan consume the same frame and return an ordinary
GPU-resident `Texture`. The coordinate convention is right-handed with
−Z forward, Y up and clip depth 0..w. UV origin is top-left.

Opaque and cutout draws write depth. Blended draws test depth and composite
premultiplied output in submission order. The scene extractor orders blended
draws back-to-front by their centers. Backends instance adjacent opaque
draws with the same streams and material in groups of up to 32. Skinning
uses four influences per vertex and a palette of up to 128 joints per draw.

`Environment3D` supports ambient, directional, point and spot lights with
distance and ground fog layers. Distance fog can scatter sunlight (`Fog3D`'s
`scatter`, `anisotropy` and `toward`): the air between the eye and what it
sees picks up the first directional light's colour, most when looking toward
the sun, so haze brightens round the sun as real haze does. `Shadow3D` supplies independently culled
casters so geometry outside the main camera crop can contribute. Supply up to
four `BoundShadow3D` values to bind projector and six-face point maps to
individual light indices. A single shadow can also use the original `shadow:`
entry point. Set
`filtered: true` on `Shadow3D.new` or the scene's `ShadowView3D` to soften
directional edges using a 3 × 3 percentage-closer filter. Hard shadows use one
depth comparison per sample.

Set `Environment3D#specular_environment` to a `SpecularEnvironment3D`
constructed from an equirectangular texture. Use +X as the longitude seam
and +Y as the north pole. The estimated reflection broadens with material
roughness and combines with the diffuse probe and direct lights.

Use `renderer.prepare(mesh)` to populate the immutable GPU geometry cache
before an asset's first draw. `Mesh3D#upload_bytes` reports stream bytes
for the asset pump's frame budget.

`TextureRegion#grid(frame_width, frame_height, columns:, rows:, margin:,
spacing:, count:)` slices a sprite sheet (or an atlas region) into frames in
row-major order. `SpriteAtlas#frames(prefix)` returns the regions whose names
start with *prefix* in natural order (`run_2` before `run_10`), and
`SpriteAtlas#has?(name)` tests for a region.

`SpriteAtlas.pack` turns named RGBA8 images into a shared texture with
padded regions. `TileMap.from_json` (or `TileMap.load(source, palette)` for a content source) reads finite row-major layers with
`width`, `height`, `tile_width`, `tile_height` and `layers` fields. Game
code supplies a palette mapping integer IDs to regions and collision flags.
Zero denotes an empty tile. Extract a subset of rows and columns for drawing,
or use `solid_bounds` for merged solid rectangles (`solid_rects` returns them
as `Garnet::Math::Rect` values, top-left origin, Y down).

Set `highlighted: true` on an opaque or cutout draw and supply `Outline3D` on
the frame to draw a soft screen-space outline around the visible silhouette.
The mask pass uses scene depth and the regular texture cutoff. The outer
ring uses the same separable blur and composition primitives as 2D drawing.

For cel-shaded ink, line weights are set in screen pixels, so a line keeps
its weight at any distance:

- `Material3D.new(outline_pixels: 2)` draws a mesh as an outline shell. The
  vertex stage pushes each vertex out across the screen along its projected
  normal by that many render-target pixels. Build the shell as an inverted
  hull: the surface's positions, reversed winding, normals averaged over
  coincident vertices and `double_sided: false`. Each object-space normal's
  length scales that vertex's width, which allows per-vertex line weight such
  as thinner lines across a face. `outline_distance:` keeps the width up to
  that view distance and thins it beyond, like a world-space line.
- `Frame3D#edges = Edges3D.new(...)` adds inner lines from the depth of the
  frame's opaque draws: contours where a nearer surface overlaps a farther
  one (drawn on the far side) and creases where a surface folds more sharply
  than `crease_angle`. Contours and creases have their own pixel widths. The
  renderer draws these lines before outline shells and blended draws.
- `Frame3D#outline_scale` multiplies both kinds of width, so one set of
  materials looks the same at any render resolution or pixel density.

### Debug views and GPU timings

`Frame3D#debug_view = DebugView3D::Normals` (or pass `debug_view:` to
`Frame3D.new`) swaps a color frame's lit image for a view used to inspect
the scene:

- `Wireframe`: triangle edges in a flat color.
- `Albedo`: unlit base color.
- `Normals`: world-space shading normals.
- `Roughness` and `Metallic` show the physical material factors multiplied
  by the packed map's green and blue channels, respectively. Black is zero
  and white is one.
- `UVs` shows the fractional U and V of the base material's selected mesh
  UV set as red and green. Coordinates repeat at integer boundaries.
  This shows the mesh layout before atlas placement or backend UV flips.
- `Occlusion` shows the indirect light multiplier after applying the map
  and its strength. White indicates no attenuation.
- `Emission` shows the emissive color multiplied by its map, before lighting.
- `Depth`: distance from the eye.
- `Overdraw`: additive shading count, with depth testing off.
- `ShadowCascades`: which cascaded-shadow cascade covers each pixel.
- `ShaderComplexity` colors each mesh by its original fragment program's
  static SPIR-V instruction count. Blue, cyan, green, yellow, orange and
  red correspond to 0, 1,000, 2,000, 3,000, 4,000 and 6,000 or more
  instructions. Gray means the entry could not be measured.

Use `Material3D#fragment_instructions` for the exact count and
`ShaderComplexity3D.color(count)` for the color. Counts use the embedded
Vulkan entry on every renderer so the scale stays consistent across
devices. They include every reachable helper body once, with no weighting
for branch frequency or loop iterations. The first inspection caches a
count per program. Normal rendering skips the analysis.

Materials that share a fragment program get the same count even if their
textures, uniforms and runtime branches differ. Transparency can blend
the displayed colors. Use Overdraw to inspect overlapping layers and GPU
timings to measure performance.

Debug views draw every batch with the built-in mesh program and leave out
outlines, edges, SSAO and planar reflections. The channel views preserve
alpha cutouts and blending. They inspect the standard mesh inputs and
cannot recover values computed inside a custom fragment program.

Set `frame.profile_label = "material.preview.17"` before recording a 3D
view to give its color pass a distinct name in the frame dump. A label
takes precedence over the enclosing UI pass hint. It follows a resized or
jittered view. Auxiliary passes such as depth and velocity keep their own
names. Use a different label for each measurement run to distinguish
late results from a previous run.

`renderer.gpu_timings` returns per-pass GPU times on supported devices.
Desktop OpenGL uses the frame label for its timer query. Backends with
independent naming may report only generic passes. Check for a matching
label before attributing GPU time to a view.

```crystal
if timings = renderer.gpu_timings
  timings.enabled = true
  # Later frames: the most recent resolved frame, a few frames behind.
  frame_number, passes = timings.snapshot
  passes.each { |pass| puts "#{frame_number} #{pass.name} #{pass.milliseconds.round(2)} ms" }
end
```

`snapshot` pairs the resolution counter with its read-only pass array
under one lock. A polling consumer can skip a counter it already saw.
Clearing timings empties the latest result without resetting the counter.

`renderer.frame_profiler` collects a structured `FrameDump` across every
backend (OpenGL, Metal, Vulkan, D3D12) with per-pass render-target sizes,
MSAA, pixel format, draw/instance/triangle counts, CPU time and merged GPU
timestamp timings where supported. Setting `GARNET_RENDER_DUMP=passes.json`
automatically records and atomically writes the latest frame's JSON dump to
that path.

Recording doesn't allocate once the profiler's buffers have grown to a
frame's passes, so profiling builds measure the game's allocations, not the
profiler's. Read the latest frame with `latest_frame`, `each_latest_pass`,
`latest_cpu_milliseconds` and `latest_gpu_milliseconds`, which don't
allocate; `latest` builds a `FrameDump` copy on demand.

### Custom vertex programs

Set `Material3D#vertex` to a `Vertex3D` that returns the standard mesh
varyings. A material can share a parameter block between its vertex and
fragment stages. Reuse the same program object on instances that should
batch together. A different vertex program, parameter value or vertex
stream can change the geometry even when the fragment color is identical.

The frame builder carries the camera eye and environment time into depth,
normal, velocity and silhouette frames. Shadow faces use their light
projection with the parent camera's eye and clock when a caster has a
custom vertex program. Each backend still has to bind the vertex stage
and its parameters for those passes. The silhouette pass keeps secondary
texture bindings and sampler overrides for meshes with custom vertex programs.
This keeps heightmap displacement aligned on highlighted meshes and the
objects that occlude them. The mask still uses the built-in fragment stage.

`Draw3D#intersects_clip?` keeps draws with custom vertex programs because
the original bounds may no longer contain the rendered mesh. This can
increase draw counts. The stored mesh bounds and physics shapes stay
unchanged.

### Custom fragment programs

A custom `Fragment3D` replaces a material's fragment stage and keeps its
vertex stage, alpha/depth state and textures. Write it once in
[Slang](https://shader-slang.org): every renderer (OpenGL, OpenGL ES, Metal
and Vulkan) runs the same program. All fragments that blend must return
premultiplied linear RGBA.

For refraction, set `reads_scene_color: true` on the fragment program.
The lit view renders one extra opaque and cutout pass, shown in the profiler
as `scene.color_capture`. Readers share its pre-postprocessing texture at
binding 6, so leave that map free. Sample with
`emissiveMap.Sample(orientedUV(topLeftUV, draw.mapFlags.w))`.
The snapshot excludes translucent draws and all scene color readers, so
glass never samples itself. Views without readers skip the pass.
For soft intersections, set `reads_scene_depth: true` on a blend or
additive program. This requests opaque depth independently of color.

```slang
// shaders/glow.slang
import garnet.lighting;

struct GlowParameters {
    [Color] [Label("Glow colour")] float3 color;
    [Range(0, 4)] float strength;
};

[[vk::binding(9, 0)]] ConstantBuffer<GlowParameters> parameters;

[shader("fragment")]
float4 glowFragment(Varyings input) : SV_Target {
    float3 rgb = garnetFog(parameters.color * parameters.strength, input.worldPosition);
    return float4(rgb, 1.0);
}
```

List the program in the directory's `shaders.json` and run
`garnet shaders build shaders` (see the [shader compiler](../shader-compiler/README.md)).
That writes every backend's code and a Crystal module with the entry point
and a typed parameter struct:

```crystal
GLOW = Graphics::Fragment3D.new(Shaders::Glow::GLOW_FRAGMENT, Shaders::Glow::GlowParameters)

parameters = Shaders::Glow::GlowParameters.new
parameters.color = StaticArray[1_f32, 0.6_f32, 0.2_f32]
parameters.strength = 2_f32
material = Graphics::Material3D.new(program: GLOW, parameters: Graphics::ShaderParameters.new(parameters))
```

- `import garnet.mesh3d` gives the per-draw `Draw3D` block (`draw.tint`,
  `draw.material`, `draw.environment`, ...), the textures (`base`,
  `normalMap`, `shadowImage`, `sceneDepthImage`, ...) and the varyings
  (`input.worldPosition`, `worldNormal`, `texcoord`, `vertexColor`,
  `texcoord1`-`texcoord3` for the extra UV sets (set 0 where the mesh lacks
  one), the `position` in window coordinates). `uvSet(input, set)` picks a
  set by index, for example `uvSet(input, draw.material.w)` for the base
  texture's. See
  [shaders/garnet/mesh3d.slang](shaders/garnet/mesh3d.slang) for the bindings.
- `import garnet.lighting` adds the scene helpers:
  - `garnetLightCount()`, `garnetLight(i, worldPosition, out direction, out radiance)`
    and `garnetDirectional(i)` for the lights
  - `garnetAmbient()` and `garnetEyePosition()`
  - `garnetShadowVisibility(worldPosition)` and the soft
    `garnetShadowPCSS(worldPosition, normal, sunDirection, input.position.xy)`
  - `garnetFog(rgb, worldPosition)` and `garnetFogColor(view)` for distance
    and ground fog
  - `garnetSoftFade`, `garnetSceneDepth` and `garnetSceneDepthDistance` for
    materials that read the opaque scene depth (`reads_scene_depth: true`)
  - `garnetTime()`, `garnetWind()` and `garnetInteractor()` from `Environment3D`
  - `garnetBaseUV(input.texcoord)`, the base texture coordinate with the
    material's texture region applied

  With these, a program can implement its own lighting model, such as banded
  cel shading, without depending on the renderer's internals.
- The screen-space derivative `ddyUp` points toward the top of the image on
  every backend, and textures a renderer stores bottom-up are flagged in
  `draw.options` and `draw.mapFlags` (use `garnetBaseUV`, `orientedUV` and
  `shadowAtlasUV`), so derivative-based normals and texture lookups agree
  across backends.
- A `Mesh3D` may carry optional per-vertex linear RGBA `colors`. The built-in
  shading multiplies them into the material tint and alpha, so one mesh and
  one material can hold many colours and draw in a single call. Custom
  programs read them as `input.vertexColor`.
- The parameter struct's `[Label]`, `[Range]`, `[Color]` and `[Toggle]`
  attributes reach `Fragment3D#parameter_fields`.
  `SceneData::ShaderMaterials.register` turns them into an inspector schema,
  so the parameters are edited and saved like any component's.
- To use a backend-specific feature, pass hand-written code for one backend:
  `Fragment3D.new(entry, metal: source)` (also `metal_ios:`, `glsl:`,
  `essl:`). Start from the generated file and keep its interface: entry
  point name, varyings, bindings and blocks.

### Built-in shader programs

The 2D draw pipeline ([shaders/draw2d.slang](shaders/draw2d.slang): meshes,
vertex tints, coverage masks and gradient and pattern paints in
`draw2dFragment`, one fragment stage per 2D image effect, plus the Metal
present pass; [shaders/draw2d_post.slang](shaders/draw2d_post.slang): one
stage per post resolve, namely depth of field, SSR, TAA, the upscaler and 2D
lighting), the built-in 3D mesh program ([shaders/mesh3d.slang](shaders/mesh3d.slang))
and the `Materials3D` programs (`stylized_lit.slang`, `lit_sprite.slang`,
`terrain_splat.slang`, `stylized_water.slang`, `foliage_wind.slang`,
`fire_particle.slang`, `light_shaft.slang`) and the screen-space edge-line
and ambient-occlusion passes (`edges3d.slang`, `ssao3d.slang`) are written in
Slang on the modules in [shaders/garnet](shaders/garnet). `garnet shaders build graphics/shaders`
compiles them for Vulkan (SPIR-V), Metal (macOS and iOS), OpenGL/GLES
(GLSL 330, ESSL 300) and Direct3D 12 (HLSL shader model 5.1) into
[shaders/generated](shaders/generated), and
regenerates the modules in [src/garnet-graphics/shaders](src/garnet-graphics/shaders).
`Graphics::Shaders::Mesh3D::Draw3D` is the typed std140 packer for the
per-draw block, which `Mesh3DUniforms` fills for every renderer;
`Draw2DUniforms` fills the 2D pipeline's blocks: `#draw` returns the
`Draw2D` block (transform, region, tint, image and mask flags and clip
conventions) that the vertex stage and every 2D fragment stage read, and
`#params` the parameter block of the draw's own stage (`Draw2DPaint` for the
draw path's gradient and pattern, `ToneMapParams`, `SSRParams` and so on for
the effects), which every stage reads at the one shared slot
`Draw2DUniforms::PARAMS_BINDING`. `Draw2DFragment.for(material)` names the
stage that draws a material, so a renderer keeps one pipeline layout and
caches one pipeline per `Draw2DFragment#shader`, each paired with
`DRAW2D_VERTEX`.
`Edges3D#uniforms` and `SSAO3D#uniforms` pack the screen passes' blocks. The outputs
are committed, so building Garnet needs no shader compiler. Run the command
after editing a `.slang` file, and `garnet shaders build graphics/shaders --check`
to confirm the committed outputs are current. On Windows,
`crystal run scripts/check_hlsl.cr` compiles every HLSL entry point with the
Windows SDK's `fxc.exe` (`vs_5_1`/`ps_5_1`) and checks that each fragment
stage links by register with its vertex stage (its program's own,
`draw2dVertex` for `draw2d_post`, or `mesh3dVertex` for the `Materials3D`
programs), and that no entry point
exceeds 4096 instruction slots; CI runs it. WARP, Direct3D 12's software
rasterizer, returns wrong colours from pixel shaders much past that size, and
fxc unrolls any loop that samples with implicit gradients, so loops that
gather texels use `SampleLevel`. See the
[shader compiler](../shader-compiler/README.md) for the translation rules and
checks.

Use `Surface3D` to render a 2D drawing onto a mesh and `View3DOp` to place a
3D frame in a drawing. Both can nest with existing composition operations.

### Physically based direct lighting

Pass `Material3D.new(physical: PhysicalMaterial3D.new(metallic: 0.3_f32,
roughness: 0.4_f32))` to use metallic/roughness lighting. Metal, OpenGL,
OpenGL ES and Vulkan share the GGX specular model. Base color comes from
the material texture and tint. Emission adds linear light to the material
surface before fog. The view uses direct directional and point lights and
a diffuse ambient term. Materials without the physical parameters keep
the existing diffuse lighting model. Custom fragment programs continue to
use their existing parameter bindings.

`PhysicalMaterial3D` accepts a normal map, a combined metallic/roughness
map, an occlusion map, and an emissive map. A `MaterialMap3D` supplies a
texture, its own sampler and the UV set it samples (the mesh's primary UVs
by default). The data
maps use linear channels. Roughness is green, metallic is blue, and
occlusion is red. Normal maps use tangent-space RGB with a configurable
XY scale. Emissive maps multiply the emissive color.

Custom mesh fragments can use all five material samplers for images in any
color space. Keep the primary texture on `Material3D#texture`. Pass a
`ShaderMaps3D` to `PhysicalMaterial3D.new(shader_maps: ...)` to override
individual secondary bindings. Each override is a `MaterialMap3D` with
its own texture, sampler and UV set.

| Override | Shader sampler |
| --- | --- |
| `slot3` | `metallicRoughnessMap` |
| `slot4` | `normalMap` |
| `slot5` | `occlusionMap` |
| `slot6` | `emissiveMap` |

Unassigned bindings keep the physical maps. Removing the custom fragment
with `material.with_program(nil)` restores all of the validated PBR maps.
A shader reading a binding as color must use a texture with the intended
color space. The slot number has no effect on texture decoding.

`DiffuseProbe3D.from_equirectangular(image)` builds an ambient cube
from an environment image. Assign it through `Environment3D.new(diffuse_probe: probe)`.
The probe illuminates the diffuse lobe of physical materials, using the
same surface normals and ambient occlusion as the direct-light material.
The image's top is +Y and its longitude seam starts at +X.

### 3D Color-Grading LUTs (`garnet-lut-v1`)

`ColorLUT` grades 2D and 3D render targets using a horizontal-strip `(N*N) x N`
3D lookup table across all renderers. `ColorLUT.parse_cube`, `ColorLUT.from_cube`,
`ColorLUT.from_cube_file` and `ColorLUT.to_cube` read and write Adobe `.cube`
3D LUTs (such as 33³ color grades), `ColorLUT.sample` performs matching CPU
trilinear sampling, and `ColorLUTAsset` parses and validates `garnet-lut-v1`
(`.lut.json`) descriptors.

An effect chain grades in one pass: each run of `ToneMap`, `ColorLUT` and
`Vignette` in that order (zero-intensity LUTs and vignettes are skipped)
draws as one `ColorGrade`, with no intermediate targets. A lone step keeps
its own stage, so its output is unchanged; a fused run matches the steps
drawn in turn up to the 8-bit rounding the intermediate targets added. A
`Bloom` right before such a grade (one without a LUT, which needs the
secondary texture the bloom takes) adds its pyramid inside the grade pass
instead of in a composite pass of its own, within 1 LSB of drawing them
apart. Pass `EffectChain.new(effects, fuse_color_grade: false)` to draw every
step with its own stage, as when comparing against a reference.

`Bloom` builds each pyramid level in two passes. The first level thresholds
while downsampling: it thresholds the four texels a linear sample reads and
blends them with the sample's weights, which equals thresholding at full
size and downsampling. Each later level downsamples in its horizontal blur,
whose taps sit one output texel apart so each linear tap averages a 2x2 block
of the level before. Five levels take 16 passes instead of 21, and the
output is byte-identical on Metal, OpenGL and Vulkan.

### PBR Projected Decals (`garnet-decal-v1`)

`Materials3D.projected_decal(world_transform, albedo:, normal_map:, orm_map:, ...)`
projects a PBR decal volume (`Mesh3D::UNIT_BOX`, `[-0.5, 0.5]^3`) onto opaque
3D geometry via `sceneDepthImage`, supporting Albedo+Alpha, Normal, packed ORM
(R=AO, G=Roughness, B=Metallic), separate occlusion and emissive maps with
surface-angle, depth and edge attenuation across GL, Metal, Vulkan and D3D12.
`DecalAsset` parses, validates and serializes `garnet-decal-v1` (`.decal.json`)
descriptors.

### Compute passes, Forward+ clustered lighting and local shadow atlas

`RendererFeatures` reports backend capabilities (`compute?`, `storage_buffers?`,
`storage_images?`, `max_lights_per_view`, `max_instances_per_batch`).
`ComputeShader`, `StorageBuffer`, `StorageImage` and `ComputePass` describe
compute dispatches compiled from Slang `[shader("compute")]` programs across
Vulkan, Metal, Direct3D 12 and GLSL 430. `Environment3D` supports up to 256
lights (`ClusterGrid3D` bins them via CPU fallback or `shaders/cluster_cull.slang`),
`LocalShadowAtlas` packs 16+ shadowed local lights into adaptive power-of-two
tiles, and `DrawBatch3D.collect(..., max_instances:)` + `#pack_instance_matrices`
lifts instancing up to 4,096 instances per storage-buffer draw.

## Animation time in velocity passes

Vertex programs can sample the current animation time with `garnetTime()`
and the prior time with `draw.environment[22].w`. The previous time uses
the spare component beside the fog direction. The uniform block size and
all existing field offsets are unchanged.

TAA and motion blur share one velocity pass and save the camera and
`Environment3D#time` together. On the first frame both time samples match.
Call `renderer.reset_taa_history` after a camera cut or discontinuous seek.
History is shared by views of the same render dimensions and format on a
renderer. Set `Frame3D#previous_time` and `#previous_view_projection` for
explicit motion samples. For standalone velocity renders, use
`frame.velocity_frame(previous_time: last_time)`.

## Phase 3 Graphics & Rendering (GI, TAA/Upscaling, LOD/Occlusion, 2D Lighting, Meshlets, VSM, Ray Tracing)

- **Global Illumination & SSR:** `SH9` L2 spherical harmonics, `ProbeVolume3D` (`garnet-probe-volume-v1`) with trilinear irradiance/sky-visibility interpolation, box-projected `ReflectionProbe3D` / `ReflectionProbeSet3D`, `LightmapBaker` using `Mesh3D#uv_set(1)` + `BakeBvh` shadow/bounce rays + bilateral denoise, and `SSR3D` (`Frame3D#ssr`).
- **TAA & Upscaling:** `TemporalJitter` (Halton 2/3 sub-pixel jitter), `TAA3D` (`Frame3D#taa`, YCoCg variance clamping + motion vectors), and `Upscaler3D` (`Frame3D#upscaler`, Spatial FSR1 + CAS sharpening).
- **LOD & Occlusion:** `MeshSimplifier` UV-seam-safe, boundary-safe QEM automatic LOD chain generation (`preserve_seams:`, `lock_boundaries:`, `max_error:`, Gram-Schmidt tangent re-orthogonalization), `Image#downscale` / `TextureData#downscale` / `DownscalingImageDecoder` (linear-light sRGB & normal-map renormalizing downscaling) + pure-Crystal `PNG.encode`, and `OcclusionCuller3D` conservative Hi-Z software depth pyramid.
- **2D Lighting & Custom 2D Shaders:** `Light2D` (point/directional/spot), `Occluder2D` shadow polygons, `Material2D` normal/specular maps, `Fragment2D` / `CanvasShader2D` / `CanvasShaderPass`, `MsdfTextEffect` (`Draw2DFragment::MsdfText`, MSDF/SDF/MTSDF glyph rendering with outlines and drop shadows), and `Lighting2D` evaluator.
- **Premium Rendering Foundations:** `MeshletBuilder` / `MeshletMesh` (`garnet-meshlet-v1`) + `ClusterCuller` + `shaders/meshlet_cull.slang`, `VsmAtlas` virtual shadow map clipmaps + `shaders/vsm_pages.slang`, and `RayTracing::Blas` / `Tlas` / `PathTracer` alongside `RendererFeatures#ray_tracing?` and `#mesh_shaders?`.
- **Cross-Backend GPU Passes (`shaders/draw2d_post.slang` + `DrawingRenderer`):** `SSRPass` (effect 12, world/screen-space ray-march over `Frame3D#depth_frame` with optional smooth normals and roughness from `Frame3D#normal_roughness_frame`), `TAAPass` (effect 13, automatic Halton jitter + ping-pong temporal history with per-pixel velocity reprojection from `Frame3D#velocity_frame`, 3×3 YCoCg variance clamping and CAS), `UpscalerPass` (effect 14, scaled internal 3D render + FSR1 EASU/RCAS spatial upscaling), `Lighting2DPass` (effect 15, up to 8 GPU point/spot/directional 2D lights, analytic GPU shadows from up to 64 `Occluder2D` segments with optional penumbra softness, normal map + `normal_scale`, and `Material2D` specular map + Blinn-Phong `shininess`), `MotionBlurPass` (effect 17, per-pixel directional motion blur from `Output3D::Velocity`), `MsdfTextEffect` (effect 18), and custom `CanvasShaderPass` (`Fragment2D`). Executed automatically across OpenGL, Metal, Vulkan, and D3D12.
- **3D Pipeline Extensions (`shaders/mesh3d.slang`):** MikkTSpace vertex tangent normal mapping (`Mesh3D#tangents` at location 9), GPU `ProbeVolume3D` SH9 irradiance sampling (`probeVolumeImage` at binding 11), Forward+ 256-light rendering (`clusterDataImage` at binding 12), `Alpha3D::Multiply`, `Output3D::Velocity` and `Output3D::NormalRoughness`, `MorphTarget3D` / `Draw3D#morph_weights` GPU vertex-shader morph blending (`morphTargetsImage` at binding 13), box-projected cubemap `ReflectionProbe3D` GPU sampling, and `LocalShadowAtlas` quadtree packing.

### Tiled Maps and Aseprite Sprites

- **Tiled (`Garnet::Graphics::Tiled`):** Pure-Crystal parser for `.tmj` (JSON) and `.tmx` (XML) maps plus external `.tsj`/`.tsx` tilesets with zero native XML dependency. Supports CSV, base64 raw, base64+zlib, and base64+gzip layers, finite and infinite chunked maps, GID flip/diagonal flags, object/image/group layers, tile animations, tile collision objects, custom properties, direct `Tiled::Map#to_tilemap`, `Tiled::Map#drawing`, and `Tiled::Map#collision_rects`. Registers default `Content::Importer`s (`"tilemap"` for `.tmj`/`.tmx` with external tileset dependency tracking, and `"tileset"` for `.tsj`/`.tsx`).
- **Aseprite (`Garnet::Graphics::Aseprite`):** Pure-Crystal parser for both native binary `.ase`/`.aseprite` files (RGBA, Grayscale, and Indexed palettes, raw/compressed/linked cels, group visibility, blend modes, frame tags, 9-patch/pivot slices, and user data, with `Document#frame_image` and `Document#to_atlas`) and Aseprite JSON sprite-sheet exports (`SpriteSheet.from_json` in array or hash layout with `tag_frames` and `sample`). Registers default `Content::Importer` (`"spritesheet"` for `.ase`/`.aseprite` with frame-0 `GTHB` thumbnails).
