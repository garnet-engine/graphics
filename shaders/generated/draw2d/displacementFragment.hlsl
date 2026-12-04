cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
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
        float2 _493;
        if (draw_sources.x != 0.0f)
        {
            _493 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _493 = input_texcoord;
        }
        float4 _517 = image.Sample(_image_sampler, _493);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _522 = _517;
            float3 _526 = _522.xyz * _522.w;
            float4 _1196 = _522;
            _1196.x = _526.x;
            _1196.y = _526.y;
            _1196.z = _526.z;
            _517 = _1196;
        }
        float2 _541;
        if (draw_sources.y != 0.0f)
        {
            _541 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _541 = input_texcoord;
        }
        bool _561 = draw_flags.w != 0.0f;
        float4 _562 = maskImage.Sample(_maskImage_sampler, _541);
        if (!_561)
        {
            float4 _567 = _562;
            float3 _571 = _567.xyz * _567.w;
            float4 _1202 = _567;
            _1202.x = _571.x;
            _1202.y = _571.y;
            _1202.z = _571.z;
            _562 = _1202;
        }
        if (_517.w <= 0.0f)
        {
            float2 _1182 = input_maskcoord;
            float4 _1183 = input_lightColor;
            float3 _1184 = input_darkColor;
            float4 _580 = _562;
            float _581;
            if (draw_flags.z != 0.0f)
            {
                float2 _730;
                if (draw_sources.y != 0.0f)
                {
                    _730 = float2(_1182.x, 1.0f - _1182.y);
                }
                else
                {
                    _730 = _1182;
                }
                float4 _751 = maskImage.Sample(_maskImage_sampler, _730);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _756 = _751;
                    float3 _760 = _756.xyz * _756.w;
                    float4 _1208 = _756;
                    _1208.x = _760.x;
                    _1208.y = _760.y;
                    _1208.z = _760.z;
                    _751 = _1208;
                }
                bool _664;
                if (draw_flags.z == 2.0f)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw_flags.z == 4.0f;
                }
                float _665;
                if (_664)
                {
                    _665 = dot(_751.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _665 = _751.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw_flags.z == 6.0f;
                }
                if (_664)
                {
                    float3 _666;
                    if (_751.w > 0.0f)
                    {
                        _666 = clamp(_751.xyz / _751.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _666 = 0.0f.xxx;
                    }
                    float _778;
                    if (_666.x <= 0.003130800090730190277099609375f)
                    {
                        _778 = 12.9200000762939453125f * _666.x;
                    }
                    else
                    {
                        _778 = (1.05499994754791259765625f * pow(_666.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _790;
                    if (_666.y <= 0.003130800090730190277099609375f)
                    {
                        _790 = 12.9200000762939453125f * _666.y;
                    }
                    else
                    {
                        _790 = (1.05499994754791259765625f * pow(_666.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _802;
                    if (_666.z <= 0.003130800090730190277099609375f)
                    {
                        _802 = 12.9200000762939453125f * _666.z;
                    }
                    else
                    {
                        _802 = (1.05499994754791259765625f * pow(_666.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _665 = dot(float3(_778, _790, _802), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _751.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw_flags.z == 4.0f;
                }
                if (_664)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw_flags.z == 6.0f;
                }
                if (_664)
                {
                    _665 = 1.0f - _665;
                }
                _581 = _665;
            }
            else
            {
                _581 = 1.0f;
            }
            float4 _596 = _580;
            float3 _611 = (_596.xyz * _1183.xyz) + ((_596.w.xxx - _596.xyz) * _1184);
            float4 _1214 = _596;
            _1214.x = _611.x;
            _1214.y = _611.y;
            _1214.z = _611.z;
            float4 _620 = _1214 * _1183.w;
            _580 = _620;
            float4 _582 = (_620 * _581) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _583;
            if (draw_sources.w != 0.0f)
            {
                _583 = _582.w > 0.0f;
            }
            else
            {
                _583 = false;
            }
            if (_583)
            {
                float3 _651 = clamp(_582.xyz / _582.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _816 = _651.x;
                float _823;
                if (_816 <= 0.003130800090730190277099609375f)
                {
                    _823 = 12.9200000762939453125f * _816;
                }
                else
                {
                    _823 = (1.05499994754791259765625f * pow(_816, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _818 = _651.y;
                float _835;
                if (_818 <= 0.003130800090730190277099609375f)
                {
                    _835 = 12.9200000762939453125f * _818;
                }
                else
                {
                    _835 = (1.05499994754791259765625f * pow(_818, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _820 = _651.z;
                float _847;
                if (_820 <= 0.003130800090730190277099609375f)
                {
                    _847 = 12.9200000762939453125f * _820;
                }
                else
                {
                    _847 = (1.05499994754791259765625f * pow(_820, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _653 = _582;
                float3 _655 = float3(_823, _835, _847) * _653.w;
                float4 _1220 = _653;
                _1220.x = _655.x;
                _1220.y = _655.y;
                _1220.z = _655.z;
                _582 = _1220;
            }
            entryPointParam_displacementFragment = _582;
            break;
        }
        float2 offset = ((_517.xy * 2.0f) / _517.w.xx) - 1.0f.xx;
        float2 at = (input_texcoord + (displacement_red * offset.x)) + (displacement_green * offset.y);
        float2 _865;
        if (draw_sources.y != 0.0f)
        {
            _865 = float2(at.x, 1.0f - at.y);
        }
        else
        {
            _865 = at;
        }
        float4 _880 = maskImage.Sample(_maskImage_sampler, _865);
        if (!_561)
        {
            float4 _885 = _880;
            float3 _889 = _885.xyz * _885.w;
            float4 _1226 = _885;
            _1226.x = _889.x;
            _1226.y = _889.y;
            _1226.z = _889.z;
            _880 = _1226;
        }
        float2 _1188 = input_maskcoord;
        float4 _1189 = input_lightColor;
        float3 _1190 = input_darkColor;
        float4 _898 = lerp(_562, _880, _517.w.xxxx);
        float _899;
        if (draw_flags.z != 0.0f)
        {
            float2 _1048;
            if (draw_sources.y != 0.0f)
            {
                _1048 = float2(_1188.x, 1.0f - _1188.y);
            }
            else
            {
                _1048 = _1188;
            }
            float4 _1069 = maskImage.Sample(_maskImage_sampler, _1048);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1074 = _1069;
                float3 _1078 = _1074.xyz * _1074.w;
                float4 _1232 = _1074;
                _1232.x = _1078.x;
                _1232.y = _1078.y;
                _1232.z = _1078.z;
                _1069 = _1232;
            }
            bool _982;
            if (draw_flags.z == 2.0f)
            {
                _982 = true;
            }
            else
            {
                _982 = draw_flags.z == 4.0f;
            }
            float _983;
            if (_982)
            {
                _983 = dot(_1069.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _983 = _1069.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _982 = true;
            }
            else
            {
                _982 = draw_flags.z == 6.0f;
            }
            if (_982)
            {
                float3 _984;
                if (_1069.w > 0.0f)
                {
                    _984 = clamp(_1069.xyz / _1069.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _984 = 0.0f.xxx;
                }
                float _1096;
                if (_984.x <= 0.003130800090730190277099609375f)
                {
                    _1096 = 12.9200000762939453125f * _984.x;
                }
                else
                {
                    _1096 = (1.05499994754791259765625f * pow(_984.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1108;
                if (_984.y <= 0.003130800090730190277099609375f)
                {
                    _1108 = 12.9200000762939453125f * _984.y;
                }
                else
                {
                    _1108 = (1.05499994754791259765625f * pow(_984.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1120;
                if (_984.z <= 0.003130800090730190277099609375f)
                {
                    _1120 = 12.9200000762939453125f * _984.z;
                }
                else
                {
                    _1120 = (1.05499994754791259765625f * pow(_984.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _983 = dot(float3(_1096, _1108, _1120), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1069.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _982 = true;
            }
            else
            {
                _982 = draw_flags.z == 4.0f;
            }
            if (_982)
            {
                _982 = true;
            }
            else
            {
                _982 = draw_flags.z == 6.0f;
            }
            if (_982)
            {
                _983 = 1.0f - _983;
            }
            _899 = _983;
        }
        else
        {
            _899 = 1.0f;
        }
        float4 _914 = _898;
        float3 _929 = (_914.xyz * _1189.xyz) + ((_914.w.xxx - _914.xyz) * _1190);
        float4 _1238 = _914;
        _1238.x = _929.x;
        _1238.y = _929.y;
        _1238.z = _929.z;
        float4 _938 = _1238 * _1189.w;
        _898 = _938;
        float4 _900 = (_938 * _899) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _901;
        if (draw_sources.w != 0.0f)
        {
            _901 = _900.w > 0.0f;
        }
        else
        {
            _901 = false;
        }
        if (_901)
        {
            float3 _969 = clamp(_900.xyz / _900.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1134 = _969.x;
            float _1141;
            if (_1134 <= 0.003130800090730190277099609375f)
            {
                _1141 = 12.9200000762939453125f * _1134;
            }
            else
            {
                _1141 = (1.05499994754791259765625f * pow(_1134, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1136 = _969.y;
            float _1153;
            if (_1136 <= 0.003130800090730190277099609375f)
            {
                _1153 = 12.9200000762939453125f * _1136;
            }
            else
            {
                _1153 = (1.05499994754791259765625f * pow(_1136, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1138 = _969.z;
            float _1165;
            if (_1138 <= 0.003130800090730190277099609375f)
            {
                _1165 = 12.9200000762939453125f * _1138;
            }
            else
            {
                _1165 = (1.05499994754791259765625f * pow(_1138, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _971 = _900;
            float3 _973 = float3(_1141, _1153, _1165) * _971.w;
            float4 _1244 = _971;
            _1244.x = _973.x;
            _1244.y = _973.y;
            _1244.z = _973.z;
            _900 = _1244;
        }
        entryPointParam_displacementFragment = _900;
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
