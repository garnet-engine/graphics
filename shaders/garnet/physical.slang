// Garnet's shared 3D lighting library: physically based direct light, normal
// mapping, the six-axis diffuse probe, spot cones, bound and cascaded shadow
// sampling and the roughness-aware environment reflection.
//
// Matrices follow GLSL conventions: modules compile with column-major layout,
// `mul(m, v)` is GLSL's `m * v`, and `column(m, i)` is GLSL's `m[i]`.
module physical;

public static const float PI = 3.14159265;

// Returns column *index* of *m*, matching GLSL `m[index]`.
public float4 column(float4x4 m, int index) {
    return float4(m[0][index], m[1][index], m[2][index], m[3][index]);
}

// Builds a matrix from four columns, matching GLSL `mat4(c0, c1, c2, c3)`.
public float4x4 fromColumns(float4 c0, float4 c1, float4 c2, float4 c3) {
    return transpose(float4x4(c0, c1, c2, c3));
}

// Builds a matrix from three columns, matching GLSL `mat3(c0, c1, c2)`.
public float3x3 fromColumns(float3 c0, float3 c1, float3 c2) {
    return transpose(float3x3(c0, c1, c2));
}

// GLSL `sign`, which returns a float.
public float signOf(float value) {
    return value > 0.0 ? 1.0 : (value < 0.0 ? -1.0 : 0.0);
}

