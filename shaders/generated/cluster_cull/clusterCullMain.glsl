#version 430
layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct ClusterLight_std430
{
    vec4 positionRange;
    vec4 colorIntensity;
    vec4 spotDirection;
    vec4 shadowMeta;
};

struct ClusterHeader_std430
{
    uint offset;
    uint count;
};

layout(binding = 0, std140) uniform garnet_block0
{
    layout(row_major) mat4 inverseProjection;
    uvec4 gridDimensions;
    vec4 depthParams;
} params;

layout(binding = 1, std430) readonly buffer StructuredBuffer
{
    ClusterLight_std430 _member0[];
} lights;

layout(binding = 3, std430) buffer RWStructuredBuffer
{
    uint _member0[];
} clusterLightIndices;

layout(binding = 2, std430) buffer clusterGrid
{
    ClusterHeader_std430 _member0[];
} clusterGrid_1;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    do
    {
        if (gl_GlobalInvocationID.x >= ((params.gridDimensions.x * params.gridDimensions.y) * params.gridDimensions.z))
        {
            break;
        }
        uint maxPerCluster = uint(params.depthParams.w);
        uint tileX = gl_GlobalInvocationID.x % params.gridDimensions.x;
        uint tileY = (gl_GlobalInvocationID.x / params.gridDimensions.x) % params.gridDimensions.y;
        uint sliceZ = gl_GlobalInvocationID.x / (params.gridDimensions.x * params.gridDimensions.y);
        float _88 = float(params.gridDimensions.z);
        float zMin = params.depthParams.x * exp(params.depthParams.z * (float(sliceZ) / _88));
        float zMax = params.depthParams.x * exp(params.depthParams.z * (float(sliceZ + 1u) / _88));
        float _102 = float(params.gridDimensions.x);
        float _105 = float(params.gridDimensions.y);
        vec2 ndcMin = (vec2(float(tileX) / _102, float(tileY) / _105) * 2.0) - vec2(1.0);
        vec2 ndcMax = (vec2(float(tileX + 1u) / _102, float(tileY + 1u) / _105) * 2.0) - vec2(1.0);
        vec4 _282 = vec4(ndcMin, 0.0, 1.0) * spvWorkaroundRowMajor(params.inverseProjection);
        vec3 _288 = _282.xyz / vec3(max(abs(_282.w), 9.9999999747524270787835121154785e-07));
        vec3 _296 = vec3(_288.xy * (zMin / max(abs(_288.z), 9.9999999747524270787835121154785e-07)), -zMin);
        vec4 _302 = vec4(ndcMax, 0.0, 1.0) * spvWorkaroundRowMajor(params.inverseProjection);
        vec3 _308 = _302.xyz / vec3(max(abs(_302.w), 9.9999999747524270787835121154785e-07));
        vec3 _316 = vec3(_308.xy * (zMin / max(abs(_308.z), 9.9999999747524270787835121154785e-07)), -zMin);
        vec4 _322 = vec4(ndcMin, 0.0, 1.0) * spvWorkaroundRowMajor(params.inverseProjection);
        vec3 _328 = _322.xyz / vec3(max(abs(_322.w), 9.9999999747524270787835121154785e-07));
        vec3 _336 = vec3(_328.xy * (zMax / max(abs(_328.z), 9.9999999747524270787835121154785e-07)), -zMax);
        vec4 _342 = vec4(ndcMax, 0.0, 1.0) * spvWorkaroundRowMajor(params.inverseProjection);
        vec3 _348 = _342.xyz / vec3(max(abs(_342.w), 9.9999999747524270787835121154785e-07));
        vec3 _356 = vec3(_348.xy * (zMax / max(abs(_348.z), 9.9999999747524270787835121154785e-07)), -zMax);
        vec3 _165 = min(min(_296, _316), min(_336, _356));
        vec3 _168 = max(max(_296, _316), max(_336, _356));
        uint baseOffset = gl_GlobalInvocationID.x * maxPerCluster;
        uint i = 0u;
        uint visible = 0u;
        bool hits;
        for (;;)
        {
            if (!(i < params.gridDimensions.w))
            {
                break;
            }
            if (visible >= maxPerCluster)
            {
                break;
            }
            if (lights._member0[i].positionRange.w <= 0.0)
            {
                hits = true;
            }
            else
            {
                vec3 _360 = lights._member0[i].positionRange.xyz - clamp(lights._member0[i].positionRange.xyz, _165, _168);
                hits = dot(_360, _360) <= (lights._member0[i].positionRange.w * lights._member0[i].positionRange.w);
            }
            if (hits)
            {
                clusterLightIndices._member0[baseOffset + visible] = i;
                visible++;
            }
            i++;
            continue;
        }
        clusterGrid_1._member0[gl_GlobalInvocationID.x].offset = baseOffset;
        clusterGrid_1._member0[gl_GlobalInvocationID.x].count = visible;
        break;
    } while(false);
}

