// Data-driven 4-layer height-lerped architectural splat shader
// (`Materials3D.building_splat`). The base texture is a 2x2 albedo tile atlas,
// the optional normal map a matching 2x2 OpenGL normal atlas (height in alpha),
// and the optional metallic-roughness map a matching 2x2 ORM atlas (G=roughness,
// B=metallic). Per-vertex RGBA (`input.vertexColor`) supplies the four layer
// blend weights, modulated by each layer's height map so plaster, masonry,
// timber, thatch and moss blend organically along mortar joints and grain.
// Uses screen-space derivative cotangent TBN so walls, chamfered/curved Wang
// corners, pitched roofs and floors all shade accurately from metric UVs.
import garnet.lighting;
import garnet.noise;

struct BuildingSplatParameters {
    // Atlas tiles per meter (multiplies metric mesh UV).
    [Range(0.05, 8)] [Label("Tile scale")] float tileScale;
    // Height-lerp sharpness: 0 = linear blend, higher = crisp mortar/brick transitions.
    [Range(0, 1)] [Label("Height blend")] float heightBlend;
    // Strength of world-space macro weathering/tonal variation.
    [Range(0, 1)] [Label("World variation")] float worldVariation;
    // Specular highlight scale.
    [Range(0, 2)] [Label("Specular strength")] float specularStrength;
    // World height of the water surface that darkens wet bases/stilts.
    [Label("Water level")] float waterY;
    // Darken and smooth surfaces near and below the water surface.
    [Label("Wet waterline")] bool wetLine;
};

[[vk::binding(9, 0)]] ConstantBuffer<BuildingSplatParameters> parameters;

// Inset 2% inside each 0.5x0.5 quadrant so trilinear mipmaps never bleed across
// neighboring atlas layers (matches Lapidary's 2% toroidal gutter padding).
float2 atlasQuadUV(float2 metricUV, float scale, float2 quad) {
    float2 t = frac(metricUV * scale);
    return quad * 0.5 + (0.02 + t * 0.96) * 0.5;
}

