#pragma clang diagnostic ignored "-Wunused-variable"

#include <metal_stdlib>
#include <simd/simd.h>
#include <metal_atomic>

using namespace metal;

struct VsmPageParams_std140
{
    float4x4 inverseViewProjection;
    float4x4 lightViewProjection;
    float4 cameraPos;
    uint4 pageMeta;
};

struct RWStructuredBuffer
{
    uint _member0[1];
};

kernel void vsmMarkPagesMain(constant VsmPageParams_std140& params [[buffer(0)]], device RWStructuredBuffer& pageDemand [[buffer(2)]], texture2d<float> depthImage [[texture(1)]], sampler depthImageSmplr [[sampler(1)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    do
    {
        bool _7;
        if (gl_GlobalInvocationID.x >= params.pageMeta.x)
        {
            _7 = true;
        }
        else
        {
            _7 = gl_GlobalInvocationID.y >= params.pageMeta.y;
        }
        if (_7)
        {
            break;
        }
        float4 _sampled = depthImage.read(uint2(int2(int(gl_GlobalInvocationID.x), int(gl_GlobalInvocationID.y))), 0);
        float depth = _sampled.x;
        if (depth >= 0.99989998340606689453125)
        {
            break;
        }
        float2 uv = (float2(gl_GlobalInvocationID.xy) + float2(0.5)) / float2(float(params.pageMeta.x), float(params.pageMeta.y));
        float4 _109 = params.inverseViewProjection * float4(float2((uv.x * 2.0) - 1.0, 1.0 - (uv.y * 2.0)), depth, 1.0);
        float3 worldPos = _109.xyz / float3(precise::max(abs(_109.w), 9.9999999747524270787835121154785e-07));
        float4 _146 = params.lightViewProjection * float4(worldPos, 1.0);
        float _147 = _146.w;
        if (abs(_147) <= 9.9999999747524270787835121154785e-07)
        {
            break;
        }
        float2 lightUV = ((_146.xy / float2(_147)) * 0.5) + float2(0.5);
        float _158 = lightUV.x;
        if (_158 < 0.0)
        {
            _7 = true;
        }
        else
        {
            _7 = _158 >= 1.0;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y < 0.0;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y >= 1.0;
        }
        if (_7)
        {
            break;
        }
        uint _187 = max(params.pageMeta.z, 1u);
        float _188 = float(_187);
        uint _191 = _187 - 1u;
        uint _208 = atomic_fetch_or_explicit((device atomic_uint*)&pageDemand._member0[(((uint(fast::clamp(floor(log2(precise::max(length(worldPos - params.cameraPos.xyz) / precise::max(params.cameraPos.w, 1.0), 1.0))), 0.0, float(max(params.pageMeta.w, 1u) - 1u))) * _187) + min(uint(lightUV.y * _188), _191)) * _187) + min(uint(_158 * _188), _191)], 1u, memory_order_relaxed);
        break;
    } while(false);
}

