// Forward+ 3D view-frustum cluster light culling compute shader.
// Bins up to 256 active point/spot lights into a (gridX * gridY * gridZ)
// exponential-Z cluster grid, writing per-cluster (offset, count) headers
// and tightly indexed light indices per cluster.

struct ClusterCullParams {
    float4x4 inverseProjection;
    uint4 gridDimensions; // xyz = (tilesX, tilesY, slicesZ), w = lightCount
    float4 depthParams;   // x = near, y = far, z = log(far / near), w = maxLightsPerCluster
};

struct ClusterLight {
    float4 positionRange;  // xyz = view-space position, w = range (0 = directional)
    float4 colorIntensity; // rgb = linear color * intensity, w = type (0 dir, 1 point, 2 spot)
    float4 spotDirection;  // xyz = view-space spot axis, w = outerCos
    float4 shadowMeta;     // x = innerCos, y = shadowTileIndex (-1 none), zw = reserved
};

struct ClusterHeader {
    uint offset;
    uint count;
};

[[vk::binding(0, 0)]] ConstantBuffer<ClusterCullParams> params;
[[vk::binding(1, 0)]] StructuredBuffer<ClusterLight> lights;
[[vk::binding(2, 0)]] RWStructuredBuffer<ClusterHeader> clusterGrid;
[[vk::binding(3, 0)]] RWStructuredBuffer<uint> clusterLightIndices;

float3 unprojectNdc(float2 ndc, float zSlice) {
    float4 clip = float4(ndc, 0.0, 1.0);
    float4 view = mul(params.inverseProjection, clip);
    float3 p = view.xyz / max(abs(view.w), 1e-6);
    float scale = zSlice / max(abs(p.z), 1e-6);
    return float3(p.xy * scale, -zSlice);
}

bool sphereIntersectsAabb(float3 center, float radius, float3 boxMin, float3 boxMax) {
    float3 closest = clamp(center, boxMin, boxMax);
    float3 diff = center - closest;
    return dot(diff, diff) <= radius * radius;
}

[shader("compute")]
[numthreads(64, 1, 1)]
void clusterCullMain(uint3 tid : SV_DispatchThreadID) {
    uint totalClusters = params.gridDimensions.x * params.gridDimensions.y * params.gridDimensions.z;
    uint clusterIdx = tid.x;
    if (clusterIdx >= totalClusters) return;

    uint tilesX = params.gridDimensions.x;
    uint tilesY = params.gridDimensions.y;
    uint slicesZ = params.gridDimensions.z;
    uint lightCount = params.gridDimensions.w;
    uint maxPerCluster = uint(params.depthParams.w);

    uint tileX = clusterIdx % tilesX;
    uint tileY = (clusterIdx / tilesX) % tilesY;
    uint sliceZ = clusterIdx / (tilesX * tilesY);

    float nearZ = params.depthParams.x;
    float logRatio = params.depthParams.z;
    float zMin = nearZ * exp(logRatio * (float(sliceZ) / float(slicesZ)));
    float zMax = nearZ * exp(logRatio * (float(sliceZ + 1) / float(slicesZ)));

    float2 ndcMin = float2(float(tileX) / float(tilesX), float(tileY) / float(tilesY)) * 2.0 - 1.0;
    float2 ndcMax = float2(float(tileX + 1) / float(tilesX), float(tileY + 1) / float(tilesY)) * 2.0 - 1.0;

    float3 c0 = unprojectNdc(float2(ndcMin.x, ndcMin.y), zMin);
    float3 c1 = unprojectNdc(float2(ndcMax.x, ndcMax.y), zMin);
    float3 c2 = unprojectNdc(float2(ndcMin.x, ndcMin.y), zMax);
    float3 c3 = unprojectNdc(float2(ndcMax.x, ndcMax.y), zMax);

    float3 boxMin = min(min(c0, c1), min(c2, c3));
    float3 boxMax = max(max(c0, c1), max(c2, c3));

    uint baseOffset = clusterIdx * maxPerCluster;
    uint visible = 0;

    for (uint i = 0; i < lightCount; i++) {
        if (visible >= maxPerCluster) break;
        ClusterLight light = lights[i];
        float range = light.positionRange.w;
        bool hits = range <= 0.0 || sphereIntersectsAabb(light.positionRange.xyz, range, boxMin, boxMax);
        if (hits) {
            clusterLightIndices[baseOffset + visible] = i;
            visible++;
        }
    }

    ClusterHeader header;
    header.offset = baseOffset;
    header.count = visible;
    clusterGrid[clusterIdx] = header;
}
