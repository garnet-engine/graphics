// The 2D draw pipeline shared by every renderer. `draw2dFragment` draws
// textured meshes with an optional per-vertex light/dark tint, coverage masks
// and gradient and image pattern paints. Each 2D image effect has its own
// fragment stage (blend-mode compositing, displacement, color matrix, blur,
// tonemap, antialias, bloom, color LUT, vignette, and the fused color grade);
// the 3D post resolves are
// in `draw2d_post.slang`. Every fragment stage pairs with `draw2dVertex` and
// shares the bindings of `garnet.draw2d`, so a renderer builds one pipeline
// per fragment stage over one layout. A present pair copies a finished frame
// to a drawable.
//
// Each fragment stage reads its own parameter block, a uniform struct bound
// at binding 4 beside the shared `Draw2D` block: the draw path its gradient
// and pattern paint (`Draw2DPaint`), each effect its settings
// (`ToneMapParams` and so on). Every block shares that one slot, so the
// pipeline layout stays the same while each stage uploads a block of its own
// size; `Graphics::Draw2DUniforms` packs them. An effect's stage applies the
// mask, tints and output encoding as `draw2dFragment` does. Effect draws
// have no gradient or pattern paint.

import garnet.draw2d;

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

// The draw path's paint. A gradient: `gradient` = (kind (0 none, 1 linear,
// 2 radial, 3 two-circle), spread (0 pad, 1 repeat, 2 reflect), stop count,
// interpolation (0 premultiplied, 1 straight, 2 sRGB)); `geometry` (linear:
// start and end points; radial: centre and radius; two-circle: end centre,
// end radius and start radius); `gradientRows`, the inverse paint transform
// rows, with the two-circle start centre in their w; sixteen straight
// `stops` colours and their `offsets`, four to a vector. An image pattern:
// `pattern` = (tile size, x and y address modes (0 clamp, 1 repeat,
// 2 mirror, 3 decal)); `patternRows`, the inverse transform rows;
// `patternSource` = (source size, trim); `patternTexture` = (texture size,
// pattern on, filter (1 linear)).
public struct Draw2DPaint {
    public float4 gradient;
    public float4 geometry;
    public float4 gradientRows[2];
    public float4 stops[16];
    public float4 offsets[4];
    public float4 pattern;
    public float4 patternRows[2];
    public float4 patternSource;
    public float4 patternTexture;
};

[[vk::binding(4, 0)]] ConstantBuffer<Draw2DPaint> paint;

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

