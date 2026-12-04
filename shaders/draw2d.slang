// The 2D draw pipeline shared by every renderer: textured meshes with an
// optional per-vertex light/dark tint, coverage masks, gradient and image
// pattern paints, blend-mode compositing and the 2D image effects (color
// matrix, blur, tonemap, antialias, bloom, depth of field, color LUT,
// vignette). A present pair copies a finished frame to a drawable.
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL texture units and uniform-block bindings equal these):
//   0 image, 1 mask or effect backdrop, 2 Draw2D, 3 vertex tint.
//
// Colors are premultiplied in the shader whatever the source images hold;
// the `flags` and `sources` fields say how to read each image.

struct Draw2D {
    float4x4 transform;
    // xy: the image region's origin, zw: its size, both in [0, 1].
    float4 region;
    // Straight-alpha tint.
    float4 tint;
    // x: region is rotated, y: image is premultiplied, z: mask mode (0 none,
    // 1 alpha, 2 luminance, 3 inverted alpha, 4 inverted luminance,
    // 5 perceptual luminance, 6 inverted perceptual), w: mask is premultiplied.
    float4 flags;
    // x: image rows run bottom-up, y: mask rows run bottom-up, z: a vertex
    // tint is bound, w: encode the output to sRGB (screens without
    // GL_FRAMEBUFFER_SRGB).
    float4 sources;
    // x: multiplies clip-space y (-1 when framebuffer rows run downwards
    // in NDC, as on Vulkan), y: 1 maps clip depth from [-w, w] to [0, w].
    float4 target;
    // Paint parameters: gradient (0 to 23), pattern (24 to 28) and image
    // effect (29 to 34).
    float4 g[35];
};

[[vk::binding(0, 0)]] Sampler2D image;
[[vk::binding(1, 0)]] Sampler2D maskImage;
[[vk::binding(2, 0)]] ConstantBuffer<Draw2D> draw;
[[vk::binding(3, 0)]] Sampler2D vertexTint;

struct VertexInput {
    [[vk::location(0)]] float2 position : POSITION;
    [[vk::location(1)]] float2 uv : TEXCOORD0;
};

struct Varyings {
    float4 position : SV_Position;
    [[vk::location(0)]] float2 texcoord : TEXCOORD0;
    [[vk::location(1)]] float2 maskcoord : TEXCOORD1;
    [[vk::location(2)]] float2 paintcoord : TEXCOORD2;
    [[vk::location(3)]] float4 lightColor : COLOR0;
    [[vk::location(4)]] float3 darkColor : COLOR1;
};

float4 g(int index) {
    return draw.g[index];
}

bool rotated() {
    return draw.flags.x != 0.0;
}

bool premultiplied() {
    return draw.flags.y != 0.0;
}

bool maskPremultiplied() {
    return draw.flags.w != 0.0;
}

// Reads at uv (rows top-down) from *image*, whichever way its rows run.
float4 sampleImage(float2 uv) {
    return image.Sample(draw.sources.x != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv);
}

// Like `sampleImage`, at the top mip level. Gathers that sample inside a
// loop use it: an implicit-gradient Sample in a loop makes fxc unroll the
// loop, and the 32-tap depth-of-field gather unrolled to over half the
// pixel shader. Past about 5000 instruction slots WARP, Direct3D 12's
// software rasterizer, returns scrambled colours for every draw2d draw.
float4 sampleImageTop(float2 uv) {
    return image.SampleLevel(draw.sources.x != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv, 0.0);
}

float2 maskUV(float2 uv) {
    return draw.sources.y != 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

float4 sampleMask(float2 uv) {
    return maskImage.Sample(maskUV(uv));
}

float4 premultiply(float4 c, bool already) {
    if (!already) c.rgb *= c.a;
    return c;
}

uint2 imageSize(Sampler2D source) {
    uint width, height;
    source.GetDimensions(width, height);
    return uint2(width, height);
}

[shader("vertex")]
Varyings draw2dVertex(VertexInput input, uint id : SV_VulkanVertexID) {
    Varyings output;
    output.lightColor = float4(1.0);
    output.darkColor = float3(0.0);
    if (draw.sources.z != 0.0) {
        // Light colors fill the top half of the tint image, dark the bottom.
        int2 size = int2(imageSize(vertexTint));
        int rows = max(size.y / 2, 1);
        int2 at = int2(int(id) % size.x, (int(id) / size.x) % rows);
        output.lightColor = vertexTint.Load(int3(at, 0));
        output.darkColor = vertexTint.Load(int3(at + int2(0, rows), 0)).rgb;
    }
    output.maskcoord = input.uv;
    output.paintcoord = input.position;
    float2 local = rotated() ? float2(1.0 - input.uv.y, input.uv.x) : input.uv;
    output.texcoord = draw.region.xy + local * draw.region.zw;
    float4 position = mul(draw.transform, float4(input.position, 0.0, 1.0));
    position.y *= draw.target.x;
    if (draw.target.y != 0.0) position.z = (position.z + position.w) * 0.5;
    output.position = position;
    return output;
}

float gradientEncode(float c) {
    return c <= 0.0031308 ? 12.92 * c : 1.055 * pow(c, 1.0 / 2.4) - 0.055;
}

float gradientDecode(float c) {
    return c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4);
}

float3 encodeColor(float3 c) {
    return float3(gradientEncode(c.r), gradientEncode(c.g), gradientEncode(c.b));
}

