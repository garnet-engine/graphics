// Scene lighting helpers for material fragment programs: lights, ambient,
// shadows (including variable-penumbra PCSS), fog, clip planes, scene depth
// and the scene's time, wind and interactor. Importing this module also
// imports `garnet.mesh3d` and `garnet.physical`.
module lighting;

__exported import garnet.mesh3d;

// Elapsed scene time in seconds from Environment3D#time.
public float garnetTime() { return draw.sceneEnv[0].x; }
// Wind: x = time, yz = direction (x, z), w = strength.
public float4 garnetWind() { return draw.sceneEnv[0]; }
// World-space foliage/fluid interactor position (xyz) and radius (w).
public float4 garnetInteractor() { return draw.sceneEnv[1]; }

// Interleaved gradient noise (Jorge Jimenez) for stable per-pixel filter rotation.
public float garnetInterleavedGradientNoise(float2 screenPos) {
    return frac(52.9829189 * frac(dot(screenPos, float2(0.06711056, 0.00583715))));
}

// Golden-angle Vogel disk sample for Poisson-like shadow/blur kernels.
public float2 garnetVogelDiskSample(int index, int sampleCount, float phi) {
    float r = sqrt((float(index) + 0.5) / float(sampleCount));
    float theta = float(index) * 2.39996323 + phi;
    return float2(cos(theta), sin(theta)) * r;
}

// True when *worldPosition* lies on the clipped side of the frame's ClipPlane3D.
public bool garnetClipped(float3 worldPosition) {
    return dot(draw.clipPlane.xyz, worldPosition) + draw.clipPlane.w < 0.0;
}

// Raw [0, 1] opaque scene depth at *fragCoord* (for blended draws with reads_scene_depth).
public float garnetSceneDepth(float2 fragCoord) {
    int2 limit = int2(textureExtent(sceneDepthImage)) - 1;
    return sceneDepthImage.Load(int3(clamp(int2(floor(fragCoord)), int2(0), limit), 0)).r;
}

// World-space distance from *worldPosition* to the opaque surface behind it along the view ray.
public float garnetSceneDepthDistance(float2 fragCoord, float3 worldPosition) {
    float d = garnetSceneDepth(fragCoord);
    if (d >= 1.0) return 1e6;
    float2 ndc = fragCoord * draw.sceneDepthParams.xy * 2.0 - 1.0;
    ndc.y *= draw.sceneDepthParams.w;
    float4 sceneWorld = mul(draw.inverseViewProjection, float4(ndc, d, 1.0));
    return length(sceneWorld.xyz / sceneWorld.w - worldPosition);
}

// Smooth [0, 1] feather factor for soft particles, shorelines and volumetric light shafts.
public float garnetSoftFade(float2 fragCoord, float3 worldPosition, float fadeDistance) {
    if (fadeDistance <= 0.0) return 1.0;
    return smoothstep(0.0, fadeDistance, garnetSceneDepthDistance(fragCoord, worldPosition));
}

// Number of active lights, at most 8.
public int garnetLightCount() { return int(draw.environment[0].w); }
// Baked diffuse irradiance from the draw's lightmap (`Material3D#lightmap`),
// or the ambient light when it has none. Lit materials use it in place of
// `garnetAmbient()` so they pick up baked lighting.
public float3 garnetIndirect(Varyings input) {
    if (hasLightmap()) return lightmapIrradiance(input);
    float3 n = dot(input.worldNormal, input.worldNormal) > 0.0
        ? normalize(input.worldNormal)
        : float3(0.0, 1.0, 0.0);
    if (hasProbeVolume()) {
        return probeVolumeIrradiance(input.worldPosition, n);
    }
    float3 probe = diffuseProbe(n, draw.diffuseProbe[0].rgb, draw.diffuseProbe[1].rgb,
        draw.diffuseProbe[2].rgb, draw.diffuseProbe[3].rgb, draw.diffuseProbe[4].rgb, draw.diffuseProbe[5].rgb);
    return draw.environment[0].rgb + probe;
}
// Ambient light color, already scaled.
public float3 garnetAmbient() { return draw.environment[0].rgb; }
// World-space camera position.
public float3 garnetEyePosition() { return draw.environment[2].xyz; }
// True for a directional light.
public bool garnetDirectional(int index) { return draw.environment[4 + 2 * index].w == 0.0; }

