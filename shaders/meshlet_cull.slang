// Virtualized geometry GPU meshlet culling compute shader (G13).
// Evaluates per-meshlet bounding-sphere frustum tests, normal-cone backface
// culling, and projected screen-space geometric error, appending visible
// meshlet indices to `visibleIndices` using an atomic counter.

struct MeshletCullParams {
    float4 frustumPlanes[6]; // xyz = inward unit normal, w = offset
    float4 cameraPosError;   // xyz = camera world position, w = maxPixelError
    float4 viewportMeta;     // x = projScale (0.5 * height / tan(fov/2)), y = meshletCount, zw = reserved
};

struct MeshletCluster {
    float4 boundSphere; // xyz = center, w = radius
    float4 coneAxisCut; // xyz = normal cone axis, w = sin(half_angle) cutoff (>1 disables backface cull)
    float4 coneApexErr; // xyz = cone apex, w = geometric error in world units
    uint4 meshMeta;     // x = vertexOffset, y = triangleOffset, z = triangleCount, w = lodLevel
};

[[vk::binding(0, 0)]] ConstantBuffer<MeshletCullParams> params;
[[vk::binding(1, 0)]] StructuredBuffer<MeshletCluster> clusters;
[[vk::binding(2, 0)]] RWStructuredBuffer<uint> visibleIndices;
[[vk::binding(3, 0)]] RWStructuredBuffer<uint> visibleCounter;

bool frustumVisible(float3 center, float radius) {
    for (int i = 0; i < 6; i++) {
        float4 plane = params.frustumPlanes[i];
        if (dot(plane.xyz, center) + plane.w < -radius) return false;
    }
    return true;
}

bool coneBackface(float3 apex, float3 axis, float cutoff, float3 eye) {
    if (cutoff >= 1.0) return false;
    float3 toEye = eye - apex;
    float dist = length(toEye);
    if (dist <= 1e-5) return false;
    return dot(toEye / dist, axis) < -cutoff;
}

[shader("compute")]
[numthreads(64, 1, 1)]
void meshletCullMain(uint3 tid : SV_DispatchThreadID) {
    uint idx = tid.x;
    uint count = uint(params.viewportMeta.y + 0.5);
    if (idx >= count) return;

    MeshletCluster cluster = clusters[idx];
    float3 center = cluster.boundSphere.xyz;
    float radius = cluster.boundSphere.w;
    if (!frustumVisible(center, radius)) return;

    float3 eye = params.cameraPosError.xyz;
    if (coneBackface(cluster.coneApexErr.xyz, cluster.coneAxisCut.xyz, cluster.coneAxisCut.w, eye)) return;

    float dist = max(length(center - eye) - radius, 0.05);
    float projectedError = (cluster.coneApexErr.w * params.viewportMeta.x) / dist;
    if (projectedError > params.cameraPosError.w && cluster.meshMeta.w > 0) return;

    uint slot;
    InterlockedAdd(visibleCounter[0], 1, slot);
    visibleIndices[slot] = idx;
}