float4 gradientStop(float4 c, float mode) {
    if (mode == 0.0) c.rgb *= c.a;
    if (mode == 2.0) c.rgb = encodeColor(c.rgb);
    return c;
}

float4 gradientOutput(float4 c, float mode) {
    if (mode == 2.0) c.rgb = float3(gradientDecode(c.r), gradientDecode(c.g), gradientDecode(c.b));
    if (mode != 0.0) c.rgb *= c.a;
    return c;
}

// g[0]: kind (1 linear, 2 radial, 3 two-circle), spread (0 pad, 1 repeat,
// 2 reflect), stop count, interpolation (0 premultiplied, 1 straight,
// 2 sRGB). g[1]: geometry. g[2], g[3]: the inverse transform rows, with the
// two-circle start center in their w. g[4] to g[19]: stop colors.
// g[20] to g[23]: stop offsets.
float4 gradientColor(float2 local) {
    float2 q = float2(dot(g(2).xyz, float3(local, 1.0)), dot(g(3).xyz, float3(local, 1.0)));
    float2 v = g(1).zw - g(1).xy;
    float t = g(0).x == 1.0 ? dot(q - g(1).xy, v) / dot(v, v) : length(q - g(1).xy) / g(1).z;
    if (g(0).x == 3.0) {
        float2 origin = float2(g(2).w, g(3).w);
        float2 delta = g(1).xy - origin;
        float2 p = q - origin;
        float r = g(1).w;
        float dr = g(1).z - r;
        float scale = max(max(length(delta), length(p)), max(r, abs(dr)));
        delta /= scale;
        p /= scale;
        r /= scale;
        dr /= scale;
        float a = dot(delta, delta) - dr * dr;
        float b = -2.0 * (dot(p, delta) + r * dr);
        float c0 = dot(p, p) - r * r;
        if (abs(a) < 0.000001) {
            if (abs(b) < 0.000001) {
                if (abs(c0) > 0.000001) return float4(0.0);
                t = 0.0;
            } else {
                t = -c0 / b;
            }
            if (r + t * dr < 0.0) return float4(0.0);
        } else {
            float d = b * b - 4.0 * a * c0;
            if (d < 0.0) return float4(0.0);
            float root = -0.5 * (b + (b >= 0.0 ? sqrt(d) : -sqrt(d)));
            float t0 = root / a;
            float t1 = root == 0.0 ? t0 : c0 / root;
            bool valid0 = r + t0 * dr >= 0.0;
            bool valid1 = r + t1 * dr >= 0.0;
            if (!valid0 && !valid1) return float4(0.0);
            t = valid0 && valid1 ? max(t0, t1) : (valid0 ? t0 : t1);
        }
    }
    if (g(0).y == 1.0) t = t - floor(t);
    if (g(0).y == 2.0) {
        t = t - 2.0 * floor(t / 2.0);
        t = 1.0 - abs(t - 1.0);
    }
    int count = int(g(0).z);
    float4 previous = gradientStop(g(4), g(0).w);
    float start = g(20).x;
    if (t < start) return gradientOutput(previous, g(0).w);
    for (int i = 1; i < 16; i++) {
        if (i >= count) break;
        float end = g(20 + i / 4)[i % 4];
        float4 nextColor = gradientStop(g(4 + i), g(0).w);
        if (t < end) return gradientOutput(lerp(previous, nextColor, (t - start) / (end - start)), g(0).w);
        previous = nextColor;
        start = end;
    }
    return gradientOutput(previous, g(0).w);
}

float patternAddress(float index, float size, float mode) {
    if (mode == 1.0) return index - size * floor(index / size);
    if (mode == 2.0) {
        float r = index - 2.0 * size * floor(index / (2.0 * size));
        return r < size ? r : 2.0 * size - 1.0 - r;
    }
    return clamp(index, 0.0, size - 1.0);
}

// g[24]: tile size, x and y address modes (0 clamp, 1 repeat, 2 mirror,
// 3 decal). g[25], g[26]: the inverse transform rows. g[27]: the source
// size and trim. g[28]: the texture size, pattern on, filter (1 linear).
float4 patternTap(float2 index) {
    float2 size = g(27).xy;
    if ((g(24).z == 3.0 && (index.x < 0.0 || index.x >= size.x)) ||
        (g(24).w == 3.0 && (index.y < 0.0 || index.y >= size.y))) return float4(0.0);
    index = float2(patternAddress(index.x, size.x, g(24).z), patternAddress(index.y, size.y, g(24).w));
    index -= g(27).zw;
    float2 packedSize = draw.region.zw * g(28).xy;
    float2 contentSize = rotated() ? packedSize.yx : packedSize;
    if (any(index < float2(0.0)) || any(index >= contentSize)) return float4(0.0);
    if (rotated()) index = float2(packedSize.x - 1.0 - index.y, index.x);
    index += draw.region.xy * g(28).xy;
    if (draw.sources.x != 0.0) index.y = g(28).y - 1.0 - index.y;
    return premultiply(image.Load(int3(int2(round(index)), 0)), premultiplied());
}

float4 patternColor(float2 local) {
    float2 q = float2(dot(g(25).xyz, float3(local, 1.0)), dot(g(26).xyz, float3(local, 1.0)));
    q = q / g(24).xy * g(27).xy;
    if (g(28).w == 0.0) return patternTap(floor(q));
    float2 base = floor(q - 0.5);
    float2 f = q - 0.5 - base;
    return lerp(lerp(patternTap(base), patternTap(base + float2(1.0, 0.0)), f.x),
                lerp(patternTap(base + float2(0.0, 1.0)), patternTap(base + float2(1.0, 1.0)), f.x), f.y);
}

