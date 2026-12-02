// Screen-space horizon ambient occlusion (GTAO) from a 3D frame's opaque
// depth, then a depth-aware bilateral blur that darkens the color target
// (`Graphics::SSAO3D`).
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL texture units and uniform-block bindings equal these):
//   0 opaque depth, 1 SsaoUniforms, 2 raw occlusion (blur only).
import garnet.screen;

struct SsaoUniforms {
    float4x4 inverseViewProjection;
    float4 eye;      // w: sample count
    float4 settings; // radius, intensity, bias, distance
    float4 pixel;    // xy: one pixel in [0, 1]; z: flipY
};

[[vk::binding(0, 0)]] Sampler2D depthImage;
[[vk::binding(1, 0)]] ConstantBuffer<SsaoUniforms> ssao;
[[vk::binding(2, 0)]] Sampler2D aoImage;

[shader("vertex")]
float4 ssaoVertex(uint id : SV_VulkanVertexID) : SV_Position {
    return screenTriangle(id);
}

float depthAt(float2 q) {
    return texelAt(depthImage, q);
}

float3 ssaoWorld(float depth, float2 q) {
    return screenWorld(depth, q, ssao.inverseViewProjection, ssao.pixel.xy, ssao.pixel.z);
}

float ssaoNoise(float2 q) {
    return frac(52.9829189 * frac(dot(q, float2(0.06711056, 0.00583715))));
}

// An eye-facing surface normal from the center depth and its four cardinal
// neighbors (l, r, d, u), using the closer-in-depth neighbor on each axis so
// depth discontinuities never tilt the normal.
float3 ssaoNormal(float2 q, float dC, float4 dLRDU, float3 pos) {
    float3 eye = ssao.eye.xyz;
    float3 pL = ssaoWorld(dLRDU.x, q + float2(-1.0, 0.0));
    float3 pR = ssaoWorld(dLRDU.y, q + float2(1.0, 0.0));
    float3 pD = ssaoWorld(dLRDU.z, q + float2(0.0, -1.0));
    float3 pU = ssaoWorld(dLRDU.w, q + float2(0.0, 1.0));
    float3 dx = abs(dLRDU.y - dC) < abs(dLRDU.x - dC) ? (pR - pos) : (pos - pL);
    float3 dy = abs(dLRDU.w - dC) < abs(dLRDU.z - dC) ? (pU - pos) : (pos - pD);
    float3 n = cross(dx, dy);
    float len2 = dot(n, n);
    if (len2 <= 1e-12) return normalize(eye - pos);
    n *= rsqrt(len2);
    if (dot(n, eye - pos) < 0.0) n = -n;
    return n;
}

// The world-space AO radius in screen pixels at pixel q and depth dC.
float ssaoPixelRadius(float2 q, float dC, float3 pos) {
    float3 pStep = ssaoWorld(dC, q + float2(1.0, 0.0));
    float worldPerPixel = max(length(pStep - pos), 1e-5);
    return clamp(ssao.settings.x / worldPerPixel, 2.0, 32.0);
}

// The horizon elevation of sample point sp over the center pos and normal,
// attenuated by the radius and thresholded by the bias.
float ssaoTap(float3 sp, float3 pos, float3 normal) {
    float worldRadius = ssao.settings.x;
    float3 v = sp - pos;
    float dist = length(v);
    if (dist < 1e-5 || dist > worldRadius * 1.5) return 0.0;
    float sinH = dot(v, normal) / dist;
    float atten = 1.0 - smoothstep(worldRadius * 0.5, worldRadius * 1.5, dist);
    return max(sinH - ssao.settings.z, 0.0) * atten;
}

// Raw occlusion in the red channel.
[shader("fragment")]
float4 ssaoFragment(float4 position : SV_Position) : SV_Target {
    float2 q = floor(position.xy);
    float dC = depthAt(q);
    if (dC >= 1.0) return float4(0.0, 0.0, 0.0, 1.0);
    float3 pos = ssaoWorld(dC, q);
    float4 dLRDU = float4(depthAt(q + float2(-1.0, 0.0)), depthAt(q + float2(1.0, 0.0)),
                          depthAt(q + float2(0.0, -1.0)), depthAt(q + float2(0.0, 1.0)));
    float3 normal = ssaoNormal(q, dC, dLRDU, pos);
    float pixelRadius = ssaoPixelRadius(q, dC, pos);
    float noise = ssaoNoise(q);
    int count = int(ssao.eye.w);
    float occSum = 0.0;
    for (int i = 0; i < 32; i++) {
        if (i >= count) break;
        float angle = (float(i) + noise) * (6.2831853 / float(count));
        float2 dir = float2(cos(angle), sin(angle));
        float maxOcc = 0.0;
        for (int s = 1; s <= 2; s++) {
            float stepPx = pixelRadius * (float(s) - 0.5 + 0.5 * frac(noise * 7.13 + float(i) * 0.37)) * 0.5;
            float2 sq = q + dir * max(stepPx, 1.0);
            float sd = depthAt(sq);
            if (sd >= 1.0) continue;
            maxOcc = max(maxOcc, ssaoTap(ssaoWorld(sd, sq), pos, normal));
        }
        occSum += maxOcc;
    }
    float ao = clamp((occSum / float(count)) * 2.0 * ssao.settings.y, 0.0, 1.0);
    if (ssao.settings.w > 0.0) {
        ao *= 1.0 - smoothstep(0.6 * ssao.settings.w, ssao.settings.w, length(pos - ssao.eye.xyz));
    }
    return float4(ao, 0.0, 0.0, 1.0);
}

// The blurred occlusion as premultiplied black, to blend over the color target.
[shader("fragment")]
float4 ssaoBlurFragment(float4 position : SV_Position) : SV_Target {
    float2 q = floor(position.xy);
    float dC = depthAt(q);
    if (dC >= 1.0) discard;
    float3 pos = ssaoWorld(dC, q);
    float centerDist = length(pos - ssao.eye.xyz);
    float depthSigma = max(ssao.settings.x * 0.35, 0.05);
    float sum = 0.0;
    float total = 0.0;
    for (int dy = -2; dy <= 2; dy++) {
        for (int dx = -2; dx <= 2; dx++) {
            float2 nq = q + float2(float(dx), float(dy));
            float dn = depthAt(nq);
            if (dn >= 1.0) continue;
            float dd = abs(length(ssaoWorld(dn, nq) - ssao.eye.xyz) - centerDist) / depthSigma;
            float w = exp(-0.125 * float(dx * dx + dy * dy) - dd * dd);
            sum += texelAt(aoImage, nq) * w;
            total += w;
        }
    }
    float occlusion = clamp(sum / max(total, 1e-5), 0.0, 1.0);
    if (occlusion <= 0.001) discard;
    return float4(0.0, 0.0, 0.0, occlusion);
}
