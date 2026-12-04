cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer DepthOfFieldParams_std140 : register(b4, space0)
{
    float depthOfFieldParams_focusDistance : packoffset(c0);
    float depthOfFieldParams_focusRange : packoffset(c0.y);
    float depthOfFieldParams_near : packoffset(c0.z);
    float depthOfFieldParams_far : packoffset(c0.w);
    float depthOfFieldParams_nearRadius : packoffset(c1);
    float depthOfFieldParams_farRadius : packoffset(c1.y);
    float depthOfFieldParams_orthographic : packoffset(c1.z);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_depthOfFieldFragment;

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
    float4 entryPointParam_depthOfFieldFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _819;
    if (draw_sources.x != 0.0f)
    {
        _819 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _819 = input_texcoord;
    }
    float4 _843 = image.Sample(_image_sampler, _819);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _848 = _843;
        float3 _852 = _848.xyz * _848.w;
        float4 _1518 = _848;
        _1518.x = _852.x;
        _1518.y = _852.y;
        _1518.z = _852.z;
        _843 = _1518;
    }
    float4 _862;
    do
    {
        bool _891 = depthOfFieldParams_orthographic > 0.5f;
        uint _1027_dummy_parameter;
        float2 _893 = float2(uint2(spvTextureSize(image, uint(0), _1027_dummy_parameter)));
        uint _1039_dummy_parameter;
        int2 _895 = int2(uint2(spvTextureSize(maskImage, uint(0), _1039_dummy_parameter)));
        float2 _1080;
        if (draw_sources.y != 0.0f)
        {
            _1080 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1080 = input_texcoord;
        }
        float _1079 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1080 * float2(_895))), int2(0, 0), _895 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        float _1045;
        if (_891)
        {
            _1045 = depthOfFieldParams_near + (_1079 * (depthOfFieldParams_far - depthOfFieldParams_near));
        }
        else
        {
            _1045 = (depthOfFieldParams_near * depthOfFieldParams_far) / max(depthOfFieldParams_far - (_1079 * (depthOfFieldParams_far - depthOfFieldParams_near)), 9.9999999747524270787835121154785e-07f);
        }
        float _1098 = _1045 - depthOfFieldParams_focusDistance;
        float _1101 = clamp(abs(_1098) / depthOfFieldParams_focusRange, 0.0f, 1.0f);
        float _1105 = (_1101 * _1101) * (3.0f - (2.0f * _1101));
        float _1095;
        if (_1098 < 0.0f)
        {
            _1095 = (-_1105) * depthOfFieldParams_nearRadius;
        }
        else
        {
            _1095 = _1105 * depthOfFieldParams_farRadius;
        }
        float _898 = abs(_1095);
        float _899 = max(_898, depthOfFieldParams_nearRadius);
        if (_899 < 0.25f)
        {
            _862 = _843;
            break;
        }
        float _904 = max(0.00999999977648258209228515625f * _1045, 0.001000000047497451305389404296875f);
        int _863 = 0;
        float4 _864 = 0.0f.xxxx;
        float _866 = 0.0f;
        float _867 = 0.0f;
        float4 _865 = _843;
        float _868 = 1.0f;
        float4 _869;
        float _870;
        float _871;
        float4 _872;
        float _873;
        float _1114;
        float2 _1149;
        float _1164;
        float2 _1183;
        for (;;)
        {
            if (!(_863 < 32))
            {
                break;
            }
            float _914 = float(_863);
            float _918 = sqrt((_914 + 0.5f) * 0.03125f) * _899;
            float _919 = _914 * 2.3999631404876708984375f;
            float2 _927 = clamp(input_texcoord + (float2(cos(_919), sin(_919)) * (_918.xx / _893)), 0.0f.xx, 1.0f.xx);
            if (draw_sources.y != 0.0f)
            {
                _1149 = float2(_927.x, 1.0f - _927.y);
            }
            else
            {
                _1149 = _927;
            }
            float _1148 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1149 * float2(_895))), int2(0, 0), _895 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            if (_891)
            {
                _1114 = depthOfFieldParams_near + (_1148 * (depthOfFieldParams_far - depthOfFieldParams_near));
            }
            else
            {
                _1114 = (depthOfFieldParams_near * depthOfFieldParams_far) / max(depthOfFieldParams_far - (_1148 * (depthOfFieldParams_far - depthOfFieldParams_near)), 9.9999999747524270787835121154785e-07f);
            }
            float _1167 = _1114 - depthOfFieldParams_focusDistance;
            float _1170 = clamp(abs(_1167) / depthOfFieldParams_focusRange, 0.0f, 1.0f);
            float _1174 = (_1170 * _1170) * (3.0f - (2.0f * _1170));
            if (_1167 < 0.0f)
            {
                _1164 = (-_1174) * depthOfFieldParams_nearRadius;
            }
            else
            {
                _1164 = _1174 * depthOfFieldParams_farRadius;
            }
            float _930 = abs(_1164);
            if (draw_sources.x != 0.0f)
            {
                _1183 = float2(_927.x, 1.0f - _927.y);
            }
            else
            {
                _1183 = _927;
            }
            float4 _1207 = image.SampleLevel(_image_sampler, _1183, 0.0f);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1212 = _1207;
                float3 _1216 = _1212.xyz * _1212.w;
                float4 _1524 = _1212;
                _1524.x = _1216.x;
                _1524.y = _1216.y;
                _1524.z = _1216.z;
                _1207 = _1524;
            }
            if (_1114 < (_1045 - _904))
            {
                if (_1164 < 0.0f)
                {
                    float _966 = smoothstep(_918 - 0.5f, _918 + 0.5f, _930);
                    if (_966 > 0.0f)
                    {
                        _869 = _864 + (_1207 * _966);
                        _870 = _866 + _966;
                        _871 = _867 + ((_966 * ((_899 * _899) / max(_930 * _930, 1.0f))) * 0.03125f);
                    }
                    else
                    {
                        _869 = _864;
                        _870 = _866;
                        _871 = _867;
                    }
                    _872 = _865;
                    _873 = _868;
                }
                else
                {
                    float _954 = smoothstep(_918 - 0.5f, _918 + 0.5f, _930);
                    _869 = _864;
                    _870 = _866;
                    _871 = _867;
                    _872 = _865 + (_1207 * _954);
                    _873 = _868 + _954;
                }
                _865 = _872;
                _868 = _873;
            }
            else
            {
                float _940 = smoothstep(_918 - 0.5f, _918 + 0.5f, min(_930, _898));
                _869 = _864;
                _870 = _866;
                _871 = _867;
                _865 += (_1207 * _940);
                _868 += _940;
            }
            _863++;
            _864 = _869;
            _866 = _870;
            _867 = _871;
            continue;
        }
        float4 _1005 = _865 / _868.xxxx;
        if (_866 > 0.0f)
        {
            _862 = lerp(_1005, _864 / _866.xxxx, clamp(_867, 0.0f, 1.0f).xxxx);
            break;
        }
        _862 = _1005;
        break;
    } while(false);
    float2 _1509 = input_maskcoord;
    float4 _1510 = input_lightColor;
    float3 _1511 = input_darkColor;
    float4 _1225 = _862;
    float _1226;
    if (draw_flags.z != 0.0f)
    {
        float2 _1375;
        if (draw_sources.y != 0.0f)
        {
            _1375 = float2(_1509.x, 1.0f - _1509.y);
        }
        else
        {
            _1375 = _1509;
        }
        float4 _1396 = maskImage.Sample(_maskImage_sampler, _1375);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1401 = _1396;
            float3 _1405 = _1401.xyz * _1401.w;
            float4 _1530 = _1401;
            _1530.x = _1405.x;
            _1530.y = _1405.y;
            _1530.z = _1405.z;
            _1396 = _1530;
        }
        bool _1309;
        if (draw_flags.z == 2.0f)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw_flags.z == 4.0f;
        }
        float _1310;
        if (_1309)
        {
            _1310 = dot(_1396.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1310 = _1396.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw_flags.z == 6.0f;
        }
        if (_1309)
        {
            float3 _1311;
            if (_1396.w > 0.0f)
            {
                _1311 = clamp(_1396.xyz / _1396.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1311 = 0.0f.xxx;
            }
            float _1423;
            if (_1311.x <= 0.003130800090730190277099609375f)
            {
                _1423 = 12.9200000762939453125f * _1311.x;
            }
            else
            {
                _1423 = (1.05499994754791259765625f * pow(_1311.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1435;
            if (_1311.y <= 0.003130800090730190277099609375f)
            {
                _1435 = 12.9200000762939453125f * _1311.y;
            }
            else
            {
                _1435 = (1.05499994754791259765625f * pow(_1311.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1447;
            if (_1311.z <= 0.003130800090730190277099609375f)
            {
                _1447 = 12.9200000762939453125f * _1311.z;
            }
            else
            {
                _1447 = (1.05499994754791259765625f * pow(_1311.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1310 = dot(float3(_1423, _1435, _1447), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1396.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw_flags.z == 4.0f;
        }
        if (_1309)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw_flags.z == 6.0f;
        }
        if (_1309)
        {
            _1310 = 1.0f - _1310;
        }
        _1226 = _1310;
    }
    else
    {
        _1226 = 1.0f;
    }
    float4 _1241 = _1225;
    float3 _1256 = (_1241.xyz * _1510.xyz) + ((_1241.w.xxx - _1241.xyz) * _1511);
    float4 _1536 = _1241;
    _1536.x = _1256.x;
    _1536.y = _1256.y;
    _1536.z = _1256.z;
    float4 _1265 = _1536 * _1510.w;
    _1225 = _1265;
    float4 _1227 = (_1265 * _1226) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1228;
    if (draw_sources.w != 0.0f)
    {
        _1228 = _1227.w > 0.0f;
    }
    else
    {
        _1228 = false;
    }
    if (_1228)
    {
        float3 _1296 = clamp(_1227.xyz / _1227.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1461 = _1296.x;
        float _1468;
        if (_1461 <= 0.003130800090730190277099609375f)
        {
            _1468 = 12.9200000762939453125f * _1461;
        }
        else
        {
            _1468 = (1.05499994754791259765625f * pow(_1461, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1463 = _1296.y;
        float _1480;
        if (_1463 <= 0.003130800090730190277099609375f)
        {
            _1480 = 12.9200000762939453125f * _1463;
        }
        else
        {
            _1480 = (1.05499994754791259765625f * pow(_1463, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1465 = _1296.z;
        float _1492;
        if (_1465 <= 0.003130800090730190277099609375f)
        {
            _1492 = 12.9200000762939453125f * _1465;
        }
        else
        {
            _1492 = (1.05499994754791259765625f * pow(_1465, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1298 = _1227;
        float3 _1300 = float3(_1468, _1480, _1492) * _1298.w;
        float4 _1542 = _1298;
        _1542.x = _1300.x;
        _1542.y = _1300.y;
        _1542.z = _1300.z;
        _1227 = _1542;
    }
    entryPointParam_depthOfFieldFragment = _1227;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_depthOfFieldFragment = entryPointParam_depthOfFieldFragment;
    return stage_output;
}
