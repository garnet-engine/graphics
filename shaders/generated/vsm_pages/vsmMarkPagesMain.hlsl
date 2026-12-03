cbuffer VsmPageParams_std140 : register(b0, space0)
{
    column_major float4x4 params_inverseViewProjection : packoffset(c0);
    column_major float4x4 params_lightViewProjection : packoffset(c4);
    float4 params_cameraPos : packoffset(c8);
    uint4 params_pageMeta : packoffset(c9);
};

RWByteAddressBuffer pageDemand : register(u2, space0);
Texture2D<float4> depthImage : register(t1, space0);
SamplerState _depthImage_sampler : register(s1, space0);

static uint3 gl_GlobalInvocationID;
struct SPIRV_Cross_Input
{
    uint3 gl_GlobalInvocationID : SV_DispatchThreadID;
};

void comp_main()
{
    do
    {
        bool _7;
        if (gl_GlobalInvocationID.x >= params_pageMeta.x)
        {
            _7 = true;
        }
        else
        {
            _7 = gl_GlobalInvocationID.y >= params_pageMeta.y;
        }
        if (_7)
        {
            break;
        }
        float4 _sampled = depthImage.Load(int3(int2(int(gl_GlobalInvocationID.x), int(gl_GlobalInvocationID.y)), 0));
        float depth = _sampled.x;
        if (depth >= 0.99989998340606689453125f)
        {
            break;
        }
        float2 uv = (float2(gl_GlobalInvocationID.xy) + 0.5f.xx) / float2(float(params_pageMeta.x), float(params_pageMeta.y));
        float4 _109 = mul(params_inverseViewProjection, float4(float2((uv.x * 2.0f) - 1.0f, 1.0f - (uv.y * 2.0f)), depth, 1.0f));
        float3 worldPos = _109.xyz / max(abs(_109.w), 9.9999999747524270787835121154785e-07f).xxx;
        float4 _146 = mul(params_lightViewProjection, float4(worldPos, 1.0f));
        float _147 = _146.w;
        if (abs(_147) <= 9.9999999747524270787835121154785e-07f)
        {
            break;
        }
        float2 lightUV = ((_146.xy / _147.xx) * 0.5f) + 0.5f.xx;
        float _158 = lightUV.x;
        if (_158 < 0.0f)
        {
            _7 = true;
        }
        else
        {
            _7 = _158 >= 1.0f;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y < 0.0f;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y >= 1.0f;
        }
        if (_7)
        {
            break;
        }
        uint _187 = max(params_pageMeta.z, 1u);
        float _188 = float(_187);
        uint _191 = _187 - 1u;
        uint _208;
        pageDemand.InterlockedOr(((((uint(clamp(floor(log2(max(length(worldPos - params_cameraPos.xyz) / max(params_cameraPos.w, 1.0f), 1.0f))), 0.0f, float(max(params_pageMeta.w, 1u) - 1u))) * _187) + min(uint(lightUV.y * _188), _191)) * _187) + min(uint(_158 * _188), _191)) * 4 + 0, 1u, _208);
        break;
    } while(false);
}

[numthreads(8, 8, 1)]
void main(SPIRV_Cross_Input stage_input)
{
    gl_GlobalInvocationID = stage_input.gl_GlobalInvocationID;
    comp_main();
}