// Unit direction from the surface toward light *index* and its incoming radiance,
// including range falloff and spot cones but not shadowing.
public void garnetLight(int index, float3 worldPosition, out float3 direction, out float3 radiance) {
    float4 source = draw.environment[4 + 2 * index];
    float3 toLight = source.w > 0.0 ? source.xyz - worldPosition : source.xyz;
    float distance = max(length(toLight), 1e-6);
    direction = toLight / distance;
    float gain = source.w > 0.0 ? max(1.0 - distance / source.w, 0.0) : 1.0;
    float4 beam = draw.spotCones[index];
    if (dot(beam.xyz, beam.xyz) > 0.0)
        gain *= smoothstep(beam.w, draw.environment[5 + 2 * index].w, dot(-direction, beam.xyz));
    radiance = draw.environment[5 + 2 * index].rgb * gain * gain;
}

public float garnetDecodeShadowDepth(float3 encoded) {
    return dot(encoded, float3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
}

// Visibility in 0..1 from the frame's directional ShadowView3D. Returns 1 outside
// the shadow map or when the frame has no directional shadow. Apply it to the
// first directional light, which is the one the shadow view represents.
public float garnetShadowVisibility(float3 worldPosition) {
    if (!(draw.shadow.w == 1.0 || draw.shadow.w == 3.0)) return 1.0;
    float4 projected = mul(draw.shadowView, float4(worldPosition, 1.0));
    float3 q = projected.xyz / projected.w;
    if (projected.w <= 0.0 || any(abs(q.xy) > float2(1.0)) || q.z < 0.0 || q.z > 1.0) return 1.0;
    float2 uv = shadowAtlasUV(q.xy);
    float2 texel = 1.0 / textureExtent(shadowImage);
    int radius = draw.shadow.w == 3.0 ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++)
        for (int x = -radius; x <= radius; x++) {
            float depth = garnetDecodeShadowDepth(shadowImage.SampleLevel(uv + float2(x, y) * texel, 0.0).rgb);
            blocked += q.z - draw.shadow.x > depth ? 1.0 : 0.0;
        }
    return 1.0 - draw.shadow.y * blocked / (radius == 1 ? 9.0 : 1.0);
}

float garnetTilePCSS(float3 biasedPos, float4x4 vp, float4 tileRect, float depthBias, float strength, float phi, float penumbraScale) {
    float4 proj = mul(vp, float4(biasedPos, 1.0));
    float3 q = proj.xyz / proj.w;
    if (proj.w <= 0.0 || any(abs(q.xy) > float2(0.995)) || q.z < 0.0 || q.z > 1.0) return 1.0;
    float2 atlasSize = textureExtent(shadowImage);
    float2 tilePx = tileRect.zw * atlasSize;
    float2 localUV = q.xy * float2(0.5, -0.5) + 0.5;
    float2 basePx = localUV * tilePx;
    float flip = draw.options.z;
    float blockerSum = 0.0;
    int blockers = 0;
    float searchRadius = 5.5;
    for (int i = 0; i < 8; i++) {
        float2 at = clamp(basePx + garnetVogelDiskSample(i, 8, phi) * searchRadius, float2(0.5), tilePx - 0.5);
        float2 uv = tileRect.xy + at / atlasSize;
        uv.y = lerp(uv.y, 1.0 - uv.y, flip);
        float d = garnetDecodeShadowDepth(shadowImage.SampleLevel(uv, 0.0).rgb);
        if (d < q.z - depthBias) {
            blockerSum += d;
            blockers++;
        }
    }
    if (blockers == 0) return 1.0;
    float avgBlocker = blockerSum / float(blockers);
    float blockerDist = max(q.z - avgBlocker, 0.0);
    float filterRadius = clamp(1.15 + blockerDist * penumbraScale, 1.15, 7.5);
    float occluded = 0.0;
    for (int i = 0; i < 16; i++) {
        float2 at = clamp(basePx + garnetVogelDiskSample(i, 16, phi) * filterRadius, float2(0.5), tilePx - 0.5);
        float2 uv = tileRect.xy + at / atlasSize;
        uv.y = lerp(uv.y, 1.0 - uv.y, flip);
        float d = garnetDecodeShadowDepth(shadowImage.SampleLevel(uv, 0.0).rgb);
        occluded += (q.z - depthBias > d) ? 1.0 : 0.0;
    }
    return 1.0 - strength * (occluded / 16.0);
}

