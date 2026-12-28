// Garnet's built-in 3D mesh program: the shared vertex stage (skinning,
// vertex colors, outline shells) and the lit fragment stage (physical and
// Lambert lighting, shadows, probes, environment reflection, fog, soft depth
// and shadow-depth encoding).
//
// Compile with column-major matrix layout. Every backend's artifact is
// generated from this file; see `shaders/README.md`.
import garnet.lighting;

[shader("vertex")]
// SV_VulkanInstanceID is gl_InstanceIndex and SV_VulkanVertexID is gl_VertexIndex:
// neither requires the Vulkan shaderDrawParameters feature.
Varyings mesh3dVertex(VertexInput input, uint instance : SV_VulkanInstanceID, uint vertexId : SV_VulkanVertexID) {
    return meshVertex(input, instance, vertexId);
}

float cascadeShadowVisibility(float3 worldPosition) {
    float4x4 cv0 = fromColumns(draw.cascadeShadow[0], draw.cascadeShadow[1], draw.cascadeShadow[2], draw.cascadeShadow[3]);
    float4x4 cv1 = fromColumns(draw.cascadeShadow[4], draw.cascadeShadow[5], draw.cascadeShadow[6], draw.cascadeShadow[7]);
    float4x4 cv2 = fromColumns(draw.cascadeShadow[8], draw.cascadeShadow[9], draw.cascadeShadow[10], draw.cascadeShadow[11]);
    return cascadeVisibility(shadowImage, worldPosition, cv0, cv1, cv2,
        draw.cascadeShadow[12], draw.cascadeShadow[13], draw.cascadeShadow[14],
        textureExtent(shadowImage), draw.options.z);
}

// The color of `Frame3D#debug_view` *view* (a `DebugView3D` value other
// than Lit) for one fragment.
float4 debugViewColor(int view, float3 albedo, float3 normal, float3 worldPosition, float alpha) {
    if (view == 1) return float4(0.82, 0.9, 1.0, 1.0);
    if (view == 2) return float4(albedo * alpha, alpha);
    if (view == 3) return float4(normal * 0.5 + 0.5, 1.0);
    if (view == 4) {
        float near = exp(-length(worldPosition - draw.environment[2].xyz) * 0.04);
        return float4(near, near, near, 1.0);
    }
    // Shader complexity uses a per-program heat color, independent of texture,
    // vertex paint and lighting. Keep the normal cutout and alpha coverage.
    if (view == 7) return float4(draw.tint.rgb * alpha, alpha);
    if (view == 5) return float4(0.11, 0.045, 0.018, 0.11);
    float4x4 cv0 = fromColumns(draw.cascadeShadow[0], draw.cascadeShadow[1], draw.cascadeShadow[2], draw.cascadeShadow[3]);
    float4x4 cv1 = fromColumns(draw.cascadeShadow[4], draw.cascadeShadow[5], draw.cascadeShadow[6], draw.cascadeShadow[7]);
    float4x4 cv2 = fromColumns(draw.cascadeShadow[8], draw.cascadeShadow[9], draw.cascadeShadow[10], draw.cascadeShadow[11]);
    int cascade = cascadeIndex(worldPosition, cv0, cv1, cv2, draw.cascadeShadow[13]);
    float3 band = cascade == 0 ? float3(1.0, 0.25, 0.2) : (cascade == 1 ? float3(0.25, 1.0, 0.3)
        : (cascade == 2 ? float3(0.3, 0.45, 1.0) : float3(0.5)));
    float shade = dot(albedo, float3(0.299, 0.587, 0.114)) * 0.5 + 0.5;
    return float4(band * shade, 1.0);
}

