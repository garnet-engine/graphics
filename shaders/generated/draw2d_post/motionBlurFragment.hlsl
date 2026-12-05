cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer MotionBlurParams_std140 : register(b4, space0)
{
    float motionBlur_intensity : packoffset(c0);
    float motionBlur_maxRadiusPx : packoffset(c0.y);
    float motionBlur_samples : packoffset(c0.z);
    float motionBlur_reserved : packoffset(c0.w);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_motionBlurFragment;

struct SPIRV_Cross_Input
{
    float2 input_texcoord : TEXCOORD0;
    float2 input_maskcoord : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 input_lightColor : TEXCOORD3;
    float3 input_darkColor : TEXCOORD4;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_motionBlurFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _601;
    if (draw_sources.x != 0.0f)
    {
        _601 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _601 = input_texcoord;
    }
    float4 _625 = image.Sample(_image_sampler, _601);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _630 = _625;
        float3 _634 = _630.xyz * _630.w;
        float4 _1087 = _630;
        _1087.x = _634.x;
        _1087.y = _634.y;
        _1087.z = _634.z;
        _625 = _1087;
    }
    float4 _644;
    do
    {
        bool _645;
        if (motionBlur_intensity <= 0.0f)
        {
            _645 = true;
        }
        else
        {
            _645 = _625.w <= 0.0f;
        }
        if (_645)
        {
            _644 = _625;
            break;
        }
        float2 _726;
        if (draw_sources.y != 0.0f)
        {
            _726 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _726 = input_texcoord;
        }
        float4 _724 = maskImage.Sample(_maskImage_sampler, _726);
        float2 _664 = _724.xy * motionBlur_intensity;
        uint _748_dummy_parameter;
        float _668 = length(_664 * float2(uint2(spvTextureSize(image, uint(0), _748_dummy_parameter))));
        if (_668 <= 0.25f)
        {
            _644 = _625;
            break;
        }
        float2 _676 = _664 * (min(_668, motionBlur_maxRadiusPx) / _668);
        int _681 = clamp(int(motionBlur_samples + 0.5f), 2, 32);
        int _646 = 0;
        float4 _647 = 0.0f.xxxx;
        float2 _754;
        for (;;)
        {
            if (!(_646 < 32))
            {
                break;
            }
            if (_646 >= _681)
            {
                break;
            }
            float2 _702 = clamp(input_texcoord + (_676 * ((float(_646) / float(_681 - 1)) - 0.5f)), 0.0f.xx, 1.0f.xx);
            if (draw_sources.x != 0.0f)
            {
                _754 = float2(_702.x, 1.0f - _702.y);
            }
            else
            {
                _754 = _702;
            }
            float4 _778 = image.SampleLevel(_image_sampler, _754, 0.0f);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _783 = _778;
                float3 _787 = _783.xyz * _783.w;
                float4 _1093 = _783;
                _1093.x = _787.x;
                _1093.y = _787.y;
                _1093.z = _787.z;
                _778 = _1093;
            }
            _646++;
            _647 += _778;
            continue;
        }
        _644 = _647 / float(_681).xxxx;
        break;
    } while(false);
    float2 _1080 = input_maskcoord;
    float4 _1081 = input_lightColor;
    float3 _1082 = input_darkColor;
    float4 _796 = _644;
    float _797;
    if (draw_flags.z != 0.0f)
    {
        float2 _946;
        if (draw_sources.y != 0.0f)
        {
            _946 = float2(_1080.x, 1.0f - _1080.y);
        }
        else
        {
            _946 = _1080;
        }
        float4 _967 = maskImage.Sample(_maskImage_sampler, _946);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _972 = _967;
            float3 _976 = _972.xyz * _972.w;
            float4 _1099 = _972;
            _1099.x = _976.x;
            _1099.y = _976.y;
            _1099.z = _976.z;
            _967 = _1099;
        }
        bool _880;
        if (draw_flags.z == 2.0f)
        {
            _880 = true;
        }
        else
        {
            _880 = draw_flags.z == 4.0f;
        }
        float _881;
        if (_880)
        {
            _881 = dot(_967.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _881 = _967.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _880 = true;
        }
        else
        {
            _880 = draw_flags.z == 6.0f;
        }
        if (_880)
        {
            float3 _882;
            if (_967.w > 0.0f)
            {
                _882 = clamp(_967.xyz / _967.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _882 = 0.0f.xxx;
            }
            float _994;
            if (_882.x <= 0.003130800090730190277099609375f)
            {
                _994 = 12.9200000762939453125f * _882.x;
            }
            else
            {
                _994 = (1.05499994754791259765625f * pow(_882.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1006;
            if (_882.y <= 0.003130800090730190277099609375f)
            {
                _1006 = 12.9200000762939453125f * _882.y;
            }
            else
            {
                _1006 = (1.05499994754791259765625f * pow(_882.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1018;
            if (_882.z <= 0.003130800090730190277099609375f)
            {
                _1018 = 12.9200000762939453125f * _882.z;
            }
            else
            {
                _1018 = (1.05499994754791259765625f * pow(_882.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _881 = dot(float3(_994, _1006, _1018), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _967.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _880 = true;
        }
        else
        {
            _880 = draw_flags.z == 4.0f;
        }
        if (_880)
        {
            _880 = true;
        }
        else
        {
            _880 = draw_flags.z == 6.0f;
        }
        if (_880)
        {
            _881 = 1.0f - _881;
        }
        _797 = _881;
    }
    else
    {
        _797 = 1.0f;
    }
    float4 _812 = _796;
    float3 _827 = (_812.xyz * _1081.xyz) + ((_812.w.xxx - _812.xyz) * _1082);
    float4 _1105 = _812;
    _1105.x = _827.x;
    _1105.y = _827.y;
    _1105.z = _827.z;
    float4 _836 = _1105 * _1081.w;
    _796 = _836;
    float4 _798 = (_836 * _797) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _799;
    if (draw_sources.w != 0.0f)
    {
        _799 = _798.w > 0.0f;
    }
    else
    {
        _799 = false;
    }
    if (_799)
    {
        float3 _867 = clamp(_798.xyz / _798.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1032 = _867.x;
        float _1039;
        if (_1032 <= 0.003130800090730190277099609375f)
        {
            _1039 = 12.9200000762939453125f * _1032;
        }
        else
        {
            _1039 = (1.05499994754791259765625f * pow(_1032, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1034 = _867.y;
        float _1051;
        if (_1034 <= 0.003130800090730190277099609375f)
        {
            _1051 = 12.9200000762939453125f * _1034;
        }
        else
        {
            _1051 = (1.05499994754791259765625f * pow(_1034, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1036 = _867.z;
        float _1063;
        if (_1036 <= 0.003130800090730190277099609375f)
        {
            _1063 = 12.9200000762939453125f * _1036;
        }
        else
        {
            _1063 = (1.05499994754791259765625f * pow(_1036, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _869 = _798;
        float3 _871 = float3(_1039, _1051, _1063) * _869.w;
        float4 _1111 = _869;
        _1111.x = _871.x;
        _1111.y = _871.y;
        _1111.z = _871.z;
        _798 = _1111;
    }
    entryPointParam_motionBlurFragment = _798;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_motionBlurFragment = entryPointParam_motionBlurFragment;
    return stage_output;
}
