// Scene-depth PBR projected box decal (`Materials3D.projected_decal`,
// `garnet-decal-v1`): reconstructs the opaque world position under each pixel
// from `sceneDepthImage`, transforms it into the decal's local unit box
// `[-0.5, 0.5]^3` via `inverseModel`, reconstructs the surface normal from
// screen-space derivatives, and blends Albedo+Alpha (`base`), Normal
// (`normalMap`) and ORM (`metallicRoughnessMap`: R=AO, G=Roughness, B=Metallic)
// with angle, depth and border attenuation under Garnet's PBR lighting and
// cascaded PCSS shadows.
import garnet.lighting;

struct ProjectedDecalParameters {
    float4x4 inverseModel;
    float3 decalForward;
    [Range(0, 1)] [Label("Opacity")] float opacity;
    float3 decalRight;
    [Range(0, 1)] [Label("Angle cutoff")] float angleCutoff;
    [Range(0, 1)] [Label("Angle fade")] float angleFade;
    [Range(0, 0.5)] [Label("Depth fade")] float depthFade;
    [Range(0, 0.5)] [Label("Edge fade")] float edgeFade;
    [Label("ORM packed")] bool ormPacked;
};

[[vk::binding(9, 0)]] ConstantBuffer<ProjectedDecalParameters> parameters;