// Decodes a depth value packed into an RGB8 shadow texel.
public float unpackDepth(float3 encoded) {
    return dot(encoded, float3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
}

// Cook–Torrance with GGX distribution, Schlick Fresnel and Smith masking.
public float3 physicalLight(float3 base, float3 n, float3 v, float3 l, float metallic, float roughness) {
    float nl = max(dot(n, l), 0.0);
    if (nl <= 0.0) return float3(0.0);
    float nv = max(dot(n, v), 0.001);
    float3 sum = v + l;
    float3 h = sum * rsqrt(max(dot(sum, sum), 0.000001));
    float nh = max(dot(n, h), 0.0);
    float vh = clamp(dot(v, h), 0.0, 1.0);
    float r = max(roughness, 0.09);
    float a2 = r * r * r * r;
    float density = nh * nh * (a2 - 1.0) + 1.0;
    float distribution = a2 / (PI * density * density);
    float masking = 0.5 / max(nl * sqrt(nv * nv * (1.0 - a2) + a2)
                              + nv * sqrt(nl * nl * (1.0 - a2) + a2), 0.00001);
    float3 f0 = lerp(float3(0.04), base, metallic);
    float3 fresnel = f0 + (float3(1.0) - f0) * pow(1.0 - vh, 5.0);
    float3 diffuse = (float3(1.0) - fresnel) * base * (1.0 - metallic) / PI;
    return (diffuse + fresnel * distribution * masking) * nl;
}

// Recovers a tangent frame from the world-position and UV gradients.
public float3 mappedNormal(float3 normal, float3 positionX, float3 positionY,
                           float2 uvX, float2 uvY, float3 sampleValue, float scale) {
    float determinant = uvX.x * uvY.y - uvX.y * uvY.x;
    if (abs(determinant) < 1e-9) return normal;
    float3 tangent = (positionX * uvY.y - positionY * uvX.y) * signOf(determinant);
    tangent -= normal * dot(normal, tangent);
    float lengthSquared = dot(tangent, tangent);
    if (lengthSquared < 1e-12) return normal;
    tangent *= rsqrt(lengthSquared);
    float3 bitangent = cross(normal, tangent);
    float3 positiveV = (positionY * uvX.x - positionX * uvY.x) * signOf(determinant);
    bitangent *= dot(bitangent, positiveV) < 0.0 ? -1.0 : 1.0;
    float3 value = sampleValue * 2.0 - 1.0;
    float3 result = tangent * (value.x * scale) + bitangent * (value.y * scale) + normal * value.z;
    return dot(result, result) > 1e-12 ? normalize(result) : normal;
}

// Applies a tangent-space normal map using an explicit MikkTSpace vertex tangent
// (xyz = tangent direction, w = bitangent handedness +-1).
public float3 mappedNormalTangent(float3 normal, float4 worldTangent, float3 sampleValue, float scale) {
    float3 t = worldTangent.xyz - normal * dot(normal, worldTangent.xyz);
    float lenSq = dot(t, t);
    if (lenSq < 1e-12) return normal;
    t *= rsqrt(lenSq);
    float signW = worldTangent.w < 0.0 ? -1.0 : 1.0;
    float3 b = cross(normal, t) * signW;
    float3 value = sampleValue * 2.0 - 1.0;
    float3 result = t * (value.x * scale) + b * (value.y * scale) + normal * value.z;
    return dot(result, result) > 1e-12 ? normalize(result) : normal;
}

// Evaluates L2 Spherical Harmonics (9 RGB bands) packed into 7 RGBA16F texels at
// (ix * 7 + 0..6, iz * ny + iy) in a 2D probe atlas.
float3 evalProbeSH9At(Sampler2D probeAtlas, int ix, int iy, int iz, int ny, int nz, float flipY, float3 n) {
    int row = iz * ny + iy;
    int totalRows = ny * nz;
    int y = flipY > 0.5 ? (totalRows - 1 - row) : row;
    int baseX = ix * 7;
    float4 t0 = probeAtlas.Load(int3(baseX + 0, y, 0));
    float4 t1 = probeAtlas.Load(int3(baseX + 1, y, 0));
    float4 t2 = probeAtlas.Load(int3(baseX + 2, y, 0));
    float4 t3 = probeAtlas.Load(int3(baseX + 3, y, 0));
    float4 t4 = probeAtlas.Load(int3(baseX + 4, y, 0));
    float4 t5 = probeAtlas.Load(int3(baseX + 5, y, 0));
    float4 t6 = probeAtlas.Load(int3(baseX + 6, y, 0));

    float3 c0 = t0.xyz;
    float3 c1 = float3(t0.w, t1.x, t1.y);
    float3 c2 = float3(t1.z, t1.w, t2.x);
    float3 c3 = t2.yzw;
    float3 c4 = t3.xyz;
    float3 c5 = float3(t3.w, t4.x, t4.y);
    float3 c6 = float3(t4.z, t4.w, t5.x);
    float3 c7 = t5.yzw;
    float3 c8 = t6.xyz;

    float x = n.x, yn = n.y, z = n.z;
    float b0 = 0.282095;
    float b1 = 0.488603 * yn;
    float b2 = 0.488603 * z;
    float b3 = 0.488603 * x;
    float b4 = 1.092548 * x * yn;
    float b5 = 1.092548 * yn * z;
    float b6 = 0.315392 * (3.0 * z * z - 1.0);
    float b7 = 1.092548 * x * z;
    float b8 = 0.546274 * (x * x - yn * yn);

    float3 irr = c0 * b0 + c1 * b1 + c2 * b2 + c3 * b3 +
                 c4 * b4 + c5 * b5 + c6 * b6 + c7 * b7 + c8 * b8;
    return max(irr, float3(0.0));
}

// Trilinearly interpolates a 3D SH9 irradiance probe volume packed into a 2D atlas.
public float3 sampleProbeVolumeSH9(Sampler2D probeAtlas, float3 worldPos, float3 normal,
                                   float4 boundsMin, float4 boundsMax, float4 gridInfo) {
    int nx = max(int(boundsMax.w + 0.5), 1);
    int ny = max(int(gridInfo.x + 0.5), 1);
    int nz = max(int(gridInfo.y + 0.5), 1);
    float flipY = gridInfo.z;
    float3 span = max(boundsMax.xyz - boundsMin.xyz, float3(1e-5));
    float3 uvw = clamp((worldPos - boundsMin.xyz) / span, float3(0.0), float3(1.0));
    float3 g = uvw * float3(float(nx - 1), float(ny - 1), float(nz - 1));
    int x0 = clamp(int(floor(g.x)), 0, nx - 1);
    int y0 = clamp(int(floor(g.y)), 0, ny - 1);
    int z0 = clamp(int(floor(g.z)), 0, nz - 1);
    int x1 = min(x0 + 1, nx - 1);
    int y1 = min(y0 + 1, ny - 1);
    int z1 = min(z0 + 1, nz - 1);
    float3 f = g - float3(float(x0), float(y0), float(z0));

    float3 c000 = evalProbeSH9At(probeAtlas, x0, y0, z0, ny, nz, flipY, normal);
    float3 c100 = evalProbeSH9At(probeAtlas, x1, y0, z0, ny, nz, flipY, normal);
    float3 c010 = evalProbeSH9At(probeAtlas, x0, y1, z0, ny, nz, flipY, normal);
    float3 c110 = evalProbeSH9At(probeAtlas, x1, y1, z0, ny, nz, flipY, normal);
    float3 c001 = evalProbeSH9At(probeAtlas, x0, y0, z1, ny, nz, flipY, normal);
    float3 c101 = evalProbeSH9At(probeAtlas, x1, y0, z1, ny, nz, flipY, normal);
    float3 c011 = evalProbeSH9At(probeAtlas, x0, y1, z1, ny, nz, flipY, normal);
    float3 c111 = evalProbeSH9At(probeAtlas, x1, y1, z1, ny, nz, flipY, normal);

    float3 c00 = lerp(c000, c100, f.x);
    float3 c10 = lerp(c010, c110, f.x);
    float3 c01 = lerp(c001, c101, f.x);
    float3 c11 = lerp(c011, c111, f.x);
    return lerp(lerp(c00, c10, f.y), lerp(c01, c11, f.y), f.z);
}

public float3 diffuseProbe(float3 n, float3 positiveX, float3 negativeX,
                           float3 positiveY, float3 negativeY, float3 positiveZ, float3 negativeZ) {
    float3 weights = n * n;
    return weights.x * (n.x >= 0.0 ? positiveX : negativeX)
         + weights.y * (n.y >= 0.0 ? positiveY : negativeY)
         + weights.z * (n.z >= 0.0 ? positiveZ : negativeZ);
}

public float spotGain(float3 axis, float innerCos, float outerCos, float3 toLight) {
    return dot(axis, axis) > 0.0 ? smoothstep(outerCos, innerCos, dot(-toLight, axis)) : 1.0;
}

// Maps a direction from a point light to its tile in a 3x2 cube shadow atlas.
public float3 cubeShadowCoordinates(float3 offset, float4x4 viewInfo, float2 extent) {
    float3 a = abs(offset);
    float3 face;
    int slot;
    if (a.x >= a.y && a.x >= a.z) {
        bool positive = offset.x >= 0.0;
        slot = positive ? 0 : 1;
        face = float3(positive ? offset.z : -offset.z, offset.y, a.x);
    } else if (a.y >= a.z) {
        bool positive = offset.y >= 0.0;
        slot = positive ? 2 : 3;
        face = float3(-offset.x, positive ? -offset.z : offset.z, a.y);
    } else {
        bool positive = offset.z >= 0.0;
        slot = positive ? 4 : 5;
        face = float3(positive ? -offset.x : offset.x, offset.y, a.z);
    }
    float near = column(viewInfo, 0).w, range = column(viewInfo, 1).w;
    if (face.z < near || face.z > range) return float3(0.0, 0.0, -1.0);
    float2 margin = float2(1.5, 1.0) / extent;
    float2 uv = clamp(face.xy * float2(0.5, -0.5) / face.z + 0.5, margin, 1.0 - margin);
    uv = (uv + float2(float(slot % 3), float(slot / 3))) / float2(3.0, 2.0);
    return float3(uv, range / (range - near) * (1.0 - near / face.z));
}

public float boundVisibility(Sampler2D image, float3 world, float4x4 view, float4 rect, float4 settings,
                             float2 atlasSize, float flip) {
    float2 size = rect.zw * atlasSize;
    float3 q;
    if (settings.z == 2.0) {
        q = cubeShadowCoordinates(world - column(view, 3).xyz, view, size);
        if (q.z < 0.0) return 1.0;
    } else {
        float4 clip = mul(view, float4(world, 1.0));
        q = clip.xyz / clip.w;
        if (clip.w <= 0.0 || abs(q.x) > 1.0 || abs(q.y) > 1.0 || q.z < 0.0 || q.z > 1.0) return 1.0;
        q.xy = q.xy * float2(0.5, -0.5) + 0.5;
    }
    int radius = settings.z == 3.0 ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++) {
        for (int x = -radius; x <= radius; x++) {
            float2 at = clamp(q.xy * size + float2(x, y), float2(0.5), size - 0.5);
            float2 uv = rect.xy + at / atlasSize;
            uv.y = lerp(uv.y, 1.0 - uv.y, flip);
            float depth = unpackDepth(image.SampleLevel(uv, 0.0).rgb);
            blocked += q.z - settings.x > depth ? 1.0 : 0.0;
        }
    }
    return 1.0 - settings.y * blocked / (radius == 1 ? 9.0 : 1.0);
}

