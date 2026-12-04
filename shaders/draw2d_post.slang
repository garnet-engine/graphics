// The post resolves of the 2D pipeline, one fragment stage each: depth of
// field, screen-space reflections, temporal antialiasing, the spatial
// upscaler and 2D dynamic lighting. They read a rendered frame as the image
// and a second input (depth, history or normal map) as the mask, pair with
// `draw2dVertex` and share the bindings of `garnet.draw2d`, so a renderer
// draws them with the same pipeline layout as `draw2dFragment`.
//
// Each stage reads its parameters from `Draw2D.g` (documented per stage;
// `g[29].x` holds the effect's number, which the stages ignore), then applies
// the mask, tints and output encoding as `draw2dFragment` does. Loops sample
// with `SampleLevel`: an implicit-gradient Sample inside a loop makes fxc
// unroll it.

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

// Depth of field (effect 9): a 32-tap golden-angle gather that keeps sharp
// foreground edges over a blurred background and spreads blurred foreground
// over sharp backgrounds. The mask holds the scene depth.
// g[29] = (9, focusDistance, focusRange, near),
// g[30] = (far, nearRadius, farRadius, orthographic).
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

// Screen-space reflections (effect 12): marches reflected rays against the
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

// Temporal antialiasing (effect 13): blends `image` (current frame) with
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

[shader("fragment")]
float4 taaFragment(Varyings input) : SV_Target {
    return finishDraw(taaResolve(effectInput(input), input.texcoord), input);
}

// Spatial upscaler (effect 14): FSR1-inspired edge-directed Lanczos upscaling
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

[shader("fragment")]
float4 upscaleFragment(Varyings input) : SV_Target {
    return finishDraw(upscaleResolve(effectInput(input), input.texcoord), input);
}

// 2D dynamic lighting (effect 15): shades 2D color buffer `image` with ambient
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

[shader("fragment")]
float4 lighting2dFragment(Varyings input) : SV_Target {
    return finishDraw(lighting2dResolve(effectInput(input), input.texcoord), input);
}
