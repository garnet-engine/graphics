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

cbuffer DisplacementParams_std140 : register(b4, space0)
{
    float2 displacement_red : packoffset(c0);
    float2 displacement_green : packoffset(c0.z);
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
        float2 _496;
        if (draw_sources.x != 0.0f)
        {
            _496 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _496 = input_texcoord;
        }
        float4 _520 = image.Sample(_image_sampler, _496);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _525 = _520;
            float3 _529 = _525.xyz * _525.w;
            float4 _1199 = _525;
            _1199.x = _529.x;
            _1199.y = _529.y;
            _1199.z = _529.z;
            _520 = _1199;
        }
        float2 _544;
        if (draw_sources.y != 0.0f)
        {
            _544 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _544 = input_texcoord;
        }
        bool _564 = draw_flags.w != 0.0f;
        float4 _565 = maskImage.Sample(_maskImage_sampler, _544);
        if (!_564)
        {
            float4 _570 = _565;
            float3 _574 = _570.xyz * _570.w;
            float4 _1205 = _570;
            _1205.x = _574.x;
            _1205.y = _574.y;
            _1205.z = _574.z;
            _565 = _1205;
        }
        if (_520.w <= 0.0f)
        {
            float2 _1185 = input_maskcoord;
            float4 _1186 = input_lightColor;
            float3 _1187 = input_darkColor;
            float4 _583 = _565;
            float _584;
            if (draw_flags.z != 0.0f)
            {
                float2 _733;
                if (draw_sources.y != 0.0f)
                {
                    _733 = float2(_1185.x, 1.0f - _1185.y);
                }
                else
                {
                    _733 = _1185;
                }
                float4 _754 = maskImage.Sample(_maskImage_sampler, _733);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _759 = _754;
                    float3 _763 = _759.xyz * _759.w;
                    float4 _1211 = _759;
                    _1211.x = _763.x;
                    _1211.y = _763.y;
                    _1211.z = _763.z;
                    _754 = _1211;
                }
                bool _667;
                if (draw_flags.z == 2.0f)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw_flags.z == 4.0f;
                }
                float _668;
                if (_667)
                {
                    _668 = dot(_754.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _668 = _754.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw_flags.z == 6.0f;
                }
                if (_667)
                {
                    float3 _669;
                    if (_754.w > 0.0f)
                    {
                        _669 = clamp(_754.xyz / _754.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _669 = 0.0f.xxx;
                    }
                    float _781;
                    if (_669.x <= 0.003130800090730190277099609375f)
                    {
                        _781 = 12.9200000762939453125f * _669.x;
                    }
                    else
                    {
                        _781 = (1.05499994754791259765625f * pow(_669.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _793;
                    if (_669.y <= 0.003130800090730190277099609375f)
                    {
                        _793 = 12.9200000762939453125f * _669.y;
                    }
                    else
                    {
                        _793 = (1.05499994754791259765625f * pow(_669.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _805;
                    if (_669.z <= 0.003130800090730190277099609375f)
                    {
                        _805 = 12.9200000762939453125f * _669.z;
                    }
                    else
                    {
                        _805 = (1.05499994754791259765625f * pow(_669.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _668 = dot(float3(_781, _793, _805), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _754.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw_flags.z == 4.0f;
                }
                if (_667)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw_flags.z == 6.0f;
                }
                if (_667)
                {
                    _668 = 1.0f - _668;
                }
                _584 = _668;
            }
            else
            {
                _584 = 1.0f;
            }
            float4 _599 = _583;
            float3 _614 = (_599.xyz * _1186.xyz) + ((_599.w.xxx - _599.xyz) * _1187);
            float4 _1217 = _599;
            _1217.x = _614.x;
            _1217.y = _614.y;
            _1217.z = _614.z;
            float4 _623 = _1217 * _1186.w;
            _583 = _623;
            float4 _585 = (_623 * _584) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _586;
            if (draw_sources.w != 0.0f)
            {
                _586 = _585.w > 0.0f;
            }
            else
            {
                _586 = false;
            }
            if (_586)
            {
                float3 _654 = clamp(_585.xyz / _585.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _819 = _654.x;
                float _826;
                if (_819 <= 0.003130800090730190277099609375f)
                {
                    _826 = 12.9200000762939453125f * _819;
                }
                else
                {
                    _826 = (1.05499994754791259765625f * pow(_819, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _821 = _654.y;
                float _838;
                if (_821 <= 0.003130800090730190277099609375f)
                {
                    _838 = 12.9200000762939453125f * _821;
                }
                else
                {
                    _838 = (1.05499994754791259765625f * pow(_821, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _823 = _654.z;
                float _850;
                if (_823 <= 0.003130800090730190277099609375f)
                {
                    _850 = 12.9200000762939453125f * _823;
                }
                else
                {
                    _850 = (1.05499994754791259765625f * pow(_823, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _656 = _585;
                float3 _658 = float3(_826, _838, _850) * _656.w;
                float4 _1223 = _656;
                _1223.x = _658.x;
                _1223.y = _658.y;
                _1223.z = _658.z;
                _585 = _1223;
            }
            entryPointParam_displacementFragment = _585;
            break;
        }
        float2 offset = ((_520.xy * 2.0f) / _520.w.xx) - 1.0f.xx;
        float2 at = (input_texcoord + (displacement_red * offset.x)) + (displacement_green * offset.y);
        float2 _868;
        if (draw_sources.y != 0.0f)
        {
            _868 = float2(at.x, 1.0f - at.y);
        }
        else
        {
            _868 = at;
        }
        float4 _883 = maskImage.Sample(_maskImage_sampler, _868);
        if (!_564)
        {
            float4 _888 = _883;
            float3 _892 = _888.xyz * _888.w;
            float4 _1229 = _888;
            _1229.x = _892.x;
            _1229.y = _892.y;
            _1229.z = _892.z;
            _883 = _1229;
        }
        float2 _1191 = input_maskcoord;
        float4 _1192 = input_lightColor;
        float3 _1193 = input_darkColor;
        float4 _901 = lerp(_565, _883, _520.w.xxxx);
        float _902;
        if (draw_flags.z != 0.0f)
        {
            float2 _1051;
            if (draw_sources.y != 0.0f)
            {
                _1051 = float2(_1191.x, 1.0f - _1191.y);
            }
            else
            {
                _1051 = _1191;
            }
            float4 _1072 = maskImage.Sample(_maskImage_sampler, _1051);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1077 = _1072;
                float3 _1081 = _1077.xyz * _1077.w;
                float4 _1235 = _1077;
                _1235.x = _1081.x;
                _1235.y = _1081.y;
                _1235.z = _1081.z;
                _1072 = _1235;
            }
            bool _985;
            if (draw_flags.z == 2.0f)
            {
                _985 = true;
            }
            else
            {
                _985 = draw_flags.z == 4.0f;
            }
            float _986;
            if (_985)
            {
                _986 = dot(_1072.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _986 = _1072.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _985 = true;
            }
            else
            {
                _985 = draw_flags.z == 6.0f;
            }
            if (_985)
            {
                float3 _987;
                if (_1072.w > 0.0f)
                {
                    _987 = clamp(_1072.xyz / _1072.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _987 = 0.0f.xxx;
                }
                float _1099;
                if (_987.x <= 0.003130800090730190277099609375f)
                {
                    _1099 = 12.9200000762939453125f * _987.x;
                }
                else
                {
                    _1099 = (1.05499994754791259765625f * pow(_987.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1111;
                if (_987.y <= 0.003130800090730190277099609375f)
                {
                    _1111 = 12.9200000762939453125f * _987.y;
                }
                else
                {
                    _1111 = (1.05499994754791259765625f * pow(_987.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1123;
                if (_987.z <= 0.003130800090730190277099609375f)
                {
                    _1123 = 12.9200000762939453125f * _987.z;
                }
                else
                {
                    _1123 = (1.05499994754791259765625f * pow(_987.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _986 = dot(float3(_1099, _1111, _1123), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1072.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _985 = true;
            }
            else
            {
                _985 = draw_flags.z == 4.0f;
            }
            if (_985)
            {
                _985 = true;
            }
            else
            {
                _985 = draw_flags.z == 6.0f;
            }
            if (_985)
            {
                _986 = 1.0f - _986;
            }
            _902 = _986;
        }
        else
        {
            _902 = 1.0f;
        }
        float4 _917 = _901;
        float3 _932 = (_917.xyz * _1192.xyz) + ((_917.w.xxx - _917.xyz) * _1193);
        float4 _1241 = _917;
        _1241.x = _932.x;
        _1241.y = _932.y;
        _1241.z = _932.z;
        float4 _941 = _1241 * _1192.w;
        _901 = _941;
        float4 _903 = (_941 * _902) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _904;
        if (draw_sources.w != 0.0f)
        {
            _904 = _903.w > 0.0f;
        }
        else
        {
            _904 = false;
        }
        if (_904)
        {
            float3 _972 = clamp(_903.xyz / _903.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1137 = _972.x;
            float _1144;
            if (_1137 <= 0.003130800090730190277099609375f)
            {
                _1144 = 12.9200000762939453125f * _1137;
            }
            else
            {
                _1144 = (1.05499994754791259765625f * pow(_1137, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1139 = _972.y;
            float _1156;
            if (_1139 <= 0.003130800090730190277099609375f)
            {
                _1156 = 12.9200000762939453125f * _1139;
            }
            else
            {
                _1156 = (1.05499994754791259765625f * pow(_1139, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1141 = _972.z;
            float _1168;
            if (_1141 <= 0.003130800090730190277099609375f)
            {
                _1168 = 12.9200000762939453125f * _1141;
            }
            else
            {
                _1168 = (1.05499994754791259765625f * pow(_1141, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _974 = _903;
            float3 _976 = float3(_1144, _1156, _1168) * _974.w;
            float4 _1247 = _974;
            _1247.x = _976.x;
            _1247.y = _976.y;
            _1247.z = _976.z;
            _903 = _1247;
        }
        entryPointParam_displacementFragment = _903;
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
