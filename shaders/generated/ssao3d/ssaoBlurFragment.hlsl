cbuffer SsaoUniforms_std140 : register(b1, space0)
{
    column_major float4x4 ssao_inverseViewProjection : packoffset(c0);
    float4 ssao_eye : packoffset(c4);
    float4 ssao_settings : packoffset(c5);
    float4 ssao_pixel : packoffset(c6);
};

Texture2D<float4> depthImage : register(t0, space0);
SamplerState _depthImage_sampler : register(s0, space0);
Texture2D<float4> aoImage : register(t2, space0);
SamplerState _aoImage_sampler : register(s2, space0);

static float4 gl_FragCoord;
static float4 entryPointParam_ssaoBlurFragment;

struct SPIRV_Cross_Input
{
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_ssaoBlurFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _47 = floor(gl_FragCoord.xy);
    uint _295_dummy_parameter;
    uint2 _295 = spvTextureSize(depthImage, uint(0), _295_dummy_parameter);
    float4 _311 = depthImage.Load(int3(int3(clamp(int2(_47), int2(0, 0), int2(int(_295.x), int(_295.y)) - int2(1, 1)), 0).xy, 0));
    float _313 = _311.x;
    if (_313 >= 1.0f)
    {
        discard;
    }
    float2 _333 = (((_47 + 0.5f.xx) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
    _333.y = _333.y * ssao_pixel.z;
    float4 _339 = mul(ssao_inverseViewProjection, float4(_333, _313, 1.0f));
    float _159 = length((_339.xyz / _339.w.xxx) - ssao_eye.xyz);
    float _166 = max(ssao_settings.x * 0.3499999940395355224609375f, 0.0500000007450580596923828125f);
    int dy = -2;
    float sum = 0.0f;
    float total = 0.0f;
    for (;;)
    {
        if (!(dy <= 2))
        {
            break;
        }
        int dx = -2;
        float sum_1 = sum;
        float total_1 = total;
        for (;;)
        {
            bool _24_ladder_break = false;
            do
            {
                if (!(dx <= 2))
                {
                    _24_ladder_break = true;
                    break;
                }
                float2 nq = _47 + float2(float(dx), float(dy));
                uint _353_dummy_parameter;
                uint2 _353 = spvTextureSize(depthImage, uint(0), _353_dummy_parameter);
                float4 _369 = depthImage.Load(int3(int3(clamp(int2(nq), int2(0, 0), int2(int(_353.x), int(_353.y)) - int2(1, 1)), 0).xy, 0));
                float _371 = _369.x;
                if (_371 >= 1.0f)
                {
                    break;
                }
                float2 _390 = (((nq + 0.5f.xx) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
                _390.y = _390.y * ssao_pixel.z;
                float4 _396 = mul(ssao_inverseViewProjection, float4(_390, _371, 1.0f));
                float dd = abs(length((_396.xyz / _396.w.xxx) - ssao_eye.xyz) - _159) / _166;
                float _214 = exp(((-0.125f) * float((dx * dx) + (dy * dy))) - (dd * dd));
                uint _407_dummy_parameter;
                uint2 _407 = spvTextureSize(aoImage, uint(0), _407_dummy_parameter);
                sum_1 += (aoImage.Load(int3(int3(clamp(int2(nq), int2(0, 0), int2(int(_407.x), int(_407.y)) - int2(1, 1)), 0).xy, 0)).x * _214);
                total_1 += _214;
                break;
            } while(false);
            if (_24_ladder_break)
            {
                break;
            }
            dx++;
            continue;
        }
        dy++;
        sum = sum_1;
        total = total_1;
        continue;
    }
    float _276 = clamp(sum / max(total, 9.9999997473787516355514526367188e-06f), 0.0f, 1.0f);
    if (_276 <= 0.001000000047497451305389404296875f)
    {
        discard;
    }
    entryPointParam_ssaoBlurFragment = float4(0.0f, 0.0f, 0.0f, _276);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_ssaoBlurFragment = entryPointParam_ssaoBlurFragment;
    return stage_output;
}
