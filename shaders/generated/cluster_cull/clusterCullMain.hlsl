struct ClusterLight_std430
{
    float4 positionRange;
    float4 colorIntensity;
    float4 spotDirection;
    float4 shadowMeta;
};

struct ClusterHeader_std430
{
    uint offset;
    uint count;
};

cbuffer ClusterCullParams_std140 : register(b0, space0)
{
    column_major float4x4 params_inverseProjection : packoffset(c0);
    uint4 params_gridDimensions : packoffset(c4);
    float4 params_depthParams : packoffset(c5);
};

ByteAddressBuffer lights : register(t1, space0);
RWByteAddressBuffer clusterLightIndices : register(u3, space0);
RWByteAddressBuffer clusterGrid : register(u2, space0);

static uint3 gl_GlobalInvocationID;
struct SPIRV_Cross_Input
{
    uint3 gl_GlobalInvocationID : SV_DispatchThreadID;
};

void comp_main()
{
    do
    {
        if (gl_GlobalInvocationID.x >= ((params_gridDimensions.x * params_gridDimensions.y) * params_gridDimensions.z))
        {
            break;
        }
        uint maxPerCluster = uint(params_depthParams.w);
        uint tileX = gl_GlobalInvocationID.x % params_gridDimensions.x;
        uint tileY = (gl_GlobalInvocationID.x / params_gridDimensions.x) % params_gridDimensions.y;
        uint sliceZ = gl_GlobalInvocationID.x / (params_gridDimensions.x * params_gridDimensions.y);
        float _88 = float(params_gridDimensions.z);
        float zMin = params_depthParams.x * exp(params_depthParams.z * (float(sliceZ) / _88));
        float zMax = params_depthParams.x * exp(params_depthParams.z * (float(sliceZ + 1u) / _88));
        float _102 = float(params_gridDimensions.x);
        float _105 = float(params_gridDimensions.y);
        float2 ndcMin = (float2(float(tileX) / _102, float(tileY) / _105) * 2.0f) - 1.0f.xx;
        float2 ndcMax = (float2(float(tileX + 1u) / _102, float(tileY + 1u) / _105) * 2.0f) - 1.0f.xx;
        float4 _282 = mul(params_inverseProjection, float4(ndcMin, 0.0f, 1.0f));
        float3 _288 = _282.xyz / max(abs(_282.w), 9.9999999747524270787835121154785e-07f).xxx;
        float3 _296 = float3(_288.xy * (zMin / max(abs(_288.z), 9.9999999747524270787835121154785e-07f)), -zMin);
        float4 _302 = mul(params_inverseProjection, float4(ndcMax, 0.0f, 1.0f));
        float3 _308 = _302.xyz / max(abs(_302.w), 9.9999999747524270787835121154785e-07f).xxx;
        float3 _316 = float3(_308.xy * (zMin / max(abs(_308.z), 9.9999999747524270787835121154785e-07f)), -zMin);
        float4 _322 = mul(params_inverseProjection, float4(ndcMin, 0.0f, 1.0f));
        float3 _328 = _322.xyz / max(abs(_322.w), 9.9999999747524270787835121154785e-07f).xxx;
        float3 _336 = float3(_328.xy * (zMax / max(abs(_328.z), 9.9999999747524270787835121154785e-07f)), -zMax);
        float4 _342 = mul(params_inverseProjection, float4(ndcMax, 0.0f, 1.0f));
        float3 _348 = _342.xyz / max(abs(_342.w), 9.9999999747524270787835121154785e-07f).xxx;
        float3 _356 = float3(_348.xy * (zMax / max(abs(_348.z), 9.9999999747524270787835121154785e-07f)), -zMax);
        float3 _165 = min(min(_296, _316), min(_336, _356));
        float3 _168 = max(max(_296, _316), max(_336, _356));
        uint baseOffset = gl_GlobalInvocationID.x * maxPerCluster;
        uint i = 0u;
        uint visible = 0u;
        bool hits;
        for (;;)
        {
            if (!(i < params_gridDimensions.w))
            {
                break;
            }
            if (visible >= maxPerCluster)
            {
                break;
            }
            if (asfloat(lights.Load4(i * 64 + 0)).w <= 0.0f)
            {
                hits = true;
            }
            else
            {
                float3 _360 = asfloat(lights.Load4(i * 64 + 0)).xyz - clamp(asfloat(lights.Load4(i * 64 + 0)).xyz, _165, _168);
                hits = dot(_360, _360) <= (asfloat(lights.Load4(i * 64 + 0)).w * asfloat(lights.Load4(i * 64 + 0)).w);
            }
            if (hits)
            {
                clusterLightIndices.Store((baseOffset + visible) * 4 + 0, i);
                visible++;
            }
            i++;
            continue;
        }
        clusterGrid.Store(gl_GlobalInvocationID.x * 8 + 0, baseOffset);
        clusterGrid.Store(gl_GlobalInvocationID.x * 8 + 4, visible);
        break;
    } while(false);
}

[numthreads(64, 1, 1)]
void main(SPIRV_Cross_Input stage_input)
{
    gl_GlobalInvocationID = stage_input.gl_GlobalInvocationID;
    comp_main();
}
