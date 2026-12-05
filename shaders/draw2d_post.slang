// The post resolves of the 2D pipeline, one fragment stage each: depth of
// field, screen-space reflections, temporal antialiasing, the spatial
// upscaler and 2D dynamic lighting. They read a rendered frame as the image
// and a second input (depth, history or normal map) as the mask, pair with
// `draw2dVertex` and share the bindings of `garnet.draw2d`, so a renderer
// draws them with the same pipeline layout as `draw2dFragment`.
//
// Each stage reads its own parameter block at binding 4, the slot every 2D
// stage's block shares (see `draw2d.slang`), then applies the mask, tints
// and output encoding as `draw2dFragment` does. Loops sample with
// `SampleLevel`: an implicit-gradient Sample inside a loop makes fxc unroll
// it.

import garnet.draw2d;

// The linear view depth stored (packed in RGB) at uv of the depth image
// bound as the mask.
float effectDepth(float2 uv, int2 size, float nearPlane, float farPlane, bool orthographic) {
    float raw = rawDepthAt(uv, size);
    return orthographic ? (nearPlane + raw * (farPlane - nearPlane))
                        : (nearPlane * farPlane) / max(farPlane - raw * (farPlane - nearPlane), 1e-6);
}

float circleOfConfusion(float depth, float focusDistance, float focusRange, float nearRadius, float farRadius) {
    float delta = depth - focusDistance;
    float t = clamp(abs(delta) / focusRange, 0.0, 1.0);
    float m = t * t * (3.0 - 2.0 * t);
    return delta < 0.0 ? -m * nearRadius : m * farRadius;
}

// The focus distance and the range over which focus falls off, the depth
// image's near and far planes, the largest blur radius (in pixels) in front
// of and behind the focus, and 1 for an orthographic projection.
public struct DepthOfFieldParams {
    public float focusDistance;
    public float focusRange;
    public float near;
    public float far;
    public float nearRadius;
    public float farRadius;
    public float orthographic;
};

[[vk::binding(4, 0)]] ConstantBuffer<DepthOfFieldParams> depthOfFieldParams;

