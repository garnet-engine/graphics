// The interface every 3D mesh program shares: the per-draw `Draw3D` block,
// the textures bound beside it, the vertex inputs, the varyings and the vertex
// stage. Fragment programs (the built-in `mesh3dFragment` and each material)
// import this module and pair with `mesh3dVertex`.
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL uniform-block bindings and texture units equal these):
//   0 base texture, 1 shadow atlas, 2 Draw3D, 3-6 physical maps,
//   7 specular environment, 8 opaque scene depth, 9 material parameters,
//   10 lightmap, 11 SH9 probe volume, 12 extra light table, 13 morph targets,
//   14 reflection probe environment, 15 Forward+ cluster grid lookup.
//
// Vertex inputs: 0 position, 1 UV set 0, 2 normal, 3 joint indices, 4 joint
// weights, 5 colour, 6-8 UV sets 1-3, 9 tangent, 10-13 per-instance matrix columns.
//
// Screen-space conventions are the same on every backend: `ddyUp` is the
// derivative toward the top of the rendered image, and every texture that a
// renderer stores with its rows bottom-up says so in `Draw3D.options` or
// `Draw3D.mapFlags`.
//
// Shadow atlases and depth images have a single level: read them with
// `SampleLevel(uv, 0.0)`. Their filter loops vary per pixel, where implicit
// derivatives are undefined and Direct3D's compiler rejects them.
module mesh3d;

__exported import garnet.physical;
__exported import garnet.attributes;

// Per-draw state (std140).
public struct Draw3D {
    public float4x4 viewProjection;
    public float4x4 models[32];
    public float4 tint;
    // x = alpha mode (0 opaque, 1 cutout, 2 blend, 3 additive), y = cutoff, z = unlit.
    // w = the UV set (0-3) the base texture samples.
    public float4 material;
    // x = UV sets the mesh uploaded (0-4), y = has normal, z = premultiplied base texture, w = skinned.
    public float4 attributes;
    public float4 uvU;
    public float4 uvV;
    public float4 environment[23];
    // x = has vertex colors, y = base texture rows bottom-up, z = shadow atlas rows bottom-up.
    public float4 options;
    public float4x4 shadowView;
    // x = bias, y = strength, z = output (0 color, 1 depth, 2 flat tint), w = shadow mode.
    public float4 shadow;
    public float4x4 joints[128];
    // x = physical, y = metallic, z = roughness, w = normal scale.
    public float4 physical;
    // rgb = emission, w = occlusion strength.
    public float4 emission;
    // One per physical map (metallic-roughness, normal, occlusion, emissive):
    // 0 = absent, otherwise +-(1 + the UV set it samples), negative when its
    // rows are stored bottom-up. See `mapUVSet`.
    public float4 mapFlags;
    public float4 diffuseProbe[6];
    public float4 spotCones[8];
    public float4 boundShadow[48];
    // Screen-space outline shells: x = width in target pixels, yz = one pixel
    // in NDC, w = view distance beyond which the width thins (0 = never).
    public float4 outline;
    public float4 clipPlane;
    public float4x4 inverseViewProjection;
    // xy = 1 / target size, z = soft depth distance, w = NDC y sign of window coordinates.
    public float4 sceneDepthParams;
    public float4 cascadeShadow[15];
    // [0] = (time, wind.x, wind.z, wind strength), [1] = (interactor.xyz, radius).
    public float4 sceneEnv[2];
    // x = 0 without a lightmap, otherwise +-(1 + the UV set it samples),
    // negative when its rows are stored bottom-up (as `mapFlags`);
    // y = intensity.
    public float4 lightmap;
    // The instance's rectangle in the lightmap atlas: xy = scale, zw = offset.
    public float4 lightmapRect;
    // Previous frame camera and model transforms for per-pixel velocity output.
    public float4x4 previousViewProjection;
    public float4x4 previousModel;
    // 3D SH9 irradiance probe volume: xyz = bounds min/max, probeBoundsMin.w = enabled,
    // probeBoundsMax.w = nx, probeGrid = (ny, nz, probeBottomUp, hasTangent).
    public float4 probeBoundsMin;
    public float4 probeBoundsMax;
    public float4 probeGrid;
    // Forward+ extra lights (beyond the first 8 uniform lights, up to 256 total):
    // x = extraLightCount, y = extraLightsBottomUp, z = reflectionCubemapAtlas, w = morphBottomUp.
    public float4 clusterParams;
    // Local box-projected ReflectionProbe3D:
    // reflectionBoundsMin = (min.xyz, boxProjection),
    // reflectionBoundsMax = (max.xyz, blendDistance),
    // reflectionOrigin    = (origin.xyz, intensity; 0 disables probe).
    public float4 reflectionBoundsMin;
    public float4 reflectionBoundsMax;
    public float4 reflectionOrigin;
    // GPU MorphTarget3D blending (up to 8 targets):
    // morphWeights[0..1] = weights 0..7,
    // morphParams = (activeTargets, atlasWidth, rowsPerTarget, totalRows).
    public float4 morphWeights[2];
    public float4 morphParams;
    // Forward+ ClusterGrid3D lookup:
    // clusterGridParams  = (tilesX, tilesY, slicesZ, enabled),
    // clusterDepthParams = (near, invLogRatio, gridBottomUp, reflectionProbeBottomUp),
    // clusterViewZ       = third row of the camera view matrix (viewZ = dot(clusterViewZ, float4(worldPos, 1))).
    public float4 clusterGridParams;
    public float4 clusterDepthParams;
    public float4 clusterViewZ;
    // Large-batch instancing: x = use per-instance vertex matrix stream (> 0.5 when batch.size > 32).
    public float4 instanceParams;
};