float cascadeTile(Sampler2D image, float3 world, float4x4 view, float4 tileRect,
                  float bias, float strength, bool filtered, float2 atlasSize, float flip) {
    float4 clip = mul(view, float4(world, 1.0));
    float3 q = clip.xyz / clip.w;
    if (clip.w <= 0.0 || abs(q.x) > 1.0 || abs(q.y) > 1.0 || q.z < 0.0 || q.z > 1.0) return 1.0;
    q.xy = q.xy * float2(0.5, -0.5) + 0.5;
    float2 size = tileRect.zw * atlasSize;
    int radius = filtered ? 1 : 0;
    float blocked = 0.0;
    for (int y = -radius; y <= radius; y++) {
        for (int x = -radius; x <= radius; x++) {
            float2 at = clamp(q.xy * size + float2(x, y), float2(0.5), size - 0.5);
            float2 uv = tileRect.xy + at / atlasSize;
            uv.y = lerp(uv.y, 1.0 - uv.y, flip);
            float depth = unpackDepth(image.SampleLevel(uv, 0.0).rgb);
            blocked += q.z - bias > depth ? 1.0 : 0.0;
        }
    }
    return 1.0 - strength * blocked / (radius == 1 ? 9.0 : 1.0);
}

// Samples a 2- or 3-cascade directional shadow strip with smooth cascade blending.
// `splits` = (s0, s1, s2, blendWidth), `meta` = (count, bias, strength, filtered),
// `rect` = atlas sub-rect of the strip.
// The first cascade (0 to 2) whose light-space box holds *world*, or -1
// when there are fewer than two cascades or none covers it; cascades are
// tested in the same order `cascadeVisibility` picks them.
public int cascadeIndex(float3 world, float4x4 v0, float4x4 v1, float4x4 v2, float4 meta) {
    int count = int(meta.x);
    if (count < 2) return -1;
    for (int i = 0; i < 3; i++) {
        if (i >= count) break;
        float4x4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
        float4 clip = mul(vp, float4(world, 1.0));
        float3 q = clip.xyz / clip.w;
        if (clip.w > 0.0 && abs(q.x) <= 1.0 && abs(q.y) <= 1.0 && q.z >= 0.0 && q.z <= 1.0) return i;
    }
    return -1;
}