float4 gradientColor(float2 local) {
    float2 q = float2(dot(paint.gradientRows[0].xyz, float3(local, 1.0)), dot(paint.gradientRows[1].xyz, float3(local, 1.0)));
    float2 v = paint.geometry.zw - paint.geometry.xy;
    float t = paint.gradient.x == 1.0 ? dot(q - paint.geometry.xy, v) / dot(v, v) : length(q - paint.geometry.xy) / paint.geometry.z;
    if (paint.gradient.x == 3.0) {
        float2 origin = float2(paint.gradientRows[0].w, paint.gradientRows[1].w);
        float2 delta = paint.geometry.xy - origin;
        float2 p = q - origin;
        float r = paint.geometry.w;
        float dr = paint.geometry.z - r;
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
    if (paint.gradient.y == 1.0) t = t - floor(t);
    if (paint.gradient.y == 2.0) {
        t = t - 2.0 * floor(t / 2.0);
        t = 1.0 - abs(t - 1.0);
    }
    int count = int(paint.gradient.z);
    float4 previous = gradientStop(paint.stops[0], paint.gradient.w);
    float start = paint.offsets[0].x;
    if (t < start) return gradientOutput(previous, paint.gradient.w);
    for (int i = 1; i < 16; i++) {
        if (i >= count) break;
        float end = paint.offsets[i / 4][i % 4];
        float4 nextColor = gradientStop(paint.stops[i], paint.gradient.w);
        if (t < end) return gradientOutput(lerp(previous, nextColor, (t - start) / (end - start)), paint.gradient.w);
        previous = nextColor;
        start = end;
    }
    return gradientOutput(previous, paint.gradient.w);
}

float patternAddress(float index, float size, float mode) {
    if (mode == 1.0) return index - size * floor(index / size);
    if (mode == 2.0) {
        float r = index - 2.0 * size * floor(index / (2.0 * size));
        return r < size ? r : 2.0 * size - 1.0 - r;
    }
    return clamp(index, 0.0, size - 1.0);
}

float4 patternTap(float2 index) {
    float2 size = paint.patternSource.xy;
    if ((paint.pattern.z == 3.0 && (index.x < 0.0 || index.x >= size.x)) ||
        (paint.pattern.w == 3.0 && (index.y < 0.0 || index.y >= size.y))) return float4(0.0);
    index = float2(patternAddress(index.x, size.x, paint.pattern.z), patternAddress(index.y, size.y, paint.pattern.w));
    index -= paint.patternSource.zw;
    float2 packedSize = draw.region.zw * paint.patternTexture.xy;
    float2 contentSize = rotated() ? packedSize.yx : packedSize;
    if (any(index < float2(0.0)) || any(index >= contentSize)) return float4(0.0);
    if (rotated()) index = float2(packedSize.x - 1.0 - index.y, index.x);
    index += draw.region.xy * paint.patternTexture.xy;
    if (draw.sources.x != 0.0) index.y = paint.patternTexture.y - 1.0 - index.y;
    return premultiply(image.Load(int3(int2(round(index)), 0)), premultiplied());
}

float4 patternColor(float2 local) {
    float2 q = float2(dot(paint.patternRows[0].xyz, float3(local, 1.0)), dot(paint.patternRows[1].xyz, float3(local, 1.0)));
    q = q / paint.pattern.xy * paint.patternSource.xy;
    if (paint.patternTexture.w == 0.0) return patternTap(floor(q));
    float2 base = floor(q - 0.5);
    float2 f = q - 0.5 - base;
    return lerp(lerp(patternTap(base), patternTap(base + float2(1.0, 0.0)), f.x),
                lerp(patternTap(base + float2(0.0, 1.0)), patternTap(base + float2(1.0, 1.0)), f.x), f.y);
}

// The draw path: an image, pattern or gradient paint, then the mask and tints.
[shader("fragment")]
float4 draw2dFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    if (paint.patternTexture.z != 0.0) c = patternColor(input.paintcoord);
    if (paint.gradient.x != 0.0) c *= gradientColor(input.paintcoord);
    return finishDraw(c, input);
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

// The backdrop blend mode: 1 to 11 separable, 12 hue to 15 luminosity,
// 16 plus-lighter.
public struct BlendParams {
    public float mode;
};

[[vk::binding(4, 0)]] ConstantBuffer<BlendParams> blend;

// Composites the image over the backdrop bound as the mask.
[shader("fragment")]
float4 blendFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float4 b = premultiply(sampleMask(input.texcoord), maskPremultiplied());
    return finishDraw(blendColors(c, b, blend.mode), input);
}

// The UV offsets by which a fully red and a fully green map texel move the
// backdrop.
public struct DisplacementParams {
    public float2 red;
    public float2 green;
};

[[vk::binding(4, 0)]] ConstantBuffer<DisplacementParams> displacement;

// Shifts the backdrop bound as the mask by the image's red and green
// channels.
[shader("fragment")]
float4 displacementFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float2 uv = input.texcoord;
    float4 b = premultiply(sampleMask(uv), maskPremultiplied());
    if (c.a <= 0.0) return finishDraw(b, input);
    float2 offset = 2.0 * c.rg / c.a - 1.0;
    float2 at = uv + offset.x * displacement.red + offset.y * displacement.green;
    float4 shifted = premultiply(sampleMask(at), maskPremultiplied());
    return finishDraw(lerp(b, shifted, c.a), input);
}

// A row-major 4x5 matrix, its twenty coefficients four to a vector: each
// output channel's red, green, blue and alpha weights, then its offset.
public struct ColorMatrixParams {
    public float4 coefficients[5];
};

[[vk::binding(4, 0)]] ConstantBuffer<ColorMatrixParams> colorMatrix;

