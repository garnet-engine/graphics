// Wind-animated foliage, grass and seaweed (`Materials3D.foliage_wind`),
// driven by the environment's time, wind direction and strength, and its
// interactor (interactive grass parting). Reads `mode` (0 grass, 1 canopy,
// 2 seaweed), `swayAmplitude` (scaled by the wind strength) and
// `translucency` (back-lit transmission strength).
import garnet.lighting;

struct FoliageWindParameters {
    // 0 = grass, 1 = canopy, 2 = seaweed.
    [Range(0, 2)] [Label("Mode")] int mode;
    [Range(0, 4)] [Label("Wind sway")] float swayAmplitude;
    [Range(0, 1)] [Label("Translucency")] float translucency;
};

[[vk::binding(9, 0)]] ConstantBuffer<FoliageWindParameters> parameters;

[shader("fragment")]
float4 foliageWindFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    if (garnetClipped(worldPosition)) discard;
    float t = garnetTime();
    float4 wind = garnetWind();
    float4 inter = garnetInteractor();
    int mode = parameters.mode;
    float amp = max(parameters.swayAmplitude, 0.02) * max(wind.w, 0.35);

    float2 localUV = input.texcoord;
    if (mode < 1) {
        // Grass: root-anchored quadratic sway + interactive radial player parting.
        float tip = clamp(1.0 - localUV.y, 0.0, 1.0);
        float bend = tip * tip;
        float gust = sin(t * 2.2 + dot(worldPosition.xz, wind.yz) * 0.45) * 0.065 * amp;
        float push = 0.0;
        if (inter.w > 0.01) {
            float2 delta = worldPosition.xz - inter.xz;
            float dist = length(delta);
            float factor = 1.0 - smoothstep(0.0, inter.w, dist);
            push = float(sign(delta.x + 1e-4)) * factor * 0.22;
        }
        localUV.x = clamp(localUV.x + (gust + push) * bend, 0.002, 0.998);
    } else if (mode < 2) {
        // Canopy: soft radial leaf flutter.
        float2 off = localUV - 0.5;
        float r = length(off);
        float flutter = sin(t * 2.6 + worldPosition.x * 0.7 + worldPosition.z * 0.5) * 0.032 * amp * r;
        localUV = clamp(localUV + float2(flutter, flutter * 0.6), 0.002, 0.998);
    } else {
        // Underwater seaweed: fluid traveling S-wave.
        float tip = clamp(1.0 - localUV.y, 0.0, 1.0);
        float sway = sin(t * 1.9 + worldPosition.x * 0.6 - tip * 3.2) * 0.11 * amp * tip;
        localUV.x = clamp(localUV.x + sway, 0.002, 0.998);
    }

    float2 uv = garnetBaseUV(localUV);
    float4 texel = base.Sample(uv);
    if (draw.attributes.z > 0.0 && texel.a > 0.0) texel.rgb /= texel.a;
    float alpha = draw.tint.a * texel.a * input.vertexColor.a;
    if (draw.material.x == 1.0 && alpha < draw.material.y) discard;

    float3 albedo = texel.rgb * draw.tint.rgb * input.vertexColor.rgb;
    if (mode < 1) {
        albedo *= lerp(0.72, 0.96, clamp(1.0 - localUV.y, 0.0, 1.0));
    }
    float3 N = length(input.worldNormal) > 1e-4 ? normalize(input.worldNormal) : float3(0.0, 1.0, 0.0);
    float3 V = normalize(garnetEyePosition() - worldPosition);
    float3 lit = albedo * garnetIndirect(input);
    int count = garnetLightCount();
    bool shadowed = false;
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float3 L;
        float3 rad;
        garnetLight(i, worldPosition, L, rad);
        float vis = 1.0;
        if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, N, L, input.position.xy);
            shadowed = true;
        }
        float ndl = max((dot(N, L) + 0.35) / 1.35, 0.0);
        float back = pow(clamp(dot(V, -L), 0.0, 1.0), 2.5) * parameters.translucency;
        lit += albedo * rad * (ndl + back) * vis;
    }
    lit = garnetFog(lit, worldPosition);
    return float4(lit * alpha, alpha);
}