public float cascadeVisibility(Sampler2D image, float3 world,
                               float4x4 v0, float4x4 v1, float4x4 v2,
                               float4 splits, float4 meta, float4 rect,
                               float2 atlasSize, float flip) {
    int count = int(meta.x);
    if (count < 2) return 1.0;
    int chosen = -1;
    float edge = 0.0;
    for (int i = 0; i < 3; i++) {
        if (i >= count) break;
        float4x4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
        float4 clip = mul(vp, float4(world, 1.0));
        float3 q = clip.xyz / clip.w;
        if (clip.w > 0.0 && abs(q.x) <= 1.0 && abs(q.y) <= 1.0 && q.z >= 0.0 && q.z <= 1.0) {
            chosen = i;
            edge = max(abs(q.x), abs(q.y));
            break;
        }
    }
    if (chosen < 0) return 1.0;
    float tileW = rect.z / float(count);
    bool filtered = meta.w > 0.5;
    float4x4 vp0 = chosen == 0 ? v0 : (chosen == 1 ? v1 : v2);
    float4 r0 = float4(rect.x + float(chosen) * tileW, rect.y, tileW, rect.w);
    float vis0 = cascadeTile(image, world, vp0, r0, meta.y, meta.z, filtered, atlasSize, flip);
    float blendWidth = splits.w;
    if (blendWidth > 0.0 && chosen + 1 < count) {
        float factor = smoothstep(1.0 - blendWidth, 1.0, edge);
        if (factor > 0.0) {
            int next = chosen + 1;
            float4x4 vp1 = next == 1 ? v1 : v2;
            float4 r1 = float4(rect.x + float(next) * tileW, rect.y, tileW, rect.w);
            float vis1 = cascadeTile(image, world, vp1, r1, meta.y, meta.z, filtered, atlasSize, flip);
            return lerp(vis0, vis1, factor);
        }
    }
    return vis0;
}