// The color matrix on straight RGBA.
[shader("fragment")]
float4 colorMatrixFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float4 straight = float4(c.a > 0.0 ? c.rgb / c.a : float3(0.0), c.a);
    float4 result = float4(0.0);
    for (int row = 0; row < 4; row++) {
        for (int column = 0; column < 5; column++) {
            int index = row * 5 + column;
            result[row] += colorMatrix.coefficients[index / 4][index % 4] * (column == 4 ? 1.0 : straight[column]);
        }
    }
    result = clamp(result, 0.0, 1.0);
    return finishDraw(float4(result.rgb * result.a, result.a), input);
}

// One axis of a Gaussian blur: its standard deviation in taps, 1 for
// horizontal, and the distance between taps in texture coordinates along
// that axis (0 for one texel of the image). A spacing of one output texel
// while drawing into a target half the image's size downsamples as it
// blurs: each linear-filtered tap lands between four texels and averages
// them, which is exactly a 2x2 downsample followed by the blur.
public struct BlurParams {
    public float sigma;
    public float horizontal;
    public float spacing;
};

[[vk::binding(4, 0)]] ConstantBuffer<BlurParams> blur;

// A one-direction Gaussian blur.
[shader("fragment")]
float4 blurFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float2 uv = input.texcoord;
    if (blur.sigma > 0.0) {
        float sigma = blur.sigma;
        int radius = int(ceil(3.0 * sigma));
        float2 size = float2(imageSize(image));
        bool horizontal = blur.horizontal == 1.0;
        float step = blur.spacing > 0.0 ? blur.spacing : (horizontal ? 1.0 / size.x : 1.0 / size.y);
        float2 direction = horizontal ? float2(step, 0.0) : float2(0.0, step);
        float4 result = float4(0.0);
        float total = 0.0;
        for (int i = -radius; i <= radius; i++) {
            float weight = exp(-0.5 * (float(i) / sigma) * (float(i) / sigma));
            float2 at = uv + direction * float(i);
            total += weight;
            if (at.x < 0.0 || at.y < 0.0 || at.x > 1.0 || at.y > 1.0) continue;
            result += premultiply(sampleImageTop(at), premultiplied()) * weight;
        }
        c = result / total;
    }
    return finishDraw(c, input);
}

// Exposure, then a curve: 0 Reinhard, 1 filmic, 2 ACES, 3 AgX.
public struct ToneMapParams {
    public float exposure;
    public float curve;
};

[[vk::binding(4, 0)]] ConstantBuffer<ToneMapParams> toneMap;

// Troy Sobotka's AgX (Benjamin Wrensch polynomial approximation) returning
// linear SDR [0, 1] so `finishDraw` / sRGB render targets encode once.
float3 agxToneMap(float3 exposed) {
    float3 v = float3(
        dot(exposed, float3(0.842479062253094, 0.0784335999999992, 0.0792237451477643)),
        dot(exposed, float3(0.0423282422610123, 0.878468636469772, 0.0791661274605434)),
        dot(exposed, float3(0.0423756549057051, 0.0784336, 0.879142973793104))
    );
    v = clamp(log2(max(v, float3(1e-10))), -12.47393, 4.026069);
    v = (v + 12.47393) / 16.5;
    float3 x2 = v * v;
    float3 x4 = x2 * x2;
    v = 15.5 * x4 * x2
      - 40.14 * x4 * v
      + 31.96 * x4
      - 6.868 * x2 * v
      + 0.4298 * x2
      + 0.1191 * v
      - 0.00232;
    float3 srgb = float3(
        dot(v, float3(1.19687900512017, -0.0980208811401368, -0.0990297440797205)),
        dot(v, float3(-0.0528968517574562, 1.15190312990417, -0.0989611768448433)),
        dot(v, float3(-0.0529716355144438, -0.0980434501171241, 1.15107367264116))
    );
    return pow(clamp(srgb, 0.0, 1.0), float3(2.2));
}

// Maps exposed straight HDR color to SDR along *curve*.
float3 toneMapCurve(float3 exposed, float curve) {
    float3 mapped;
    if (curve > 2.5) {
        mapped = agxToneMap(exposed);
    } else if (curve > 1.5) {
        mapped = clamp((exposed * (2.51 * exposed + 0.03)) / (exposed * (2.43 * exposed + 0.59) + 0.14), 0.0, 1.0);
    } else if (curve > 0.5) {
        float luma = dot(exposed, float3(0.2126, 0.7152, 0.0722));
        float mappedLuma = luma / (1.0 + luma * 0.55);
        mapped = clamp(exposed * (mappedLuma / max(luma, 1e-5)), 0.0, 1.0);
    } else {
        mapped = 1.0 - 1.0 / (1.0 + exposed);
    }
    return mapped;
}

