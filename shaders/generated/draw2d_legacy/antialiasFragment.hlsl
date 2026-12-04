struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
    _Array_std140_vector_float_4_35 draw_g : packoffset(c9);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_antialiasFragment;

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
    float4 entryPointParam_antialiasFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _577;
    if (draw_sources.x != 0.0f)
    {
        _577 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _577 = input_texcoord;
    }
    float4 _601 = image.Sample(_image_sampler, _577);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _606 = _601;
        float3 _610 = _606.xyz * _606.w;
        float4 _1068 = _606;
        _1068.x = _610.x;
        _1068.y = _610.y;
        _1068.z = _610.z;
        _601 = _1068;
    }
    uint _626_dummy_parameter;
    float2 _154 = float2(uint2(spvTextureSize(image, uint(0), _626_dummy_parameter)));
    float2 px = 1.0f.xx / _154;
    float2 _160 = input_texcoord + ((-1.0f).xx / _154);
    float2 _632;
    if (draw_sources.x != 0.0f)
    {
        _632 = float2(_160.x, 1.0f - _160.y);
    }
    else
    {
        _632 = _160;
    }
    float4 _648 = image.Sample(_image_sampler, _632);
    float _163 = dot(_648.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _170 = input_texcoord + (float2(1.0f, -1.0f) / _154);
    float2 _650;
    if (draw_sources.x != 0.0f)
    {
        _650 = float2(_170.x, 1.0f - _170.y);
    }
    else
    {
        _650 = _170;
    }
    float4 _666 = image.Sample(_image_sampler, _650);
    float _173 = dot(_666.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _176 = input_texcoord + (float2(-1.0f, 1.0f) / _154);
    float2 _668;
    if (draw_sources.x != 0.0f)
    {
        _668 = float2(_176.x, 1.0f - _176.y);
    }
    else
    {
        _668 = _176;
    }
    float4 _684 = image.Sample(_image_sampler, _668);
    float _179 = dot(_684.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _180 = input_texcoord + px;
    float2 _686;
    if (draw_sources.x != 0.0f)
    {
        _686 = float2(_180.x, 1.0f - _180.y);
    }
    else
    {
        _686 = _180;
    }
    float4 _702 = image.Sample(_image_sampler, _686);
    float _183 = dot(_702.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float _185 = dot(_601.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float _195 = _163 + _173;
    float _198 = -(_195 - (_179 + _183));
    float _201 = (_163 + _179) - (_173 + _183);
    float2 dir = clamp(float2(_198, _201) * (1.0f / (min(abs(_198), abs(_201)) + max(((_195 + _179) + _183) * 0.03125f, 0.0078125f))), (-8.0f).xx, 8.0f.xx) * px;
    float2 _223 = input_texcoord + (dir * (-0.1666666567325592041015625f));
    float2 _704;
    if (draw_sources.x != 0.0f)
    {
        _704 = float2(_223.x, 1.0f - _223.y);
    }
    else
    {
        _704 = _223;
    }
    float4 _720 = image.Sample(_image_sampler, _704);
    float2 _227 = input_texcoord + (dir * 0.166666686534881591796875f);
    float2 _722;
    if (draw_sources.x != 0.0f)
    {
        _722 = float2(_227.x, 1.0f - _227.y);
    }
    else
    {
        _722 = _227;
    }
    float4 _738 = image.Sample(_image_sampler, _722);
    float4 a = (_720 + _738) * 0.5f;
    float2 _233 = dir * 0.5f;
    float2 _234 = input_texcoord - _233;
    float2 _740;
    if (draw_sources.x != 0.0f)
    {
        _740 = float2(_234.x, 1.0f - _234.y);
    }
    else
    {
        _740 = _234;
    }
    float4 _756 = image.Sample(_image_sampler, _740);
    float2 _236 = input_texcoord + _233;
    float2 _758;
    if (draw_sources.x != 0.0f)
    {
        _758 = float2(_236.x, 1.0f - _236.y);
    }
    else
    {
        _758 = _236;
    }
    float4 _774 = image.Sample(_image_sampler, _758);
    float4 b = (a * 0.5f) + ((_756 + _774) * 0.25f);
    float _243 = dot(b.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    bool _14;
    if (_243 < min(_185, min(min(_163, _173), min(_179, _183))))
    {
        _14 = true;
    }
    else
    {
        _14 = _243 > max(_185, max(max(_163, _173), max(_179, _183)));
    }
    float4 _16;
    if (_14)
    {
        _16 = a;
    }
    else
    {
        _16 = b;
    }
    float2 _1060 = input_maskcoord;
    float4 _1061 = input_lightColor;
    float3 _1062 = input_darkColor;
    float4 _776 = _16;
    float _777;
    if (draw_flags.z != 0.0f)
    {
        float2 _926;
        if (draw_sources.y != 0.0f)
        {
            _926 = float2(_1060.x, 1.0f - _1060.y);
        }
        else
        {
            _926 = _1060;
        }
        float4 _947 = maskImage.Sample(_maskImage_sampler, _926);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _952 = _947;
            float3 _956 = _952.xyz * _952.w;
            float4 _1074 = _952;
            _1074.x = _956.x;
            _1074.y = _956.y;
            _1074.z = _956.z;
            _947 = _1074;
        }
        bool _860;
        if (draw_flags.z == 2.0f)
        {
            _860 = true;
        }
        else
        {
            _860 = draw_flags.z == 4.0f;
        }
        float _861;
        if (_860)
        {
            _861 = dot(_947.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _861 = _947.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _860 = true;
        }
        else
        {
            _860 = draw_flags.z == 6.0f;
        }
        if (_860)
        {
            float3 _862;
            if (_947.w > 0.0f)
            {
                _862 = clamp(_947.xyz / _947.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _862 = 0.0f.xxx;
            }
            float _974;
            if (_862.x <= 0.003130800090730190277099609375f)
            {
                _974 = 12.9200000762939453125f * _862.x;
            }
            else
            {
                _974 = (1.05499994754791259765625f * pow(_862.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _986;
            if (_862.y <= 0.003130800090730190277099609375f)
            {
                _986 = 12.9200000762939453125f * _862.y;
            }
            else
            {
                _986 = (1.05499994754791259765625f * pow(_862.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _998;
            if (_862.z <= 0.003130800090730190277099609375f)
            {
                _998 = 12.9200000762939453125f * _862.z;
            }
            else
            {
                _998 = (1.05499994754791259765625f * pow(_862.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _861 = dot(float3(_974, _986, _998), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _947.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _860 = true;
        }
        else
        {
            _860 = draw_flags.z == 4.0f;
        }
        if (_860)
        {
            _860 = true;
        }
        else
        {
            _860 = draw_flags.z == 6.0f;
        }
        if (_860)
        {
            _861 = 1.0f - _861;
        }
        _777 = _861;
    }
    else
    {
        _777 = 1.0f;
    }
    float4 _792 = _776;
    float3 _807 = (_792.xyz * _1061.xyz) + ((_792.w.xxx - _792.xyz) * _1062);
    float4 _1080 = _792;
    _1080.x = _807.x;
    _1080.y = _807.y;
    _1080.z = _807.z;
    float4 _816 = _1080 * _1061.w;
    _776 = _816;
    float4 _778 = (_816 * _777) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _779;
    if (draw_sources.w != 0.0f)
    {
        _779 = _778.w > 0.0f;
    }
    else
    {
        _779 = false;
    }
    if (_779)
    {
        float3 _847 = clamp(_778.xyz / _778.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1012 = _847.x;
        float _1019;
        if (_1012 <= 0.003130800090730190277099609375f)
        {
            _1019 = 12.9200000762939453125f * _1012;
        }
        else
        {
            _1019 = (1.05499994754791259765625f * pow(_1012, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1014 = _847.y;
        float _1031;
        if (_1014 <= 0.003130800090730190277099609375f)
        {
            _1031 = 12.9200000762939453125f * _1014;
        }
        else
        {
            _1031 = (1.05499994754791259765625f * pow(_1014, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1016 = _847.z;
        float _1043;
        if (_1016 <= 0.003130800090730190277099609375f)
        {
            _1043 = 12.9200000762939453125f * _1016;
        }
        else
        {
            _1043 = (1.05499994754791259765625f * pow(_1016, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _849 = _778;
        float3 _851 = float3(_1019, _1031, _1043) * _849.w;
        float4 _1086 = _849;
        _1086.x = _851.x;
        _1086.y = _851.y;
        _1086.z = _851.z;
        _778 = _1086;
    }
    entryPointParam_antialiasFragment = _778;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_antialiasFragment = entryPointParam_antialiasFragment;
    return stage_output;
}
