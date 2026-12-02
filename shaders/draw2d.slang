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
        float4 tap = premultiply(sampleImage(sampleUV), premultiplied());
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

// g[29].x selects the image effect: 1 color matrix (g[30] to g[34]),
// 2 one-direction Gaussian blur, 3 blend over the backdrop, 4 displacement
// of the backdrop, 5 tonemap, 6 antialias, 7 bloom threshold, 8 bloom add,
// 9 depth of field, 10 color LUT, 11 vignette.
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