// Maps HDR to SDR.
[shader("fragment")]
float4 toneMapFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    if (c.a <= 0.0) return finishDraw(float4(0.0), input);
    float3 exposed = max(c.rgb / c.a, float3(0.0)) * toneMap.exposure;
    return finishDraw(float4(c.a * toneMapCurve(exposed, toneMap.curve), c.a), input);
}

// Antialiasing, which has no parameter block: a fast approximate pass (after Lottes' FXAA) blending along each
// edge's direction, found from the luma of the corners.
[shader("fragment")]
float4 antialiasFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float2 uv = input.texcoord;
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
    return finishDraw((lb < low || lb > high) ? a : b, input);
}

// The luminance threshold, the width of its soft knee, and 1 to
// downsample while thresholding (drawing into a smaller target).
public struct BloomThresholdParams {
    public float threshold;
    public float knee;
    public float downsample;
};

[[vk::binding(4, 0)]] ConstantBuffer<BloomThresholdParams> bloomThreshold;

// The part of premultiplied *c* above the threshold.
float4 bloomBright(float4 c) {
    float3 straight = c.a > 0.0 ? max(c.rgb / c.a, float3(0.0)) : float3(0.0);
    float luma = dot(straight, float3(0.2126, 0.7152, 0.0722));
    float threshold = bloomThreshold.threshold;
    float knee = bloomThreshold.knee;
    float soft = clamp(luma - threshold + knee, 0.0, 2.0 * knee);
    soft = knee > 0.0 ? (soft * soft) / (4.0 * knee + 1e-5) : 0.0;
    float contribution = max(soft, luma - threshold);
    float scale = luma > 1e-5 ? contribution / luma : 0.0;
    return float4(straight * scale * c.a, c.a);
}

// Texel *at* of the image (rows top-down), clamped to its edges.
float4 imageTexel(int2 at, int2 size) {
    int2 clamped = clamp(at, int2(0), size - 1);
    if (draw.sources.x != 0.0) clamped.y = size.y - 1 - clamped.y;
    return premultiply(image.Load(int3(clamped, 0)), premultiplied());
}

// Keeps the light above the threshold. Downsampling, it thresholds the
// four texels a linear sample at this pixel reads and blends them with the
// sample's weights, so it equals thresholding at full size and then
// downsampling with linear filtering, in one pass and without the
// full-size target.
[shader("fragment")]
float4 bloomThresholdFragment(Varyings input) : SV_Target {
    if (bloomThreshold.downsample > 0.5) {
        int2 size = int2(imageSize(image));
        float2 position = input.texcoord * float2(size) - 0.5;
        float2 base = floor(position);
        float2 f = position - base;
        int2 at = int2(base);
        float4 top = lerp(bloomBright(imageTexel(at, size)), bloomBright(imageTexel(at + int2(1, 0), size)), f.x);
        float4 bottom = lerp(bloomBright(imageTexel(at + int2(0, 1), size)), bloomBright(imageTexel(at + int2(1, 1), size)), f.x);
        return finishDraw(lerp(top, bottom, f.y), input);
    }
    return finishDraw(bloomBright(effectInput(input)), input);
}

// How much of the bloom to add.
public struct BloomCompositeParams {
    public float intensity;
};

[[vk::binding(4, 0)]] ConstantBuffer<BloomCompositeParams> bloomComposite;

// *c* with the bloom bound as the mask added, scaled by *intensity*.
float4 addBloom(float4 c, float2 uv, float intensity) {
    float4 b = premultiply(sampleMask(uv), maskPremultiplied());
    float3 added = max(b.rgb, float3(0.0)) * intensity;
    float peak = clamp(max(added.r, max(added.g, added.b)), 0.0, 1.0);
    return float4(c.rgb + added, max(c.a, peak));
}

