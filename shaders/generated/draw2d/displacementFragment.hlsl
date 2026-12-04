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
static float4 entryPointParam_displacementFragment;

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
    float4 entryPointParam_displacementFragment : SV_Target0;
};

void frag_main()
{
    do
    {
        float2 _508;
        if (draw_sources.x != 0.0f)
        {
            _508 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _508 = input_texcoord;
        }
        float4 _532 = image.Sample(_image_sampler, _508);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _537 = _532;
            float3 _541 = _537.xyz * _537.w;
            float4 _1223 = _537;
            _1223.x = _541.x;
            _1223.y = _541.y;
            _1223.z = _541.z;
            _532 = _1223;
        }
        float2 _556;
        if (draw_sources.y != 0.0f)
        {
            _556 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _556 = input_texcoord;
        }
        bool _576 = draw_flags.w != 0.0f;
        float4 _577 = maskImage.Sample(_maskImage_sampler, _556);
        if (!_576)
        {
            float4 _582 = _577;
            float3 _586 = _582.xyz * _582.w;
            float4 _1229 = _582;
            _1229.x = _586.x;
            _1229.y = _586.y;
            _1229.z = _586.z;
            _577 = _1229;
        }
        if (_532.w <= 0.0f)
        {
            float2 _1209 = input_maskcoord;
            float4 _1210 = input_lightColor;
            float3 _1211 = input_darkColor;
            float4 _595 = _577;
            float _596;
            if (draw_flags.z != 0.0f)
            {
                float2 _745;
                if (draw_sources.y != 0.0f)
                {
                    _745 = float2(_1209.x, 1.0f - _1209.y);
                }
                else
                {
                    _745 = _1209;
                }
                float4 _766 = maskImage.Sample(_maskImage_sampler, _745);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _771 = _766;
                    float3 _775 = _771.xyz * _771.w;
                    float4 _1235 = _771;
                    _1235.x = _775.x;
                    _1235.y = _775.y;
                    _1235.z = _775.z;
                    _766 = _1235;
                }
                bool _679;
                if (draw_flags.z == 2.0f)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw_flags.z == 4.0f;
                }
                float _680;
                if (_679)
                {
                    _680 = dot(_766.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _680 = _766.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw_flags.z == 6.0f;
                }
                if (_679)
                {
                    float3 _681;
                    if (_766.w > 0.0f)
                    {
                        _681 = clamp(_766.xyz / _766.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _681 = 0.0f.xxx;
                    }
                    float _793;
                    if (_681.x <= 0.003130800090730190277099609375f)
                    {
                        _793 = 12.9200000762939453125f * _681.x;
                    }
                    else
                    {
                        _793 = (1.05499994754791259765625f * pow(_681.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _805;
                    if (_681.y <= 0.003130800090730190277099609375f)
                    {
                        _805 = 12.9200000762939453125f * _681.y;
                    }
                    else
                    {
                        _805 = (1.05499994754791259765625f * pow(_681.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _817;
                    if (_681.z <= 0.003130800090730190277099609375f)
                    {
                        _817 = 12.9200000762939453125f * _681.z;
                    }
                    else
                    {
                        _817 = (1.05499994754791259765625f * pow(_681.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _680 = dot(float3(_793, _805, _817), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _766.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw_flags.z == 4.0f;
                }
                if (_679)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw_flags.z == 6.0f;
                }
                if (_679)
                {
                    _680 = 1.0f - _680;
                }
                _596 = _680;
            }
            else
            {
                _596 = 1.0f;
            }
            float4 _611 = _595;
            float3 _626 = (_611.xyz * _1210.xyz) + ((_611.w.xxx - _611.xyz) * _1211);
            float4 _1241 = _611;
            _1241.x = _626.x;
            _1241.y = _626.y;
            _1241.z = _626.z;
            float4 _635 = _1241 * _1210.w;
            _595 = _635;
            float4 _597 = (_635 * _596) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _598;
            if (draw_sources.w != 0.0f)
            {
                _598 = _597.w > 0.0f;
            }
            else
            {
                _598 = false;
            }
            if (_598)
            {
                float3 _666 = clamp(_597.xyz / _597.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _831 = _666.x;
                float _838;
                if (_831 <= 0.003130800090730190277099609375f)
                {
                    _838 = 12.9200000762939453125f * _831;
                }
                else
                {
                    _838 = (1.05499994754791259765625f * pow(_831, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _833 = _666.y;
                float _850;
                if (_833 <= 0.003130800090730190277099609375f)
                {
                    _850 = 12.9200000762939453125f * _833;
                }
                else
                {
                    _850 = (1.05499994754791259765625f * pow(_833, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _835 = _666.z;
                float _862;
                if (_835 <= 0.003130800090730190277099609375f)
                {
                    _862 = 12.9200000762939453125f * _835;
                }
                else
                {
                    _862 = (1.05499994754791259765625f * pow(_835, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _668 = _597;
                float3 _670 = float3(_838, _850, _862) * _668.w;
                float4 _1247 = _668;
                _1247.x = _670.x;
                _1247.y = _670.y;
                _1247.z = _670.z;
                _597 = _1247;
            }
            entryPointParam_displacementFragment = _597;
            break;
        }
        float2 displacement = ((_532.xy * 2.0f) / _532.w.xx) - 1.0f.xx;
        float2 at = (input_texcoord + (draw_g.data[29].yz * displacement.x)) + (float2(draw_g.data[29].w, draw_g.data[30].x) * displacement.y);
        float2 _892;
        if (draw_sources.y != 0.0f)
        {
            _892 = float2(at.x, 1.0f - at.y);
        }
        else
        {
            _892 = at;
        }
        float4 _907 = maskImage.Sample(_maskImage_sampler, _892);
        if (!_576)
        {
            float4 _912 = _907;
            float3 _916 = _912.xyz * _912.w;
            float4 _1253 = _912;
            _1253.x = _916.x;
            _1253.y = _916.y;
            _1253.z = _916.z;
            _907 = _1253;
        }
        float2 _1215 = input_maskcoord;
        float4 _1216 = input_lightColor;
        float3 _1217 = input_darkColor;
        float4 _925 = lerp(_577, _907, _532.w.xxxx);
        float _926;
        if (draw_flags.z != 0.0f)
        {
            float2 _1075;
            if (draw_sources.y != 0.0f)
            {
                _1075 = float2(_1215.x, 1.0f - _1215.y);
            }
            else
            {
                _1075 = _1215;
            }
            float4 _1096 = maskImage.Sample(_maskImage_sampler, _1075);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1101 = _1096;
                float3 _1105 = _1101.xyz * _1101.w;
                float4 _1259 = _1101;
                _1259.x = _1105.x;
                _1259.y = _1105.y;
                _1259.z = _1105.z;
                _1096 = _1259;
            }
            bool _1009;
            if (draw_flags.z == 2.0f)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw_flags.z == 4.0f;
            }
            float _1010;
            if (_1009)
            {
                _1010 = dot(_1096.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1010 = _1096.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw_flags.z == 6.0f;
            }
            if (_1009)
            {
                float3 _1011;
                if (_1096.w > 0.0f)
                {
                    _1011 = clamp(_1096.xyz / _1096.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1011 = 0.0f.xxx;
                }
                float _1123;
                if (_1011.x <= 0.003130800090730190277099609375f)
                {
                    _1123 = 12.9200000762939453125f * _1011.x;
                }
                else
                {
                    _1123 = (1.05499994754791259765625f * pow(_1011.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1135;
                if (_1011.y <= 0.003130800090730190277099609375f)
                {
                    _1135 = 12.9200000762939453125f * _1011.y;
                }
                else
                {
                    _1135 = (1.05499994754791259765625f * pow(_1011.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1147;
                if (_1011.z <= 0.003130800090730190277099609375f)
                {
                    _1147 = 12.9200000762939453125f * _1011.z;
                }
                else
                {
                    _1147 = (1.05499994754791259765625f * pow(_1011.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1010 = dot(float3(_1123, _1135, _1147), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1096.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw_flags.z == 4.0f;
            }
            if (_1009)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw_flags.z == 6.0f;
            }
            if (_1009)
            {
                _1010 = 1.0f - _1010;
            }
            _926 = _1010;
        }
        else
        {
            _926 = 1.0f;
        }
        float4 _941 = _925;
        float3 _956 = (_941.xyz * _1216.xyz) + ((_941.w.xxx - _941.xyz) * _1217);
        float4 _1265 = _941;
        _1265.x = _956.x;
        _1265.y = _956.y;
        _1265.z = _956.z;
        float4 _965 = _1265 * _1216.w;
        _925 = _965;
        float4 _927 = (_965 * _926) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _928;
        if (draw_sources.w != 0.0f)
        {
            _928 = _927.w > 0.0f;
        }
        else
        {
            _928 = false;
        }
        if (_928)
        {
            float3 _996 = clamp(_927.xyz / _927.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1161 = _996.x;
            float _1168;
            if (_1161 <= 0.003130800090730190277099609375f)
            {
                _1168 = 12.9200000762939453125f * _1161;
            }
            else
            {
                _1168 = (1.05499994754791259765625f * pow(_1161, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1163 = _996.y;
            float _1180;
            if (_1163 <= 0.003130800090730190277099609375f)
            {
                _1180 = 12.9200000762939453125f * _1163;
            }
            else
            {
                _1180 = (1.05499994754791259765625f * pow(_1163, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1165 = _996.z;
            float _1192;
            if (_1165 <= 0.003130800090730190277099609375f)
            {
                _1192 = 12.9200000762939453125f * _1165;
            }
            else
            {
                _1192 = (1.05499994754791259765625f * pow(_1165, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _998 = _927;
            float3 _1000 = float3(_1168, _1180, _1192) * _998.w;
            float4 _1271 = _998;
            _1271.x = _1000.x;
            _1271.y = _1000.y;
            _1271.z = _1000.z;
            _927 = _1271;
        }
        entryPointParam_displacementFragment = _927;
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
    stage_output.entryPointParam_displacementFragment = entryPointParam_displacementFragment;
    return stage_output;
}
