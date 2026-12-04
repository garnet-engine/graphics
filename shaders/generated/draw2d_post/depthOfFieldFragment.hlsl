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
    float2 _822;
    if (draw_sources.x != 0.0f)
    {
        _822 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _822 = input_texcoord;
    }
    float4 _846 = image.Sample(_image_sampler, _822);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _851 = _846;
        float3 _855 = _851.xyz * _851.w;
        float4 _1521 = _851;
        _1521.x = _855.x;
        _1521.y = _855.y;
        _1521.z = _855.z;
        _846 = _1521;
    }
    float4 _865;
    do
    {
        bool _894 = depthOfFieldParams_orthographic > 0.5f;
        uint _1030_dummy_parameter;
        float2 _896 = float2(uint2(spvTextureSize(image, uint(0), _1030_dummy_parameter)));
        uint _1042_dummy_parameter;
        int2 _898 = int2(uint2(spvTextureSize(maskImage, uint(0), _1042_dummy_parameter)));
        float2 _1083;
        if (draw_sources.y != 0.0f)
        {
            _1083 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1083 = input_texcoord;
        }
        float _1082 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1083 * float2(_898))), int2(0, 0), _898 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        float _1048;
        if (_894)
        {
            _1048 = depthOfFieldParams_near + (_1082 * (depthOfFieldParams_far - depthOfFieldParams_near));
        }
        else
        {
            _1048 = (depthOfFieldParams_near * depthOfFieldParams_far) / max(depthOfFieldParams_far - (_1082 * (depthOfFieldParams_far - depthOfFieldParams_near)), 9.9999999747524270787835121154785e-07f);
        }
        float _1101 = _1048 - depthOfFieldParams_focusDistance;
        float _1104 = clamp(abs(_1101) / depthOfFieldParams_focusRange, 0.0f, 1.0f);
        float _1108 = (_1104 * _1104) * (3.0f - (2.0f * _1104));
        float _1098;
        if (_1101 < 0.0f)
        {
            _1098 = (-_1108) * depthOfFieldParams_nearRadius;
        }
        else
        {
            _1098 = _1108 * depthOfFieldParams_farRadius;
        }
        float _901 = abs(_1098);
        float _902 = max(_901, depthOfFieldParams_nearRadius);
        if (_902 < 0.25f)
        {
            _865 = _846;
            break;
        }
        float _907 = max(0.00999999977648258209228515625f * _1048, 0.001000000047497451305389404296875f);
        int _866 = 0;
        float4 _867 = 0.0f.xxxx;
        float _869 = 0.0f;
        float _870 = 0.0f;
        float4 _868 = _846;
        float _871 = 1.0f;
        float4 _872;
        float _873;
        float _874;
        float4 _875;
        float _876;
        float _1117;
        float2 _1152;
        float _1167;
        float2 _1186;
        for (;;)
        {
            if (!(_866 < 32))
            {
                break;
            }
            float _917 = float(_866);
            float _921 = sqrt((_917 + 0.5f) * 0.03125f) * _902;
            float _922 = _917 * 2.3999631404876708984375f;
            float2 _930 = clamp(input_texcoord + (float2(cos(_922), sin(_922)) * (_921.xx / _896)), 0.0f.xx, 1.0f.xx);
            if (draw_sources.y != 0.0f)
            {
                _1152 = float2(_930.x, 1.0f - _930.y);
            }
            else
            {
                _1152 = _930;
            }
            float _1151 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1152 * float2(_898))), int2(0, 0), _898 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            if (_894)
            {
                _1117 = depthOfFieldParams_near + (_1151 * (depthOfFieldParams_far - depthOfFieldParams_near));
            }
            else
            {
                _1117 = (depthOfFieldParams_near * depthOfFieldParams_far) / max(depthOfFieldParams_far - (_1151 * (depthOfFieldParams_far - depthOfFieldParams_near)), 9.9999999747524270787835121154785e-07f);
            }
            float _1170 = _1117 - depthOfFieldParams_focusDistance;
            float _1173 = clamp(abs(_1170) / depthOfFieldParams_focusRange, 0.0f, 1.0f);
            float _1177 = (_1173 * _1173) * (3.0f - (2.0f * _1173));
            if (_1170 < 0.0f)
            {
                _1167 = (-_1177) * depthOfFieldParams_nearRadius;
            }
            else
            {
                _1167 = _1177 * depthOfFieldParams_farRadius;
            }
            float _933 = abs(_1167);
            if (draw_sources.x != 0.0f)
            {
                _1186 = float2(_930.x, 1.0f - _930.y);
            }
            else
            {
                _1186 = _930;
            }
            float4 _1210 = image.SampleLevel(_image_sampler, _1186, 0.0f);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1215 = _1210;
                float3 _1219 = _1215.xyz * _1215.w;
                float4 _1527 = _1215;
                _1527.x = _1219.x;
                _1527.y = _1219.y;
                _1527.z = _1219.z;
                _1210 = _1527;
            }
            if (_1117 < (_1048 - _907))
            {
                if (_1167 < 0.0f)
                {
                    float _969 = smoothstep(_921 - 0.5f, _921 + 0.5f, _933);
                    if (_969 > 0.0f)
                    {
                        _872 = _867 + (_1210 * _969);
                        _873 = _869 + _969;
                        _874 = _870 + ((_969 * ((_902 * _902) / max(_933 * _933, 1.0f))) * 0.03125f);
                    }
                    else
                    {
                        _872 = _867;
                        _873 = _869;
                        _874 = _870;
                    }
                    _875 = _868;
                    _876 = _871;
                }
                else
                {
                    float _957 = smoothstep(_921 - 0.5f, _921 + 0.5f, _933);
                    _872 = _867;
                    _873 = _869;
                    _874 = _870;
                    _875 = _868 + (_1210 * _957);
                    _876 = _871 + _957;
                }
                _868 = _875;
                _871 = _876;
            }
            else
            {
                float _943 = smoothstep(_921 - 0.5f, _921 + 0.5f, min(_933, _901));
                _872 = _867;
                _873 = _869;
                _874 = _870;
                _868 += (_1210 * _943);
                _871 += _943;
            }
            _866++;
            _867 = _872;
            _869 = _873;
            _870 = _874;
            continue;
        }
        float4 _1008 = _868 / _871.xxxx;
        if (_869 > 0.0f)
        {
            _865 = lerp(_1008, _867 / _869.xxxx, clamp(_870, 0.0f, 1.0f).xxxx);
            break;
        }
        _865 = _1008;
        break;
    } while(false);
    float2 _1512 = input_maskcoord;
    float4 _1513 = input_lightColor;
    float3 _1514 = input_darkColor;
    float4 _1228 = _865;
    float _1229;
    if (draw_flags.z != 0.0f)
    {
        float2 _1378;
        if (draw_sources.y != 0.0f)
        {
            _1378 = float2(_1512.x, 1.0f - _1512.y);
        }
        else
        {
            _1378 = _1512;
        }
        float4 _1399 = maskImage.Sample(_maskImage_sampler, _1378);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1404 = _1399;
            float3 _1408 = _1404.xyz * _1404.w;
            float4 _1533 = _1404;
            _1533.x = _1408.x;
            _1533.y = _1408.y;
            _1533.z = _1408.z;
            _1399 = _1533;
        }
        bool _1312;
        if (draw_flags.z == 2.0f)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw_flags.z == 4.0f;
        }
        float _1313;
        if (_1312)
        {
            _1313 = dot(_1399.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1313 = _1399.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw_flags.z == 6.0f;
        }
        if (_1312)
        {
            float3 _1314;
            if (_1399.w > 0.0f)
            {
                _1314 = clamp(_1399.xyz / _1399.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1314 = 0.0f.xxx;
            }
            float _1426;
            if (_1314.x <= 0.003130800090730190277099609375f)
            {
                _1426 = 12.9200000762939453125f * _1314.x;
            }
            else
            {
                _1426 = (1.05499994754791259765625f * pow(_1314.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1438;
            if (_1314.y <= 0.003130800090730190277099609375f)
            {
                _1438 = 12.9200000762939453125f * _1314.y;
            }
            else
            {
                _1438 = (1.05499994754791259765625f * pow(_1314.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1450;
            if (_1314.z <= 0.003130800090730190277099609375f)
            {
                _1450 = 12.9200000762939453125f * _1314.z;
            }
            else
            {
                _1450 = (1.05499994754791259765625f * pow(_1314.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1313 = dot(float3(_1426, _1438, _1450), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1399.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw_flags.z == 4.0f;
        }
        if (_1312)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw_flags.z == 6.0f;
        }
        if (_1312)
        {
            _1313 = 1.0f - _1313;
        }
        _1229 = _1313;
    }
    else
    {
        _1229 = 1.0f;
    }
    float4 _1244 = _1228;
    float3 _1259 = (_1244.xyz * _1513.xyz) + ((_1244.w.xxx - _1244.xyz) * _1514);
    float4 _1539 = _1244;
    _1539.x = _1259.x;
    _1539.y = _1259.y;
    _1539.z = _1259.z;
    float4 _1268 = _1539 * _1513.w;
    _1228 = _1268;
    float4 _1230 = (_1268 * _1229) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1231;
    if (draw_sources.w != 0.0f)
    {
        _1231 = _1230.w > 0.0f;
    }
    else
    {
        _1231 = false;
    }
    if (_1231)
    {
        float3 _1299 = clamp(_1230.xyz / _1230.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1464 = _1299.x;
        float _1471;
        if (_1464 <= 0.003130800090730190277099609375f)
        {
            _1471 = 12.9200000762939453125f * _1464;
        }
        else
        {
            _1471 = (1.05499994754791259765625f * pow(_1464, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1466 = _1299.y;
        float _1483;
        if (_1466 <= 0.003130800090730190277099609375f)
        {
            _1483 = 12.9200000762939453125f * _1466;
        }
        else
        {
            _1483 = (1.05499994754791259765625f * pow(_1466, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1468 = _1299.z;
        float _1495;
        if (_1468 <= 0.003130800090730190277099609375f)
        {
            _1495 = 12.9200000762939453125f * _1468;
        }
        else
        {
            _1495 = (1.05499994754791259765625f * pow(_1468, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1301 = _1230;
        float3 _1303 = float3(_1471, _1483, _1495) * _1301.w;
        float4 _1545 = _1301;
        _1545.x = _1303.x;
        _1545.y = _1303.y;
        _1545.z = _1303.z;
        _1230 = _1545;
    }
    entryPointParam_depthOfFieldFragment = _1230;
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
