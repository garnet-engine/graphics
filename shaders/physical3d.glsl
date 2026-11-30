// Cook–Torrance with GGX distribution, Schlick Fresnel and Smith masking.
vec3 garnetPhysicalLight(vec3 base, vec3 n, vec3 v, vec3 l, float metallic, float roughness) {
    float nl = max(dot(n, l), 0.0);
    if (nl <= 0.0) return vec3(0.0);
    float nv = max(dot(n, v), 0.001);
    vec3 sum = v + l;
    vec3 h = sum * inversesqrt(max(dot(sum, sum), 0.000001));
    float nh = max(dot(n, h), 0.0);
    float vh = clamp(dot(v, h), 0.0, 1.0);
    float r = max(roughness, 0.09);
    float a2 = r * r * r * r;
    float density = nh * nh * (a2 - 1.0) + 1.0;
    float distribution = a2 / (3.14159265 * density * density);
    float masking = 0.5 / max(nl * sqrt(nv * nv * (1.0 - a2) + a2)
                             + nv * sqrt(nl * nl * (1.0 - a2) + a2), 0.00001);
    vec3 f0 = mix(vec3(0.04), base, metallic);
    vec3 fresnel = f0 + (vec3(1.0) - f0) * pow(1.0 - vh, 5.0);
    vec3 diffuse = (vec3(1.0) - fresnel) * base * (1.0 - metallic) / 3.14159265;
    return (diffuse + fresnel * distribution * masking) * nl;
}

// Recover a tangent frame from the world-position and UV gradients.
vec3 garnetMappedNormal(vec3 normal, vec3 positionX, vec3 positionY,
                        vec2 uvX, vec2 uvY, vec3 sampleValue, float scale) {
    float determinant = uvX.x * uvY.y - uvX.y * uvY.x;
    if (abs(determinant) < 1e-9) return normal;
    vec3 tangent = (positionX * uvY.y - positionY * uvX.y) * sign(determinant);
    tangent -= normal * dot(normal, tangent);
    float lengthSquared = dot(tangent, tangent);
    if (lengthSquared < 1e-12) return normal;
    tangent *= inversesqrt(lengthSquared);
    vec3 bitangent = cross(normal, tangent);
    vec3 positiveV = (positionY * uvX.x - positionX * uvY.x) * sign(determinant);
    bitangent *= dot(bitangent, positiveV) < 0.0 ? -1.0 : 1.0;
    vec3 value = sampleValue * 2.0 - 1.0;
    vec3 result = tangent * (value.x * scale) + bitangent * (value.y * scale) + normal * value.z;
    return dot(result, result) > 1e-12 ? normalize(result) : normal;
}

vec3 garnetDiffuseProbe(vec3 n, vec3 positiveX, vec3 negativeX,
                        vec3 positiveY, vec3 negativeY, vec3 positiveZ, vec3 negativeZ) {
    vec3 weights = n * n;
    return weights.x * (n.x >= 0.0 ? positiveX : negativeX)
         + weights.y * (n.y >= 0.0 ? positiveY : negativeY)
         + weights.z * (n.z >= 0.0 ? positiveZ : negativeZ);
}
float garnetSpotGain(vec3 axis, float innerCos, float outerCos, vec3 toLight) {
    return dot(axis, axis) > 0.0 ? smoothstep(outerCos, innerCos, dot(-toLight, axis)) : 1.0;
}

#ifdef __METAL_VERSION__
#define GARNET_ENV_PARAMETERS texture2d<float> image, sampler filtering
#define GARNET_ENV_ARG image, filtering
#define GARNET_ENV_SAMPLE(uv) image.sample(filtering, uv).rgb
#define GARNET_ATAN2(y,x) atan2(y,x)
#else
#define GARNET_ENV_PARAMETERS sampler2D image
#define GARNET_ENV_ARG image
#define GARNET_ENV_SAMPLE(uv) texture(image, uv).rgb
#define GARNET_ATAN2(y,x) atan(y,x)
#endif

vec3 cubeShadowCoordinates(vec3 offset, mat4 viewInfo, vec2 extent);

float garnetBoundVisibility(GARNET_ENV_PARAMETERS, vec3 world, mat4 view, vec4 rect, vec4 settings,
                            vec2 atlasSize, float flip) {
    vec2 size = rect.zw * atlasSize;
    vec3 q;
    if (settings.z == 2.0) {
        q = cubeShadowCoordinates(world - view[3].xyz, view, size);
        if (q.z < 0.0) return 1.0;
    } else {
        vec4 clip = view * vec4(world, 1.0);
        q = clip.xyz / clip.w;
        if (clip.w <= 0.0 || abs(q.x) > 1.0 || abs(q.y) > 1.0 || q.z < 0.0 || q.z > 1.0) return 1.0;
        q.xy = q.xy * vec2(0.5, -0.5) + 0.5;
    }
    int radius = settings.z == 3.0 ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++) {
        for (int x = -radius; x <= radius; x++) {
            vec2 at = clamp(q.xy * size + vec2(x, y), vec2(0.5), size - 0.5);
            vec2 uv = rect.xy + at / atlasSize;
            uv.y = mix(uv.y, 1.0 - uv.y, flip);
            float depth = dot(GARNET_ENV_SAMPLE(uv), vec3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
            blocked += q.z - settings.x > depth ? 1.0 : 0.0;
        }
    }
    return 1.0 - settings.y * blocked / (radius == 1 ? 9.0 : 1.0);
}

