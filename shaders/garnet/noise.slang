// Value noise for procedural materials.
module noise;

public float g3Hash21(float2 p) {
    p = frac(p * float2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return frac(p.x * p.y);
}

public float g3Noise2D(float2 p) {
    float2 i = floor(p);
    float2 f = frac(p);
    float2 u = f * f * (3.0 - 2.0 * f);
    float a = g3Hash21(i);
    float b = g3Hash21(i + float2(1.0, 0.0));
    float c = g3Hash21(i + float2(0.0, 1.0));
    float d = g3Hash21(i + float2(1.0, 1.0));
    return lerp(lerp(a, b, u.x), lerp(c, d, u.x), u.y);
}

public float g3Fbm(float2 p) {
    float v = 0.0;
    float amp = 0.5;
    for (int i = 0; i < 3; i++) {
        v += amp * g3Noise2D(p);
        p = p * 2.03 + float2(17.1, 31.7);
        amp *= 0.5;
    }
    return v;
}

// GLSL `mod`: x - y * floor(x / y), which unlike `fmod` follows the divisor's sign.
public float glslMod(float x, float y) {
    return x - y * floor(x / y);
}

public float2 glslMod(float2 x, float2 y) {
    return x - y * floor(x / y);
}

public float3 glslMod(float3 x, float3 y) {
    return x - y * floor(x / y);
}