[[vk::binding(0, 0)]] public Sampler2D base;
[[vk::binding(1, 0)]] public Sampler2D shadowImage;
[[vk::binding(2, 0)]] public ConstantBuffer<Draw3D> draw;
[[vk::binding(3, 0)]] public Sampler2D metallicRoughnessMap;
[[vk::binding(4, 0)]] public Sampler2D normalMap;
[[vk::binding(5, 0)]] public Sampler2D occlusionMap;
[[vk::binding(6, 0)]] public Sampler2D emissiveMap;
[[vk::binding(7, 0)]] public Sampler2D specularImage;
[[vk::binding(8, 0)]] public Sampler2D sceneDepthImage;
[[vk::binding(10, 0)]] public Sampler2D lightmapImage;
[[vk::binding(11, 0)]] public Sampler2D probeVolumeImage;
[[vk::binding(12, 0)]] public Sampler2D clusterDataImage;
[[vk::binding(13, 0)]] public Sampler2D morphTargetsImage;
[[vk::binding(14, 0)]] public Sampler2D reflectionProbeImage;
[[vk::binding(15, 0)]] public Sampler2D clusterGridImage;

public struct VertexInput {
    [[vk::location(0)]] public float3 position : POSITION;
    [[vk::location(1)]] public float2 uv : TEXCOORD0;
    [[vk::location(2)]] public float3 normal : NORMAL;
    [[vk::location(3)]] public float4 jointIndices : BLENDINDICES;
    [[vk::location(4)]] public float4 jointWeights : BLENDWEIGHT;
    [[vk::location(5)]] public float4 color : COLOR;
    // UV sets 1-3 (`Mesh3D#extra_uvs`); zeros when the mesh lacks them.
    [[vk::location(6)]] public float2 uv1 : TEXCOORD1;
    [[vk::location(7)]] public float2 uv2 : TEXCOORD2;
    [[vk::location(8)]] public float2 uv3 : TEXCOORD3;
    // MikkTSpace vertex tangent (`Mesh3D#tangents`: xyz + handedness w).
    [[vk::location(9)]] public float4 tangent : TANGENT;
    // Per-instance column-major model matrix (`DrawBatch3D#pack_instance_matrices`)
    // when `draw.instanceParams.x > 0.5` (batches larger than 32 instances).
    [[vk::location(10)]] public float4 instanceCol0 : TEXCOORD10;
    [[vk::location(11)]] public float4 instanceCol1 : TEXCOORD11;
    [[vk::location(12)]] public float4 instanceCol2 : TEXCOORD12;
    [[vk::location(13)]] public float4 instanceCol3 : TEXCOORD13;
};

public struct Varyings {
    public float4 position : SV_Position;
    [[vk::location(0)]] public float3 worldPosition : WORLDPOSITION;
    [[vk::location(1)]] public float3 worldNormal : WORLDNORMAL;
    [[vk::location(2)]] public float2 texcoord : TEXCOORD0;
    [[vk::location(3)]] public float4 vertexColor : COLOR;
    // The vertex position in the mesh's own space, before skinning and the
    // model transform, for patterns that stay fixed to an object.
    [[vk::location(4)]] public float3 objectPosition : OBJECTPOSITION;
    // UV sets 1-3, or `texcoord` (set 0) where the mesh lacks that set.
    // Appended last so fragment programs generated without them still link.
    [[vk::location(5)]] public float2 texcoord1 : TEXCOORD1;
    [[vk::location(6)]] public float2 texcoord2 : TEXCOORD2;
    [[vk::location(7)]] public float2 texcoord3 : TEXCOORD3;
    [[vk::location(8)]] public float4 worldTangent : WORLDTANGENT;
    [[vk::location(9)]] public float4 currClip : CURRCLIP;
    [[vk::location(10)]] public float4 prevClip : PREVCLIP;
};

