// Volumetric stylized water (`Materials3D.stylized_water`): scene-depth
// bathymetry with Beer-Lambert absorption, shallow caustics, wave-crest
// subsurface scattering, Schlick Fresnel with planar reflection, contact foam
// and cascaded PCSS shadows. The base texture is the planar reflection (bound
// automatically with `receives_planar_reflection`), the tint is the shallow
// water colour and the physical emission the deep water colour. Reads
// `waveScale` (at least 0.2), `foamDistance` (shoreline foam depth, at least
// 0.05), `reflectionStrength` (Fresnel reflection weight) and `clarity`
// (absorption distance, at least 0.25).
import garnet.lighting;
import garnet.noise;

struct StylizedWaterParameters {
    // Wave frequency and normal strength; values below 0.2 behave as 0.2.
    [Range(0, 5)] [Label("Wave scale")] float waveScale;
    // Water depth over which shoreline foam fades; values below 0.05 behave as 0.05.
    [Range(0, 10)] [Label("Foam distance")] float foamDistance;
    [Range(0, 1)] [Label("Reflection")] float reflectionStrength;
    // Depth at which the water reaches about 63% of the deep colour.
    [Range(0.2, 30)] [Label("Clarity")] float clarity;
};

[[vk::binding(9, 0)]] ConstantBuffer<StylizedWaterParameters> parameters;

[shader("fragment")]
float4 stylizedWaterFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    if (garnetClipped(worldPosition)) discard;
    float t = garnetTime();
    float2 wp = worldPosition.xz;
    float wScale = max(parameters.waveScale, 0.2);

    float w1 = sin(wp.x * 0.48 * wScale + wp.y * 0.31 * wScale + t * 1.45);
    float w2 = cos(wp.x * 0.83 * wScale - wp.y * 0.67 * wScale - t * 1.85);
    float w3 = g3Noise2D(wp * 0.42 * wScale + float2(t * 0.28, -t * 0.21)) * 2.0 - 1.0;
    float3 N = normalize(float3((w1 * 0.045 + w3 * 0.04) * wScale, 1.0, (w2 * 0.045 - w3 * 0.035) * wScale));

    float3 V = normalize(garnetEyePosition() - worldPosition);
    float depth = garnetSceneDepthDistance(input.position.xy, worldPosition);
    float clarity = max(parameters.clarity, 0.25);
    float absorb = 1.0 - exp(-depth / clarity);

    float3 shallowCol = draw.tint.rgb;
    float3 deepCol = length(draw.emission.rgb) > 0.001 ? draw.emission.rgb : draw.tint.rgb * 0.22;
    float3 waterCol = lerp(shallowCol, deepCol, absorb);

    // Caustics in shallow water.
    float caustic = pow(g3Noise2D(wp * 0.95 + float2(t * 0.35, t * 0.22)) * g3Noise2D(wp * 1.3 - float2(t * 0.28, -t * 0.31)), 1.5);
    waterCol += shallowCol * caustic * (1.0 - absorb) * 1.25;

    // Primary sun lighting + sparkle + crest SSS + cascaded shadows.
    float3 sunDir = normalize(float3(0.4, 0.8, 0.4));
    float3 sunRad = float3(1.0);
    float vis = 1.0;
    int count = garnetLightCount();
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        if (garnetDirectional(i)) {
            garnetLight(i, worldPosition, sunDir, sunRad);
            vis = garnetShadowPCSS(worldPosition, float3(0.0, 1.0, 0.0), sunDir, input.position.xy);
            break;
        }
    }
    float ndl = max(dot(N, sunDir), 0.0);
    waterCol *= (garnetAmbient() + sunRad * (0.45 + 0.55 * ndl) * vis);

    // Wave crest subsurface scattering.
    float crest = clamp((w1 + w2) * 0.35 + 0.35, 0.0, 1.0);
    float sss = pow(clamp(dot(V, -sunDir + N * 0.45), 0.0, 1.0), 3.0) * crest * vis;
    waterCol += shallowCol * sunRad * sss * 0.45;

    // Fresnel + planar reflection (unpremultiplied, with a coastal sky fallback where the reflection's alpha is 0).
    float fresnel = 0.04 + 0.96 * pow(1.0 - max(dot(N, V), 0.0), 4.2);
    float2 reflUV = clamp(input.position.xy * draw.sceneDepthParams.xy + N.xz * 0.035, float2(0.002), float2(0.998));
    float4 planarRefl = base.Sample(reflUV);
    float reflAlpha = clamp(planarRefl.a, 0.0, 1.0);
    float3 skyFallback = lerp(garnetAmbient() * 1.85, shallowCol * 0.95 + sunRad * 0.35, 0.55);
    float3 reflRgb = reflAlpha > 0.005 ? (planarRefl.rgb / reflAlpha) : skyFallback;
    float3 envCol = lerp(skyFallback, reflRgb, reflAlpha);
    float reflMix = clamp((lerp(0.06, 0.28, reflAlpha) + fresnel * parameters.reflectionStrength) * smoothstep(0.04, 0.35, depth), 0.0, 0.78);
    float3 lit = lerp(waterCol, envCol, reflMix);

    // Sun specular glints.
    float3 H = normalize(sunDir + V);
    float sparkle = pow(max(dot(N, H), 0.0), 180.0) * vis * 2.4;
    lit += sunRad * sparkle;

    // Depth-feathered shoreline contact foam.
    float foamDist = max(parameters.foamDistance, 0.05);
    float foamNoise = g3Noise2D(wp * 1.9 + float2(t * 0.4, -t * 0.3));
    float foam = (1.0 - smoothstep(0.0, foamDist, depth)) * smoothstep(0.28, 0.65, foamNoise + (1.0 - depth / foamDist) * 0.55);
    lit = lerp(lit, float3(0.96, 0.98, 1.0) * (garnetAmbient() + sunRad * 0.7), clamp(foam, 0.0, 0.92));

    float alpha = clamp(lerp(0.32, 0.96, absorb) + foam * 0.65 + fresnel * 0.25, 0.0, 1.0);
    lit = garnetFog(lit, worldPosition);
    return float4(lit * alpha, alpha);
}