[shader("fragment")]
float4 mesh3dFragment(Varyings input, bool front : SV_IsFrontFace) : SV_Target {
    float3 worldPosition = input.worldPosition;
    float3 worldNormal = input.worldNormal;
    float4 fragCoord = input.position;
    if (dot(draw.clipPlane.xyz, worldPosition) + draw.clipPlane.w < 0.0) discard;
    float4 texel = base.Sample(garnetBaseUV(uvSet(input, draw.material.w)));
    float alpha = draw.tint.a * texel.a * input.vertexColor.a;
    if (draw.material.x == 1.0 && alpha < draw.material.y) discard;
    if (draw.shadow.z == 2.0) return float4(draw.tint.rgb, 1.0);
    if (draw.shadow.z == 1.0) {
        float3 encoded = frac(clamp(fragCoord.z, 0.0, 0.99999994) * float3(1.0, 255.0, 65025.0));
        encoded.xy -= encoded.yz / 255.0;
        return float4(encoded, 1.0);
    }
    if (draw.shadow.z == 3.0) {
        float2 currNdc = input.currClip.xy / max(abs(input.currClip.w), 1e-6);
        float2 prevNdc = input.prevClip.xy / max(abs(input.prevClip.w), 1e-6);
        float2 currUV = float2(currNdc.x * 0.5 + 0.5, 0.5 - currNdc.y * 0.5);
        float2 prevUV = float2(prevNdc.x * 0.5 + 0.5, 0.5 - prevNdc.y * 0.5);
        float2 vel = currUV - prevUV;
        return float4(vel.x, vel.y, 0.0, 1.0);
    }
    if (draw.material.x != 2.0 && draw.material.x != 4.0) alpha = 1.0;
    if ((draw.material.x == 2.0 || draw.material.x == 4.0) && draw.sceneDepthParams.z > 0.0) {
        int2 limit = int2(textureExtent(sceneDepthImage)) - 1;
        float sceneD = sceneDepthImage.Load(int3(clamp(int2(floor(fragCoord.xy)), int2(0), limit), 0)).r;
        if (sceneD < 1.0) {
            float2 ndc = fragCoord.xy * draw.sceneDepthParams.xy * 2.0 - 1.0;
            ndc.y *= draw.sceneDepthParams.w;
            float4 sceneWorld = mul(draw.inverseViewProjection, float4(ndc, sceneD, 1.0));
            float delta = length(sceneWorld.xyz / sceneWorld.w - worldPosition);
            alpha *= smoothstep(0.0, draw.sceneDepthParams.z, delta);
        }
    }
    if (draw.attributes.z > 0.0) texel.rgb = texel.a > 0.0 ? texel.rgb / texel.a : float3(0.0);
    float3 geomNormal = dot(worldNormal, worldNormal) > 0.0
        ? (front ? 1.0 : -1.0) * normalize(worldNormal)
        : flatNormal(worldPosition);
    float3 normal = geomNormal;
    float3 mappedEmission = draw.emission.rgb;
    float metallic = draw.physical.y;
    float roughness = draw.physical.z;
    float ambientOcclusion = 1.0;
    if (draw.mapFlags.x != 0.0) {
        float3 factors = metallicRoughnessMap.Sample(orientedUV(uvSet(input, mapUVSet(draw.mapFlags.x)), draw.mapFlags.x)).rgb;
        roughness *= factors.g;
        metallic *= factors.b;
    }
    if (draw.mapFlags.y != 0.0) {
        float2 normalUV = uvSet(input, mapUVSet(draw.mapFlags.y));
        float3 encoded = normalMap.Sample(orientedUV(normalUV, draw.mapFlags.y)).rgb;
        if (draw.probeGrid.w > 0.5) {
            normal = mappedNormalTangent(normal, input.worldTangent, encoded, draw.physical.w);
        } else {
            normal = mappedNormal(normal, ddx(worldPosition), ddyUp(worldPosition),
                                  ddx(normalUV), ddyUp(normalUV), encoded, draw.physical.w);
        }
    }
    if (draw.shadow.z == 4.0) {
        return float4(normal * 0.5 + 0.5, roughness);
    }
    if (draw.mapFlags.z != 0.0)
        ambientOcclusion = lerp(1.0, occlusionMap.Sample(orientedUV(uvSet(input, mapUVSet(draw.mapFlags.z)), draw.mapFlags.z)).r, draw.emission.w);
    if (draw.mapFlags.w != 0.0)
        mappedEmission *= emissiveMap.Sample(orientedUV(uvSet(input, mapUVSet(draw.mapFlags.w)), draw.mapFlags.w)).rgb;
    float3 albedo = texel.rgb * draw.tint.rgb * input.vertexColor.rgb;
    int debugView = int(draw.options.w + 0.5);
    if (debugView != 0) {
        // Inspect the resolved material before lighting. UVs use the authored
        // coordinate set, independent of atlas placement and backend orientation.
        if (debugView == 8) return float4(float3(roughness * alpha), alpha);
        if (debugView == 9) return float4(float3(metallic * alpha), alpha);
        if (debugView == 10) return float4(float3(frac(uvSet(input, draw.material.w)), 0.2) * alpha, alpha);
        if (debugView == 11) return float4(float3(ambientOcclusion * alpha), alpha);
        if (debugView == 12) return float4(mappedEmission * alpha, alpha);
        return debugViewColor(debugView, albedo, normal, worldPosition, alpha);
    }
    float3 toEye = draw.environment[2].xyz - worldPosition;
    float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 0.000001));
    float3 light = draw.environment[0].rgb;
    float3 probe = diffuseProbe(normal, draw.diffuseProbe[0].rgb, draw.diffuseProbe[1].rgb,
        draw.diffuseProbe[2].rgb, draw.diffuseProbe[3].rgb, draw.diffuseProbe[4].rgb, draw.diffuseProbe[5].rgb);
    // A baked lightmap replaces ambient + probe; otherwise an SH9 probe volume
    // replaces the 6-axis diffuse probe.
    if (hasLightmap()) {
        light = lightmapIrradiance(input);
        probe = float3(0.0);
    } else if (hasProbeVolume()) {
        probe = probeVolumeIrradiance(worldPosition, normal);
    }
    float3 reflected = (light + probe) * albedo * (1.0 - metallic) * ambientOcclusion;
    if (draw.physical.x > 0.0) {
        float probeW = 0.0;
        if (draw.reflectionOrigin.w > 0.0) {
            probeW = reflectionProbeWeight(worldPosition, draw.reflectionBoundsMin.xyz,
                draw.reflectionBoundsMax.xyz, draw.reflectionBoundsMax.w);
            if (probeW > 0.0) {
                reflected += ambientOcclusion * probeW * specularReflectionProbe(
                    reflectionProbeImage, worldPosition, normal, eye, albedo, metallic, roughness,
                    draw.reflectionBoundsMin, draw.reflectionBoundsMax, draw.reflectionOrigin,
                    textureExtent(reflectionProbeImage), draw.clusterDepthParams.w, draw.clusterParams.z);
            }
        }
        // Keep just one rough environment filter in the shader, also when
        // fading a local probe out across its boundary.
        if (probeW < 1.0 && draw.environment[21].z > 0.0) {
            reflected += ambientOcclusion * (1.0 - probeW) * specularEnvironment(
                specularImage, normal, eye, albedo, metallic, roughness,
                draw.environment[21].z, draw.environment[21].w);
        }
    }
    float visibility = 1.0;
    bool directionalShadow = draw.shadow.w == 1.0 || draw.shadow.w == 3.0 || draw.shadow.w == 4.0 || draw.shadow.w == 5.0;
    if (draw.shadow.w == 2.0) {
        float3 q = cubeShadowCoordinates(worldPosition - column(draw.shadowView, 3).xyz, draw.shadowView,
                                         textureExtent(shadowImage));
        float depth = unpackDepth(shadowImage.SampleLevel(draw.options.z > 0.0 ? float2(q.x, 1.0 - q.y) : q.xy, 0.0).rgb);
        visibility = q.z - draw.shadow.x > depth ? 1.0 - draw.shadow.y : 1.0;
    } else if (draw.shadow.w == 5.0) {
        float3 sunDir = float3(0.0, 1.0, 0.0);
        for (int s = 0; s < int(draw.environment[0].w); s++) {
            if (draw.environment[4 + 2 * s].w == 0.0) {
                sunDir = normalize(draw.environment[4 + 2 * s].xyz);
                break;
            }
        }
        visibility = garnetShadowPCSS(worldPosition, geomNormal, sunDir, fragCoord.xy);
    } else if (draw.shadow.w == 4.0) {
        visibility = cascadeShadowVisibility(worldPosition);
    } else if (directionalShadow) {
        float4 projected = mul(draw.shadowView, float4(worldPosition, 1.0));
        float3 q = projected.xyz / projected.w;
        if (projected.w > 0.0 && all(abs(q.xy) <= float2(1.0)) && q.z >= 0.0 && q.z <= 1.0) {
            float2 shadowUV = shadowAtlasUV(q.xy);
            float2 texelSize = 1.0 / textureExtent(shadowImage);
            int radius = draw.shadow.w == 3.0 ? 1 : 0;
            float blocked = 0.0;
            for (int y = -radius; y <= radius; y++) {
                for (int x = -radius; x <= radius; x++) {
                    float depth = unpackDepth(shadowImage.SampleLevel(shadowUV + float2(x, y) * texelSize, 0.0).rgb);
                    blocked += q.z - draw.shadow.x > depth ? 1.0 : 0.0;
                }
            }
            visibility = 1.0 - draw.shadow.y * blocked / (radius == 1 ? 9.0 : 1.0);
        }
    }
    for (int i = 0; i < int(draw.environment[0].w); i++) {
        float4 source = draw.environment[4 + 2 * i];
        float3 toLight = source.w > 0.0 ? source.xyz - worldPosition : source.xyz;
        float distance = max(length(toLight), 1e-6);
        float gain = source.w > 0.0 ? max(1.0 - distance / source.w, 0.0) : 1.0;
        float4 beam = draw.spotCones[i];
        gain *= spotGain(beam.xyz, draw.environment[5 + 2 * i].w, beam.w, toLight / distance);
        bool caster = (directionalShadow && source.w == 0.0) ||
            (draw.shadow.w == 2.0 && source.w > 0.0 && length(source.xyz - column(draw.shadowView, 3).xyz) < 1e-4);
        float occlusion = caster ? visibility : 1.0;
        if (caster) visibility = 1.0;
        int slot = i * 6;
        float4 settings = draw.boundShadow[slot + 5];
        if (settings.z == 4.0 || settings.z == 5.0) {
            occlusion *= cascadeShadowVisibility(worldPosition);
        } else if (settings.z > 0.0) {
            float4x4 view = fromColumns(draw.boundShadow[slot], draw.boundShadow[slot + 1],
                                        draw.boundShadow[slot + 2], draw.boundShadow[slot + 3]);
            occlusion *= boundVisibility(shadowImage, worldPosition, view, draw.boundShadow[slot + 4], settings,
                textureExtent(shadowImage), draw.options.z);
        }
        float3 radiance = draw.environment[5 + 2 * i].rgb * gain * gain * occlusion;
        float3 direction = toLight / distance;
        if (draw.physical.x > 0.0)
            reflected += radiance * physicalLight(albedo, normal, eye, direction, metallic, roughness);
        else
            light += radiance * max(dot(normal, direction), 0.0);
    }
    int extraCount = min(int(draw.clusterParams.x + 0.5), 248);
    if (extraCount > 0) {
        int extraRows = max(int(textureExtent(clusterDataImage).y + 0.5), 1);
        bool useCluster = draw.clusterGridParams.w > 0.5;
        int gridRow = 0;
        int loopCount = extraCount;
        if (useCluster) {
            int tilesX = max(int(draw.clusterGridParams.x + 0.5), 1);
            int tilesY = max(int(draw.clusterGridParams.y + 0.5), 1);
            int slicesZ = max(int(draw.clusterGridParams.z + 0.5), 1);
            float2 ndc = input.currClip.xy / max(abs(input.currClip.w), 1e-6);
            int tx = clamp(int(floor((ndc.x * 0.5 + 0.5) * float(tilesX))), 0, tilesX - 1);
            int ty = clamp(int(floor((ndc.y * 0.5 + 0.5) * float(tilesY))), 0, tilesY - 1);
            float viewDepth = max(-dot(draw.clusterViewZ, float4(worldPosition, 1.0)), draw.clusterDepthParams.x);
            int sz = clamp(int(floor(log(viewDepth / max(draw.clusterDepthParams.x, 1e-6)) * draw.clusterDepthParams.y * float(slicesZ))), 0, slicesZ - 1);
            int clusterIdx = sz * (tilesX * tilesY) + ty * tilesX + tx;
            int gridRows = max(int(textureExtent(clusterGridImage).y + 0.5), 1);
            gridRow = draw.clusterDepthParams.z > 0.5 ? (gridRows - 1 - clusterIdx) : clusterIdx;
            loopCount = min(int(clusterGridImage.Load(int3(0, gridRow, 0)).x + 0.5), 64);
        }
        for (int k = 0; k < 248; k++) {
            if (k >= loopCount) break;
            int e = k;
            if (useCluster) {
                float4 packed = clusterGridImage.Load(int3(1 + (k >> 2), gridRow, 0));
                int lane = k & 3;
                float rawIdx = lane == 0 ? packed.x : (lane == 1 ? packed.y : (lane == 2 ? packed.z : packed.w));
                e = int(rawIdx + 0.5);
                if (e < 0 || e >= extraCount) continue;
            }
            int row = draw.clusterParams.y > 0.5 ? (extraRows - 1 - e) : e;
            float4 source = clusterDataImage.Load(int3(0, row, 0));
            float4 colorData = clusterDataImage.Load(int3(1, row, 0));
            float4 spotData = clusterDataImage.Load(int3(2, row, 0));
            float3 toLight = source.w > 0.0 ? source.xyz - worldPosition : source.xyz;
            float distance = max(length(toLight), 1e-6);
            if (source.w > 0.0 && distance >= source.w) continue;
            float gain = source.w > 0.0 ? max(1.0 - distance / source.w, 0.0) : 1.0;
            float3 direction = toLight / distance;
            gain *= spotGain(spotData.xyz, colorData.w, spotData.w, direction);
            float3 radiance = colorData.rgb * gain * gain;
            if (draw.physical.x > 0.0)
                reflected += radiance * physicalLight(albedo, normal, eye, direction, metallic, roughness);
            else
                light += radiance * max(dot(normal, direction), 0.0);
        }
    }
    float3 rgb = draw.material.z > 0.0 ? albedo : (draw.physical.x > 0.0 ? reflected + mappedEmission : albedo * light);
    float height = worldPosition.y - draw.environment[3].x;
    float fog = draw.environment[1].w * length(worldPosition - draw.environment[2].xyz) *
        exp(clamp(-height * draw.environment[2].w, -20.0, 20.0));
    // The fog lit by the first directional light, scattered toward the eye
    // (Henyey-Greenstein phase, scaled so even scattering is 1).
    float3 fogOffset = worldPosition - draw.environment[2].xyz;
    float3 fogView = fogOffset / max(length(fogOffset), 1e-6);
    float3 fogColor = draw.environment[1].rgb;
    if (draw.environment[3].y > 0.0) {
        for (int i = 0; i < int(draw.environment[0].w); i++) {
            if (draw.environment[4 + 2 * i].w != 0.0) continue;
            float g = draw.environment[3].z;
            float3 sun = length(draw.environment[22].xyz) > 0.0 ? draw.environment[22].xyz : draw.environment[4 + 2 * i].xyz;
            float c = dot(fogView, normalize(sun));
            fogColor += draw.environment[5 + 2 * i].rgb * draw.environment[3].y * (1.0 - g * g) /
                pow(max(1.0 + g * g - 2.0 * g * c, 1e-4), 1.5);
            break;
        }
    }
    rgb = lerp(rgb, fogColor, 1.0 - exp(-fog * fog));
    float localFog = draw.environment[20].w * length(worldPosition - draw.environment[2].xyz) *
        exp(clamp(-(worldPosition.y - draw.environment[21].x) * draw.environment[21].y, -20.0, 20.0));
    rgb = lerp(rgb, draw.environment[20].rgb, 1.0 - exp(-localFog * localFog));
    if (draw.material.x == 4.0) {
        return float4(lerp(float3(1.0), rgb, alpha), alpha);
    }
    return float4(rgb * alpha, alpha);
}
