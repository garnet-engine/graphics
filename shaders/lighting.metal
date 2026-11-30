// Scene lighting interface for custom Metal 3D fragment programs. Add
// GARNET_LIGHTING_PARAMETERS to the fragment's parameter list, then call these
// helpers with GARNET_LIGHTS or GARNET_SHADOW. The renderer binds the same
// buffers and textures for every 3D draw.
#define GARNET_LIGHTING_PARAMETERS \
    constant float4 *garnet_environment [[buffer(3)]], \
    constant float4x4 &garnet_shadow_view [[buffer(5)]], \
    constant float4 &garnet_shadow [[buffer(6)]], \
    constant float4 *garnet_spot_cones [[buffer(9)]], \
    constant float4 &garnet_clip_plane [[buffer(11)]], \
    constant float4x4 &garnet_inv_view_projection [[buffer(12)]], \
    constant float4 &garnet_scene_depth_params [[buffer(13)]], \
    constant float4 *garnet_cascade_shadow [[buffer(14)]], \
    constant float4 *garnet_scene_env [[buffer(15)]], \
    texture2d<float> garnet_shadow_map [[texture(1)]], \
    sampler garnet_shadow_sampler [[sampler(1)]], \
    depth2d<float> garnet_scene_depth [[texture(7)]]
#define GARNET_LIGHTS garnet_environment, garnet_spot_cones
#define GARNET_SHADOW garnet_shadow_map, garnet_shadow_sampler, garnet_shadow_view, garnet_shadow
#define GARNET_SHADOW_CASCADE garnet_shadow_map, garnet_shadow_sampler, garnet_shadow_view, garnet_shadow, garnet_cascade_shadow
#define GARNET_CLIP garnet_clip_plane
#define GARNET_SCENE_DEPTH garnet_scene_depth, garnet_inv_view_projection, garnet_scene_depth_params
#define GARNET_SCENE_ENV garnet_scene_env

inline float garnetTime(constant float4 *scene_env) { return scene_env[0].x; }
inline float4 garnetWind(constant float4 *scene_env) { return scene_env[0]; }
inline float4 garnetInteractor(constant float4 *scene_env) { return scene_env[1]; }

inline float garnetInterleavedGradientNoise(float2 screenPos) {
    return fract(52.9829189f * fract(dot(screenPos, float2(0.06711056f, 0.00583715f))));
}

inline float2 garnetVogelDiskSample(int index, int sampleCount, float phi) {
    float r = sqrt((float(index) + 0.5f) / float(sampleCount));
    float theta = float(index) * 2.39996323f + phi;
    return float2(cos(theta), sin(theta)) * r;
}

// True when `world_position` lies on the clipped side of the frame's ClipPlane3D.
inline bool garnetClipped(float4 clip_plane, float3 world_position) {
    return dot(clip_plane.xyz, world_position) + clip_plane.w < 0.0;
}

// Raw [0, 1] opaque scene depth at `frag_coord` (for blended draws with reads_scene_depth).
inline float garnetSceneDepth(depth2d<float> scene_depth, float2 frag_coord) {
    float2 limit = float2(scene_depth.get_width() - 1, scene_depth.get_height() - 1);
    return scene_depth.read(uint2(clamp(floor(frag_coord), float2(0.0), limit)));
}

// World-space distance from `world_position` to the opaque surface behind it along the view ray.
inline float garnetSceneDepthDistance(depth2d<float> scene_depth, float4x4 inv_vp, float4 params,
                                      float2 frag_coord, float3 world_position) {
    float d = garnetSceneDepth(scene_depth, frag_coord);
    if (d >= 1.0) return 1e6;
    float2 ndc = frag_coord * params.xy * 2.0 - 1.0;
    ndc.y *= params.w;
    float4 scene_world = inv_vp * float4(ndc, d, 1.0);
    return length(scene_world.xyz / scene_world.w - world_position);
}

