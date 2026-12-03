struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct MeshletCluster_std430
{
    float4 boundSphere;
    float4 coneAxisCut;
    float4 coneApexErr;
    uint4 meshMeta;
};

cbuffer MeshletCullParams_std140 : register(b0, space0)
{
    _Array_std140_vector_float_4_6 params_frustumPlanes : packoffset(c0);
    float4 params_cameraPosError : packoffset(c6);
    float4 params_viewportMeta : packoffset(c7);
};

ByteAddressBuffer clusters : register(t1, space0);
RWByteAddressBuffer visibleCounter : register(u3, space0);
RWByteAddressBuffer visibleIndices : register(u2, space0);

static uint3 gl_GlobalInvocationID;
struct SPIRV_Cross_Input
{
    uint3 gl_GlobalInvocationID : SV_DispatchThreadID;
};

void comp_main()
{
    bool _224 = false;
    do
    {
        if (gl_GlobalInvocationID.x >= uint(params_viewportMeta.y + 0.5f))
        {
            break;
        }
        float4 _282 = asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 16));
        float4 _283 = asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 32));
        uint4 _284 = clusters.Load4(gl_GlobalInvocationID.x * 64 + 48);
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
                if ((dot(params_frustumPlanes.data[_226].xyz, asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 0)).xyz) + params_frustumPlanes.data[_226].w) < (-asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 0)).w))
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
            if (_282.w >= 1.0f)
            {
                _262 = false;
                break;
            }
            float3 _269 = params_cameraPosError.xyz - _283.xyz;
            float _270 = length(_269);
            if (_270 <= 9.9999997473787516355514526367188e-06f)
            {
                _262 = false;
                break;
            }
            _262 = dot(_269 / _270.xxx, _282.xyz) < (-_282.w);
            break;
        } while(false);
        if (_262)
        {
            break;
        }
        bool _14;
        if (((_283.w * params_viewportMeta.x) / max(length(asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 0)).xyz - params_cameraPosError.xyz) - asfloat(clusters.Load4(gl_GlobalInvocationID.x * 64 + 0)).w, 0.0500000007450580596923828125f)) > params_cameraPosError.w)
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
        uint slot;
        visibleCounter.InterlockedAdd(0, 1u, slot);
        visibleIndices.Store(slot * 4 + 0, gl_GlobalInvocationID.x);
        break;
    } while(false);
}

[numthreads(64, 1, 1)]
void main(SPIRV_Cross_Input stage_input)
{
    gl_GlobalInvocationID = stage_input.gl_GlobalInvocationID;
    comp_main();
}