float2 environmentUV(float3 direction, float flip) {
    float2 uv = float2(frac(atan2(direction.z, direction.x) / 6.28318531),
                       acos(clamp(direction.y, -1.0, 1.0)) / PI);
    return float2(uv.x, lerp(uv.y, 1.0 - uv.y, flip));
}

public float3 specularEnvironment(Sampler2D image, float3 normal, float3 eye, float3 albedo,
                                  float metallic, float roughness, float intensity, float flip) {
    float3 direction = dot(eye, eye) > 0.0 ? normalize(reflect(-eye, normal)) : normal;
    float3 axis = abs(direction.y) < 0.9 ? float3(0.0, 1.0, 0.0) : float3(1.0, 0.0, 0.0);
    float3 tangent = normalize(cross(axis, direction));
    float3 bitangent = cross(direction, tangent);
    float spread = roughness * roughness;
    float mip = spread * 5.0;
    float3 radiance = image.SampleLevel(environmentUV(direction, flip), mip).rgb;
    // Evaluate the same four off-axis samples without duplicating the
    // spherical projection (atan2 and asin) for each tap in Shader Model 5.1.
    float3 broad = float3(0.0);
    [loop] for (int tap = 0; tap < 4; ++tap) {
        float3 basis = tap < 2 ? tangent : bitangent;
        float offset = (tap & 1) == 0 ? spread : -spread;
        float2 uv = environmentUV(normalize(direction + basis * offset), flip);
        broad += image.SampleLevel(uv, mip).rgb;
    }
    float ndv = clamp(dot(normal, eye), 0.0, 1.0);
    float3 f0 = lerp(float3(0.04), albedo, metallic);
    float3 fresnel = f0 + (max(float3(1.0 - roughness), f0) - f0) * pow(1.0 - ndv, 5.0);
    // Rough metals retain multi-scatter grazing energy instead of darkening out.
    float3 energyComp = float3(1.0) + f0 * (spread * 0.45 * metallic);
    return lerp(radiance, broad * 0.25, spread * 0.8) * fresnel * energyComp * intensity;
}

// Applies local AABB box-projection parallax correction to a reflection direction.
public float3 boxProjectedDirection(float3 worldPos, float3 dir, float3 lo, float3 hi, float3 origin) {
    float3 safeDir = float3(
        abs(dir.x) < 1e-6 ? (dir.x < 0.0 ? -1e-6 : 1e-6) : dir.x,
        abs(dir.y) < 1e-6 ? (dir.y < 0.0 ? -1e-6 : 1e-6) : dir.y,
        abs(dir.z) < 1e-6 ? (dir.z < 0.0 ? -1e-6 : 1e-6) : dir.z
    );
    float3 t0 = (lo - worldPos) / safeDir;
    float3 t1 = (hi - worldPos) / safeDir;
    float3 tmax = max(t0, t1);
    float dist = min(min(tmax.x, tmax.y), tmax.z);
    if (dist <= 0.0) return dir;
    float3 corrected = (worldPos + dir * dist) - origin;
    return dot(corrected, corrected) > 1e-10 ? normalize(corrected) : dir;
}

