#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct ClusterCullParams_std140
{
    float4x4 inverseProjection;
    uint4 gridDimensions;
    float4 depthParams;
};

struct ClusterLight_std430
{
    float4 positionRange;
    float4 colorIntensity;
    float4 spotDirection;
    float4 shadowMeta;
};

struct StructuredBuffer
{
    ClusterLight_std430 _member0[1];
};

struct RWStructuredBuffer
{
    uint _member0[1];
};

struct ClusterHeader_std430
{
    uint offset;
    uint count;
};

struct RWStructuredBuffer_1
{
    ClusterHeader_std430 _member0[1];
};

kernel void clusterCullMain(constant ClusterCullParams_std140& params [[buffer(0)]], device StructuredBuffer& lights [[buffer(1)]], device RWStructuredBuffer_1& clusterGrid [[buffer(2)]], device RWStructuredBuffer& clusterLightIndices [[buffer(3)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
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
        float2 ndcMin = (float2(float(tileX) / _102, float(tileY) / _105) * 2.0) - float2(1.0);
        float2 ndcMax = (float2(float(tileX + 1u) / _102, float(tileY + 1u) / _105) * 2.0) - float2(1.0);
        float4 _282 = params.inverseProjection * float4(ndcMin, 0.0, 1.0);
        float3 _288 = _282.xyz / float3(precise::max(abs(_282.w), 9.9999999747524270787835121154785e-07));
        float3 _296 = float3(_288.xy * (zMin / precise::max(abs(_288.z), 9.9999999747524270787835121154785e-07)), -zMin);
        float4 _302 = params.inverseProjection * float4(ndcMax, 0.0, 1.0);
        float3 _308 = _302.xyz / float3(precise::max(abs(_302.w), 9.9999999747524270787835121154785e-07));
        float3 _316 = float3(_308.xy * (zMin / precise::max(abs(_308.z), 9.9999999747524270787835121154785e-07)), -zMin);
        float4 _322 = params.inverseProjection * float4(ndcMin, 0.0, 1.0);
        float3 _328 = _322.xyz / float3(precise::max(abs(_322.w), 9.9999999747524270787835121154785e-07));
        float3 _336 = float3(_328.xy * (zMax / precise::max(abs(_328.z), 9.9999999747524270787835121154785e-07)), -zMax);
        float4 _342 = params.inverseProjection * float4(ndcMax, 0.0, 1.0);
        float3 _348 = _342.xyz / float3(precise::max(abs(_342.w), 9.9999999747524270787835121154785e-07));
        float3 _356 = float3(_348.xy * (zMax / precise::max(abs(_348.z), 9.9999999747524270787835121154785e-07)), -zMax);
        float3 _165 = precise::min(precise::min(_296, _316), precise::min(_336, _356));
        float3 _168 = precise::max(precise::max(_296, _316), precise::max(_336, _356));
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
                float3 _360 = lights._member0[i].positionRange.xyz - fast::clamp(lights._member0[i].positionRange.xyz, _165, _168);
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
        clusterGrid._member0[gl_GlobalInvocationID.x].offset = baseOffset;
        clusterGrid._member0[gl_GlobalInvocationID.x].count = visible;
        break;
    } while(false);
}