// UV set *set* (0-3) of a fragment; see `Draw3D.material.w` and `mapUVSet`.
public float2 uvSet(Varyings input, float set) {
    if (set > 2.5) return input.texcoord3;
    if (set > 1.5) return input.texcoord2;
    if (set > 0.5) return input.texcoord1;
    return input.texcoord;
}

public float2 textureExtent(Sampler2D image) {
    uint width, height;
    image.GetDimensions(width, height);
    return float2(width, height);
}

// The screen-space derivative of *value* toward the top of the rendered image.
public float ddyUp(float value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

public float2 ddyUp(float2 value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

public float3 ddyUp(float3 value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

// A viewer-facing normal of the triangle through *worldPosition*.
public float3 flatNormal(float3 worldPosition) {
    return normalize(cross(ddx(worldPosition), ddyUp(worldPosition)));
}

// The texture coordinate of an image-space *uv* (v down) in a texture whose
// rows are stored bottom-up when *flag* is negative.
// The UV set a physical map with `Draw3D.mapFlags` value *flag* samples.
public float mapUVSet(float flag) {
    return abs(flag) - 1.0;
}

public float2 orientedUV(float2 uv, float flag) {
    return flag < 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

// Whether the draw has a baked lightmap (`Material3D#lightmap`).
public bool hasLightmap() {
    return draw.lightmap.x != 0.0;
}

// The baked irradiance of the draw's lightmap at a fragment, scaled by its
// intensity: the lightmap UV set mapped into the instance's atlas rectangle.
public float3 lightmapIrradiance(Varyings input) {
    float2 uv = uvSet(input, mapUVSet(draw.lightmap.x)) * draw.lightmapRect.xy + draw.lightmapRect.zw;
    return lightmapImage.Sample(orientedUV(uv, draw.lightmap.x)).rgb * draw.lightmap.y;
}

// Whether the frame binds an SH9 irradiance probe volume (`Frame3D#probe_volume`).
public bool hasProbeVolume() {
    return draw.probeBoundsMin.w > 0.5;
}

// Evaluates trilinear SH9 irradiance from `probeVolumeImage` at *worldPosition*.
public float3 probeVolumeIrradiance(float3 worldPosition, float3 normal) {
    return sampleProbeVolumeSH9(probeVolumeImage, worldPosition, normal,
        draw.probeBoundsMin, draw.probeBoundsMax, draw.probeGrid);
}

// The shadow-atlas coordinate of a shadow-view NDC position.
public float2 shadowAtlasUV(float2 ndc) {
    float2 uv = ndc * float2(0.5, -0.5) + 0.5;
    return draw.options.z > 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

float morphWeightAt(int index) {
    if (index == 0) return draw.morphWeights[0].x;
    if (index == 1) return draw.morphWeights[0].y;
    if (index == 2) return draw.morphWeights[0].z;
    if (index == 3) return draw.morphWeights[0].w;
    if (index == 4) return draw.morphWeights[1].x;
    if (index == 5) return draw.morphWeights[1].y;
    if (index == 6) return draw.morphWeights[1].z;
    return draw.morphWeights[1].w;
}

// The vertex stage of every 3D mesh program: GPU morph targets, instancing,
// skinning, normals by cofactor, vertex tangents, velocity clips, vertex colors
// and outline shells.
public Varyings meshVertex(VertexInput input, uint instance) {
    return meshVertex(input, instance, 0u);
}

public Varyings meshVertex(VertexInput input, uint instance, uint vertexId) {
    Varyings output;
    float3 basePos = input.position;
    float3 baseNormal = input.normal;
    int morphCount = int(draw.morphParams.x + 0.5);
    if (morphCount > 0) {
        int atlasWidth = max(int(draw.morphParams.y + 0.5), 1);
        int rowsPerTarget = max(int(draw.morphParams.z + 0.5), 1);
        int totalRows = max(int(draw.morphParams.w + 0.5), 1);
        int vIdx = int(vertexId);
        int x = vIdx % atlasWidth;
        int localY = vIdx / atlasWidth;
        bool flipY = draw.clusterParams.w > 0.5;
        bool morphedNormals = false;
        for (int t = 0; t < 8; t++) {
            if (t >= morphCount) break;
            float w = morphWeightAt(t);
            if (abs(w) < 1e-6) continue;
            int pRow = (t * 2) * rowsPerTarget + localY;
            int py = flipY ? (totalRows - 1 - pRow) : pRow;
            float4 posDelta = morphTargetsImage.Load(int3(x, py, 0));
            basePos += posDelta.xyz * w;
            if (draw.attributes.y > 0.0 && posDelta.w > 0.5) {
                int nRow = (t * 2 + 1) * rowsPerTarget + localY;
                int ny = flipY ? (totalRows - 1 - nRow) : nRow;
                baseNormal += morphTargetsImage.Load(int3(x, ny, 0)).xyz * w;
                morphedNormals = true;
            }
        }
        if (morphedNormals && dot(baseNormal, baseNormal) > 1e-12) {
            baseNormal = normalize(baseNormal);
        }
    }
    float4 point = float4(basePos, 1.0);
    float4x4 model = draw.instanceParams.x > 0.5
        ? fromColumns(input.instanceCol0, input.instanceCol1, input.instanceCol2, input.instanceCol3)
        : draw.models[instance];
    float4x4 skinMatrix = float4x4(
        1.0, 0.0, 0.0, 0.0,
        0.0, 1.0, 0.0, 0.0,
        0.0, 0.0, 1.0, 0.0,
        0.0, 0.0, 0.0, 1.0
    );
    if (draw.attributes.w > 0.0) {
        int4 i = int4(input.jointIndices);
        float4 w = input.jointWeights;
        skinMatrix = draw.joints[i.x] * w.x + draw.joints[i.y] * w.y +
                     draw.joints[i.z] * w.z + draw.joints[i.w] * w.w;
        model = mul(model, skinMatrix);
    }
    output.worldPosition = mul(model, point).xyz;
    float3 b0 = column(model, 0).xyz, b1 = column(model, 1).xyz, b2 = column(model, 2).xyz;
    float3x3 cofactor = fromColumns(cross(b1, b2), cross(b2, b0), cross(b0, b1));
    output.worldNormal = draw.attributes.y > 0.0
        ? signOf(dot(b0, cross(b1, b2))) * mul(cofactor, baseNormal)
        : float3(0.0);
    if (draw.probeGrid.w > 0.5) {
        float3 wt = mul(model, float4(input.tangent.xyz, 0.0)).xyz;
        output.worldTangent = float4(wt, input.tangent.w);
    } else {
        output.worldTangent = float4(0.0, 0.0, 0.0, 1.0);
    }
    output.texcoord = draw.attributes.x > 0.0 ? input.uv : float2(0.0);
    output.texcoord1 = draw.attributes.x > 1.5 ? input.uv1 : output.texcoord;
    output.texcoord2 = draw.attributes.x > 2.5 ? input.uv2 : output.texcoord;
    output.texcoord3 = draw.attributes.x > 3.5 ? input.uv3 : output.texcoord;
    output.vertexColor = draw.options.x > 0.0 ? input.color : float4(1.0);
    output.objectPosition = basePos;
    float4 clip = mul(draw.viewProjection, float4(output.worldPosition, 1.0));
    output.currClip = clip;
    if (draw.shadow.z == 3.0) {
        float4x4 prevModel = draw.attributes.w > 0.0 ? mul(draw.previousModel, skinMatrix) : draw.previousModel;
        float3 prevWorld = mul(prevModel, point).xyz;
        output.prevClip = mul(draw.previousViewProjection, float4(prevWorld, 1.0));
    } else {
        output.prevClip = clip;
    }
    // Push outline shells across the screen along the projected normal by a
    // constant pixel width, scaled by the object-space normal's length.
    if (draw.outline.x > 0.0 && draw.attributes.y > 0.0 && clip.w > 0.0) {
        float4 along = mul(draw.viewProjection, float4(output.worldNormal, 0.0));
        float2 screen = (along.xy * clip.w - clip.xy * along.w) / draw.outline.yz;
        float extent = length(screen);
        if (extent > 1e-12)
            clip.xy += screen / extent * draw.outline.x * length(input.normal) * draw.outline.yz *
                (draw.outline.w > 0.0 ? min(clip.w, draw.outline.w) : clip.w);
    }
#if GARNET_VULKAN
    // Vulkan's window y runs down the image.
    clip.y = -clip.y;
#endif
    output.position = clip;
    return output;
}