// Smooth [0, 1] feather factor for soft particles, shorelines, and volumetric light shafts.
inline float garnetSoftFade(depth2d<float> scene_depth, float4x4 inv_vp, float4 params,
                            float2 frag_coord, float3 world_position, float fade_distance) {
    if (fade_distance <= 0.0) return 1.0;
    return smoothstep(0.0, fade_distance, garnetSceneDepthDistance(scene_depth, inv_vp, params, frag_coord, world_position));
}

// Number of active lights, at most 8.
inline int garnetLightCount(constant float4 *environment) { return int(environment[0].w); }
// Ambient light colour, already scaled.
inline float3 garnetAmbient(constant float4 *environment) { return environment[0].rgb; }
// World-space camera position.
inline float3 garnetEyePosition(constant float4 *environment) { return environment[2].xyz; }
inline bool garnetDirectional(constant float4 *environment, int index) { return environment[4 + 2*index].w == 0.0; }

// Unit direction toward light `index` and its radiance with range falloff and
// spot cones, but no shadowing.
inline void garnetLight(constant float4 *environment, constant float4 *spot_cones, int index, float3 world_position,
                        thread float3 &direction, thread float3 &radiance) {
    float4 source = environment[4 + 2*index];
    float3 to_light = source.w > 0.0 ? source.xyz - world_position : source.xyz;
    float distance = max(length(to_light), 1e-6);
    direction = to_light / distance;
    float gain = source.w > 0.0 ? max(1.0 - distance / source.w, 0.0) : 1.0;
    float4 beam = spot_cones[index];
    if (dot(beam.xyz, beam.xyz) > 0.0)
        gain *= smoothstep(beam.w, environment[5 + 2*index].w, dot(-direction, beam.xyz));
    radiance = environment[5 + 2*index].rgb * gain * gain;
}

// Visibility in 0..1 from the frame's directional shadow view.
inline float garnetShadowVisibility(texture2d<float> shadow_map, sampler shadow_sampler, float4x4 shadow_view,
                                    float4 shadow, float3 world_position) {
    if (!(shadow.w == 1.0 || shadow.w == 3.0)) return 1.0;
    float4 projected = shadow_view * float4(world_position, 1.0);
    float3 q = projected.xyz / projected.w;
    if (projected.w <= 0.0 || any(abs(q.xy) > 1.0) || q.z < 0.0 || q.z > 1.0) return 1.0;
    float2 uv = q.xy * float2(0.5, -0.5) + 0.5;
    float2 texel = 1.0 / float2(shadow_map.get_width(), shadow_map.get_height());
    int radius = shadow.w == 3.0 ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++)
        for (int x = -radius; x <= radius; x++) {
            float depth = dot(shadow_map.sample(shadow_sampler, uv + float2(x, y) * texel).rgb, float3(1.0, 1.0/255.0, 1.0/65025.0));
            blocked += q.z - shadow.x > depth ? 1.0 : 0.0;
        }
    return 1.0 - shadow.y * blocked / (radius == 1 ? 9.0 : 1.0);
}

inline float garnetDecodeShadowDepth(float3 enc) {
    return dot(enc, float3(1.0f, 1.0f / 255.0f, 1.0f / 65025.0f));
}

inline float garnetTilePCSS(texture2d<float> shadow_map, sampler shadow_sampler,
                            float3 biasedPos, float4x4 vp, float4 tileRect,
                            float depthBias, float strength, float phi, float penumbraScale) {
    float4 proj = vp * float4(biasedPos, 1.0f);
    float3 q = proj.xyz / proj.w;
    if (proj.w <= 0.0f || any(abs(q.xy) > 0.995f) || q.z < 0.0f || q.z > 1.0f) return 1.0f;

    float2 atlasSize = float2(shadow_map.get_width(), shadow_map.get_height());
    float2 tilePx = tileRect.zw * atlasSize;
    float2 localUV = q.xy * float2(0.5f, -0.5f) + 0.5f;
    float2 basePx = localUV * tilePx;

    float blockerSum = 0.0f;
    int blockers = 0;
    float searchRadius = 5.5f;
    for (int i = 0; i < 8; i++) {
        float2 at = clamp(basePx + garnetVogelDiskSample(i, 8, phi) * searchRadius, float2(0.5f), tilePx - 0.5f);
        float2 uv = tileRect.xy + at / atlasSize;
        float d = garnetDecodeShadowDepth(shadow_map.sample(shadow_sampler, uv).rgb);
        if (d < q.z - depthBias) {
            blockerSum += d;
            blockers++;
        }
    }
    if (blockers == 0) return 1.0f;

    float avgBlocker = blockerSum / float(blockers);
    float blockerDist = max(q.z - avgBlocker, 0.0f);
    float filterRadius = clamp(1.15f + blockerDist * penumbraScale, 1.15f, 7.5f);

    float occluded = 0.0f;
    for (int i = 0; i < 16; i++) {
        float2 at = clamp(basePx + garnetVogelDiskSample(i, 16, phi) * filterRadius, float2(0.5f), tilePx - 0.5f);
        float2 uv = tileRect.xy + at / atlasSize;
        float d = garnetDecodeShadowDepth(shadow_map.sample(shadow_sampler, uv).rgb);
        occluded += (q.z - depthBias > d) ? 1.0f : 0.0f;
    }
    return 1.0f - strength * (occluded / 16.0f);
}