[shader("fragment")]
float4 buildingSplatFragment(Varyings input, bool front : SV_IsFrontFace) : SV_Target {
    float3 worldPosition = input.worldPosition;
    float2 uv = garnetBaseUV(input.texcoord);
    // Compute screen-space derivatives before any discard or dynamic branch.
    float3 dp1 = ddx(worldPosition);
    float3 dp2 = ddyUp(worldPosition);
    float2 duv1 = ddx(uv);
    float2 duv2 = ddyUp(uv);
    if (garnetClipped(worldPosition)) discard;

    float3 geomN = length(input.worldNormal) > 1e-4 ? normalize(input.worldNormal) : normalize(cross(dp1, dp2));
    if (!front) geomN = -geomN;

    float scale = max(parameters.tileScale, 0.05);
    float2 uv0 = atlasQuadUV(uv, scale, float2(0.0, 0.0));
    float2 uv1 = atlasQuadUV(uv, scale, float2(1.0, 0.0));
    float2 uv2 = atlasQuadUV(uv, scale, float2(0.0, 1.0));
    float2 uv3 = atlasQuadUV(uv, scale, float2(1.0, 1.0));

    // Scale UV derivatives into one 0.5x0.5 quadrant for clean mip selection
    // without wrap-seam discontinuity artifacts from `frac()`.
    float2 qduv1 = duv1 * (scale * 0.48);
    float2 qduv2 = duv2 * (scale * 0.48);

    float3 c0 = base.SampleGrad(uv0, qduv1, qduv2).rgb;
    float3 c1 = base.SampleGrad(uv1, qduv1, qduv2).rgb;
    float3 c2 = base.SampleGrad(uv2, qduv1, qduv2).rgb;
    float3 c3 = base.SampleGrad(uv3, qduv1, qduv2).rgb;

    float normalFlag = draw.mapFlags.y;
    bool hasNormal = abs(normalFlag) > 0.5;
    float4 n0 = float4(0.5, 0.5, 1.0, 0.5);
    float4 n1 = float4(0.5, 0.5, 1.0, 0.5);
    float4 n2 = float4(0.5, 0.5, 1.0, 0.5);
    float4 n3 = float4(0.5, 0.5, 1.0, 0.5);
    if (hasNormal) {
        n0 = normalMap.SampleGrad(orientedUV(uv0, normalFlag), qduv1, qduv2);
        n1 = normalMap.SampleGrad(orientedUV(uv1, normalFlag), qduv1, qduv2);
        n2 = normalMap.SampleGrad(orientedUV(uv2, normalFlag), qduv1, qduv2);
        n3 = normalMap.SampleGrad(orientedUV(uv3, normalFlag), qduv1, qduv2);
    }

    // Per-vertex RGBA splat weights (fall back to pure layer 0 if unset/zero).
    float4 rawW = max(input.vertexColor, float4(0.0));
    float rawSum = rawW.r + rawW.g + rawW.b + rawW.a;
    float4 w = rawSum > 1e-4 ? (rawW / rawSum) : float4(1.0, 0.0, 0.0, 0.0);

    // Height-lerped architectural blending (layers with higher surface relief
    // poke through mortar joints, chipped stucco, and thatch edges).
    float hb = clamp(parameters.heightBlend, 0.0, 1.0);
    if (hb > 0.001 && hasNormal) {
        float4 h = float4(n0.a, n1.a, n2.a, n3.a);
        // Only compete among layers that actually have non-zero vertex weight.
        float4 active = step(0.001, w);
        float4 score = (w + h * (0.45 * hb)) * active;
        float topScore = max(max(score.r, score.g), max(score.b, score.a));
        float depth = lerp(0.55, 0.08, hb);
        float4 bw = max(score - (topScore - depth), 0.0) * active;
        float bsum = bw.r + bw.g + bw.b + bw.a;
        if (bsum > 1e-4) w = bw / bsum;
    }

    float3 albedo = (c0 * w.r + c1 * w.g + c2 * w.b + c3 * w.a) * draw.tint.rgb;

    // World-space macro weathering & subtle plaster/timber tonal breakup.
    if (parameters.worldVariation > 0.0) {
        float macro = g3Noise2D(worldPosition.xz * 0.11 + float2(worldPosition.y * 0.17, 2.3)) - 0.5;
        float fine = g3Noise2D(worldPosition.xz * 0.37 - float2(worldPosition.y * 0.31, 6.7)) - 0.5;
        albedo *= 1.0 + (macro * 0.65 + fine * 0.35) * parameters.worldVariation * 1.15;
    }

    // Blended tangent-space normal via scale-invariant cotangent frame.
    float3 N = geomN;
    float heightAO = 1.0;
    if (hasNormal) {
        float3 dp2perp = cross(dp2, geomN);
        float3 dp1perp = cross(geomN, dp1);
        float3 T = dp2perp * duv1.x + dp1perp * duv2.x;
        float3 B = dp2perp * duv1.y + dp1perp * duv2.y;
        float maxLen2 = max(dot(T, T), dot(B, B));
        if (maxLen2 > 1e-10) {
            float invMax = rsqrt(maxLen2);
            T *= invMax;
            B *= invMax;
            float4 nm = n0 * w.r + n1 * w.g + n2 * w.b + n3 * w.a;
            float nScale = draw.physical.x > 0.5 ? draw.physical.w : 1.0;
            float3 tsN = float3((nm.xy * 2.0 - 1.0) * (nScale * 1.45), max(nm.z * 2.0 - 1.0, 0.25));
            N = normalize(T * tsN.x + B * tsN.y + geomN * tsN.z);
            heightAO = lerp(0.84, 1.03, nm.a);
        }
    }

    float rough = draw.physical.x > 0.5 ? draw.physical.z : 0.78;
    float metal = draw.physical.x > 0.5 ? draw.physical.y : 0.0;
    if (abs(draw.mapFlags.x) > 0.5) {
        float3 orm0 = metallicRoughnessMap.SampleGrad(uv0, qduv1, qduv2).rgb;
        float3 orm1 = metallicRoughnessMap.SampleGrad(uv1, qduv1, qduv2).rgb;
        float3 orm2 = metallicRoughnessMap.SampleGrad(uv2, qduv1, qduv2).rgb;
        float3 orm3 = metallicRoughnessMap.SampleGrad(uv3, qduv1, qduv2).rgb;
        float3 orm = orm0 * w.r + orm1 * w.g + orm2 * w.b + orm3 * w.a;
        heightAO *= lerp(0.70, 1.0, orm.r);
        rough = clamp(orm.g * rough, 0.12, 0.98);
        metal = clamp(orm.b, 0.0, 1.0);
    }

    if (parameters.wetLine) {
        float wet = 1.0 - smoothstep(-0.08, 0.42, worldPosition.y - parameters.waterY);
        albedo *= lerp(1.0, 0.62, wet);
        rough = lerp(rough, 0.16, wet);
    }

    float3 V = normalize(garnetEyePosition() - worldPosition);
    float3 amb = garnetIndirect(input);
    float3 skyFill = amb * float3(0.84, 0.96, 1.16);
    float3 groundBounce = amb * float3(1.04, 0.92, 0.76) * 0.78;
    float3 hemiAmb = lerp(groundBounce, skyFill, N.y * 0.5 + 0.5) * heightAO;

    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    float mainSunMask = 0.0;
    int count = garnetLightCount();
    bool shadowed = false;
    float3 diffuseTint = albedo * (1.0 - metal * 0.85);
    float3 specTint = lerp(float3(1.0), albedo, metal);
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float3 L;
        float3 rad;
        garnetLight(i, worldPosition, L, rad);
        float vis = 1.0;
        if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, geomN, L, input.position.xy);
            shadowed = true;
            mainSunMask = clamp(max(dot(N, L), 0.0) * vis * heightAO, 0.0, 1.0);
        }
        float ndl = max(dot(N, L), 0.0);
        direct += rad * ndl * vis * heightAO;
        float3 H = normalize(L + V);
        float specPow = lerp(72.0, 12.0, rough);
        float spec = pow(max(dot(N, H), 0.0), specPow) * (1.0 - rough * 0.82) * 0.34 * parameters.specularStrength;
        specTotal += rad * specTint * spec * vis * step(0.001, ndl);
    }

    float3 shadedAlbedo = lerp(diffuseTint * float3(0.82, 0.91, 1.10), diffuseTint, smoothstep(0.0, 0.50, mainSunMask));
    float3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal;
    lit = garnetFog(lit, worldPosition);
    return float4(lit, 1.0);
}
