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
static float4 entryPointParam_vignetteFragment;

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
    float4 entryPointParam_vignetteFragment : SV_Target0;
};

void frag_main()
{
    do
    {
        float2 _513;
        if (draw_sources.x != 0.0f)
        {
            _513 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _513 = input_texcoord;
        }
        float4 _537 = image.Sample(_image_sampler, _513);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _542 = _537;
            float3 _546 = _542.xyz * _542.w;
            float4 _1144 = _542;
            _1144.x = _546.x;
            _1144.y = _546.y;
            _1144.z = _546.z;
            _537 = _1144;
        }
        if (_537.w <= 0.0f)
        {
            float2 _1130 = input_maskcoord;
            float4 _1131 = input_lightColor;
            float3 _1132 = input_darkColor;
            float4 _555 = _537;
            float _556;
            if (draw_flags.z != 0.0f)
            {
                float2 _705;
                if (draw_sources.y != 0.0f)
                {
                    _705 = float2(_1130.x, 1.0f - _1130.y);
                }
                else
                {
                    _705 = _1130;
                }
                float4 _726 = maskImage.Sample(_maskImage_sampler, _705);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _731 = _726;
                    float3 _735 = _731.xyz * _731.w;
                    float4 _1150 = _731;
                    _1150.x = _735.x;
                    _1150.y = _735.y;
                    _1150.z = _735.z;
                    _726 = _1150;
                }
                bool _639;
                if (draw_flags.z == 2.0f)
                {
                    _639 = true;
                }
                else
                {
                    _639 = draw_flags.z == 4.0f;
                }
                float _640;
                if (_639)
                {
                    _640 = dot(_726.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _640 = _726.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _639 = true;
                }
                else
                {
                    _639 = draw_flags.z == 6.0f;
                }
                if (_639)
                {
                    float3 _641;
                    if (_726.w > 0.0f)
                    {
                        _641 = clamp(_726.xyz / _726.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _641 = 0.0f.xxx;
                    }
                    float _753;
                    if (_641.x <= 0.003130800090730190277099609375f)
                    {
                        _753 = 12.9200000762939453125f * _641.x;
                    }
                    else
                    {
                        _753 = (1.05499994754791259765625f * pow(_641.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _765;
                    if (_641.y <= 0.003130800090730190277099609375f)
                    {
                        _765 = 12.9200000762939453125f * _641.y;
                    }
                    else
                    {
                        _765 = (1.05499994754791259765625f * pow(_641.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _777;
                    if (_641.z <= 0.003130800090730190277099609375f)
                    {
                        _777 = 12.9200000762939453125f * _641.z;
                    }
                    else
                    {
                        _777 = (1.05499994754791259765625f * pow(_641.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _640 = dot(float3(_753, _765, _777), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _726.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _639 = true;
                }
                else
                {
                    _639 = draw_flags.z == 4.0f;
                }
                if (_639)
                {
                    _639 = true;
                }
                else
                {
                    _639 = draw_flags.z == 6.0f;
                }
                if (_639)
                {
                    _640 = 1.0f - _640;
                }
                _556 = _640;
            }
            else
            {
                _556 = 1.0f;
            }
            float4 _571 = _555;
            float3 _586 = (_571.xyz * _1131.xyz) + ((_571.w.xxx - _571.xyz) * _1132);
            float4 _1156 = _571;
            _1156.x = _586.x;
            _1156.y = _586.y;
            _1156.z = _586.z;
            float4 _595 = _1156 * _1131.w;
            _555 = _595;
            float4 _557 = (_595 * _556) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _558;
            if (draw_sources.w != 0.0f)
            {
                _558 = _557.w > 0.0f;
            }
            else
            {
                _558 = false;
            }
            if (_558)
            {
                float3 _626 = clamp(_557.xyz / _557.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _791 = _626.x;
                float _798;
                if (_791 <= 0.003130800090730190277099609375f)
                {
                    _798 = 12.9200000762939453125f * _791;
                }
                else
                {
                    _798 = (1.05499994754791259765625f * pow(_791, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _793 = _626.y;
                float _810;
                if (_793 <= 0.003130800090730190277099609375f)
                {
                    _810 = 12.9200000762939453125f * _793;
                }
                else
                {
                    _810 = (1.05499994754791259765625f * pow(_793, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _795 = _626.z;
                float _822;
                if (_795 <= 0.003130800090730190277099609375f)
                {
                    _822 = 12.9200000762939453125f * _795;
                }
                else
                {
                    _822 = (1.05499994754791259765625f * pow(_795, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _628 = _557;
                float3 _630 = float3(_798, _810, _822) * _628.w;
                float4 _1162 = _628;
                _1162.x = _630.x;
                _1162.y = _630.y;
                _1162.z = _630.z;
                _557 = _1162;
            }
            entryPointParam_vignetteFragment = _557;
            break;
        }
        float2 _450 = (input_texcoord - 0.5f.xx) * 2.0f;
        _450.x = _450.x * draw_g.data[29].w;
        float2 _1136 = input_maskcoord;
        float4 _1137 = input_lightColor;
        float3 _1138 = input_darkColor;
        float4 _846 = float4(lerp(_537.xyz / _537.w.xxx, draw_g.data[30].xyz, clamp(smoothstep(1.0f - draw_g.data[29].z, 1.4500000476837158203125f, length(_450)) * draw_g.data[29].y, 0.0f, 1.0f).xxx) * _537.w, _537.w);
        float _847;
        if (draw_flags.z != 0.0f)
        {
            float2 _996;
            if (draw_sources.y != 0.0f)
            {
                _996 = float2(_1136.x, 1.0f - _1136.y);
            }
            else
            {
                _996 = _1136;
            }
            float4 _1017 = maskImage.Sample(_maskImage_sampler, _996);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1022 = _1017;
                float3 _1026 = _1022.xyz * _1022.w;
                float4 _1171 = _1022;
                _1171.x = _1026.x;
                _1171.y = _1026.y;
                _1171.z = _1026.z;
                _1017 = _1171;
            }
            bool _930;
            if (draw_flags.z == 2.0f)
            {
                _930 = true;
            }
            else
            {
                _930 = draw_flags.z == 4.0f;
            }
            float _931;
            if (_930)
            {
                _931 = dot(_1017.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _931 = _1017.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _930 = true;
            }
            else
            {
                _930 = draw_flags.z == 6.0f;
            }
            if (_930)
            {
                float3 _932;
                if (_1017.w > 0.0f)
                {
                    _932 = clamp(_1017.xyz / _1017.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _932 = 0.0f.xxx;
                }
                float _1044;
                if (_932.x <= 0.003130800090730190277099609375f)
                {
                    _1044 = 12.9200000762939453125f * _932.x;
                }
                else
                {
                    _1044 = (1.05499994754791259765625f * pow(_932.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1056;
                if (_932.y <= 0.003130800090730190277099609375f)
                {
                    _1056 = 12.9200000762939453125f * _932.y;
                }
                else
                {
                    _1056 = (1.05499994754791259765625f * pow(_932.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1068;
                if (_932.z <= 0.003130800090730190277099609375f)
                {
                    _1068 = 12.9200000762939453125f * _932.z;
                }
                else
                {
                    _1068 = (1.05499994754791259765625f * pow(_932.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _931 = dot(float3(_1044, _1056, _1068), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1017.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _930 = true;
            }
            else
            {
                _930 = draw_flags.z == 4.0f;
            }
            if (_930)
            {
                _930 = true;
            }
            else
            {
                _930 = draw_flags.z == 6.0f;
            }
            if (_930)
            {
                _931 = 1.0f - _931;
            }
            _847 = _931;
        }
        else
        {
            _847 = 1.0f;
        }
        float4 _862 = _846;
        float3 _877 = (_862.xyz * _1137.xyz) + ((_862.w.xxx - _862.xyz) * _1138);
        float4 _1177 = _862;
        _1177.x = _877.x;
        _1177.y = _877.y;
        _1177.z = _877.z;
        float4 _886 = _1177 * _1137.w;
        _846 = _886;
        float4 _848 = (_886 * _847) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _849;
        if (draw_sources.w != 0.0f)
        {
            _849 = _848.w > 0.0f;
        }
        else
        {
            _849 = false;
        }
        if (_849)
        {
            float3 _917 = clamp(_848.xyz / _848.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1082 = _917.x;
            float _1089;
            if (_1082 <= 0.003130800090730190277099609375f)
            {
                _1089 = 12.9200000762939453125f * _1082;
            }
            else
            {
                _1089 = (1.05499994754791259765625f * pow(_1082, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1084 = _917.y;
            float _1101;
            if (_1084 <= 0.003130800090730190277099609375f)
            {
                _1101 = 12.9200000762939453125f * _1084;
            }
            else
            {
                _1101 = (1.05499994754791259765625f * pow(_1084, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1086 = _917.z;
            float _1113;
            if (_1086 <= 0.003130800090730190277099609375f)
            {
                _1113 = 12.9200000762939453125f * _1086;
            }
            else
            {
                _1113 = (1.05499994754791259765625f * pow(_1086, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _919 = _848;
            float3 _921 = float3(_1089, _1101, _1113) * _919.w;
            float4 _1183 = _919;
            _1183.x = _921.x;
            _1183.y = _921.y;
            _1183.z = _921.z;
            _848 = _1183;
        }
        entryPointParam_vignetteFragment = _848;
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_vignetteFragment = entryPointParam_vignetteFragment;
    return stage_output;
}
