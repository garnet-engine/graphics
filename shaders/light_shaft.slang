// Volumetric sunbeam / god-ray ribbons (`Materials3D.light_shaft`) meant for
// additive blending, with soft scene-depth feathering, a view-angle grazing
// fade and drifting dust. Reads `intensity` (beam opacity), `seed`
// (per-ribbon variation) and `dustStrength` (dust-mote noise amount); the
// beam colour is the draw tint.
import garnet.lighting;
import garnet.noise;

struct LightShaftParameters {
    [Range(0, 2)] [Label("Intensity")] float intensity;
    [Range(0, 100000)] [Label("Seed")] float seed;
    [Range(0, 1)] [Label("Dust")] float dustStrength;
};

[[vk::binding(9, 0)]] ConstantBuffer<LightShaftParameters> parameters;

[shader("fragment")]
float4 lightShaftFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    float2 texcoord = input.texcoord;
    if (garnetClipped(worldPosition)) discard;
    float t = garnetTime();
    float intensity = max(parameters.intensity, 0.0);
    float seed = parameters.seed;
    float dustAmt = parameters.dustStrength;

    float lateral = (texcoord.x - 0.5) * 2.0;
    float beam = exp(-lateral * lateral * 3.6);
    float vert = smoothstep(0.0, 0.22, texcoord.y) * smoothstep(1.0, 0.15, texcoord.y);
    float dapple = 0.78 + 0.22 * sin(texcoord.x * 8.5 + t * 0.55 + seed * 5.0);
    float dust = 1.0 + dustAmt * g3Noise2D(float2(texcoord.x * 4.0 + seed, texcoord.y * 5.0 - t * 0.28));

    float3 N = length(input.worldNormal) > 1e-4 ? normalize(input.worldNormal) : float3(0.0, 0.0, 1.0);
    float3 V = normalize(garnetEyePosition() - worldPosition);
    float grazing = smoothstep(0.05, 0.45, abs(dot(N, V)));
    float soft = garnetSoftFade(input.position.xy, worldPosition, draw.sceneDepthParams.z);

    float alpha = beam * vert * dapple * dust * grazing * soft * intensity;
    if (alpha <= 0.001) discard;
    return float4(draw.tint.rgb * alpha, alpha);
}