[shader("fragment")]
float4 projectedDecalFragment(Varyings input) : SV_Target {
    float d = garnetSceneDepth(input.position.xy);
    float2 ndc = input.position.xy * draw.sceneDepthParams.xy * 2.0 - 1.0;
    ndc.y *= draw.sceneDepthParams.w;
    float4 sceneWorldH = mul(draw.inverseViewProjection, float4(ndc, d, 1.0));
    float invW = abs(sceneWorldH.w) > 1e-6 ? (1.0 / sceneWorldH.w) : 1.0;
    float3 sceneWorld = sceneWorldH.xyz * invW;

    float3 localPos = mul(parameters.inverseModel, float4(sceneWorld, 1.0)).xyz;
    float2 rawUV = float2(localPos.x + 0.5, 0.5 - localPos.y);
    float2 baseUV = garnetBaseUV(rawUV);

    // Evaluate all screen-space derivatives in uniform control flow before discarding.
    float3 dp1 = ddx(sceneWorld);
    float3 dp2 = ddyUp(sceneWorld);
    float2 duv1 = ddx(rawUV);
    float2 duv2 = ddyUp(rawUV);
    float2 dbase1 = ddx(baseUV);
    float2 dbase2 = ddyUp(baseUV);

    if (d >= 0.999999) discard;
    if (garnetClipped(sceneWorld)) discard;
    if (abs(localPos.x) > 0.5 || abs(localPos.y) > 0.5 || abs(localPos.z) > 0.5) discard;

    float3 crossN = cross(dp1, dp2);
    float3 decalFwd = length(parameters.decalForward) > 1e-4 ? normalize(parameters.decalForward) : float3(0.0, 0.0, 1.0);
    float3 surfaceN = dot(crossN, crossN) > 1e-12 ? normalize(crossN) : decalFwd;

    float alignment = dot(surfaceN, decalFwd);
    float cutoff = clamp(parameters.angleCutoff, 0.0, 0.999);
    if (alignment <= cutoff) discard;
    float angleRange = max(parameters.angleFade, 0.001);
    float angleWeight = smoothstep(cutoff, min(cutoff + angleRange, 1.0), alignment);

    float depthFade = parameters.depthFade > 0.0005
        ? (1.0 - smoothstep(0.5 - parameters.depthFade, 0.5, abs(localPos.z)))
        : 1.0;
    float edgeFade = parameters.edgeFade > 0.0005
        ? (1.0 - smoothstep(0.5 - parameters.edgeFade, 0.5, max(abs(localPos.x), abs(localPos.y))))
        : 1.0;

    float4 texel = base.SampleGrad(baseUV, dbase1, dbase2);
    if (draw.attributes.z > 0.0 && texel.a > 0.0) texel.rgb /= texel.a;

    float alpha = texel.a * draw.tint.a * clamp(parameters.opacity, 0.0, 1.0) * angleWeight * depthFade * edgeFade;
    if (alpha <= 0.001) discard;

    float3 albedo = texel.rgb * draw.tint.rgb;

    // Physical ORM / metallic-roughness / occlusion / emissive channels.
    float metallic = draw.physical.x > 0.5 ? draw.physical.y : 0.0;
    float roughness = draw.physical.x > 0.5 ? draw.physical.z : 0.75;
    float normalScale = draw.physical.x > 0.5 ? draw.physical.w : 1.0;
    float occlusion = 1.0;
    float occlusionStrength = draw.physical.x > 0.5 ? draw.emission.w : 1.0;
    float3 emission = draw.physical.x > 0.5 ? draw.emission.rgb : float3(0.0);

    if (abs(draw.mapFlags.x) > 0.5) {
        float2 ormUV = orientedUV(rawUV, draw.mapFlags.x);
        float4 orm = metallicRoughnessMap.SampleGrad(ormUV, duv1, duv2);
        roughness *= orm.g;
        metallic *= orm.b;
        if (parameters.ormPacked) {
            occlusion = lerp(1.0, orm.r, occlusionStrength);
        }
    }
    if (abs(draw.mapFlags.z) > 0.5) {
        float2 aoUV = orientedUV(rawUV, draw.mapFlags.z);
        float aoSample = occlusionMap.SampleGrad(aoUV, duv1, duv2).r;
        occlusion *= lerp(1.0, aoSample, occlusionStrength);
    }
    if (abs(draw.mapFlags.w) > 0.5) {
        float2 emUV = orientedUV(rawUV, draw.mapFlags.w);
        emission *= emissiveMap.SampleGrad(emUV, duv1, duv2).rgb;
    }

    // Reconstruct tangent frame projected onto the underlying surface normal.
    float3 N = surfaceN;
    if (abs(draw.mapFlags.y) > 0.5) {
        float3 rightHint = length(parameters.decalRight) > 1e-4 ? normalize(parameters.decalRight) : float3(1.0, 0.0, 0.0);
        float3 tangent = rightHint - surfaceN * dot(rightHint, surfaceN);
        float tLen2 = dot(tangent, tangent);
        if (tLen2 > 1e-6) {
            tangent *= rsqrt(tLen2);
            float3 bitangent = normalize(cross(surfaceN, tangent));
            float2 nUV = orientedUV(rawUV, draw.mapFlags.y);
            float3 nSample = normalMap.SampleGrad(nUV, duv1, duv2).rgb * 2.0 - 1.0;
            float3 perturbed = tangent * (nSample.x * normalScale) + bitangent * (nSample.y * normalScale) + surfaceN * max(nSample.z, 0.05);
            if (dot(perturbed, perturbed) > 1e-10) N = normalize(perturbed);
        }
    }

    float3 lit;
    if (draw.material.z > 0.5) {
        lit = albedo + emission;
    } else {
        float3 V = normalize(garnetEyePosition() - sceneWorld);
        float3 direct = float3(0.0);
        int count = garnetLightCount();
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
            if (i >= count) break;
            float3 L;
            float3 rad;
            garnetLight(i, sceneWorld, L, rad);
            float vis = 1.0;
            if (!shadowed && garnetDirectional(i)) {
                vis = garnetShadowPCSS(sceneWorld, surfaceN, L, input.position.xy);
                shadowed = true;
            }
            direct += rad * physicalLight(albedo, N, V, L, metallic, roughness) * vis;
        }
        float3 amb = garnetAmbient() * albedo * (1.0 - metallic) * occlusion;
        lit = amb + direct + emission;
    }

    lit = garnetFog(lit, sceneWorld);
    return float4(lit * alpha, alpha);
}
