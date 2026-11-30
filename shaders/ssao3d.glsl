// Screen-space horizon ambient occlusion (GTAO) and depth-aware bilateral blur
// (Graphics::SSAO3D), shared by OpenGL, Metal, and Vulkan. Pure helpers only:
// each backend supplies depth/AO texel fetches.
vec3 garnetSsaoWorld(float depth, vec2 q, mat4 inverseViewProjection, vec2 pixel, float flipY) {
    vec2 ndc = (q + 0.5) * pixel * 2.0 - 1.0;
    ndc.y *= flipY;
    vec4 world = inverseViewProjection * vec4(ndc, depth, 1.0);
    return world.xyz / world.w;
}

float garnetSsaoNoise(vec2 q) {
    return fract(52.9829189 * fract(dot(q, vec2(0.06711056, 0.00583715))));
}

// Reconstructs an eye-facing surface normal from center depth and 4 cardinal
// neighbor depths (l, r, d, u), choosing the closer-in-depth pair on each axis
// so depth discontinuities never tilt the normal.
vec3 garnetSsaoNormal(vec2 q, float dC, vec4 dLRDU, vec3 pos, vec3 eye,
                      mat4 inverseViewProjection, vec2 pixel, float flipY) {
    vec3 pL = garnetSsaoWorld(dLRDU.x, q + vec2(-1.0, 0.0), inverseViewProjection, pixel, flipY);
    vec3 pR = garnetSsaoWorld(dLRDU.y, q + vec2(1.0, 0.0), inverseViewProjection, pixel, flipY);
    vec3 pD = garnetSsaoWorld(dLRDU.z, q + vec2(0.0, -1.0), inverseViewProjection, pixel, flipY);
    vec3 pU = garnetSsaoWorld(dLRDU.w, q + vec2(0.0, 1.0), inverseViewProjection, pixel, flipY);
    vec3 dx = abs(dLRDU.y - dC) < abs(dLRDU.x - dC) ? (pR - pos) : (pos - pL);
    vec3 dy = abs(dLRDU.w - dC) < abs(dLRDU.z - dC) ? (pU - pos) : (pos - pD);
    vec3 n = cross(dx, dy);
    float len2 = dot(n, n);
    if (len2 <= 1e-12) return normalize(eye - pos);
    n *= inversesqrt(len2);
    if (dot(n, eye - pos) < 0.0) n = -n;
    return n;
}

// Converts a world-space AO radius to screen pixels at pixel q and depth dC.
float garnetSsaoPixelRadius(vec2 q, float dC, vec3 pos, float worldRadius,
                            mat4 inverseViewProjection, vec2 pixel, float flipY) {
    vec3 pStep = garnetSsaoWorld(dC, q + vec2(1.0, 0.0), inverseViewProjection, pixel, flipY);
    float worldPerPixel = max(length(pStep - pos), 1e-5);
    return clamp(worldRadius / worldPerPixel, 2.0, 32.0);
}

// Evaluates horizon elevation contribution for one sample point sp relative to
// center pos/normal, attenuated by worldRadius and thresholded by bias.
float garnetSsaoTap(vec3 sp, vec3 pos, vec3 normal, float worldRadius, float bias) {
    vec3 v = sp - pos;
    float dist = length(v);
    if (dist < 1e-5 || dist > worldRadius * 1.5) return 0.0;
    float sinH = dot(v, normal) / dist;
    float atten = 1.0 - smoothstep(worldRadius * 0.5, worldRadius * 1.5, dist);
    return max(sinH - bias, 0.0) * atten;
}