// Depth of field: a 32-tap golden-angle gather that keeps sharp foreground
// edges over a blurred background and spreads blurred foreground over sharp
// backgrounds. The mask holds the scene depth.
float4 depthOfField(float4 c, float2 uv) {
    float focusDist = depthOfFieldParams.focusDistance;
    float focusRange = depthOfFieldParams.focusRange;
    float nearP = depthOfFieldParams.near;
    float farP = depthOfFieldParams.far;
    float nearRad = depthOfFieldParams.nearRadius;
    float farRad = depthOfFieldParams.farRadius;
    bool ortho = depthOfFieldParams.orthographic > 0.5;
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

[shader("fragment")]
float4 depthOfFieldFragment(Varyings input) : SV_Target {
    return finishDraw(depthOfField(effectInput(input), input.texcoord), input);
}

float4x4 columns4(float4 c0, float4 c1, float4 c2, float4 c3) {
    return transpose(float4x4(c0, c1, c2, c3));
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

// The camera's view-projection matrix (each column four floats) and its
// inverse, its position, and the march: at most `maxSteps` steps of
// `stepSize` up to `maxDistance`, a hit within `thickness` of the depth,
// the roughness cutoff, the reflection's intensity and its screen-edge fade.
public struct SSRParams {
    public float4 viewProjection[4];
    public float4 inverseViewProjection[4];
    public float3 eye;
    public float maxSteps;
    public float stepSize;
    public float maxDistance;
    public float thickness;
    public float roughnessCutoff;
    public float intensity;
    public float edgeFade;
    public float useAux;
};

[[vk::binding(4, 0)]] ConstantBuffer<SSRParams> ssr;

// Screen-space reflections: marches reflected rays against the 24-bit
// encoded depth buffer bound as `maskImage` and blends hit radiance from
// `image` with Schlick Fresnel, optional smooth normal/roughness from `auxImage`,
// roughness attenuation, distance fade, and screen-edge fade.
float4 ssrResolve(float4 c, float2 uv) {
    float intensity = ssr.intensity;
    if (intensity <= 0.0 || c.a <= 0.0) return c;
    int2 dSize = int2(imageSize(maskImage));
    float dC = rawDepthAt(uv, dSize);
    if (dC >= 0.9999) return c;

    float4x4 vp = columns4(ssr.viewProjection[0], ssr.viewProjection[1], ssr.viewProjection[2], ssr.viewProjection[3]);
    float4x4 invVP = columns4(ssr.inverseViewProjection[0], ssr.inverseViewProjection[1], ssr.inverseViewProjection[2], ssr.inverseViewProjection[3]);
    float3 eye = ssr.eye;
    float3 worldPos = ssrWorld(dC, uv, invVP);
    float3 normal = ssrNormal(uv, dC, worldPos, eye, dSize, invVP);
    float roughW = 1.0;
    if (ssr.useAux > 0.5) {
        float4 aux = sampleAux(uv);
        float roughness = clamp(aux.a, 0.0, 1.0);
        float cutoff = max(ssr.roughnessCutoff, 1e-4);
        if (roughness >= cutoff) return c;
        roughW = clamp(1.0 - roughness / cutoff, 0.0, 1.0);
        float3 auxN = aux.rgb * 2.0 - 1.0;
        if (dot(auxN, auxN) > 1e-6) normal = normalize(auxN);
    }
    float3 viewDir = normalize(worldPos - eye);
    float3 reflDir = reflect(viewDir, normal);

    int maxSteps = clamp(int(ssr.maxSteps + 0.5), 1, 64);
    float maxDist = ssr.maxDistance;
    float stepLen = min(ssr.stepSize, maxDist / float(maxSteps));
    float thickness = ssr.thickness;
    float edgeFade = max(ssr.edgeFade, 1e-4);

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
    float weight = clamp(edgeW * distW * fresnel * roughW * intensity, 0.0, 1.0);
    float4 reflSample = premultiply(sampleImage(hitUV), premultiplied());
    float3 reflRGB = reflSample.a > 0.0 ? reflSample.rgb / reflSample.a : float3(0.0);
    float3 baseRGB = c.rgb / c.a;
    return float4(lerp(baseRGB, reflRGB, weight) * c.a, c.a);
}

[shader("fragment")]
float4 ssrFragment(Varyings input) : SV_Target {
    return finishDraw(ssrResolve(effectInput(input), input.texcoord), input);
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

// How much of the current frame to keep, the variance clamp's width, the
// sharpening amount and the frame's UV motion since the history.
public struct TAAParams {
    public float blendFactor;
    public float varianceGamma;
    public float sharpening;
    public float useVelocity;
    public float2 motion;
};

[[vk::binding(4, 0)]] ConstantBuffer<TAAParams> taa;

// Temporal antialiasing: blends `image` (current frame) with `maskImage`
// (previous history) after 3x3 YCoCg variance neighborhood clamping and
// optional 5-tap Contrast Adaptive Sharpening.
float4 taaResolve(float4 c, float2 uv) {
    float blend = clamp(taa.blendFactor, 0.01, 1.0);
    float gamma = max(taa.varianceGamma, 0.25);
    float sharp = clamp(taa.sharpening, 0.0, 1.0);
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

    float2 vel = taa.useVelocity > 0.5 ? sampleAux(uv).rg : taa.motion;
    float2 prevUV = uv - vel;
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

[shader("fragment")]
float4 taaFragment(Varyings input) : SV_Target {
    return finishDraw(taaResolve(effectInput(input), input.texcoord), input);
}

// The sharpening amount and the mode: 0 bilinear, otherwise edge-directed.
public struct UpscaleParams {
    public float sharpness;
    public float mode;
};

[[vk::binding(4, 0)]] ConstantBuffer<UpscaleParams> upscale;

// Spatial upscaler: FSR1-inspired edge-directed Lanczos upscaling (EASU)
// with anti-ringing neighborhood clamp + Robust Contrast Adaptive
// Sharpening (RCAS).
float4 upscaleResolve(float4 c, float2 uv) {
    float sharpness = clamp(upscale.sharpness, 0.0, 1.0);
    float mode = upscale.mode;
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

[shader("fragment")]
float4 upscaleFragment(Varyings input) : SV_Target {
    return finishDraw(upscaleResolve(effectInput(input), input.texcoord), input);
}

// The number of lights (up to 8), the viewport size, 1 when a normal map
// is bound as the mask, the ambient color, occluder segment count (up to 64),
// material parameters (hasSpecularMap, normalScale, shininess, shadowSoftness),
// and per light: `lightPlacement` (position, radius, height), `lightColor`
// (color, intensity), `lightShape` (direction, inner cone cosine, and the kind:
// below -1.5 directional, above 1.5 point, otherwise a spot whose outer cone
// cosine it is), `lightFlags` (x = castsShadows), plus up to 64 `occluders`
// packed as (ax, ay, bx, by) in pixel coordinates.
public struct Lighting2DParams {
    public float lightCount;
    public float2 viewport;
    public float normalMap;
    public float3 ambient;
    public float occluderCount;
    public float4 lightPlacement[8];
    public float4 lightColor[8];
    public float4 lightShape[8];
    public float4 materialParams;
    public float4 lightFlags[8];
    public float4 occluders[64];
};

[[vk::binding(4, 0)]] ConstantBuffer<Lighting2DParams> lighting2d;

// Exact 2D segment-segment intersection test matching `Occluder2D.segments_intersect?`.
bool occluderBlocksRay(float2 origin, float2 target, float2 segA, float2 segB) {
    float2 ab = target - origin;
    float2 cd = segB - segA;
    float denom = ab.x * cd.y - ab.y * cd.x;
    if (abs(denom) < 1e-5) return false;
    float2 ac = segA - origin;
    float t = (ac.x * cd.y - ac.y * cd.x) / denom;
    float u = (ac.x * ab.y - ac.y * ab.x) / denom;
    return t > 1e-4 && t < 1.0 - 1e-4 && u >= 0.0 && u <= 1.0;
}

float rayVisibility(float2 lightPos, float2 pixelPos, int occCount) {
    for (int k = 0; k < 64; k++) {
        if (k >= occCount) break;
        float4 seg = lighting2d.occluders[k];
        if (occluderBlocksRay(lightPos, pixelPos, seg.xy, seg.zw)) return 0.0;
    }
    return 1.0;
}

float shadowVisibility(float2 lightPos, float2 pixelPos, int occCount, float softness) {
    if (occCount <= 0) return 1.0;
    if (softness <= 0.0) return rayVisibility(lightPos, pixelPos, occCount);
    float2 delta = pixelPos - lightPos;
    float len = length(delta);
    if (len < 1e-4) return 1.0;
    float2 perp = float2(-delta.y, delta.x) * (softness / len);
    float vis = 0.0;
    vis += rayVisibility(lightPos - perp, pixelPos, occCount);
    vis += rayVisibility(lightPos - perp * 0.5, pixelPos, occCount);
    vis += rayVisibility(lightPos, pixelPos, occCount);
    vis += rayVisibility(lightPos + perp * 0.5, pixelPos, occCount);
    vis += rayVisibility(lightPos + perp, pixelPos, occCount);
    return vis * 0.2;
}

// 2D dynamic lighting: shades 2D color buffer `image` with ambient plus up
// to 8 point/spot/directional `Light2D` sources, optional tangent-space
// normal map (`maskImage`), optional specular map (`auxImage`), and analytic
// GPU 2D shadow casting against up to 64 `Occluder2D` segments.
float4 lighting2dResolve(float4 c, float2 uv) {
    if (c.a <= 0.0) return c;
    int count = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
    int occCount = clamp(int(lighting2d.occluderCount + 0.5), 0, 64);
    float2 worldPos = float2(uv.x * lighting2d.viewport.x, uv.y * lighting2d.viewport.y);
    float3 normal = float3(0.0, 0.0, 1.0);
    if (lighting2d.normalMap > 0.5) {
        float3 enc = sampleMask(uv).rgb * 2.0 - 1.0;
        float nScale = lighting2d.materialParams.y;
        normal = normalize(float3(enc.x * nScale, enc.y * nScale, max(enc.z, 0.05)));
    }
    bool hasSpec = lighting2d.materialParams.x > 0.5;
    float3 specMask = hasSpec ? sampleAux(uv).rgb : float3(0.0);
    float shininess = max(lighting2d.materialParams.z, 1.0);
    float shadowSoftness = max(lighting2d.materialParams.w, 0.0);

    float3 accum = lighting2d.ambient;
    float3 specAccum = float3(0.0);
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float4 p0 = lighting2d.lightPlacement[i];
        float4 p1 = lighting2d.lightColor[i];
        float4 p2 = lighting2d.lightShape[i];
        float castsShadows = lighting2d.lightFlags[i].x;
        // p2.w: < -1.5 => directional; >= -1.5 && <= 1.5 => spot (p2.w = outerCos); > 1.5 => point
        if (p2.w < -1.5) {
            float3 dir3 = normalize(float3(-p2.x, -p2.y, max(p0.w, 0.01)));
            float ndl = max(dot(normal, dir3), 0.0);
            accum += p1.rgb * (p1.w * ndl);
            if (hasSpec && ndl > 0.0) {
                float3 halfVec = normalize(dir3 + float3(0.0, 0.0, 1.0));
                float spec = pow(max(dot(normal, halfVec), 0.0), shininess);
                specAccum += p1.rgb * specMask * (p1.w * spec);
            }
        } else {
            float2 delta = p0.xy - worldPos;
            float dist = length(delta);
            if (dist >= p0.z) continue;
            float vis = castsShadows > 0.5 ? shadowVisibility(p0.xy, worldPos, occCount, shadowSoftness) : 1.0;
            if (vis <= 0.0) continue;
            float atten = 1.0 - dist / max(p0.z, 1e-4);
            atten *= atten * vis;
            if (p2.w <= 1.5 && dist > 1e-4) {
                float2 toPixel = (worldPos - p0.xy) / dist;
                float cosAng = dot(toPixel, normalize(p2.xy));
                float spotT = clamp((cosAng - p2.w) / max(p2.z - p2.w, 1e-4), 0.0, 1.0);
                atten *= spotT * spotT * (3.0 - 2.0 * spotT);
            }
            float3 dir3 = normalize(float3(delta.x, delta.y, max(p0.w, 0.01)));
            float ndl = max(dot(normal, dir3), 0.0);
            accum += p1.rgb * (p1.w * atten * ndl);
            if (hasSpec && ndl > 0.0) {
                float3 halfVec = normalize(dir3 + float3(0.0, 0.0, 1.0));
                float spec = pow(max(dot(normal, halfVec), 0.0), shininess);
                specAccum += p1.rgb * specMask * (p1.w * atten * spec);
            }
        }
    }
    float3 straight = c.rgb / c.a;
    return float4((straight * accum + specAccum) * c.a, c.a);
}

[shader("fragment")]
float4 lighting2dFragment(Varyings input) : SV_Target {
    return finishDraw(lighting2dResolve(effectInput(input), input.texcoord), input);
}

public struct MotionBlurParams {
    public float intensity;
    public float maxRadiusPx;
    public float samples;
    public float reserved;
};

[[vk::binding(4, 0)]] ConstantBuffer<MotionBlurParams> motionBlur;

// Per-pixel directional motion blur reading UV velocity from `maskImage`
// (`Output3D::Velocity`).
float4 motionBlurResolve(float4 c, float2 uv) {
    float intensity = motionBlur.intensity;
    if (intensity <= 0.0 || c.a <= 0.0) return c;
    float2 vel = sampleMask(uv).rg * intensity;
    float2 size = float2(imageSize(image));
    float2 pxVel = vel * size;
    float lenPx = length(pxVel);
    if (lenPx <= 0.25) return c;
    float clampedPx = min(lenPx, motionBlur.maxRadiusPx);
    float2 clampedVel = vel * (clampedPx / lenPx);
    int taps = clamp(int(motionBlur.samples + 0.5), 2, 32);
    float4 accum = float4(0.0);
    for (int i = 0; i < 32; i++) {
        if (i >= taps) break;
        float t = (float(i) / float(taps - 1)) - 0.5;
        float2 suv = clamp(uv + clampedVel * t, float2(0.0), float2(1.0));
        accum += premultiply(sampleImageTop(suv), premultiplied());
    }
    return accum / float(taps);
}

[shader("fragment")]
float4 motionBlurFragment(Varyings input) : SV_Target {
    return finishDraw(motionBlurResolve(effectInput(input), input.texcoord), input);
}
