// HD-2D lit cutout sprite (`Materials3D.lit_sprite`): a cylindrical normal
// wrap so pixel sprites feel volumetric under the sun and point lights while
// crisp dark ink outlines stay unlit. Reads `wrapAmount` (wrapped-diffuse
// softness, at least 0.35), `rimStrength` (view rim light on non-outline
// texels) and `shadowStrength` (how much the sun's PCSS shadow darkens it).
import garnet.lighting;

struct LitSpriteParameters {
    // Wrapped-diffuse softness; values below 0.35 behave as 0.35.
    [Range(0, 1)] [Label("Wrap amount")] float wrapAmount;
    [Range(0, 1)] [Label("Rim strength")] float rimStrength;
    // Blend from unshadowed (0) to the full sun shadow (1).
    [Range(0, 1)] [Label("Shadow strength")] float shadowStrength;
};

[[vk::binding(9, 0)]] ConstantBuffer<LitSpriteParameters> parameters;

[shader("fragment")]
float4 litSpriteFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    if (garnetClipped(worldPosition)) discard;
    float2 uv = garnetBaseUV(input.texcoord);
    float4 texel = base.Sample(uv);
    if (draw.attributes.z > 0.0 && texel.a > 0.0) texel.rgb /= texel.a;
    float alpha = draw.tint.a * texel.a * input.vertexColor.a;
    if (draw.material.x == 1.0 && alpha < draw.material.y) discard;

    float3 albedo = texel.rgb * draw.tint.rgb * input.vertexColor.rgb;
    float luma = dot(albedo, float3(0.2126, 0.7152, 0.0722));
    float outlineMask = smoothstep(0.015, 0.08, luma);

    float3 V = normalize(garnetEyePosition() - worldPosition);
    float cylX = clamp((input.texcoord.x - 0.5) * 1.6, -0.85, 0.85);
    float3 right = normalize(cross(float3(0.0, 1.0, 0.0), V));
    float3 N = normalize(V * sqrt(max(1.0 - cylX * cylX, 0.15)) + right * cylX + float3(0.0, 0.25, 0.0));

    float wrapAmt = max(parameters.wrapAmount, 0.35);
    float3 lit = albedo * (garnetIndirect(input) * 1.15);
    int count = garnetLightCount();
    bool shadowed = false;
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float3 L;
        float3 rad;
        garnetLight(i, worldPosition, L, rad);
        float vis = 1.0;
        if (!shadowed && garnetDirectional(i)) {
            float rawVis = garnetShadowPCSS(worldPosition, float3(0.0, 1.0, 0.0), L, input.position.xy);
            vis = lerp(1.0, rawVis, clamp(parameters.shadowStrength, 0.0, 1.0));
            shadowed = true;
        }
        float ndl = max((dot(N, L) + wrapAmt) / (1.0 + wrapAmt), 0.0);
        float rim = pow(1.0 - max(dot(N, V), 0.0), 2.5) * parameters.rimStrength * outlineMask;
        lit += albedo * rad * (ndl + rim) * vis;
    }
    lit = lerp(albedo * 0.55, lit, outlineMask);
    lit = garnetFog(lit, worldPosition);
    return float4(lit * alpha, alpha);
}