// Variable-penumbra 16-tap Vogel-disk PCSS visibility supporting both 2-3 split
// CascadedShadow3D and single directional ShadowView3D maps.
public float garnetShadowPCSS(float3 worldPos, float3 geomN, float3 sunDir, float2 screenPos) {
    float ndlGeom = clamp(dot(geomN, sunDir), 0.0, 1.0);
    float phi = garnetInterleavedGradientNoise(screenPos) * 6.2831853;
    if (draw.shadow.w == 4.0 || draw.shadow.w == 5.0) {
        int count = int(draw.cascadeShadow[13].x);
        if (count < 2) return 1.0;
        float4x4 v0 = fromColumns(draw.cascadeShadow[0], draw.cascadeShadow[1], draw.cascadeShadow[2], draw.cascadeShadow[3]);
        float4x4 v1 = fromColumns(draw.cascadeShadow[4], draw.cascadeShadow[5], draw.cascadeShadow[6], draw.cascadeShadow[7]);
        float4x4 v2 = fromColumns(draw.cascadeShadow[8], draw.cascadeShadow[9], draw.cascadeShadow[10], draw.cascadeShadow[11]);
        float3 biasedBase = worldPos + geomN * (0.060 + 0.110 * (1.0 - ndlGeom));
        int chosen = -1;
        float edge = 0.0;
        for (int i = 0; i < 3; i++) {
            if (i >= count) break;
            float4x4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
            float4 clip = mul(vp, float4(biasedBase, 1.0));
            float3 q = clip.xyz / clip.w;
            if (clip.w > 0.0 && abs(q.x) <= 0.99 && abs(q.y) <= 0.99 && q.z >= 0.0 && q.z <= 1.0) {
                chosen = i;
                edge = max(abs(q.x), abs(q.y));
                break;
            }
        }
        if (chosen < 0) return 1.0;
        float4 rect = draw.cascadeShadow[14];
        float tileW = rect.z / float(count);
        float baseBias = draw.cascadeShadow[13].y * (1.0 + 1.35 * (1.0 - ndlGeom));
        float strength = draw.cascadeShadow[13].z;
        float cScale0 = chosen == 0 ? 1.0 : (chosen == 1 ? 1.85 : 3.0);
        float3 b0 = worldPos + geomN * ((0.055 + 0.095 * (1.0 - ndlGeom)) * cScale0);
        float4x4 vp0 = chosen == 0 ? v0 : (chosen == 1 ? v1 : v2);
        float4 r0 = float4(rect.x + float(chosen) * tileW, rect.y, tileW, rect.w);
        float vis0 = garnetTilePCSS(b0, vp0, r0, baseBias * cScale0, strength, phi, 130.0 / cScale0);
        float blendWidth = draw.cascadeShadow[12].w;
        if (blendWidth > 0.0 && chosen + 1 < count) {
            float factor = smoothstep(1.0 - blendWidth, 1.0, edge);
            if (factor > 0.0) {
                int next = chosen + 1;
                float cScale1 = next == 1 ? 1.85 : 3.0;
                float3 b1 = worldPos + geomN * ((0.055 + 0.095 * (1.0 - ndlGeom)) * cScale1);
                float4x4 vp1 = next == 1 ? v1 : v2;
                float4 r1 = float4(rect.x + float(next) * tileW, rect.y, tileW, rect.w);
                float vis1 = garnetTilePCSS(b1, vp1, r1, baseBias * cScale1, strength, phi, 130.0 / cScale1);
                return lerp(vis0, vis1, factor);
            }
        }
        return vis0;
    }
    if (!(draw.shadow.w == 1.0 || draw.shadow.w == 3.0)) return 1.0;
    float3 biasedPos = worldPos + geomN * (0.055 + 0.095 * (1.0 - ndlGeom));
    float depthBias = draw.shadow.x * (1.0 + 1.35 * (1.0 - ndlGeom));
    float4 proj = mul(draw.shadowView, float4(biasedPos, 1.0));
    float3 q = proj.xyz / proj.w;
    if (proj.w <= 0.0 || any(abs(q.xy) > float2(0.995)) || q.z < 0.0 || q.z > 1.0) return 1.0;
    float2 uv = shadowAtlasUV(q.xy);
    float2 texel = 1.0 / textureExtent(shadowImage);
    float blockerSum = 0.0;
    int blockers = 0;
    for (int i = 0; i < 8; i++) {
        float2 off = garnetVogelDiskSample(i, 8, phi) * 6.5 * texel;
        float d = garnetDecodeShadowDepth(shadowImage.SampleLevel(clamp(uv + off, float2(0.001), float2(0.999)), 0.0).rgb);
        if (d < q.z - depthBias) {
            blockerSum += d;
            blockers++;
        }
    }
    if (blockers == 0) return 1.0;
    float filterRadius = clamp(1.25 + max(q.z - blockerSum / float(blockers), 0.0) * 140.0, 1.25, 8.5);
    float occluded = 0.0;
    for (int i = 0; i < 16; i++) {
        float2 off = garnetVogelDiskSample(i, 16, phi) * filterRadius * texel;
        float d = garnetDecodeShadowDepth(shadowImage.SampleLevel(clamp(uv + off, float2(0.001), float2(0.999)), 0.0).rgb);
        occluded += (q.z - depthBias > d) ? 1.0 : 0.0;
    }
    return 1.0 - draw.shadow.y * (occluded / 16.0);
}

