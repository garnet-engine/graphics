// Procedural HDR fire, spark, smoke and ember particles
// (`Materials3D.fire_particle`) with soft scene-depth feathering. Reads
// `kind` (0 flame, 1 spark, 2 smoke, 3 ember), `age` (normalised particle
// life, 0..1), `seed` (per-particle variation) and `intensity` (HDR
// brightness multiplier); the colour is multiplied by the draw tint.
import garnet.lighting;
import garnet.noise;

struct FireParticleParameters {
    // 0 = flame, 1 = spark, 2 = smoke, 3 = ember.
    [Range(0, 3)] [Label("Kind")] int kind;
    // Normalised particle life: 0 at birth, 1 at death.
    [Range(0, 1)] [Label("Age")] float age;
    [Range(0, 100000)] [Label("Seed")] float seed;
    [Range(0, 4)] [Label("Intensity")] float intensity;
};

[[vk::binding(9, 0)]] ConstantBuffer<FireParticleParameters> parameters;

[shader("fragment")]
float4 fireParticleFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    float2 texcoord = input.texcoord;
    if (garnetClipped(worldPosition)) discard;
    float t = garnetTime();
    int kind = parameters.kind;
    float age = clamp(parameters.age, 0.0, 1.0);
    float seed = parameters.seed;
    float intensity = max(parameters.intensity, 0.1);
    float soft = garnetSoftFade(input.position.xy, worldPosition, draw.sceneDepthParams.z);
    float2 q = texcoord * 2.0 - 1.0;

    float3 col = float3(0.0);
    float alpha = 0.0;
    if (kind < 1) {
        // Blackbody flame tongue.
        float wobble = sin(t * 9.5 + q.y * 4.5 + seed * 11.0) * 0.18 * (1.0 - texcoord.y);
        float2 fp = float2((q.x + wobble) * lerp(1.5, 0.85, texcoord.y), q.y);
        float n = g3Noise2D(float2(texcoord.x * 3.5 + seed, texcoord.y * 4.5 - t * 4.2));
        float shape = smoothstep(1.0, 0.12, length(fp) + (n - 0.5) * 0.45);
        float life = sin(age * 3.14159) * (1.0 - age * 0.35);
        alpha = shape * life * soft;
        float heat = clamp(shape * (1.15 - age * 0.55), 0.0, 1.0);
        col = lerp(float3(1.4, 0.28, 0.04), float3(2.8, 1.75, 0.65), heat) * draw.tint.rgb * intensity;
    } else if (kind < 2) {
        // Twinkling HDR spark.
        float d = length(q);
        float twinkle = 0.6 + 0.4 * sin(t * 22.0 + seed * 37.0);
        alpha = smoothstep(1.0, 0.05, d) * (1.0 - age) * twinkle * soft;
        col = float3(3.2, 1.85, 0.55) * draw.tint.rgb * intensity;
    } else if (kind < 3) {
        // Soft under-lit smoke wisp.
        float n = g3Fbm(texcoord * 3.2 + float2(seed * 4.0, -t * 0.6));
        float d = length(q);
        alpha = smoothstep(1.0, 0.15, d + (n - 0.5) * 0.4) * sin(age * 3.14159) * 0.42 * soft;
        col = lerp(float3(0.28, 0.18, 0.14), float3(0.22, 0.24, 0.28), age) * draw.tint.rgb * intensity;
    } else {
        // Pulsing ember coal bed.
        float pulse = 0.78 + 0.22 * sin(t * 3.2 + seed * 7.0);
        float n = g3Noise2D(texcoord * 6.0 + float2(seed, t * 0.25));
        alpha = smoothstep(1.0, 0.2, length(q)) * soft;
        col = lerp(float3(0.6, 0.08, 0.02), float3(2.4, 0.85, 0.18), n * pulse) * draw.tint.rgb * intensity;
    }
    if (alpha <= 0.002) discard;
    return float4(col * alpha, alpha);
}