// Adds the bloom bound as the mask.
[shader("fragment")]
float4 bloomCompositeFragment(Varyings input) : SV_Target {
    return finishDraw(addBloom(effectInput(input), input.texcoord, bloomComposite.intensity), input);
}

// The strip LUT's size N (N slices of N by N), how much of the graded color
// to use, and 1 when lookups are sRGB-encoded.
public struct ColorLutParams {
    public float size;
    public float intensity;
    public float srgbInput;
};

[[vk::binding(4, 0)]] ConstantBuffer<ColorLutParams> colorLut;

// *straight* (in 0 to 1) graded through the strip LUT of *size* bound as
// the mask, mixed in by *intensity*; *srgb* looks up sRGB-encoded colors.
float3 lutGrade(float3 straight, float size, float intensity, float srgb) {
    float3 coord = srgb > 0.5 ? encodeColor(straight) : straight;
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
    return lerp(straight, graded, intensity);
}

// Grades through the strip LUT bound as the mask.
[shader("fragment")]
float4 colorLutFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    float intensity = colorLut.intensity;
    if (intensity <= 0.0 || c.a <= 0.0) return finishDraw(c, input);
    float3 straight = clamp(c.rgb / c.a, 0.0, 1.0);
    return finishDraw(float4(lutGrade(straight, colorLut.size, intensity, colorLut.srgbInput) * c.a, c.a), input);
}

// The color the edges darken toward, by how much, how soft the falloff is
// and its roundness (the horizontal aspect).
public struct VignetteParams {
    public float3 color;
    public float intensity;
    public float smoothness;
    public float roundness;
};

[[vk::binding(4, 0)]] ConstantBuffer<VignetteParams> vignette;

// *straight* darkened toward *color* at *uv*'s distance from the centre.
float3 vignetteMix(float3 straight, float2 uv, float3 color, float intensity, float smoothness, float roundness) {
    float2 p = (uv - 0.5) * 2.0;
    p.x *= roundness;
    float vig = smoothstep(1.0 - smoothness, 1.45, length(p)) * intensity;
    return lerp(straight, color, clamp(vig, 0.0, 1.0));
}

// Darkens the frame's edges.
[shader("fragment")]
float4 vignetteFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    if (c.a <= 0.0) return finishDraw(c, input);
    float3 straight = c.rgb / c.a;
    float3 mixed = vignetteMix(straight, input.texcoord, vignette.color, vignette.intensity, vignette.smoothness, vignette.roundness);
    return finishDraw(float4(mixed * c.a, c.a), input);
}

// Tone mapping, a color LUT and a vignette in one pass, in that order: the
// pass planner fuses a chain's run of them. `toneMap` is 1 to tone map
// first (by `exposure` and `curve`, as `ToneMapParams`); a zero
// `lutIntensity` skips the LUT bound as the mask, and a zero
// `vignetteIntensity` the vignette (their other fields as
// `ColorLutParams` and `VignetteParams`). A positive `bloomIntensity`
// first adds the bloom bound as the mask, as `bloomCompositeFragment`
// does: the planner fuses a bloom's composite into the grade after it
// when the grade has no LUT.
public struct ColorGradeParams {
    public float toneMap;
    public float exposure;
    public float curve;
    public float lutIntensity;
    public float lutSize;
    public float lutSrgbInput;
    public float vignetteIntensity;
    public float vignetteSmoothness;
    public float3 vignetteColor;
    public float vignetteRoundness;
    public float bloomIntensity;
};

[[vk::binding(4, 0)]] ConstantBuffer<ColorGradeParams> colorGrade;