// The distance fog's colour seen along *view* (unit, from the eye): its own
// colour plus the first directional light scattered toward the eye
// (Henyey-Greenstein phase, scaled so even scattering is 1), from the sun's
// direction in environment[22] when one is set.
public float3 garnetFogColor(float3 view) {
    float3 color = draw.environment[1].rgb;
    if (draw.environment[3].y <= 0.0) return color;
    for (int i = 0; i < int(draw.environment[0].w); i++) {
        float4 source = draw.environment[4 + 2 * i];
        if (source.w != 0.0) continue;
        float g = draw.environment[3].z;
        float3 sun = length(draw.environment[22].xyz) > 0.0 ? draw.environment[22].xyz : source.xyz;
        float c = dot(view, normalize(sun));
        float phase = (1.0 - g * g) / pow(max(1.0 + g * g - 2.0 * g * c, 1e-4), 1.5);
        return color + draw.environment[5 + 2 * i].rgb * draw.environment[3].y * phase;
    }
    return color;
}

// Applies the environment's distance and ground fog.
public float3 garnetFog(float3 rgb, float3 worldPosition) {
    float height = worldPosition.y - draw.environment[3].x;
    float3 offset = worldPosition - draw.environment[2].xyz;
    float fog = draw.environment[1].w * length(offset) * exp(clamp(-height * draw.environment[2].w, -20.0, 20.0));
    rgb = lerp(rgb, garnetFogColor(offset / max(length(offset), 1e-6)), 1.0 - exp(-fog * fog));
    float local = draw.environment[20].w * length(worldPosition - draw.environment[2].xyz) *
        exp(clamp(-(worldPosition.y - draw.environment[21].x) * draw.environment[21].y, -20.0, 20.0));
    return lerp(rgb, draw.environment[20].rgb, 1.0 - exp(-local * local));
}

// The material's base-texture coordinate for *texcoord*: the draw's UV
// transform (texture regions) applied, in the texture's storage orientation.
public float2 garnetBaseUV(float2 texcoord) {
    float3 point = float3(texcoord, 1.0);
    float2 uv = float2(dot(draw.uvU.xyz, point), dot(draw.uvV.xyz, point));
    return draw.options.y > 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}