// Smooth edge influence weight `[0, 1]` of a local reflection probe AABB.
public float reflectionProbeWeight(float3 worldPos, float3 lo, float3 hi, float blendDistance) {
    float3 d = min(worldPos - lo, hi - worldPos);
    float edge = min(min(d.x, d.y), d.z);
    if (edge <= 0.0) return 0.0;
    if (blendDistance <= 1e-5) return 1.0;
    return clamp(edge / blendDistance, 0.0, 1.0);
}

// Maps a 3D direction onto a 3x2 cubemap face atlas ([+X, -X, +Y, -Y, +Z, -Z]).
float2 cubeAtlasUV(float3 dir, float2 atlasSize, float flip) {
    float3 a = abs(dir);
    float2 localUV;
    int slot;
    if (a.x >= a.y && a.x >= a.z) {
        bool pos = dir.x >= 0.0;
        slot = pos ? 0 : 1;
        localUV = float2(pos ? -dir.z : dir.z, -dir.y) / max(a.x, 1e-6);
    } else if (a.y >= a.z) {
        bool pos = dir.y >= 0.0;
        slot = pos ? 2 : 3;
        localUV = float2(dir.x, pos ? dir.z : -dir.z) / max(a.y, 1e-6);
    } else {
        bool pos = dir.z >= 0.0;
        slot = pos ? 4 : 5;
        localUV = float2(pos ? dir.x : -dir.x, -dir.y) / max(a.z, 1e-6);
    }
    float2 faceSize = max(atlasSize / float2(3.0, 2.0), float2(1.0));
    float2 margin = float2(0.5) / faceSize;
    float2 uv = clamp(localUV * 0.5 + 0.5, margin, 1.0 - margin);
    uv = (uv + float2(float(slot % 3), float(slot / 3))) / float2(3.0, 2.0);
    return float2(uv.x, lerp(uv.y, 1.0 - uv.y, flip));
}

float3 sampleReflectionMap(Sampler2D image, float3 direction, float2 atlasSize, float flip, float isCubemap) {
    float2 uv = isCubemap > 0.5 ? cubeAtlasUV(direction, atlasSize, flip) : environmentUV(direction, flip);
    return image.SampleLevel(uv, 0.0).rgb;
}

// Evaluates specular IBL from a local box-projected ReflectionProbe3D (supporting
// both 3x2 cubemap atlases from `CubeMapData` and equirectangular maps).
public float3 specularReflectionProbe(Sampler2D image, float3 worldPos, float3 normal, float3 eye,
                                      float3 albedo, float metallic, float roughness,
                                      float4 boundsMin, float4 boundsMax, float4 originIntensity,
                                      float2 atlasSize, float flip, float isCubemap) {
    float3 refl = dot(eye, eye) > 0.0 ? normalize(reflect(-eye, normal)) : normal;
    float3 direction = boundsMin.w > 0.5
        ? boxProjectedDirection(worldPos, refl, boundsMin.xyz, boundsMax.xyz, originIntensity.xyz)
        : refl;
    float3 axis = abs(direction.y) < 0.9 ? float3(0.0, 1.0, 0.0) : float3(1.0, 0.0, 0.0);
    float3 tangent = normalize(cross(axis, direction));
    float3 bitangent = cross(direction, tangent);
    float spread = roughness * roughness;
    // Keep the cube-face selection and lat-long projection in a single
    // loop body. The centre tap is unmodified, as for a zero-width lobe.
    float3 radiance = float3(0.0);
    float3 broad = float3(0.0);
    [loop] for (int tap = 0; tap < 5; ++tap) {
        float3 basis = tap < 2 ? tangent : bitangent;
        float offset = (tap & 1) == 0 ? spread : -spread;
        float3 ray = tap == 4 ? direction : normalize(direction + basis * offset);
        float3 sampleColor = sampleReflectionMap(image, ray, atlasSize, flip, isCubemap);
        if (tap == 4) radiance = sampleColor;
        else broad += sampleColor;
    }
    float3 f0 = lerp(float3(0.04), albedo, metallic);
    float3 fresnel = f0 + (max(float3(1.0 - roughness), f0) - f0) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0);
    return lerp(radiance, broad * 0.25, spread * 0.8) * fresnel * originIntensity.w;
}
