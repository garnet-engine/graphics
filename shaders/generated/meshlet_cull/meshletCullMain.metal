#pragma clang diagnostic ignored "-Wunused-variable"

#include <metal_stdlib>
#include <simd/simd.h>
#include <metal_atomic>

using namespace metal;

struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct MeshletCullParams_std140
{
    _Array_std140_vector_float_4_6 frustumPlanes;
    float4 cameraPosError;
    float4 viewportMeta;
};

struct MeshletCluster_std430
{
    float4 boundSphere;
    float4 coneAxisCut;
    float4 coneApexErr;
    uint4 meshMeta;
};

struct StructuredBuffer
{
    MeshletCluster_std430 _member0[1];
};

struct RWStructuredBuffer
{
    uint _member0[1];
};

kernel void meshletCullMain(constant MeshletCullParams_std140& params [[buffer(0)]], device StructuredBuffer& clusters [[buffer(1)]], device RWStructuredBuffer& visibleIndices [[buffer(2)]], device RWStructuredBuffer& visibleCounter [[buffer(3)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    bool _224 = false;
    do
    {
        if (gl_GlobalInvocationID.x >= uint(params.viewportMeta.y + 0.5))
        {
            break;
        }
        float4 _282 = clusters._member0[gl_GlobalInvocationID.x].coneAxisCut;
        float4 _283 = clusters._member0[gl_GlobalInvocationID.x].coneApexErr;
        uint4 _284 = clusters._member0[gl_GlobalInvocationID.x].meshMeta;
        _224 = false;
        bool _225;
        do
        {
            int _226 = 0;
            for (;;)
            {
                if (!(_226 < 6))
                {
                    break;
                }
                if ((dot(params.frustumPlanes.data[_226].xyz, clusters._member0[gl_GlobalInvocationID.x].boundSphere.xyz) + params.frustumPlanes.data[_226].w) < (-clusters._member0[gl_GlobalInvocationID.x].boundSphere.w))
                {
                    _224 = true;
                    _225 = false;
                    break;
                }
                _226++;
                continue;
            }
            if (_224)
            {
                break;
            }
            _224 = true;
            _225 = true;
            break;
        } while(false);
        if (!_225)
        {
            break;
        }
        bool _262;
        do
        {
            if (_282.w >= 1.0)
            {
                _262 = false;
                break;
            }
            float3 _269 = params.cameraPosError.xyz - _283.xyz;
            float _270 = length(_269);
            if (_270 <= 9.9999997473787516355514526367188e-06)
            {
                _262 = false;
                break;
            }
            _262 = dot(_269 / float3(_270), _282.xyz) < (-_282.w);
            break;
        } while(false);
        if (_262)
        {
            break;
        }
        bool _14;
        if (((_283.w * params.viewportMeta.x) / precise::max(length(clusters._member0[gl_GlobalInvocationID.x].boundSphere.xyz - params.cameraPosError.xyz) - clusters._member0[gl_GlobalInvocationID.x].boundSphere.w, 0.0500000007450580596923828125)) > params.cameraPosError.w)
        {
            _14 = _284.w > 0u;
        }
        else
        {
            _14 = false;
        }
        if (_14)
        {
            break;
        }
        uint slot = atomic_fetch_add_explicit((device atomic_uint*)&visibleCounter._member0[0], 1u, memory_order_relaxed);
        visibleIndices._member0[slot] = gl_GlobalInvocationID.x;
        break;
    } while(false);
}