// The fused color grade: each step works on straight color, so it matches
// running the steps' own stages in turn up to their intermediate targets'
// rounding.
[shader("fragment")]
float4 colorGradeFragment(Varyings input) : SV_Target {
    float4 c = effectInput(input);
    if (colorGrade.bloomIntensity > 0.0) c = addBloom(c, input.texcoord, colorGrade.bloomIntensity);
    bool toneMapped = colorGrade.toneMap > 0.5;
    if (c.a <= 0.0) return finishDraw(toneMapped ? float4(0.0) : c, input);
    float3 straight = c.rgb / c.a;
    if (toneMapped) straight = toneMapCurve(max(straight, float3(0.0)) * colorGrade.exposure, colorGrade.curve);
    if (colorGrade.lutIntensity > 0.0) {
        straight = lutGrade(clamp(straight, 0.0, 1.0), colorGrade.lutSize, colorGrade.lutIntensity, colorGrade.lutSrgbInput);
    }
    if (colorGrade.vignetteIntensity > 0.0) {
        straight = vignetteMix(straight, input.texcoord, colorGrade.vignetteColor, colorGrade.vignetteIntensity,
                               colorGrade.vignetteSmoothness, colorGrade.vignetteRoundness);
    }
    return finishDraw(float4(straight * c.a, c.a), input);
}

public struct MsdfTextParams {
    public float pxRange;
    public float mode;
    public float outlineWidth;
    public float shadowSoftness;
    public float4 outlineColor;
    public float4 shadowColor;
    public float2 shadowOffset;
    public float2 atlasSize;
};

[[vk::binding(4, 0)]] ConstantBuffer<MsdfTextParams> msdfText;

float msdfMedian(float r, float g, float b) {
    return max(min(r, g), min(max(r, g), b));
}

float msdfScreenPxRange(float2 uv) {
    float2 unitRange = float2(msdfText.pxRange) / max(msdfText.atlasSize, float2(1.0));
    float2 screenTexSize = float2(1.0) / max(fwidth(uv), float2(1e-6));
    return max(0.5 * dot(unitRange, screenTexSize), 1.0);
}

// Resolution-independent MSDF / SDF / MTSDF glyph rendering with optional
// crisp outlines and soft drop shadows in one draw call.
[shader("fragment")]
float4 msdfTextFragment(Varyings input) : SV_Target {
    float4 s = sampleImage(input.texcoord);
    float sd = (msdfText.mode > 0.5 && msdfText.mode < 1.5) ? s.a : msdfMedian(s.r, s.g, s.b);
    float screenPxRange = msdfScreenPxRange(input.texcoord);
    float fillAlpha = clamp((sd - 0.5) * screenPxRange + 0.5, 0.0, 1.0);
    float4 outColor = float4(draw.tint.rgb * draw.tint.a, draw.tint.a) * fillAlpha;

    if (msdfText.outlineWidth > 0.0 && msdfText.outlineColor.a > 0.0) {
        float outerSd = msdfText.mode > 1.5 ? s.a : sd;
        float outlineEdge = clamp(0.5 - msdfText.outlineWidth, 0.0, 0.5);
        float outlineAlpha = clamp((outerSd - outlineEdge) * screenPxRange + 0.5, 0.0, 1.0);
        float4 outlinePremul = float4(msdfText.outlineColor.rgb * msdfText.outlineColor.a, msdfText.outlineColor.a) * outlineAlpha;
        outColor = outColor + outlinePremul * (1.0 - outColor.a);
    }

    if (msdfText.shadowColor.a > 0.0) {
        float2 shadowUv = input.texcoord - msdfText.shadowOffset;
        float4 ss = sampleImage(shadowUv);
        float shadowSd = msdfText.mode > 0.5 ? ss.a : msdfMedian(ss.r, ss.g, ss.b);
        float blurScale = max(1.0, msdfText.shadowSoftness * screenPxRange);
        float shadowAlpha = clamp((shadowSd - 0.5) * (screenPxRange / blurScale) + 0.5, 0.0, 1.0);
        float4 shadowPremul = float4(msdfText.shadowColor.rgb * msdfText.shadowColor.a, msdfText.shadowColor.a) * shadowAlpha;
        outColor = outColor + shadowPremul * (1.0 - outColor.a);
    }

    float coverage = draw.flags.z != 0.0 ? maskCoverage(input.maskcoord) : 1.0;
    outColor.rgb = outColor.rgb * input.lightColor.rgb + (outColor.a - outColor.rgb) * input.darkColor;
    outColor *= input.lightColor.a * coverage;
    if (draw.sources.w != 0.0 && outColor.a > 0.0) {
        outColor.rgb = encodeColor(clamp(outColor.rgb / outColor.a, 0.0, 1.0)) * outColor.a;
    }
    return outColor;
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