float blendChannel(float b, float s, float mode) {
    if (mode == 1.0) return b * s;
    if (mode == 2.0) return b + s - b * s;
    if (mode == 3.0) return b <= 0.5 ? 2.0 * b * s : 1.0 - 2.0 * (1.0 - b) * (1.0 - s);
    if (mode == 4.0) return min(b, s);
    if (mode == 5.0) return max(b, s);
    if (mode == 6.0) return b == 0.0 ? 0.0 : (s == 1.0 ? 1.0 : min(1.0, b / (1.0 - s)));
    if (mode == 7.0) return b == 1.0 ? 1.0 : (s == 0.0 ? 0.0 : 1.0 - min(1.0, (1.0 - b) / s));
    if (mode == 8.0) return s <= 0.5 ? 2.0 * b * s : 1.0 - 2.0 * (1.0 - b) * (1.0 - s);
    if (mode == 9.0) {
        float d = b <= 0.25 ? ((16.0 * b - 12.0) * b + 4.0) * b : sqrt(b);
        return s <= 0.5 ? b - (1.0 - 2.0 * s) * b * (1.0 - b) : b + (2.0 * s - 1.0) * (d - b);
    }
    if (mode == 10.0) return abs(b - s);
    if (mode == 11.0) return b + s - 2.0 * b * s;
    return s;
}

float blendLum(float3 c) {
    return dot(c, float3(0.3, 0.59, 0.11));
}

float blendSat(float3 c) {
    return max(c.r, max(c.g, c.b)) - min(c.r, min(c.g, c.b));
}

float3 blendSetLum(float3 c, float l) {
    c += l - blendLum(c);
    float n = min(c.r, min(c.g, c.b));
    float x = max(c.r, max(c.g, c.b));
    if (n < 0.0) c = l + (c - l) * l / (l - n);
    if (x > 1.0) c = l + (c - l) * (1.0 - l) / (x - l);
    return c;
}

float3 blendSetSat(float3 c, float s) {
    float n = min(c.r, min(c.g, c.b));
    float d = blendSat(c);
    return d > 0.0 ? (c - n) * s / d : float3(0.0);
}

// Composites premultiplied *source* over *backdrop* with a separable
// (1 to 11), non-separable (12 hue to 15 luminosity) or plus-lighter (16)
// blend mode.
float4 blendColors(float4 source, float4 backdrop, float mode) {
    if (mode == 16.0) return min(source + backdrop, float4(1.0));
    float3 s = source.a > 0.0 ? clamp(source.rgb / source.a, 0.0, 1.0) : float3(0.0);
    float3 b = backdrop.a > 0.0 ? clamp(backdrop.rgb / backdrop.a, 0.0, 1.0) : float3(0.0);
    float3 blended = float3(blendChannel(b.r, s.r, mode), blendChannel(b.g, s.g, mode), blendChannel(b.b, s.b, mode));
    if (mode == 12.0) blended = blendSetLum(blendSetSat(s, blendSat(b)), blendLum(b));
    if (mode == 13.0) blended = blendSetLum(blendSetSat(b, blendSat(s)), blendLum(b));
    if (mode == 14.0) blended = blendSetLum(s, blendLum(b));
    if (mode == 15.0) blended = blendSetLum(b, blendLum(s));
    return float4((1.0 - source.a) * backdrop.rgb + (1.0 - backdrop.a) * source.rgb + source.a * backdrop.a * blended,
                  source.a + backdrop.a * (1.0 - source.a));
}

