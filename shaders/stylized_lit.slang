// Stylized PBR-lite lit surface (`Materials3D.stylized_lit`): derivative
// cotangent TBN, optional 6-layer parallax occlusion mapping, height
// micro-shadowing, wet shoreline darkening and 16-tap cascaded PCSS soft
// shadows. Roughness comes from the physical material's roughness, the
// normal scale from its normal scale and the parallax depth from its
// occlusion strength; the height lives in the normal map's alpha.
import garnet.lighting;
import garnet.noise;

struct StylizedLitParameters {
    // World height of the water surface that darkens the wet shoreline.
    [Label("Water level")] float waterY;
    // Darken and smooth the surface below and just above the water level.
    [Label("Wet shoreline")] bool wetLine;
    [Range(0, 2)] [Label("Specular strength")] float specularStrength;
    // Strength of the world-space albedo variation noise.
    [Range(0, 1)] [Label("World variation")] float worldVariation;
};

[[vk::binding(9, 0)]] ConstantBuffer<StylizedLitParameters> parameters;

[shader("fragment")]
float4 stylizedLitFragment(Varyings input, bool front : SV_IsFrontFace) : SV_Target {
    float3 worldPosition = input.worldPosition;
    float2 uv = garnetBaseUV(input.texcoord);
    // Screen-space derivatives before any branch or discard (cotangent frame).
    float3 dp1 = ddx(worldPosition);
    float3 dp2 = ddyUp(worldPosition);
    float2 duv1 = ddx(uv);
    float2 duv2 = ddyUp(uv);
    if (garnetClipped(worldPosition)) discard;

    float3 geomN = length(input.worldNormal) > 1e-4 ? normalize(input.worldNormal) : normalize(cross(dp1, dp2));
    if (!front) geomN = -geomN;
    float3 V = normalize(garnetEyePosition() - worldPosition);
    float3 N = geomN;
    float heightAO = 1.0;
    float curH = 0.5;
    float3 T = float3(1.0, 0.0, 0.0);
    float3 B = float3(0.0, 0.0, 1.0);
    float normalFlag = draw.mapFlags.y;
    bool hasNormal = abs(normalFlag) > 0.5;
    bool hasOcclusion = abs(draw.mapFlags.z) > 0.5;
    float nScale = draw.physical.x > 0.5 ? draw.physical.w : 1.0;
    float pomScale = (!hasOcclusion && draw.physical.x > 0.5) ? clamp(draw.emission.w, 0.0, 2.0) : (hasOcclusion ? 0.0 : 0.7);

    if (hasNormal) {
        // Christian Schuler's scale-invariant cotangent frame.
        float3 dp2perp = cross(dp2, geomN);
        float3 dp1perp = cross(geomN, dp1);
        T = dp2perp * duv1.x + dp1perp * duv2.x;
        B = dp2perp * duv1.y + dp1perp * duv2.y;
        float maxLen2 = max(dot(T, T), dot(B, B));
        if (maxLen2 > 1e-10) {
            float invMax = rsqrt(maxLen2);
            T *= invMax;
            B *= invMax;

            float pomDepth = pomScale * 0.014;
            if (pomDepth > 0.0005) {
                float3 vTS = float3(dot(T, V), dot(B, V), dot(geomN, V));
                float2 deltaUV = (vTS.xy / max(abs(vTS.z), 0.45)) * pomDepth / 6.0;
                float2 curUV = uv;
                float layerDepth = 1.0 / 6.0;
                float curLayer = 0.0;
                float mapDepth = 1.0 - normalMap.SampleGrad(orientedUV(curUV, normalFlag), duv1, duv2).a;
                for (int i = 0; i < 6; i++) {
                    if (curLayer >= mapDepth) break;
                    curUV -= deltaUV;
                    mapDepth = 1.0 - normalMap.SampleGrad(orientedUV(curUV, normalFlag), duv1, duv2).a;
                    curLayer += layerDepth;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float beforeD = (1.0 - normalMap.SampleGrad(orientedUV(prevUV, normalFlag), duv1, duv2).a) - (curLayer - layerDepth);
                float wPom = clamp(afterD / max(afterD - beforeD, 1e-4), 0.0, 1.0);
                uv = lerp(curUV, prevUV, wPom);
            }

            float4 nm = normalMap.SampleGrad(orientedUV(uv, normalFlag), duv1, duv2);
            curH = nm.a;
            float3 tsN = float3((nm.xy * 2.0 - 1.0) * (nScale * 1.55), max(nm.z * 2.0 - 1.0, 0.25));
            N = normalize(T * tsN.x + B * tsN.y + geomN * tsN.z);
            heightAO = lerp(0.84, 1.04, curH);
        } else {
            hasNormal = false;
        }
    }

    float4 texel = base.SampleGrad(uv, duv1, duv2);
    if (draw.attributes.z > 0.0 && texel.a > 0.0) texel.rgb /= texel.a;
    float alpha = draw.tint.a * texel.a * input.vertexColor.a;
    if (draw.material.x == 1.0 && alpha < draw.material.y) discard;

    float3 albedo = texel.rgb * draw.tint.rgb * input.vertexColor.rgb;
    if (parameters.worldVariation > 0.0) {
        float macro = g3Noise2D(worldPosition.xz * 0.09 + float2(worldPosition.y * 0.14, 3.1)) - 0.5;
        float fine = g3Noise2D(worldPosition.xz * 0.34 - float2(worldPosition.y * 0.28, 7.3)) - 0.5;
        albedo *= 1.0 + (macro * 0.65 + fine * 0.35) * parameters.worldVariation * 1.4;
    }

    // Physical PBR maps (ORM metallic/roughness, baked occlusion, emissive).
    float metallic = draw.physical.x > 0.5 ? draw.physical.y : 0.0;
    float rough = draw.physical.x > 0.5 ? draw.physical.z : 0.72;
    if (abs(draw.mapFlags.x) > 0.5) {
        float3 mr = metallicRoughnessMap.SampleGrad(orientedUV(uv, draw.mapFlags.x), duv1, duv2).rgb;
        rough = clamp(rough * mr.g, 0.08, 1.0);
        metallic = clamp(metallic * mr.b, 0.0, 1.0);
    }
    float ambientOcclusion = heightAO;
    if (hasOcclusion) {
        float occ = occlusionMap.SampleGrad(orientedUV(uv, draw.mapFlags.z), duv1, duv2).r;
        ambientOcclusion *= lerp(1.0, occ, clamp(draw.emission.w, 0.0, 1.0));
    }
    float3 mappedEmission = draw.emission.rgb;
    if (abs(draw.mapFlags.w) > 0.5) {
        mappedEmission *= emissiveMap.SampleGrad(orientedUV(uv, draw.mapFlags.w), duv1, duv2).rgb;
    }

    // Optional wet shoreline darkening near the water level.
    if (parameters.wetLine) {
        float aboveWater = worldPosition.y - parameters.waterY;
        float wet = 1.0 - smoothstep(-0.08, 0.36, aboveWater);
        albedo *= lerp(1.0, 0.62, wet);
        rough = lerp(rough, 0.14, wet);
    }

    // Soften crossed-quad cutout foliage normals (bushes, ferns, fronds) so orthogonal planes blend smoothly.
    bool isFoliageCard = draw.material.x == 1.0 && !hasNormal;
    if (isFoliageCard) N = normalize(lerp(N, float3(0.0, 1.0, 0.0), 0.65));

    // Hemisphere cool-sky / warm-bounce ambient fill (avoids flat washed-out shade).
    float3 amb = garnetIndirect(input);
    float3 skyFill = amb * float3(0.82, 0.96, 1.18);
    float3 groundBounce = amb * float3(1.02, 0.90, 0.74) * 0.75;
    float3 hemiAmb = lerp(groundBounce, skyFill, N.y * 0.5 + 0.5) * ambientOcclusion;

    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    float3 specTint = lerp(float3(1.0), albedo, metallic);
    if (draw.environment[21].z > 0.0) {
        specTotal += ambientOcclusion * specularEnvironment(specularImage, N, V, albedo,
            metallic, rough, draw.environment[21].z, draw.environment[21].w);
    }
    float mainSunMask = 0.0;
    int count = garnetLightCount();
    bool shadowed = false;
    for (int i = 0; i < 8; i++) {
        if (i >= count) break;
        float3 L;
        float3 rad;
        garnetLight(i, worldPosition, L, rad);
        float vis = 1.0;
        float microShadow = 1.0;
        if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, isFoliageCard ? float3(0.0, 1.0, 0.0) : geomN, L, input.position.xy);
            if (hasNormal && pomScale > 0.001) {
                float2 sunTS = float2(dot(T, L), dot(B, L));
                float2 shUV = uv + sunTS * (0.008 + pomScale * 0.007);
                float hSun = normalMap.SampleGrad(orientedUV(shUV, normalFlag), duv1, duv2).a;
                microShadow = clamp(1.0 - max(0.0, hSun - curH - 0.05) * 0.55, 0.78, 1.0);
            }
            shadowed = true;
            float ndlSun = isFoliageCard ? max((dot(N, L) + 0.45) / 1.45, 0.0) : max(dot(N, L), 0.0);
            mainSunMask = clamp(ndlSun * vis * microShadow, 0.0, 1.0);
        }
        float ndl = max(dot(N, L), 0.0);
        float wrap = isFoliageCard ? max((dot(N, L) + 0.45) / 1.45, 0.0) : max((dot(N, L) + 0.10) / 1.10, 0.0);
        direct += rad * (isFoliageCard ? wrap : (ndl * 0.88 + wrap * 0.12)) * vis * microShadow * lerp(1.0, ambientOcclusion, 0.45);
        float3 H = normalize(L + V);
        float specPow = lerp(64.0, 10.0, rough);
        float spec = pow(max(dot(N, H), 0.0), specPow) * (1.0 - rough * 0.82) * parameters.specularStrength;
        specTotal += rad * specTint * spec * vis * microShadow * step(0.001, ndl);
    }

    // Cool atmospheric chroma shift inside shadows for painterly warmth-vs-cool contrast.
    float3 diffuseBase = albedo * (1.0 - metallic);
    float3 shadedAlbedo = lerp(diffuseBase * float3(0.78, 0.90, 1.14), diffuseBase, smoothstep(0.0, 0.55, mainSunMask));
    float3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal + mappedEmission;
    lit = garnetFog(lit, worldPosition);
    return float4(lit * alpha, alpha);
}
