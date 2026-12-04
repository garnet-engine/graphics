// The interface every 2D program shares: the per-draw `Draw2D` block, the
// textures bound beside it, the vertex inputs, the varyings and the helpers
// each fragment stage reads its inputs with. The draw path (`draw2dFragment`),
// the 2D image effects (`draw2d.slang`) and the post resolves
// (`draw2d_post.slang`) all import this module, pair with `draw2dVertex` and
// share one binding layout, so a renderer builds one pipeline layout for
// every 2D fragment stage.
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL texture units and uniform-block bindings equal these):
//   0 image, 1 mask or effect input (backdrop, depth, history, LUT or normal
//   map), 2 Draw2D, 3 vertex tint, 4 the fragment stage's own parameter
//   block (declared beside each stage; antialiasing has none).
//
// Colors are premultiplied in the shader whatever the source images hold;
// the `flags` and `sources` fields say how to read each image.
module draw2d;

public struct Draw2D {
    public float4x4 transform;
    // xy: the image region's origin, zw: its size, both in [0, 1].
    public float4 region;
    // Straight-alpha tint.
    public float4 tint;
    // x: region is rotated, y: image is premultiplied, z: mask mode (0 none,
    // 1 alpha, 2 luminance, 3 inverted alpha, 4 inverted luminance,
    // 5 perceptual luminance, 6 inverted perceptual), w: mask is premultiplied.
    public float4 flags;
    // x: image rows run bottom-up, y: mask rows run bottom-up, z: a vertex
    // tint is bound, w: encode the output to sRGB (screens without
    // GL_FRAMEBUFFER_SRGB).
    public float4 sources;
    // x: multiplies clip-space y (-1 when framebuffer rows run downwards
    // in NDC, as on Vulkan), y: 1 maps clip depth from [-w, w] to [0, w].
    public float4 target;
    // The parameters of every stage before each had its own block at
    // binding 4. Only `draw2d_legacy.slang` reads them; they go when it does.
    public float4 g[35];
};

[[vk::binding(0, 0)]] public Sampler2D image;
[[vk::binding(1, 0)]] public Sampler2D maskImage;
[[vk::binding(2, 0)]] public ConstantBuffer<Draw2D> draw;
[[vk::binding(3, 0)]] public Sampler2D vertexTint;

public struct VertexInput {
    [[vk::location(0)]] public float2 position : POSITION;
    [[vk::location(1)]] public float2 uv : TEXCOORD0;
};

public struct Varyings {
    public float4 position : SV_Position;
    [[vk::location(0)]] public float2 texcoord : TEXCOORD0;
    [[vk::location(1)]] public float2 maskcoord : TEXCOORD1;
    [[vk::location(2)]] public float2 paintcoord : TEXCOORD2;
    [[vk::location(3)]] public float4 lightColor : COLOR0;
    [[vk::location(4)]] public float3 darkColor : COLOR1;
};

// A legacy `g` slot (see `Draw2D.g`).
public float4 g(int index) {
    return draw.g[index];
}

public bool rotated() {
    return draw.flags.x != 0.0;
}

public bool premultiplied() {
    return draw.flags.y != 0.0;
}

public bool maskPremultiplied() {
    return draw.flags.w != 0.0;
}

// Reads at uv (rows top-down) from *image*, whichever way its rows run.
public float4 sampleImage(float2 uv) {
    return image.Sample(draw.sources.x != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv);
}

// Like `sampleImage`, at the top mip level. Gathers that sample inside a
// loop use it: an implicit-gradient Sample in a loop makes fxc unroll the
// loop. Past about 5000 instruction slots WARP, Direct3D 12's software
// rasterizer, returns scrambled colours from a pixel shader.
public float4 sampleImageTop(float2 uv) {
    return image.SampleLevel(draw.sources.x != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv, 0.0);
}

public float2 maskUV(float2 uv) {
    return draw.sources.y != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

public float4 sampleMask(float2 uv) {
    return maskImage.Sample(maskUV(uv));
}

public float4 premultiply(float4 c, bool already) {
    if (!already) c.rgb *= c.a;
    return c;
}

public uint2 imageSize(Sampler2D source) {
    uint width, height;
    source.GetDimensions(width, height);
    return uint2(width, height);
}

public float gradientEncode(float c) {
    return c <= 0.0031308 ? 12.92 * c : 1.055 * pow(c, 1.0 / 2.4) - 0.055;
}

public float gradientDecode(float c) {
    return c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4);
}

public float3 encodeColor(float3 c) {
    return float3(gradientEncode(c.r), gradientEncode(c.g), gradientEncode(c.b));
}

// The premultiplied image color an effect starts from.
public float4 effectInput(Varyings input) {
    return premultiply(sampleImage(input.texcoord), premultiplied());
}

public float maskCoverage(float2 uv) {
    float mode = draw.flags.z;
    float4 m = premultiply(sampleMask(uv), maskPremultiplied());
    float coverage = (mode == 2.0 || mode == 4.0) ? dot(m.rgb, float3(0.2126, 0.7152, 0.0722)) : m.a;
    if (mode == 5.0 || mode == 6.0) {
        float3 straight = m.a > 0.0 ? clamp(m.rgb / m.a, 0.0, 1.0) : float3(0.0);
        coverage = dot(encodeColor(straight), float3(0.2126, 0.7152, 0.0722)) * m.a;
    }
    if (mode == 3.0 || mode == 4.0 || mode == 6.0) coverage = 1.0 - coverage;
    return coverage;
}

// The end of every 2D fragment stage: the coverage mask, the light/dark
// vertex tint, the draw's tint and, where the screen needs it, sRGB encoding.
public float4 finishDraw(float4 c, Varyings input) {
    float coverage = draw.flags.z != 0.0 ? maskCoverage(input.maskcoord) : 1.0;
    c.rgb = c.rgb * input.lightColor.rgb + (c.a - c.rgb) * input.darkColor;
    c *= input.lightColor.a;
    float4 color = coverage * c * float4(draw.tint.rgb * draw.tint.a, draw.tint.a);
    if (draw.sources.w != 0.0 && color.a > 0.0) {
        color.rgb = encodeColor(clamp(color.rgb / color.a, 0.0, 1.0)) * color.a;
    }
    return color;
}

// The linear view depth stored (packed in RGB) at uv of the depth image
// bound as the mask.
public float rawDepthAt(float2 uv, int2 size) {
    int2 at = clamp(int2(floor(maskUV(uv) * float2(size))), int2(0), size - 1);
    float3 encoded = maskImage.Load(int3(at, 0)).rgb;
    return dot(encoded, float3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
}