// The linear view depth stored (packed in RGB) at uv of the depth image
// bound as the mask.
float effectDepth(float2 uv, int2 size, float nearPlane, float farPlane, bool orthographic) {
    int2 at = clamp(int2(floor(maskUV(uv) * float2(size))), int2(0), size - 1);
    float3 encoded = maskImage.Load(int3(at, 0)).rgb;
    float raw = dot(encoded, float3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
    return orthographic ? (nearPlane + raw * (farPlane - nearPlane))
                        : (nearPlane * farPlane) / max(farPlane - raw * (farPlane - nearPlane), 1e-6);
}

float circleOfConfusion(float depth, float focusDistance, float focusRange, float nearRadius, float farRadius) {
    float delta = depth - focusDistance;
    float t = clamp(abs(delta) / focusRange, 0.0, 1.0);
    float m = t * t * (3.0 - 2.0 * t);
    return delta < 0.0 ? -m * nearRadius : m * farRadius;
}

// Depth of field: a 32-tap golden-angle gather that keeps sharp foreground
// edges over a blurred background and spreads blurred foreground over
// sharp backgrounds. The mask holds the scene depth.
float4 depthOfField(float4 c, float2 uv) {
    float focusDist = g(29).y;
    float focusRange = g(29).z;
    float nearP = g(29).w;
    float farP = g(30).x;
    float nearRad = g(30).y;
    float farRad = g(30).z;
    bool ortho = g(30).w > 0.5;
    float2 texSize = float2(imageSize(image));
    int2 dSize = int2(imageSize(maskImage));
    float centerDepth = effectDepth(uv, dSize, nearP, farP, ortho);
    float centerCoC = circleOfConfusion(centerDepth, focusDist, focusRange, nearRad, farRad);
    float centerRadius = abs(centerCoC);
    float gatherRadius = max(centerRadius, nearRad);
    if (gatherRadius < 0.25) return c;
    float4 bgColor = c;
    float bgWeight = 1.0;
    float4 fgColor = float4(0.0);
    float fgWeight = 0.0;
    float fgCoverage = 0.0;
    float depthEps = max(0.01 * centerDepth, 0.001);
    for (int i = 0; i < 32; i++) {
        float dist = sqrt((float(i) + 0.5) / 32.0) * gatherRadius;
        float angle = float(i) * 2.39996323;
        float2 sampleUV = clamp(uv + float2(cos(angle), sin(angle)) * (dist / texSize), float2(0.0), float2(1.0));
        float sampleDepth = effectDepth(sampleUV, dSize, nearP, farP, ortho);
        float sampleCoC = circleOfConfusion(sampleDepth, focusDist, focusRange, nearRad, farRad);
        float sampleRadius = abs(sampleCoC);
        float4 tap = premultiply(sampleImageTop(sampleUV), premultiplied());
        if (sampleDepth < centerDepth - depthEps) {
            if (sampleCoC < 0.0) {
                float fw = smoothstep(dist - 0.5, dist + 0.5, sampleRadius);
                if (fw > 0.0) {
                    float norm = (gatherRadius * gatherRadius) / max(sampleRadius * sampleRadius, 1.0);
                    fgColor += tap * fw;
                    fgWeight += fw;
                    fgCoverage += fw * norm / 32.0;
                }
            } else {
                float w = smoothstep(dist - 0.5, dist + 0.5, sampleRadius);
                bgColor += tap * w;
                bgWeight += w;
            }
        } else {
            float effective = min(sampleRadius, centerRadius);
            float w = smoothstep(dist - 0.5, dist + 0.5, effective);
            bgColor += tap * w;
            bgWeight += w;
        }
    }
    float4 bg = bgColor / bgWeight;
    if (fgWeight > 0.0) return lerp(bg, fgColor / fgWeight, clamp(fgCoverage, 0.0, 1.0));
    return bg;
}

// Antialias: a fast approximate pass (after Lottes' FXAA) blending along
// each edge's direction, found from the luma of the corners.
float4 antialias(float4 c, float2 uv) {
    float2 px = 1.0 / float2(imageSize(image));
    float3 weights = float3(0.299, 0.587, 0.114);
    float nw = dot(sampleImage(uv + float2(-1.0, -1.0) * px).rgb, weights);
    float ne = dot(sampleImage(uv + float2(1.0, -1.0) * px).rgb, weights);
    float sw = dot(sampleImage(uv + float2(-1.0, 1.0) * px).rgb, weights);
    float se = dot(sampleImage(uv + float2(1.0, 1.0) * px).rgb, weights);
    float m = dot(c.rgb, weights);
    float low = min(m, min(min(nw, ne), min(sw, se)));
    float high = max(m, max(max(nw, ne), max(sw, se)));
    float2 dir = float2(-((nw + ne) - (sw + se)), (nw + sw) - (ne + se));
    float reduce = max((nw + ne + sw + se) * (0.25 * 0.125), 1.0 / 128.0);
    float scale = 1.0 / (min(abs(dir.x), abs(dir.y)) + reduce);
    dir = clamp(dir * scale, float2(-8.0), float2(8.0)) * px;
    float4 a = 0.5 * (sampleImage(uv + dir * (1.0 / 3.0 - 0.5)) + sampleImage(uv + dir * (2.0 / 3.0 - 0.5)));
    float4 b = a * 0.5 + 0.25 * (sampleImage(uv - dir * 0.5) + sampleImage(uv + dir * 0.5));
    float lb = dot(b.rgb, weights);
    return (lb < low || lb > high) ? a : b;
}

float4x4 columns4(float4 c0, float4 c1, float4 c2, float4 c3) {
    return transpose(float4x4(c0, c1, c2, c3));
}

float rawDepthAt(float2 uv, int2 size) {
    int2 at = clamp(int2(floor(maskUV(uv) * float2(size))), int2(0), size - 1);
    float3 encoded = maskImage.Load(int3(at, 0)).rgb;
    return dot(encoded, float3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
}

float3 ssrWorld(float depth, float2 uv, float4x4 invVP) {
    float2 ndc = float2(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0);
    float4 world = mul(invVP, float4(ndc, depth, 1.0));
    return world.xyz / max(abs(world.w), 1e-6) * (world.w < 0.0 ? -1.0 : 1.0);
}

float3 ssrNormal(float2 uv, float dC, float3 pos, float3 eye, int2 dSize, float4x4 invVP) {
    float2 px = 1.0 / float2(dSize);
    float dL = rawDepthAt(uv - float2(px.x, 0.0), dSize);
    float dR = rawDepthAt(uv + float2(px.x, 0.0), dSize);
    float dU = rawDepthAt(uv - float2(0.0, px.y), dSize);
    float dD = rawDepthAt(uv + float2(0.0, px.y), dSize);
    float3 pL = ssrWorld(dL, uv - float2(px.x, 0.0), invVP);
    float3 pR = ssrWorld(dR, uv + float2(px.x, 0.0), invVP);
    float3 pU = ssrWorld(dU, uv - float2(0.0, px.y), invVP);
    float3 pD = ssrWorld(dD, uv + float2(0.0, px.y), invVP);
    float3 dx = abs(dR - dC) < abs(dL - dC) ? (pR - pos) : (pos - pL);
    float3 dy = abs(dD - dC) < abs(dU - dC) ? (pD - pos) : (pos - pU);
    float3 n = cross(dy, dx);
    float len2 = dot(n, n);
    if (len2 <= 1e-12) return normalize(eye - pos);
    n *= rsqrt(len2);
    if (dot(n, eye - pos) < 0.0) n = -n;
    return n;
}

// Screen-Space Reflections (effect 12): marches reflected rays against the
// 24-bit encoded depth buffer bound as `maskImage` and blends hit radiance
// from `image` with Schlick Fresnel, distance fade, and screen-edge fade.
// g[1..4] = viewProjection, g[5..8] = inverseViewProjection, g[9] = eye.
// g[29] = (12, maxSteps, stepSize, maxDistance), g[30] = (thickness, roughnessCutoff, intensity, edgeFade).
float4 ssrResolve(float4 c, float2 uv) {
    float intensity = g(30).z;
    if (intensity <= 0.0 || c.a <= 0.0) return c;
    int2 dSize = int2(imageSize(maskImage));
    float dC = rawDepthAt(uv, dSize);
    if (dC >= 0.9999) return c;

    float4x4 vp = columns4(g(1), g(2), g(3), g(4));
    float4x4 invVP = columns4(g(5), g(6), g(7), g(8));
    float3 eye = g(9).xyz;
    float3 worldPos = ssrWorld(dC, uv, invVP);
    float3 normal = ssrNormal(uv, dC, worldPos, eye, dSize, invVP);
    float3 viewDir = normalize(worldPos - eye);
    float3 reflDir = reflect(viewDir, normal);

    int maxSteps = clamp(int(g(29).y + 0.5), 1, 64);
    float maxDist = g(29).w;
    float stepLen = min(g(29).z, maxDist / float(maxSteps));
    float thickness = g(30).x;
    float edgeFade = max(g(30).w, 1e-4);

    float3 rayOrigin = worldPos + normal * max(stepLen * 0.25, 0.02);
    float2 hitUV = float2(0.0);
    float hitDist = 0.0;
    bool hit = false;

    for (int i = 1; i <= 64; i++) {
        if (i > maxSteps) break;
        float dist = float(i) * stepLen;
        if (dist > maxDist) break;
        float3 samplePos = rayOrigin + reflDir * dist;
        float4 clip = mul(vp, float4(samplePos, 1.0));
        if (clip.w <= 1e-5) break;
        float3 ndc = clip.xyz / clip.w;
        float2 suv = float2(ndc.x * 0.5 + 0.5, 0.5 - ndc.y * 0.5);
        if (suv.x < 0.0 || suv.x > 1.0 || suv.y < 0.0 || suv.y > 1.0 || ndc.z < 0.0 || ndc.z > 1.0) break;
        float sceneD = rawDepthAt(suv, dSize);
        if (sceneD >= 0.9999) continue;
        float diff = ndc.z - sceneD;
        if (diff >= 0.0 && diff <= thickness) {
            hitUV = suv;
            hitDist = dist;
            hit = true;
            break;
        }
    }

    if (!hit) return c;
    float edge = min(min(hitUV.x, 1.0 - hitUV.x), min(hitUV.y, 1.0 - hitUV.y));
    float edgeW = clamp(edge / edgeFade, 0.0, 1.0);
    float distW = clamp(1.0 - hitDist / maxDist, 0.0, 1.0);
    float ndv = clamp(dot(normal, -viewDir), 0.0, 1.0);
    float fresnel = 0.04 + 0.96 * pow(1.0 - ndv, 4.0);
    float weight = clamp(edgeW * distW * fresnel * intensity, 0.0, 1.0);
    float4 reflSample = premultiply(sampleImage(hitUV), premultiplied());
    float3 reflRGB = reflSample.a > 0.0 ? reflSample.rgb / reflSample.a : float3(0.0);
    float3 baseRGB = c.rgb / c.a;
    return float4(lerp(baseRGB, reflRGB, weight) * c.a, c.a);
}

float3 rgbToYCoCg(float3 rgb) {
    float y = 0.25 * rgb.r + 0.5 * rgb.g + 0.25 * rgb.b;
    float co = 0.5 * rgb.r - 0.5 * rgb.b;
    float cg = -0.25 * rgb.r + 0.5 * rgb.g - 0.25 * rgb.b;
    return float3(y, co, cg);
}

float3 yCoCgToRgb(float3 ycc) {
    float t = ycc.x - ycc.z;
    return max(float3(t + ycc.y, ycc.x + ycc.z, t - ycc.y), float3(0.0));
}

// Temporal Anti-Aliasing (effect 13): blends `image` (current frame) with
// `maskImage` (previous history) after 3x3 YCoCg variance neighborhood clamping
// and optional 5-tap Contrast Adaptive Sharpening.
// g[29] = (13, blendFactor, varianceGamma, sharpening), g[30] = (motionU, motionV, 0, 0).
float4 taaResolve(float4 c, float2 uv) {
    float blend = clamp(g(29).y, 0.01, 1.0);
    float gamma = max(g(29).z, 0.25);
    float sharp = clamp(g(29).w, 0.0, 1.0);
    float2 px = 1.0 / float2(imageSize(image));

    float3 m1 = float3(0.0);
    float3 m2 = float3(0.0);
    float3 cN = float3(0.0);
    float3 cS = float3(0.0);
    float3 cE = float3(0.0);
    float3 cW = float3(0.0);
    float3 cC = c.a > 0.0 ? c.rgb / c.a : float3(0.0);

    for (int dy = -1; dy <= 1; dy++) {
        for (int dx = -1; dx <= 1; dx++) {
            float4 tap = premultiply(sampleImage(clamp(uv + float2(float(dx), float(dy)) * px, float2(0.0), float2(1.0))), premultiplied());
            float3 rgb = tap.a > 0.0 ? tap.rgb / tap.a : float3(0.0);
            if (dx == 0 && dy == -1) cN = rgb;
            if (dx == 0 && dy == 1) cS = rgb;
            if (dx == 1 && dy == 0) cE = rgb;
            if (dx == -1 && dy == 0) cW = rgb;
            float3 ycc = rgbToYCoCg(rgb);
            m1 += ycc;
            m2 += ycc * ycc;
        }
    }
    m1 /= 9.0;
    m2 /= 9.0;
    float3 sigma = sqrt(max(m2 - m1 * m1, float3(0.0)));
    float3 boxMin = m1 - gamma * sigma;
    float3 boxMax = m1 + gamma * sigma;

    float2 prevUV = uv - g(30).xy;
    float3 resolved = cC;
    if (prevUV.x >= 0.0 && prevUV.x <= 1.0 && prevUV.y >= 0.0 && prevUV.y <= 1.0) {
        float4 hist = premultiply(sampleMask(prevUV), maskPremultiplied());
        if (hist.a > 0.0) {
            float3 histRGB = hist.rgb / hist.a;
            float3 clamped = yCoCgToRgb(clamp(rgbToYCoCg(histRGB), boxMin, boxMax));
            resolved = lerp(clamped, cC, blend);
        }
    }
    if (sharp > 0.0) {
        float3 minN = min(cC, min(min(cN, cS), min(cE, cW)));
        float3 maxN = max(cC, max(max(cN, cS), max(cE, cW)));
        float3 avgN = 0.25 * (cN + cS + cE + cW);
        float3 sharpened = clamp(resolved + (resolved - avgN) * (sharp * 1.25), minN, maxN);
        resolved = sharpened;
    }
    return float4(resolved * c.a, c.a);
}

// Spatial Upscaler (effect 14): FSR1-inspired edge-directed Lanczos upscaling
// (EASU) with anti-ringing neighborhood clamp + Robust Contrast Adaptive
// Sharpening (RCAS). g[29] = (14, sharpness, mode, 0).
float4 upscaleResolve(float4 c, float2 uv) {
    float sharpness = clamp(g(29).y, 0.0, 1.0);
    float mode = g(29).z;
    if (mode < 0.5) return c; // Bilinear hardware sample

    float2 srcSize = float2(imageSize(image));
    float2 px = 1.0 / srcSize;
    float2 fpos = uv * srcSize - 0.5;
    float2 base = floor(fpos);
    float2 f = fpos - base;

    float4 s00 = premultiply(sampleImage(clamp((base + float2(0.5, 0.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 s10 = premultiply(sampleImage(clamp((base + float2(1.5, 0.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 s01 = premultiply(sampleImage(clamp((base + float2(0.5, 1.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 s11 = premultiply(sampleImage(clamp((base + float2(1.5, 1.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 sN  = premultiply(sampleImage(clamp((base + float2(0.5, -0.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 sS  = premultiply(sampleImage(clamp((base + float2(0.5, 2.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 sW  = premultiply(sampleImage(clamp((base + float2(-0.5, 0.5)) * px, float2(0.0), float2(1.0))), premultiplied());
    float4 sE  = premultiply(sampleImage(clamp((base + float2(2.5, 0.5)) * px, float2(0.0), float2(1.0))), premultiplied());

    // Local edge direction from luma gradient
    float3 lumaW = float3(0.299, 0.587, 0.114);
    float gx = abs(dot(s10.rgb - sW.rgb, lumaW)) + abs(dot(sE.rgb - s00.rgb, lumaW));
    float gy = abs(dot(s01.rgb - sN.rgb, lumaW)) + abs(dot(sS.rgb - s00.rgb, lumaW));
    float aniso = clamp((abs(gx - gy)) / max(gx + gy, 1e-4), 0.0, 1.0);
    float2 dir = gx > gy ? float2(0.0, 1.0) : float2(1.0, 0.0);

    // Cubic Hermite edge-weighted interpolation with min/max anti-ringing
    float2 s = f * f * (3.0 - 2.0 * f);
    float4 interp = lerp(lerp(s00, s10, s.x), lerp(s01, s11, s.x), s.y);
    float4 lo = min(min(s00, s10), min(s01, s11));
    float4 hi = max(max(s00, s10), max(s01, s11));
    float4 edgeBlur = 0.5 * (
        premultiply(sampleImage(clamp(uv - dir * px * 0.5, float2(0.0), float2(1.0))), premultiplied()) +
        premultiply(sampleImage(clamp(uv + dir * px * 0.5, float2(0.0), float2(1.0))), premultiplied())
    );
    float4 result = clamp(lerp(interp, edgeBlur, aniso * 0.25), lo, hi);

    // RCAS contrast adaptive sharpening
    if (sharpness > 0.0) {
        float3 avg = 0.25 * (sN.rgb + sS.rgb + sW.rgb + sE.rgb);
        float3 sharpened = clamp(result.rgb + (result.rgb - avg) * (sharpness * 0.85), lo.rgb, hi.rgb);
        result.rgb = sharpened;
    }
    return result;
}

// 2D Dynamic Lighting (effect 15): shades 2D color buffer `image` with ambient
// plus up to 8 point/spot/directional `Light2D` sources packed in g[1..24],
// optionally sampling a tangent-space normal map bound as `maskImage`.
// g[29] = (15, lightCount, viewportWidth, hasNormalMap)
// g[30] = (ambient.rgb, viewportHeight)
// Per light i (0..7) at base = 1 + i * 3:
//   g[base+0] = (posX, posY, radius, height)
//   g[base+1] = (colorR, colorG, colorB, intensity)
//   g[base+2] = (dirX, dirY, innerCos, kind_packed)  where kind = floor(w), outerCos = frac or stored
float4 lighting2dResolve(float4 c, float2 uv) {
    if (c.a <= 0.0) return c;
    int count = clamp(int(g(29).y + 0.5), 0, 8);
    float2 worldPos = float2(uv.x * g(29).z, uv.y * g(30).w);
    float3 normal = float3(0.0, 0.0, 1.0);
    if (g(29).w > 0.5) {
        float3 enc = sampleMask(uv).rgb * 2.0 - 1.0;
        normal = normalize(float3(enc.x, enc.y, max(enc.z, 0.05)));
    }

    float3 accum = g(30).rgb;
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        int base = 1 + i * 3;
        float4 p0 = g(base);
        float4 p1 = g(base + 1);
        float4 p2 = g(base + 2);
        // p2.w: < -1.5 => directional; >= -1.5 && <= 1.5 => spot (p2.w = outerCos); > 1.5 => point
        if (p2.w < -1.5) {
            float3 dir3 = normalize(float3(-p2.x, -p2.y, max(p0.w, 0.01)));
            float ndl = max(dot(normal, dir3), 0.0);
            accum += p1.rgb * (p1.w * ndl);
        } else {
            float2 delta = p0.xy - worldPos;
            float dist = length(delta);
            if (dist >= p0.z) continue;
            float atten = 1.0 - dist / max(p0.z, 1e-4);
            atten *= atten;
            if (p2.w <= 1.5 && dist > 1e-4) {
                float2 toPixel = (worldPos - p0.xy) / dist;
                float cosAng = dot(toPixel, normalize(p2.xy));
                float spotT = clamp((cosAng - p2.w) / max(p2.z - p2.w, 1e-4), 0.0, 1.0);
                atten *= spotT * spotT * (3.0 - 2.0 * spotT);
            }
            float3 dir3 = normalize(float3(delta.x, delta.y, max(p0.w, 0.01)));
            float ndl = max(dot(normal, dir3), 0.0);
            accum += p1.rgb * (p1.w * atten * ndl);
        }
    }
    float3 straight = c.rgb / c.a;
    return float4(straight * accum * c.a, c.a);
}

// g[29].x selects the image effect: 1 color matrix (g[30] to g[34]),
// 2 one-direction Gaussian blur, 3 blend over the backdrop, 4 displacement
// of the backdrop, 5 tonemap, 6 antialias, 7 bloom threshold, 8 bloom add,
// 9 depth of field, 10 color LUT, 11 vignette, 12 SSR, 13 TAA, 14 upscaler,
// 15 2D dynamic lighting.
float4 effectColor(float4 c, float2 uv) {
    float effect = g(29).x;
    if (effect == 3.0 || effect == 4.0) {
        float4 b = premultiply(sampleMask(uv), maskPremultiplied());
        if (effect == 3.0) return blendColors(c, b, g(29).y);
        if (c.a <= 0.0) return b;
        float2 displacement = 2.0 * c.rg / c.a - 1.0;
        float2 at = uv + displacement.x * g(29).yz + displacement.y * float2(g(29).w, g(30).x);
        float4 shifted = premultiply(sampleMask(at), maskPremultiplied());
        return lerp(b, shifted, c.a);
    }
    if (effect == 1.0) {
        float4 straight = float4(c.a > 0.0 ? c.rgb / c.a : float3(0.0), c.a);
        float4 result = float4(0.0);
        for (int row = 0; row < 4; row++) {
            for (int column = 0; column < 5; column++) {
                int index = row * 5 + column;
                result[row] += g(30 + index / 4)[index % 4] * (column == 4 ? 1.0 : straight[column]);
            }
        }
        result = clamp(result, 0.0, 1.0);
        return float4(result.rgb * result.a, result.a);
    }
    if (effect == 2.0 && g(29).y > 0.0) {
        float sigma = g(29).y;
        int radius = int(ceil(3.0 * sigma));
        float2 size = float2(imageSize(image));
        float2 direction = g(29).z == 1.0 ? float2(1.0 / size.x, 0.0) : float2(0.0, 1.0 / size.y);
        float4 result = float4(0.0);
        float total = 0.0;
        for (int i = -radius; i <= radius; i++) {
            float weight = exp(-0.5 * (float(i) / sigma) * (float(i) / sigma));
            float2 at = uv + direction * float(i);
            total += weight;
            if (at.x < 0.0 || at.y < 0.0 || at.x > 1.0 || at.y > 1.0) continue;
            result += premultiply(sampleImage(at), premultiplied()) * weight;
        }
        return result / total;
    }
    if (effect == 5.0) {
        if (c.a <= 0.0) return float4(0.0);
        float3 exposed = max(c.rgb / c.a, float3(0.0)) * g(29).y;
        float3 mapped;
        if (g(29).z > 1.5) {
            mapped = clamp((exposed * (2.51 * exposed + 0.03)) / (exposed * (2.43 * exposed + 0.59) + 0.14), 0.0, 1.0);
        } else if (g(29).z > 0.5) {
            float luma = dot(exposed, float3(0.2126, 0.7152, 0.0722));
            float mappedLuma = luma / (1.0 + luma * 0.55);
            mapped = clamp(exposed * (mappedLuma / max(luma, 1e-5)), 0.0, 1.0);
        } else {
            mapped = 1.0 - 1.0 / (1.0 + exposed);
        }
        return float4(c.a * mapped, c.a);
    }
    if (effect == 6.0) return antialias(c, uv);
    if (effect == 7.0) {
        float3 straight = c.a > 0.0 ? max(c.rgb / c.a, float3(0.0)) : float3(0.0);
        float luma = dot(straight, float3(0.2126, 0.7152, 0.0722));
        float threshold = g(29).y;
        float knee = g(29).z;
        float soft = clamp(luma - threshold + knee, 0.0, 2.0 * knee);
        soft = knee > 0.0 ? (soft * soft) / (4.0 * knee + 1e-5) : 0.0;
        float contribution = max(soft, luma - threshold);
        float scale = luma > 1e-5 ? contribution / luma : 0.0;
        return float4(straight * scale * c.a, c.a);
    }
    if (effect == 8.0) {
        float4 b = premultiply(sampleMask(uv), maskPremultiplied());
        float3 added = max(b.rgb, float3(0.0)) * g(29).y;
        float peak = clamp(max(added.r, max(added.g, added.b)), 0.0, 1.0);
        return float4(c.rgb + added, max(c.a, peak));
    }
    if (effect == 9.0) return depthOfField(c, uv);
    if (effect == 10.0) {
        float intensity = g(29).z;
        if (intensity <= 0.0 || c.a <= 0.0) return c;
        float size = g(29).y;
        float3 straight = clamp(c.rgb / c.a, 0.0, 1.0);
        float3 coord = g(29).w > 0.5 ? encodeColor(straight) : straight;
        float maxIdx = size - 1.0;
        float blue = coord.b * maxIdx;
        float slice0 = floor(blue);
        float slice1 = min(slice0 + 1.0, maxIdx);
        float fraction = blue - slice0;
        float uBase = (0.5 + coord.r * maxIdx) / (size * size);
        float v = (0.5 + coord.g * maxIdx) / size;
        float3 tap0 = sampleMask(float2(slice0 / size + uBase, v)).rgb;
        float3 tap1 = sampleMask(float2(slice1 / size + uBase, v)).rgb;
        float3 graded = lerp(tap0, tap1, fraction);
        return float4(lerp(straight, graded, intensity) * c.a, c.a);
    }
    if (effect == 11.0) {
        if (c.a <= 0.0) return c;
        float2 p = (uv - 0.5) * 2.0;
        p.x *= g(29).w;
        float vig = smoothstep(1.0 - g(29).z, 1.45, length(p)) * g(29).y;
        float3 straight = c.rgb / c.a;
        return float4(lerp(straight, g(30).rgb, clamp(vig, 0.0, 1.0)) * c.a, c.a);
    }
    if (effect == 12.0) return ssrResolve(c, uv);
    if (effect == 13.0) return taaResolve(c, uv);
    if (effect == 14.0) return upscaleResolve(c, uv);
    if (effect == 15.0) return lighting2dResolve(c, uv);
    return c;
}

float maskCoverage(float2 uv) {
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

[shader("fragment")]
float4 draw2dFragment(Varyings input) : SV_Target {
    float4 c = premultiply(sampleImage(input.texcoord), premultiplied());
    c = effectColor(c, input.texcoord);
    if (g(28).z != 0.0) c = patternColor(input.paintcoord);
    if (g(0).x != 0.0) c *= gradientColor(input.paintcoord);
    float coverage = draw.flags.z != 0.0 ? maskCoverage(input.maskcoord) : 1.0;
    c.rgb = c.rgb * input.lightColor.rgb + (c.a - c.rgb) * input.darkColor;
    c *= input.lightColor.a;
    float4 color = coverage * c * float4(draw.tint.rgb * draw.tint.a, draw.tint.a);
    if (draw.sources.w != 0.0 && color.a > 0.0) {
        color.rgb = encodeColor(clamp(color.rgb / color.a, 0.0, 1.0)) * color.a;
    }
    return color;
}

struct PresentVaryings {
    float4 position : SV_Position;
    [[vk::location(0)]] float2 uv : TEXCOORD0;
};

// Copies a finished frame (bound as the image) onto a drawable whose rows
// run top-down, filtering when their sizes differ.
[shader("vertex")]
PresentVaryings presentVertex(uint id : SV_VulkanVertexID) {
    PresentVaryings output;
    float2 uv = float2(float((id << 1) & 2), float(id & 2));
    output.position = float4(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0, 0.0, 1.0);
    output.uv = uv;
    return output;
}

[shader("fragment")]
float4 presentFragment(PresentVaryings input) : SV_Target {
    return image.Sample(input.uv);
}
