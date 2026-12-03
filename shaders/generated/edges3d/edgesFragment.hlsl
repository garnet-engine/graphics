cbuffer EdgeUniforms_std140 : register(b1, space0)
{
    column_major float4x4 edges_inverseViewProjection : packoffset(c0);
    float4 edges_eye : packoffset(c4);
    float4 edges_settings : packoffset(c5);
    float4 edges_color : packoffset(c6);
    float4 edges_pixel : packoffset(c7);
};

Texture2D<float4> depthImage : register(t0, space0);
SamplerState _depthImage_sampler : register(s0, space0);

static float4 gl_FragCoord;
static float4 entryPointParam_edgesFragment;

struct SPIRV_Cross_Input
{
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_edgesFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _14 = floor(gl_FragCoord.xy);
    float2 _28 = float2(1.0f, 0.0f) * edges_settings.x;
    uint _461_dummy_parameter;
    uint2 _461 = spvTextureSize(depthImage, uint(0), _461_dummy_parameter);
    uint _489_dummy_parameter;
    uint2 _489 = spvTextureSize(depthImage, uint(0), _489_dummy_parameter);
    float2 _82 = float2(0.0f, 1.0f) * edges_settings.x;
    uint _517_dummy_parameter;
    uint2 _517 = spvTextureSize(depthImage, uint(0), _517_dummy_parameter);
    uint _545_dummy_parameter;
    uint2 _545 = spvTextureSize(depthImage, uint(0), _545_dummy_parameter);
    float2 _89 = float2(1.0f, 0.0f) * edges_settings.y;
    uint _573_dummy_parameter;
    uint2 _573 = spvTextureSize(depthImage, uint(0), _573_dummy_parameter);
    uint _601_dummy_parameter;
    uint2 _601 = spvTextureSize(depthImage, uint(0), _601_dummy_parameter);
    float2 _94 = float2(0.0f, 1.0f) * edges_settings.y;
    uint _629_dummy_parameter;
    uint2 _629 = spvTextureSize(depthImage, uint(0), _629_dummy_parameter);
    uint _657_dummy_parameter;
    uint2 _657 = spvTextureSize(depthImage, uint(0), _657_dummy_parameter);
    uint _685_dummy_parameter;
    uint2 _685 = spvTextureSize(depthImage, uint(0), _685_dummy_parameter);
    float4 _701 = depthImage.Load(int3(int3(clamp(int2(_14), int2(0, 0), int2(int(_685.x), int(_685.y)) - int2(1, 1)), 0).xy, 0));
    float _703 = _701.x;
    float4 _704 = float4(depthImage.Load(int3(int3(clamp(int2(_14 - _28), int2(0, 0), int2(int(_461.x), int(_461.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 + _28), int2(0, 0), int2(int(_489.x), int(_489.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 - _82), int2(0, 0), int2(int(_517.x), int(_517.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 + _82), int2(0, 0), int2(int(_545.x), int(_545.y)) - int2(1, 1)), 0).xy, 0)).x);
    float4 _705 = float4(depthImage.Load(int3(int3(clamp(int2(_14 - _89), int2(0, 0), int2(int(_573.x), int(_573.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 + _89), int2(0, 0), int2(int(_601.x), int(_601.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 - _94), int2(0, 0), int2(int(_629.x), int(_629.y)) - int2(1, 1)), 0).xy, 0)).x, depthImage.Load(int3(int3(clamp(int2(_14 + _94), int2(0, 0), int2(int(_657.x), int(_657.y)) - int2(1, 1)), 0).xy, 0)).x);
    float2 _902 = (((_14 + 0.5f.xx) * edges_pixel.xy) * 2.0f) - 1.0f.xx;
    _902.y = _902.y * edges_pixel.z;
    float4 _908 = mul(edges_inverseViewProjection, float4(_902, _703, 1.0f));
    float3 _912 = _908.xyz / _908.w.xxx;
    float _724 = distance(_912, edges_eye.xyz);
    float _706 = _724;
    float _707 = 0.0f;
    int _708 = 0;
    float _709;
    bool _710;
    bool _711;
    float2 _712;
    float3 _713;
    float _714;
    for (;;)
    {
        bool _727_ladder_break = false;
        do
        {
            if (!(_708 < 4))
            {
                _727_ladder_break = true;
                break;
            }
            if (_708 == 0)
            {
                _712 = float2(-1.0f, 0.0f);
            }
            else
            {
                if (_708 == 1)
                {
                    _712 = float2(1.0f, 0.0f);
                }
                else
                {
                    if (_708 == 2)
                    {
                        _712 = float2(0.0f, -1.0f);
                    }
                    else
                    {
                        _712 = float2(0.0f, 1.0f);
                    }
                }
            }
            int _751 = _708 ^ 1;
            if (_705[_708] >= _703)
            {
                _709 = _706;
                break;
            }
            float2 _760 = _712 * edges_settings.y;
            float2 _931 = ((((_14 + _760) + 0.5f.xx) * edges_pixel.xy) * 2.0f) - 1.0f.xx;
            _931.y = _931.y * edges_pixel.z;
            float4 _937 = mul(edges_inverseViewProjection, float4(_931, _705[_708], 1.0f));
            if (_705[_751] < 1.0f)
            {
                _710 = _703 < 1.0f;
            }
            else
            {
                _710 = false;
            }
            if (_710)
            {
                float2 _960 = ((((_14 - _760) + 0.5f.xx) * edges_pixel.xy) * 2.0f) - 1.0f.xx;
                _960.y = _960.y * edges_pixel.z;
                float4 _966 = mul(edges_inverseViewProjection, float4(_960, _705[_751], 1.0f));
                _713 = (_912 * 2.0f) - (_966.xyz / _966.w.xxx);
            }
            else
            {
                _713 = _912;
            }
            float _776 = distance(_937.xyz / _937.w.xxx, edges_eye.xyz);
            if (_776 < (distance(_713, edges_eye.xyz) - (edges_eye.w * _724)))
            {
                _711 = _776 < (_724 * (1.0f - edges_eye.w));
            }
            else
            {
                _711 = false;
            }
            if (_711)
            {
                _709 = min(_706, _776);
                _714 = 1.0f;
            }
            else
            {
                _709 = _706;
                _714 = _707;
            }
            _707 = _714;
            break;
        } while(false);
        if (_727_ladder_break)
        {
            break;
        }
        _706 = _709;
        _708++;
        continue;
    }
    if (_703 < 1.0f)
    {
        int _715 = 0;
        for (;;)
        {
            bool _810_ladder_break = false;
            do
            {
                if (!(_715 < 2))
                {
                    _810_ladder_break = true;
                    break;
                }
                int _816 = 2 * _715;
                int _819 = _816 + 1;
                if (_704[_816] >= 1.0f)
                {
                    _710 = true;
                }
                else
                {
                    _710 = _704[_819] >= 1.0f;
                }
                if (_710)
                {
                    break;
                }
                if (_715 == 0)
                {
                    _712 = float2(1.0f, 0.0f);
                }
                else
                {
                    _712 = float2(0.0f, 1.0f);
                }
                float2 _837 = _712 * edges_settings.x;
                float2 _989 = ((((_14 - _837) + 0.5f.xx) * edges_pixel.xy) * 2.0f) - 1.0f.xx;
                _989.y = _989.y * edges_pixel.z;
                float4 _995 = mul(edges_inverseViewProjection, float4(_989, _704[_816], 1.0f));
                float3 _840 = _912 - (_995.xyz / _995.w.xxx);
                float2 _1018 = ((((_14 + _837) + 0.5f.xx) * edges_pixel.xy) * 2.0f) - 1.0f.xx;
                _1018.y = _1018.y * edges_pixel.z;
                float4 _1024 = mul(edges_inverseViewProjection, float4(_1018, _704[_819], 1.0f));
                float3 _843 = (_1024.xyz / _1024.w.xxx) - _912;
                float _844 = length(_840);
                float _845 = length(_843);
                if (max(_844, _845) < (6.0f * min(_844, _845)))
                {
                    _711 = dot(_840, _843) < ((edges_settings.z * _844) * _845);
                }
                else
                {
                    _711 = false;
                }
                if (_711)
                {
                    _709 = 1.0f;
                }
                else
                {
                    _709 = _707;
                }
                _707 = _709;
                break;
            } while(false);
            if (_810_ladder_break)
            {
                break;
            }
            _715++;
            continue;
        }
    }
    if (edges_settings.w > 0.0f)
    {
        _709 = 1.0f - smoothstep(0.60000002384185791015625f * edges_settings.w, edges_settings.w, _706);
    }
    else
    {
        _709 = 1.0f;
    }
    float _883 = _707 * _709;
    if (_883 <= 0.0f)
    {
        discard;
    }
    entryPointParam_edgesFragment = edges_color * _883;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_edgesFragment = entryPointParam_edgesFragment;
    return stage_output;
}