float garnetCascadeTile(GARNET_ENV_PARAMETERS, vec3 world, mat4 view, vec4 tileRect,
                        float bias, float strength, bool filtered, vec2 atlasSize, float flip) {
    vec4 clip = view * vec4(world, 1.0);
    vec3 q = clip.xyz / clip.w;
    if (clip.w <= 0.0 || abs(q.x) > 1.0 || abs(q.y) > 1.0 || q.z < 0.0 || q.z > 1.0) return 1.0;
    q.xy = q.xy * vec2(0.5, -0.5) + 0.5;
    vec2 size = tileRect.zw * atlasSize;
    int radius = filtered ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++) {
        for (int x = -radius; x <= radius; x++) {
            vec2 at = clamp(q.xy * size + vec2(x, y), vec2(0.5), size - 0.5);
            vec2 uv = tileRect.xy + at / atlasSize;
            uv.y = mix(uv.y, 1.0 - uv.y, flip);
            float depth = dot(GARNET_ENV_SAMPLE(uv), vec3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
            blocked += q.z - bias > depth ? 1.0 : 0.0;
        }
    }
    return 1.0 - strength * blocked / (radius == 1 ? 9.0 : 1.0);
}

// Samples a 2- or 3-cascade directional shadow strip with smooth cascade blending.
// `views` are the 3 cascade matrices, `splits` = (s0, s1, s2, blendWidth),
// `meta` = (count, bias, strength, filtered), `rect` = atlas sub-rect of the strip.
float garnetCascadeVisibility(GARNET_ENV_PARAMETERS, vec3 world,
                              mat4 v0, mat4 v1, mat4 v2,
                              vec4 splits, vec4 meta, vec4 rect,
                              vec2 atlasSize, float flip) {
    int count = int(meta.x);
    if (count < 2) return 1.0;
    int chosen = -1;
    float edge = 0.0;
    for (int i = 0; i < 3; i++) {
        if (i >= count) break;
        mat4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
        vec4 clip = vp * vec4(world, 1.0);
        vec3 q = clip.xyz / clip.w;
        if (clip.w > 0.0 && abs(q.x) <= 1.0 && abs(q.y) <= 1.0 && q.z >= 0.0 && q.z <= 1.0) {
            chosen = i;
            edge = max(abs(q.x), abs(q.y));
            break;
        }
    }
    if (chosen < 0) return 1.0;
    float tileW = rect.z / float(count);
    bool filtered = meta.w > 0.5;
    mat4 vp0 = chosen == 0 ? v0 : (chosen == 1 ? v1 : v2);
    vec4 r0 = vec4(rect.x + float(chosen) * tileW, rect.y, tileW, rect.w);
    float vis0 = garnetCascadeTile(GARNET_ENV_ARG, world, vp0, r0, meta.y, meta.z, filtered, atlasSize, flip);
    float blendWidth = splits.w;
    if (blendWidth > 0.0 && chosen + 1 < count) {
        float factor = smoothstep(1.0 - blendWidth, 1.0, edge);
        if (factor > 0.0) {
            int next = chosen + 1;
            mat4 vp1 = next == 1 ? v1 : v2;
            vec4 r1 = vec4(rect.x + float(next) * tileW, rect.y, tileW, rect.w);
            float vis1 = garnetCascadeTile(GARNET_ENV_ARG, world, vp1, r1, meta.y, meta.z, filtered, atlasSize, flip);
            return mix(vis0, vis1, factor);
        }
    }
    return vis0;
}

vec2 garnetEnvironmentUV(vec3 direction, float flip) {
    vec2 uv = vec2(fract(GARNET_ATAN2(direction.z, direction.x) / 6.28318531),
                   acos(clamp(direction.y, -1.0, 1.0)) / 3.14159265);
    return vec2(uv.x, mix(uv.y, 1.0 - uv.y, flip));
}

vec3 garnetSpecularEnvironment(GARNET_ENV_PARAMETERS, vec3 normal, vec3 eye, vec3 albedo,
                              float metallic, float roughness, float intensity, float flip) {
    vec3 direction = dot(eye, eye) > 0.0 ? normalize(reflect(-eye, normal)) : normal;
    vec3 axis = abs(direction.y) < 0.9 ? vec3(0.0, 1.0, 0.0) : vec3(1.0, 0.0, 0.0);
    vec3 tangent = normalize(cross(axis, direction));
    vec3 bitangent = cross(direction, tangent);
    float spread = roughness * roughness;
    vec3 radiance = GARNET_ENV_SAMPLE(garnetEnvironmentUV(direction, flip));
    vec3 broad = GARNET_ENV_SAMPLE(garnetEnvironmentUV(normalize(direction + tangent * spread), flip))
               + GARNET_ENV_SAMPLE(garnetEnvironmentUV(normalize(direction - tangent * spread), flip))
               + GARNET_ENV_SAMPLE(garnetEnvironmentUV(normalize(direction + bitangent * spread), flip))
               + GARNET_ENV_SAMPLE(garnetEnvironmentUV(normalize(direction - bitangent * spread), flip));
    vec3 f0 = mix(vec3(0.04), albedo, metallic);
    vec3 fresnel = f0 + (max(vec3(1.0 - roughness), f0) - f0) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0);
    return mix(radiance, broad * 0.25, spread * 0.8) * fresnel * intensity;
}

#undef GARNET_ENV_PARAMETERS
#undef GARNET_ENV_ARG
#undef GARNET_ENV_SAMPLE
#undef GARNET_ATAN2
