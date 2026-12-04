// Data-driven 4-layer splatmap terrain (`Materials3D.terrain_splat`). The base
// texture is a 2x2 albedo tile atlas, the optional normal map a matching 2x2
// normal atlas (height in alpha) and the occlusion map the RGBA splat weight
// map sampled by mesh UV in [0, 1]; the normal scale comes from the physical
// material. Reads `tileScale` (atlas tiles per world unit, at least 0.05),
// `cliffSlope` (slope past which rock takes over), and `waterY`/`wetLine`
// (darken and smooth the ground near the water level).
import garnet.lighting;
import garnet.noise;

struct TerrainSplatParameters {
    // Atlas tiles per world unit; values below 0.05 behave as 0.05.
    [Range(0.01, 10)] [Label("Tile scale")] float tileScale;
    // Slope (1 - normal.y) where the rock layer starts to replace the splat layers.
    [Range(0, 1)] [Label("Cliff slope")] float cliffSlope;
    // World height of the water surface that darkens the wet shoreline.
    [Label("Water level")] float waterY;
    // Darken and smooth the ground below and just above the water level.
    [Label("Wet shoreline")] bool wetLine;
};

[[vk::binding(9, 0)]] ConstantBuffer<TerrainSplatParameters> parameters;

float2 quadUV(float2 worldXZ, float scale, float2 quad) {
    float2 t = frac(worldXZ * scale);
    return quad * 0.5 + (0.015 + t * 0.97) * 0.5;
}

float3 sampleQuadAlbedo(float2 worldXZ, float scale, float2 quad) {
    float2 uv0 = quadUV(worldXZ, scale, quad);
    float2 rotXZ = float2(worldXZ.x * 0.78 - worldXZ.y * 0.62, worldXZ.x * 0.62 + worldXZ.y * 0.78) + float2(3.7, 9.1);
    float2 uv1 = quadUV(rotXZ, scale * 0.73, quad);
    float blend = g3Noise2D(worldXZ * 0.09);
    return lerp(base.Sample(uv0).rgb, base.Sample(uv1).rgb, blend * 0.45);
}

float4 sampleQuadNormal(float2 worldXZ, float scale, float2 quad) {
    float2 uv0 = quadUV(worldXZ, scale, quad);
    float2 rotXZ = float2(worldXZ.x * 0.78 - worldXZ.y * 0.62, worldXZ.x * 0.62 + worldXZ.y * 0.78) + float2(3.7, 9.1);
    float2 uv1 = quadUV(rotXZ, scale * 0.73, quad);
    float blend = g3Noise2D(worldXZ * 0.09);
    return lerp(normalMap.Sample(uv0), normalMap.Sample(uv1), blend * 0.45);
}

[shader("fragment")]
float4 terrainSplatFragment(Varyings input) : SV_Target {
    float3 worldPosition = input.worldPosition;
    if (garnetClipped(worldPosition)) discard;
    float3 geomN = length(input.worldNormal) > 1e-4 ? normalize(input.worldNormal) : float3(0.0, 1.0, 0.0);
    float4 s = abs(draw.mapFlags.z) > 0.5 ? occlusionMap.Sample(input.texcoord) : float4(1.0, 0.0, 0.0, 1.0);
    float slope = 1.0 - clamp(geomN.y, 0.0, 1.0);
    float cliff = smoothstep(parameters.cliffSlope, parameters.cliffSlope + 0.18, slope);
    float rockW = max(max(0.0, 1.0 - (s.r + s.g + s.b)), cliff);
    float4 w = float4(s.r * (1.0 - cliff), s.g * (1.0 - cliff), s.b * (1.0 - cliff), rockW);
    float sum = max(w.r + w.g + w.b + w.a, 1e-4);
    w /= sum;

    float scale = max(parameters.tileScale, 0.05);
    float3 c0 = sampleQuadAlbedo(worldPosition.xz, scale, float2(0.0, 0.0));
    float3 c1 = sampleQuadAlbedo(worldPosition.xz, scale, float2(1.0, 0.0));
    float3 c2 = sampleQuadAlbedo(worldPosition.xz, scale, float2(0.0, 1.0));
    float3 c3 = sampleQuadAlbedo(worldPosition.xz, scale, float2(1.0, 1.0));
    float3 albedo = (c0 * w.r + c1 * w.g + c2 * w.b + c3 * w.a) * draw.tint.rgb * input.vertexColor.rgb;

    float3 N = geomN;
    float microShadow = 1.0;
    if (abs(draw.mapFlags.y) > 0.5) {
        float4 n0 = sampleQuadNormal(worldPosition.xz, scale, float2(0.0, 0.0));
        float4 n1 = sampleQuadNormal(worldPosition.xz, scale, float2(1.0, 0.0));
        float4 n2 = sampleQuadNormal(worldPosition.xz, scale, float2(0.0, 1.0));
        float4 n3 = sampleQuadNormal(worldPosition.xz, scale, float2(1.0, 1.0));
        float4 nm = n0 * w.r + n1 * w.g + n2 * w.b + n3 * w.a;
        float3 tsN = nm.xyz * 2.0 - 1.0;
        tsN.xy *= draw.physical.w * 1.45;
        float3 T = normalize(float3(1.0, -geomN.x / max(geomN.y, 0.2), 0.0));
        float3 B = normalize(cross(geomN, T));
        N = normalize(T * tsN.x + B * tsN.y + geomN * max(tsN.z, 0.1));
        microShadow = lerp(0.74, 1.0, nm.a);
    }

    float macro = 0.92 + 0.16 * g3Fbm(worldPosition.xz * 0.045);
    albedo *= macro;

    float rough = 0.82;
    if (parameters.wetLine) {
        float wet = 1.0 - smoothstep(-0.08, 0.42, worldPosition.y - parameters.waterY);
        albedo *= lerp(1.0, 0.64, wet);
        rough = lerp(rough, 0.16, wet);
    }

    float3 V = normalize(garnetEyePosition() - worldPosition);
    float3 amb = garnetIndirect(input);
    float3 skyFill = amb * float3(0.82, 0.96, 1.18);
    float3 groundBounce = amb * float3(1.02, 0.90, 0.74) * 0.75;
    float3 hemiAmb = lerp(groundBounce, skyFill, N.y * 0.5 + 0.5) * microShadow;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    float mainSunMask = 0.0;
    int count = garnetLightCount();
    bool shadowed = false;
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float3 L;
        float3 rad;
        garnetLight(i, worldPosition, L, rad);
        float vis = 1.0;
        if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, geomN, L, input.position.xy);
            shadowed = true;
            mainSunMask = clamp(max(dot(N, L), 0.0) * vis * microShadow, 0.0, 1.0);
        }
        float ndl = max(dot(N, L), 0.0);
        direct += rad * ndl * vis * microShadow;
        float3 H = normalize(L + V);
        float specPow = lerp(64.0, 14.0, rough);
        float spec = pow(max(dot(N, H), 0.0), specPow) * (1.0 - rough * 0.85) * 0.28;
        specTotal += rad * spec * vis * step(0.001, ndl);
    }
    float3 shadedAlbedo = lerp(albedo * float3(0.78, 0.90, 1.14), albedo, smoothstep(0.0, 0.55, mainSunMask));
    float3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal;
    lit = garnetFog(lit, worldPosition);
    return float4(lit, 1.0);
}
