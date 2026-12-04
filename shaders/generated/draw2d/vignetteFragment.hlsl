cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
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
        float2 _514;
        if (draw_sources.x != 0.0f)
        {
            _514 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _514 = input_texcoord;
        }
        float4 _538 = image.Sample(_image_sampler, _514);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _543 = _538;
            float3 _547 = _543.xyz * _543.w;
            float4 _1150 = _543;
            _1150.x = _547.x;
            _1150.y = _547.y;
            _1150.z = _547.z;
            _538 = _1150;
        }
        if (_538.w <= 0.0f)
        {
            float2 _1136 = input_maskcoord;
            float4 _1137 = input_lightColor;
            float3 _1138 = input_darkColor;
            float4 _556 = _538;
            float _557;
            if (draw_flags.z != 0.0f)
            {
                float2 _706;
                if (draw_sources.y != 0.0f)
                {
                    _706 = float2(_1136.x, 1.0f - _1136.y);
                }
                else
                {
                    _706 = _1136;
                }
                float4 _727 = maskImage.Sample(_maskImage_sampler, _706);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _732 = _727;
                    float3 _736 = _732.xyz * _732.w;
                    float4 _1156 = _732;
                    _1156.x = _736.x;
                    _1156.y = _736.y;
                    _1156.z = _736.z;
                    _727 = _1156;
                }
                bool _640;
                if (draw_flags.z == 2.0f)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw_flags.z == 4.0f;
                }
                float _641;
                if (_640)
                {
                    _641 = dot(_727.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _641 = _727.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw_flags.z == 6.0f;
                }
                if (_640)
                {
                    float3 _642;
                    if (_727.w > 0.0f)
                    {
                        _642 = clamp(_727.xyz / _727.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _642 = 0.0f.xxx;
                    }
                    float _754;
                    if (_642.x <= 0.003130800090730190277099609375f)
                    {
                        _754 = 12.9200000762939453125f * _642.x;
                    }
                    else
                    {
                        _754 = (1.05499994754791259765625f * pow(_642.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _766;
                    if (_642.y <= 0.003130800090730190277099609375f)
                    {
                        _766 = 12.9200000762939453125f * _642.y;
                    }
                    else
                    {
                        _766 = (1.05499994754791259765625f * pow(_642.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _778;
                    if (_642.z <= 0.003130800090730190277099609375f)
                    {
                        _778 = 12.9200000762939453125f * _642.z;
                    }
                    else
                    {
                        _778 = (1.05499994754791259765625f * pow(_642.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _641 = dot(float3(_754, _766, _778), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _727.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw_flags.z == 4.0f;
                }
                if (_640)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw_flags.z == 6.0f;
                }
                if (_640)
                {
                    _641 = 1.0f - _641;
                }
                _557 = _641;
            }
            else
            {
                _557 = 1.0f;
            }
            float4 _572 = _556;
            float3 _587 = (_572.xyz * _1137.xyz) + ((_572.w.xxx - _572.xyz) * _1138);
            float4 _1162 = _572;
            _1162.x = _587.x;
            _1162.y = _587.y;
            _1162.z = _587.z;
            float4 _596 = _1162 * _1137.w;
            _556 = _596;
            float4 _558 = (_596 * _557) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _559;
            if (draw_sources.w != 0.0f)
            {
                _559 = _558.w > 0.0f;
            }
            else
            {
                _559 = false;
            }
            if (_559)
            {
                float3 _627 = clamp(_558.xyz / _558.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _792 = _627.x;
                float _799;
                if (_792 <= 0.003130800090730190277099609375f)
                {
                    _799 = 12.9200000762939453125f * _792;
                }
                else
                {
                    _799 = (1.05499994754791259765625f * pow(_792, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _794 = _627.y;
                float _811;
                if (_794 <= 0.003130800090730190277099609375f)
                {
                    _811 = 12.9200000762939453125f * _794;
                }
                else
                {
                    _811 = (1.05499994754791259765625f * pow(_794, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _796 = _627.z;
                float _823;
                if (_796 <= 0.003130800090730190277099609375f)
                {
                    _823 = 12.9200000762939453125f * _796;
                }
                else
                {
                    _823 = (1.05499994754791259765625f * pow(_796, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _629 = _558;
                float3 _631 = float3(_799, _811, _823) * _629.w;
                float4 _1168 = _629;
                _1168.x = _631.x;
                _1168.y = _631.y;
                _1168.z = _631.z;
                _558 = _1168;
            }
            entryPointParam_vignetteFragment = _558;
            break;
        }
        float2 _840 = (input_texcoord - 0.5f.xx) * 2.0f;
        _840.x = _840.x * vignette_roundness;
        float2 _1142 = input_maskcoord;
        float4 _1143 = input_lightColor;
        float3 _1144 = input_darkColor;
        float4 _852 = float4(lerp(_538.xyz / _538.w.xxx, vignette_color, clamp(smoothstep(1.0f - vignette_smoothness, 1.4500000476837158203125f, length(_840)) * vignette_intensity, 0.0f, 1.0f).xxx) * _538.w, _538.w);
        float _853;
        if (draw_flags.z != 0.0f)
        {
            float2 _1002;
            if (draw_sources.y != 0.0f)
            {
                _1002 = float2(_1142.x, 1.0f - _1142.y);
            }
            else
            {
                _1002 = _1142;
            }
            float4 _1023 = maskImage.Sample(_maskImage_sampler, _1002);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1028 = _1023;
                float3 _1032 = _1028.xyz * _1028.w;
                float4 _1177 = _1028;
                _1177.x = _1032.x;
                _1177.y = _1032.y;
                _1177.z = _1032.z;
                _1023 = _1177;
            }
            bool _936;
            if (draw_flags.z == 2.0f)
            {
                _936 = true;
            }
            else
            {
                _936 = draw_flags.z == 4.0f;
            }
            float _937;
            if (_936)
            {
                _937 = dot(_1023.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _937 = _1023.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _936 = true;
            }
            else
            {
                _936 = draw_flags.z == 6.0f;
            }
            if (_936)
            {
                float3 _938;
                if (_1023.w > 0.0f)
                {
                    _938 = clamp(_1023.xyz / _1023.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _938 = 0.0f.xxx;
                }
                float _1050;
                if (_938.x <= 0.003130800090730190277099609375f)
                {
                    _1050 = 12.9200000762939453125f * _938.x;
                }
                else
                {
                    _1050 = (1.05499994754791259765625f * pow(_938.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1062;
                if (_938.y <= 0.003130800090730190277099609375f)
                {
                    _1062 = 12.9200000762939453125f * _938.y;
                }
                else
                {
                    _1062 = (1.05499994754791259765625f * pow(_938.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1074;
                if (_938.z <= 0.003130800090730190277099609375f)
                {
                    _1074 = 12.9200000762939453125f * _938.z;
                }
                else
                {
                    _1074 = (1.05499994754791259765625f * pow(_938.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _937 = dot(float3(_1050, _1062, _1074), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1023.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _936 = true;
            }
            else
            {
                _936 = draw_flags.z == 4.0f;
            }
            if (_936)
            {
                _936 = true;
            }
            else
            {
                _936 = draw_flags.z == 6.0f;
            }
            if (_936)
            {
                _937 = 1.0f - _937;
            }
            _853 = _937;
        }
        else
        {
            _853 = 1.0f;
        }
        float4 _868 = _852;
        float3 _883 = (_868.xyz * _1143.xyz) + ((_868.w.xxx - _868.xyz) * _1144);
        float4 _1183 = _868;
        _1183.x = _883.x;
        _1183.y = _883.y;
        _1183.z = _883.z;
        float4 _892 = _1183 * _1143.w;
        _852 = _892;
        float4 _854 = (_892 * _853) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _855;
        if (draw_sources.w != 0.0f)
        {
            _855 = _854.w > 0.0f;
        }
        else
        {
            _855 = false;
        }
        if (_855)
        {
            float3 _923 = clamp(_854.xyz / _854.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1088 = _923.x;
            float _1095;
            if (_1088 <= 0.003130800090730190277099609375f)
            {
                _1095 = 12.9200000762939453125f * _1088;
            }
            else
            {
                _1095 = (1.05499994754791259765625f * pow(_1088, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1090 = _923.y;
            float _1107;
            if (_1090 <= 0.003130800090730190277099609375f)
            {
                _1107 = 12.9200000762939453125f * _1090;
            }
            else
            {
                _1107 = (1.05499994754791259765625f * pow(_1090, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1092 = _923.z;
            float _1119;
            if (_1092 <= 0.003130800090730190277099609375f)
            {
                _1119 = 12.9200000762939453125f * _1092;
            }
            else
            {
                _1119 = (1.05499994754791259765625f * pow(_1092, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _925 = _854;
            float3 _927 = float3(_1095, _1107, _1119) * _925.w;
            float4 _1189 = _925;
            _1189.x = _927.x;
            _1189.y = _927.y;
            _1189.z = _927.z;
            _854 = _1189;
        }
        entryPointParam_vignetteFragment = _854;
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