inline float garnetShadowPCSS(texture2d<float> shadow_map, sampler shadow_sampler, float4x4 shadow_view,
                              float4 shadow_cfg, constant float4 *cascade_shadow,
                              float3 worldPos, float3 geomN, float3 sunDir, float2 screenPos) {
    float ndlGeom = clamp(dot(geomN, sunDir), 0.0f, 1.0f);
    float phi = garnetInterleavedGradientNoise(screenPos) * 6.2831853f;
    if (shadow_cfg.w == 4.0f || shadow_cfg.w == 5.0f) {
        int count = int(cascade_shadow[13].x);
        if (count < 2) return 1.0f;
        float4x4 v0 = float4x4(cascade_shadow[0], cascade_shadow[1], cascade_shadow[2], cascade_shadow[3]);
        float4x4 v1 = float4x4(cascade_shadow[4], cascade_shadow[5], cascade_shadow[6], cascade_shadow[7]);
        float4x4 v2 = float4x4(cascade_shadow[8], cascade_shadow[9], cascade_shadow[10], cascade_shadow[11]);
        float3 biasedBase = worldPos + geomN * (0.060f + 0.110f * (1.0f - ndlGeom));
        int chosen = -1;
        float edge = 0.0f;
        for (int i = 0; i < 3; i++) {
            if (i >= count) break;
            float4x4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
            float4 clip = vp * float4(biasedBase, 1.0f);
            float3 q = clip.xyz / clip.w;
            if (clip.w > 0.0f && abs(q.x) <= 0.99f && abs(q.y) <= 0.99f && q.z >= 0.0f && q.z <= 1.0f) {
                chosen = i;
                edge = max(abs(q.x), abs(q.y));
                break;
            }
        }
        if (chosen < 0) return 1.0f;
        float4 rect = cascade_shadow[14];
        float tileW = rect.z / float(count);
        float baseBias = cascade_shadow[13].y * (1.0f + 1.35f * (1.0f - ndlGeom));
        float strength = cascade_shadow[13].z;
        float cScale0 = chosen == 0 ? 1.0f : (chosen == 1 ? 1.85f : 3.0f);
        float3 b0 = worldPos + geomN * ((0.055f + 0.095f * (1.0f - ndlGeom)) * cScale0);
        float4x4 vp0 = chosen == 0 ? v0 : (chosen == 1 ? v1 : v2);
        float4 r0 = float4(rect.x + float(chosen) * tileW, rect.y, tileW, rect.w);
        float vis0 = garnetTilePCSS(shadow_map, shadow_sampler, b0, vp0, r0, baseBias * cScale0, strength, phi, 130.0f / cScale0);
        float blendWidth = cascade_shadow[12].w;
        if (blendWidth > 0.0f && chosen + 1 < count) {
            float factor = smoothstep(1.0f - blendWidth, 1.0f, edge);
            if (factor > 0.0f) {
                int next = chosen + 1;
                float cScale1 = next == 1 ? 1.85f : 3.0f;
                float3 b1 = worldPos + geomN * ((0.055f + 0.095f * (1.0f - ndlGeom)) * cScale1);
                float4x4 vp1 = next == 1 ? v1 : v2;
                float4 r1 = float4(rect.x + float(next) * tileW, rect.y, tileW, rect.w);
                float vis1 = garnetTilePCSS(shadow_map, shadow_sampler, b1, vp1, r1, baseBias * cScale1, strength, phi, 130.0f / cScale1);
                return mix(vis0, vis1, factor);
            }
        }
        return vis0;
    }
    if (!(shadow_cfg.w == 1.0f || shadow_cfg.w == 3.0f)) return 1.0f;
    float3 biasedPos = worldPos + geomN * (0.055f + 0.095f * (1.0f - ndlGeom));
    float depthBias = shadow_cfg.x * (1.0f + 1.35f * (1.0f - ndlGeom));
    float4 proj = shadow_view * float4(biasedPos, 1.0f);
    float3 q = proj.xyz / proj.w;
    if (proj.w <= 0.0f || any(abs(q.xy) > 0.995f) || q.z < 0.0f || q.z > 1.0f) return 1.0f;
    float2 uv = q.xy * float2(0.5f, -0.5f) + 0.5f;
    float2 texel = 1.0f / float2(shadow_map.get_width(), shadow_map.get_height());
    float blockerSum = 0.0f;
    int blockers = 0;
    for (int i = 0; i < 8; i++) {
        float2 off = garnetVogelDiskSample(i, 8, phi) * 6.5f * texel;
        float d = garnetDecodeShadowDepth(shadow_map.sample(shadow_sampler, clamp(uv + off, float2(0.001f), float2(0.999f))).rgb);
        if (d < q.z - depthBias) { blockerSum += d; blockers++; }
    }
    if (blockers == 0) return 1.0f;
    float filterRadius = clamp(1.25f + max(q.z - blockerSum / float(blockers), 0.0f) * 140.0f, 1.25f, 8.5f);
    float occluded = 0.0f;
    for (int i = 0; i < 16; i++) {
        float2 off = garnetVogelDiskSample(i, 16, phi) * filterRadius * texel;
        float d = garnetDecodeShadowDepth(shadow_map.sample(shadow_sampler, clamp(uv + off, float2(0.001f), float2(0.999f))).rgb);
        occluded += (q.z - depthBias > d) ? 1.0f : 0.0f;
    }
    return 1.0f - shadow_cfg.y * (occluded / 16.0f);
}

