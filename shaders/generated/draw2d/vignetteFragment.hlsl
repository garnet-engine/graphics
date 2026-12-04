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

cbuffer VignetteParams_std140 : register(b4, space0)
{
    float3 vignette_color : packoffset(c0);
    float vignette_intensity : packoffset(c0.w);
    float vignette_smoothness : packoffset(c1);
    float vignette_roundness : packoffset(c1.y);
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
        float2 _506;
        if (draw_sources.x != 0.0f)
        {
            _506 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _506 = input_texcoord;
        }
        float4 _530 = image.Sample(_image_sampler, _506);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _535 = _530;
            float3 _539 = _535.xyz * _535.w;
            float4 _1125 = _535;
            _1125.x = _539.x;
            _1125.y = _539.y;
            _1125.z = _539.z;
            _530 = _1125;
        }
        if (_530.w <= 0.0f)
        {
            float2 _1111 = input_maskcoord;
            float4 _1112 = input_lightColor;
            float3 _1113 = input_darkColor;
            float4 _548 = _530;
            float _549;
            if (draw_flags.z != 0.0f)
            {
                float2 _698;
                if (draw_sources.y != 0.0f)
                {
                    _698 = float2(_1111.x, 1.0f - _1111.y);
                }
                else
                {
                    _698 = _1111;
                }
                float4 _719 = maskImage.Sample(_maskImage_sampler, _698);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _724 = _719;
                    float3 _728 = _724.xyz * _724.w;
                    float4 _1131 = _724;
                    _1131.x = _728.x;
                    _1131.y = _728.y;
                    _1131.z = _728.z;
                    _719 = _1131;
                }
                bool _632;
                if (draw_flags.z == 2.0f)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw_flags.z == 4.0f;
                }
                float _633;
                if (_632)
                {
                    _633 = dot(_719.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _633 = _719.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw_flags.z == 6.0f;
                }
                if (_632)
                {
                    float3 _634;
                    if (_719.w > 0.0f)
                    {
                        _634 = clamp(_719.xyz / _719.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _634 = 0.0f.xxx;
                    }
                    float _746;
                    if (_634.x <= 0.003130800090730190277099609375f)
                    {
                        _746 = 12.9200000762939453125f * _634.x;
                    }
                    else
                    {
                        _746 = (1.05499994754791259765625f * pow(_634.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _758;
                    if (_634.y <= 0.003130800090730190277099609375f)
                    {
                        _758 = 12.9200000762939453125f * _634.y;
                    }
                    else
                    {
                        _758 = (1.05499994754791259765625f * pow(_634.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _770;
                    if (_634.z <= 0.003130800090730190277099609375f)
                    {
                        _770 = 12.9200000762939453125f * _634.z;
                    }
                    else
                    {
                        _770 = (1.05499994754791259765625f * pow(_634.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _633 = dot(float3(_746, _758, _770), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _719.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw_flags.z == 4.0f;
                }
                if (_632)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw_flags.z == 6.0f;
                }
                if (_632)
                {
                    _633 = 1.0f - _633;
                }
                _549 = _633;
            }
            else
            {
                _549 = 1.0f;
            }
            float4 _564 = _548;
            float3 _579 = (_564.xyz * _1112.xyz) + ((_564.w.xxx - _564.xyz) * _1113);
            float4 _1137 = _564;
            _1137.x = _579.x;
            _1137.y = _579.y;
            _1137.z = _579.z;
            float4 _588 = _1137 * _1112.w;
            _548 = _588;
            float4 _550 = (_588 * _549) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _551;
            if (draw_sources.w != 0.0f)
            {
                _551 = _550.w > 0.0f;
            }
            else
            {
                _551 = false;
            }
            if (_551)
            {
                float3 _619 = clamp(_550.xyz / _550.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _784 = _619.x;
                float _791;
                if (_784 <= 0.003130800090730190277099609375f)
                {
                    _791 = 12.9200000762939453125f * _784;
                }
                else
                {
                    _791 = (1.05499994754791259765625f * pow(_784, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _786 = _619.y;
                float _803;
                if (_786 <= 0.003130800090730190277099609375f)
                {
                    _803 = 12.9200000762939453125f * _786;
                }
                else
                {
                    _803 = (1.05499994754791259765625f * pow(_786, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _788 = _619.z;
                float _815;
                if (_788 <= 0.003130800090730190277099609375f)
                {
                    _815 = 12.9200000762939453125f * _788;
                }
                else
                {
                    _815 = (1.05499994754791259765625f * pow(_788, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _621 = _550;
                float3 _623 = float3(_791, _803, _815) * _621.w;
                float4 _1143 = _621;
                _1143.x = _623.x;
                _1143.y = _623.y;
                _1143.z = _623.z;
                _550 = _1143;
            }
            entryPointParam_vignetteFragment = _550;
            break;
        }
        float2 _450 = (input_texcoord - 0.5f.xx) * 2.0f;
        _450.x = _450.x * vignette_roundness;
        float2 _1117 = input_maskcoord;
        float4 _1118 = input_lightColor;
        float3 _1119 = input_darkColor;
        float4 _827 = float4(lerp(_530.xyz / _530.w.xxx, vignette_color, clamp(smoothstep(1.0f - vignette_smoothness, 1.4500000476837158203125f, length(_450)) * vignette_intensity, 0.0f, 1.0f).xxx) * _530.w, _530.w);
        float _828;
        if (draw_flags.z != 0.0f)
        {
            float2 _977;
            if (draw_sources.y != 0.0f)
            {
                _977 = float2(_1117.x, 1.0f - _1117.y);
            }
            else
            {
                _977 = _1117;
            }
            float4 _998 = maskImage.Sample(_maskImage_sampler, _977);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1003 = _998;
                float3 _1007 = _1003.xyz * _1003.w;
                float4 _1152 = _1003;
                _1152.x = _1007.x;
                _1152.y = _1007.y;
                _1152.z = _1007.z;
                _998 = _1152;
            }
            bool _911;
            if (draw_flags.z == 2.0f)
            {
                _911 = true;
            }
            else
            {
                _911 = draw_flags.z == 4.0f;
            }
            float _912;
            if (_911)
            {
                _912 = dot(_998.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _912 = _998.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _911 = true;
            }
            else
            {
                _911 = draw_flags.z == 6.0f;
            }
            if (_911)
            {
                float3 _913;
                if (_998.w > 0.0f)
                {
                    _913 = clamp(_998.xyz / _998.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _913 = 0.0f.xxx;
                }
                float _1025;
                if (_913.x <= 0.003130800090730190277099609375f)
                {
                    _1025 = 12.9200000762939453125f * _913.x;
                }
                else
                {
                    _1025 = (1.05499994754791259765625f * pow(_913.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1037;
                if (_913.y <= 0.003130800090730190277099609375f)
                {
                    _1037 = 12.9200000762939453125f * _913.y;
                }
                else
                {
                    _1037 = (1.05499994754791259765625f * pow(_913.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1049;
                if (_913.z <= 0.003130800090730190277099609375f)
                {
                    _1049 = 12.9200000762939453125f * _913.z;
                }
                else
                {
                    _1049 = (1.05499994754791259765625f * pow(_913.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _912 = dot(float3(_1025, _1037, _1049), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _998.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _911 = true;
            }
            else
            {
                _911 = draw_flags.z == 4.0f;
            }
            if (_911)
            {
                _911 = true;
            }
            else
            {
                _911 = draw_flags.z == 6.0f;
            }
            if (_911)
            {
                _912 = 1.0f - _912;
            }
            _828 = _912;
        }
        else
        {
            _828 = 1.0f;
        }
        float4 _843 = _827;
        float3 _858 = (_843.xyz * _1118.xyz) + ((_843.w.xxx - _843.xyz) * _1119);
        float4 _1158 = _843;
        _1158.x = _858.x;
        _1158.y = _858.y;
        _1158.z = _858.z;
        float4 _867 = _1158 * _1118.w;
        _827 = _867;
        float4 _829 = (_867 * _828) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _830;
        if (draw_sources.w != 0.0f)
        {
            _830 = _829.w > 0.0f;
        }
        else
        {
            _830 = false;
        }
        if (_830)
        {
            float3 _898 = clamp(_829.xyz / _829.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1063 = _898.x;
            float _1070;
            if (_1063 <= 0.003130800090730190277099609375f)
            {
                _1070 = 12.9200000762939453125f * _1063;
            }
            else
            {
                _1070 = (1.05499994754791259765625f * pow(_1063, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1065 = _898.y;
            float _1082;
            if (_1065 <= 0.003130800090730190277099609375f)
            {
                _1082 = 12.9200000762939453125f * _1065;
            }
            else
            {
                _1082 = (1.05499994754791259765625f * pow(_1065, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1067 = _898.z;
            float _1094;
            if (_1067 <= 0.003130800090730190277099609375f)
            {
                _1094 = 12.9200000762939453125f * _1067;
            }
            else
            {
                _1094 = (1.05499994754791259765625f * pow(_1067, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _900 = _829;
            float3 _902 = float3(_1070, _1082, _1094) * _900.w;
            float4 _1164 = _900;
            _1164.x = _902.x;
            _1164.y = _902.y;
            _1164.z = _902.z;
            _829 = _1164;
        }
        entryPointParam_vignetteFragment = _829;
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
