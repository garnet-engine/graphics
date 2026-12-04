cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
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
    float2 _574;
    if (draw_sources.x != 0.0f)
    {
        _574 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _574 = input_texcoord;
    }
    float4 _598 = image.Sample(_image_sampler, _574);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _603 = _598;
        float3 _607 = _603.xyz * _603.w;
        float4 _1065 = _603;
        _1065.x = _607.x;
        _1065.y = _607.y;
        _1065.z = _607.z;
        _598 = _1065;
    }
    uint _623_dummy_parameter;
    float2 _151 = float2(uint2(spvTextureSize(image, uint(0), _623_dummy_parameter)));
    float2 px = 1.0f.xx / _151;
    float2 _157 = input_texcoord + ((-1.0f).xx / _151);
    float2 _629;
    if (draw_sources.x != 0.0f)
    {
        _629 = float2(_157.x, 1.0f - _157.y);
    }
    else
    {
        _629 = _157;
    }
    float4 _645 = image.Sample(_image_sampler, _629);
    float _160 = dot(_645.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _167 = input_texcoord + (float2(1.0f, -1.0f) / _151);
    float2 _647;
    if (draw_sources.x != 0.0f)
    {
        _647 = float2(_167.x, 1.0f - _167.y);
    }
    else
    {
        _647 = _167;
    }
    float4 _663 = image.Sample(_image_sampler, _647);
    float _170 = dot(_663.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _173 = input_texcoord + (float2(-1.0f, 1.0f) / _151);
    float2 _665;
    if (draw_sources.x != 0.0f)
    {
        _665 = float2(_173.x, 1.0f - _173.y);
    }
    else
    {
        _665 = _173;
    }
    float4 _681 = image.Sample(_image_sampler, _665);
    float _176 = dot(_681.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float2 _177 = input_texcoord + px;
    float2 _683;
    if (draw_sources.x != 0.0f)
    {
        _683 = float2(_177.x, 1.0f - _177.y);
    }
    else
    {
        _683 = _177;
    }
    float4 _699 = image.Sample(_image_sampler, _683);
    float _180 = dot(_699.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float _182 = dot(_598.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    float _192 = _160 + _170;
    float _195 = -(_192 - (_176 + _180));
    float _198 = (_160 + _176) - (_170 + _180);
    float2 dir = clamp(float2(_195, _198) * (1.0f / (min(abs(_195), abs(_198)) + max(((_192 + _176) + _180) * 0.03125f, 0.0078125f))), (-8.0f).xx, 8.0f.xx) * px;
    float2 _220 = input_texcoord + (dir * (-0.1666666567325592041015625f));
    float2 _701;
    if (draw_sources.x != 0.0f)
    {
        _701 = float2(_220.x, 1.0f - _220.y);
    }
    else
    {
        _701 = _220;
    }
    float4 _717 = image.Sample(_image_sampler, _701);
    float2 _224 = input_texcoord + (dir * 0.166666686534881591796875f);
    float2 _719;
    if (draw_sources.x != 0.0f)
    {
        _719 = float2(_224.x, 1.0f - _224.y);
    }
    else
    {
        _719 = _224;
    }
    float4 _735 = image.Sample(_image_sampler, _719);
    float4 a = (_717 + _735) * 0.5f;
    float2 _230 = dir * 0.5f;
    float2 _231 = input_texcoord - _230;
    float2 _737;
    if (draw_sources.x != 0.0f)
    {
        _737 = float2(_231.x, 1.0f - _231.y);
    }
    else
    {
        _737 = _231;
    }
    float4 _753 = image.Sample(_image_sampler, _737);
    float2 _233 = input_texcoord + _230;
    float2 _755;
    if (draw_sources.x != 0.0f)
    {
        _755 = float2(_233.x, 1.0f - _233.y);
    }
    else
    {
        _755 = _233;
    }
    float4 _771 = image.Sample(_image_sampler, _755);
    float4 b = (a * 0.5f) + ((_753 + _771) * 0.25f);
    float _240 = dot(b.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
    bool _14;
    if (_240 < min(_182, min(min(_160, _170), min(_176, _180))))
    {
        _14 = true;
    }
    else
    {
        _14 = _240 > max(_182, max(max(_160, _170), max(_176, _180)));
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
    float2 _1057 = input_maskcoord;
    float4 _1058 = input_lightColor;
    float3 _1059 = input_darkColor;
    float4 _773 = _16;
    float _774;
    if (draw_flags.z != 0.0f)
    {
        float2 _923;
        if (draw_sources.y != 0.0f)
        {
            _923 = float2(_1057.x, 1.0f - _1057.y);
        }
        else
        {
            _923 = _1057;
        }
        float4 _944 = maskImage.Sample(_maskImage_sampler, _923);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _949 = _944;
            float3 _953 = _949.xyz * _949.w;
            float4 _1071 = _949;
            _1071.x = _953.x;
            _1071.y = _953.y;
            _1071.z = _953.z;
            _944 = _1071;
        }
        bool _857;
        if (draw_flags.z == 2.0f)
        {
            _857 = true;
        }
        else
        {
            _857 = draw_flags.z == 4.0f;
        }
        float _858;
        if (_857)
        {
            _858 = dot(_944.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _858 = _944.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _857 = true;
        }
        else
        {
            _857 = draw_flags.z == 6.0f;
        }
        if (_857)
        {
            float3 _859;
            if (_944.w > 0.0f)
            {
                _859 = clamp(_944.xyz / _944.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _859 = 0.0f.xxx;
            }
            float _971;
            if (_859.x <= 0.003130800090730190277099609375f)
            {
                _971 = 12.9200000762939453125f * _859.x;
            }
            else
            {
                _971 = (1.05499994754791259765625f * pow(_859.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _983;
            if (_859.y <= 0.003130800090730190277099609375f)
            {
                _983 = 12.9200000762939453125f * _859.y;
            }
            else
            {
                _983 = (1.05499994754791259765625f * pow(_859.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _995;
            if (_859.z <= 0.003130800090730190277099609375f)
            {
                _995 = 12.9200000762939453125f * _859.z;
            }
            else
            {
                _995 = (1.05499994754791259765625f * pow(_859.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _858 = dot(float3(_971, _983, _995), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _944.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _857 = true;
        }
        else
        {
            _857 = draw_flags.z == 4.0f;
        }
        if (_857)
        {
            _857 = true;
        }
        else
        {
            _857 = draw_flags.z == 6.0f;
        }
        if (_857)
        {
            _858 = 1.0f - _858;
        }
        _774 = _858;
    }
    else
    {
        _774 = 1.0f;
    }
    float4 _789 = _773;
    float3 _804 = (_789.xyz * _1058.xyz) + ((_789.w.xxx - _789.xyz) * _1059);
    float4 _1077 = _789;
    _1077.x = _804.x;
    _1077.y = _804.y;
    _1077.z = _804.z;
    float4 _813 = _1077 * _1058.w;
    _773 = _813;
    float4 _775 = (_813 * _774) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _776;
    if (draw_sources.w != 0.0f)
    {
        _776 = _775.w > 0.0f;
    }
    else
    {
        _776 = false;
    }
    if (_776)
    {
        float3 _844 = clamp(_775.xyz / _775.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1009 = _844.x;
        float _1016;
        if (_1009 <= 0.003130800090730190277099609375f)
        {
            _1016 = 12.9200000762939453125f * _1009;
        }
        else
        {
            _1016 = (1.05499994754791259765625f * pow(_1009, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1011 = _844.y;
        float _1028;
        if (_1011 <= 0.003130800090730190277099609375f)
        {
            _1028 = 12.9200000762939453125f * _1011;
        }
        else
        {
            _1028 = (1.05499994754791259765625f * pow(_1011, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1013 = _844.z;
        float _1040;
        if (_1013 <= 0.003130800090730190277099609375f)
        {
            _1040 = 12.9200000762939453125f * _1013;
        }
        else
        {
            _1040 = (1.05499994754791259765625f * pow(_1013, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _846 = _775;
        float3 _848 = float3(_1016, _1028, _1040) * _846.w;
        float4 _1083 = _846;
        _1083.x = _848.x;
        _1083.y = _848.y;
        _1083.z = _848.z;
        _775 = _1083;
    }
    entryPointParam_antialiasFragment = _775;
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