// The distance fog's colour seen along `view` (unit, from the eye): its
// own colour plus the first directional light scattered toward the eye
// (Henyey-Greenstein phase, scaled so even scattering is 1), from the sun's
// direction in environment[22] when one is set.
inline float3 garnetFogColor(constant float4 *environment, float3 view) {
    float3 color = environment[1].rgb;
    if (environment[3].y <= 0.0) return color;
    for (int i = 0; i < int(environment[0].w); i++) {
        float4 source = environment[4 + 2*i];
        if (source.w != 0.0) continue;
        float g = environment[3].z;
        float c = dot(view, normalize(length(environment[22].xyz) > 0.0 ? environment[22].xyz : source.xyz));
        float phase = (1.0 - g*g) / pow(max(1.0 + g*g - 2.0*g*c, 1e-4), 1.5);
        return color + environment[5 + 2*i].rgb * environment[3].y * phase;
    }
    return color;
}

// Applies the environment's distance and ground fog.
inline float3 garnetFog(constant float4 *environment, float3 rgb, float3 world_position) {
    float height = world_position.y - environment[3].x;
    float3 offset = world_position - environment[2].xyz;
    float fog = environment[1].w * length(offset) *
        exp(clamp(-height * environment[2].w, -20.0, 20.0));
    rgb = mix(rgb, garnetFogColor(environment, offset / max(length(offset), 1e-6)), 1.0 - exp(-fog * fog));
    float local = environment[20].w * length(world_position - environment[2].xyz) *
        exp(clamp(-(world_position.y - environment[21].x) * environment[21].y, -20.0, 20.0));
    return mix(rgb, environment[20].rgb, 1.0 - exp(-local * local));
}
