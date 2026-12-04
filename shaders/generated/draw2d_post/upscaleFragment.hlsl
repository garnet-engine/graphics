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

cbuffer UpscaleParams_std140 : register(b4, space0)
{
    float upscale_sharpness : packoffset(c0);
    float upscale_mode : packoffset(c0.y);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_upscaleFragment;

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
    float4 entryPointParam_upscaleFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _667;
    if (draw_sources.x != 0.0f)
    {
        _667 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _667 = input_texcoord;
    }
    float4 _691 = image.Sample(_image_sampler, _667);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _696 = _691;
        float3 _700 = _696.xyz * _696.w;
        float4 _1538 = _696;
        _1538.x = _700.x;
        _1538.y = _700.y;
        _1538.z = _700.z;
        _691 = _1538;
    }
    float4 _710;
    do
    {
        float _718 = clamp(upscale_sharpness, 0.0f, 1.0f);
        if (upscale_mode < 0.5f)
        {
            _710 = _691;
            break;
        }
        uint _874_dummy_parameter;
        float2 _725 = float2(uint2(spvTextureSize(image, uint(0), _874_dummy_parameter)));
        float2 _727 = 1.0f.xx / _725;
        float2 _730 = (input_texcoord * _725) - 0.5f.xx;
        float2 _731 = floor(_730);
        float2 _732 = _730 - _731;
        float2 _735 = clamp((_731 + 0.5f.xx) * _727, 0.0f.xx, 1.0f.xx);
        float2 _880;
        if (draw_sources.x != 0.0f)
        {
            _880 = float2(_735.x, 1.0f - _735.y);
        }
        else
        {
            _880 = _735;
        }
        bool _903 = draw_flags.y != 0.0f;
        float4 _904 = image.Sample(_image_sampler, _880);
        if (!_903)
        {
            float4 _909 = _904;
            float3 _913 = _909.xyz * _909.w;
            float4 _1544 = _909;
            _1544.x = _913.x;
            _1544.y = _913.y;
            _1544.z = _913.z;
            _904 = _1544;
        }
        float2 _741 = clamp((_731 + float2(1.5f, 0.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _922;
        if (draw_sources.x != 0.0f)
        {
            _922 = float2(_741.x, 1.0f - _741.y);
        }
        else
        {
            _922 = _741;
        }
        float4 _940 = image.Sample(_image_sampler, _922);
        if (!_903)
        {
            float4 _945 = _940;
            float3 _949 = _945.xyz * _945.w;
            float4 _1550 = _945;
            _1550.x = _949.x;
            _1550.y = _949.y;
            _1550.z = _949.z;
            _940 = _1550;
        }
        float2 _746 = clamp((_731 + float2(0.5f, 1.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _958;
        if (draw_sources.x != 0.0f)
        {
            _958 = float2(_746.x, 1.0f - _746.y);
        }
        else
        {
            _958 = _746;
        }
        float4 _976 = image.Sample(_image_sampler, _958);
        if (!_903)
        {
            float4 _981 = _976;
            float3 _985 = _981.xyz * _981.w;
            float4 _1556 = _981;
            _1556.x = _985.x;
            _1556.y = _985.y;
            _1556.z = _985.z;
            _976 = _1556;
        }
        float2 _751 = clamp((_731 + 1.5f.xx) * _727, 0.0f.xx, 1.0f.xx);
        float2 _994;
        if (draw_sources.x != 0.0f)
        {
            _994 = float2(_751.x, 1.0f - _751.y);
        }
        else
        {
            _994 = _751;
        }
        float4 _1012 = image.Sample(_image_sampler, _994);
        if (!_903)
        {
            float4 _1017 = _1012;
            float3 _1021 = _1017.xyz * _1017.w;
            float4 _1562 = _1017;
            _1562.x = _1021.x;
            _1562.y = _1021.y;
            _1562.z = _1021.z;
            _1012 = _1562;
        }
        float2 _756 = clamp((_731 + float2(0.5f, -0.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _1030;
        if (draw_sources.x != 0.0f)
        {
            _1030 = float2(_756.x, 1.0f - _756.y);
        }
        else
        {
            _1030 = _756;
        }
        float4 _1048 = image.Sample(_image_sampler, _1030);
        if (!_903)
        {
            float4 _1053 = _1048;
            float3 _1057 = _1053.xyz * _1053.w;
            float4 _1568 = _1053;
            _1568.x = _1057.x;
            _1568.y = _1057.y;
            _1568.z = _1057.z;
            _1048 = _1568;
        }
        float2 _761 = clamp((_731 + float2(0.5f, 2.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _1066;
        if (draw_sources.x != 0.0f)
        {
            _1066 = float2(_761.x, 1.0f - _761.y);
        }
        else
        {
            _1066 = _761;
        }
        float4 _1084 = image.Sample(_image_sampler, _1066);
        if (!_903)
        {
            float4 _1089 = _1084;
            float3 _1093 = _1089.xyz * _1089.w;
            float4 _1574 = _1089;
            _1574.x = _1093.x;
            _1574.y = _1093.y;
            _1574.z = _1093.z;
            _1084 = _1574;
        }
        float2 _766 = clamp((_731 + float2(-0.5f, 0.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _1102;
        if (draw_sources.x != 0.0f)
        {
            _1102 = float2(_766.x, 1.0f - _766.y);
        }
        else
        {
            _1102 = _766;
        }
        float4 _1120 = image.Sample(_image_sampler, _1102);
        if (!_903)
        {
            float4 _1125 = _1120;
            float3 _1129 = _1125.xyz * _1125.w;
            float4 _1580 = _1125;
            _1580.x = _1129.x;
            _1580.y = _1129.y;
            _1580.z = _1129.z;
            _1120 = _1580;
        }
        float2 _771 = clamp((_731 + float2(2.5f, 0.5f)) * _727, 0.0f.xx, 1.0f.xx);
        float2 _1138;
        if (draw_sources.x != 0.0f)
        {
            _1138 = float2(_771.x, 1.0f - _771.y);
        }
        else
        {
            _1138 = _771;
        }
        float4 _1156 = image.Sample(_image_sampler, _1138);
        if (!_903)
        {
            float4 _1161 = _1156;
            float3 _1165 = _1161.xyz * _1161.w;
            float4 _1586 = _1161;
            _1586.x = _1165.x;
            _1586.y = _1165.y;
            _1586.z = _1165.z;
            _1156 = _1586;
        }
        float _784 = abs(dot(_940.xyz - _1120.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1156.xyz - _904.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float _794 = abs(dot(_976.xyz - _1048.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1084.xyz - _904.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float2 _711;
        if (_784 > _794)
        {
            _711 = float2(0.0f, 1.0f);
        }
        else
        {
            _711 = float2(1.0f, 0.0f);
        }
        float2 _809 = (_732 * _732) * (3.0f.xx - (_732 * 2.0f));
        float4 _811 = _809.x.xxxx;
        float4 _819 = min(min(_904, _940), min(_976, _1012));
        float4 _822 = max(max(_904, _940), max(_976, _1012));
        float2 _825 = (_711 * _727) * 0.5f;
        float2 _827 = clamp(input_texcoord - _825, 0.0f.xx, 1.0f.xx);
        float2 _1174;
        if (draw_sources.x != 0.0f)
        {
            _1174 = float2(_827.x, 1.0f - _827.y);
        }
        else
        {
            _1174 = _827;
        }
        float4 _1192 = image.Sample(_image_sampler, _1174);
        if (!_903)
        {
            float4 _1197 = _1192;
            float3 _1201 = _1197.xyz * _1197.w;
            float4 _1592 = _1197;
            _1592.x = _1201.x;
            _1592.y = _1201.y;
            _1592.z = _1201.z;
            _1192 = _1592;
        }
        float2 _831 = clamp(input_texcoord + _825, 0.0f.xx, 1.0f.xx);
        float2 _1210;
        if (draw_sources.x != 0.0f)
        {
            _1210 = float2(_831.x, 1.0f - _831.y);
        }
        else
        {
            _1210 = _831;
        }
        float4 _1228 = image.Sample(_image_sampler, _1210);
        if (!_903)
        {
            float4 _1233 = _1228;
            float3 _1237 = _1233.xyz * _1233.w;
            float4 _1598 = _1233;
            _1598.x = _1237.x;
            _1598.y = _1237.y;
            _1598.z = _1237.z;
            _1228 = _1598;
        }
        float4 _712 = clamp(lerp(lerp(lerp(_904, _940, _811), lerp(_976, _1012, _811), _809.y.xxxx), (_1192 + _1228) * 0.5f, (clamp(abs(_784 - _794) / max(_784 + _794, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * 0.25f).xxxx), _819, _822);
        if (_718 > 0.0f)
        {
            float4 _846 = _712;
            float3 _856 = clamp(_846.xyz + ((_846.xyz - ((((_1048.xyz + _1084.xyz) + _1120.xyz) + _1156.xyz) * 0.25f)) * (_718 * 0.85000002384185791015625f)), _819.xyz, _822.xyz);
            float4 _1604 = _846;
            _1604.x = _856.x;
            _1604.y = _856.y;
            _1604.z = _856.z;
            _712 = _1604;
        }
        _710 = _712;
        break;
    } while(false);
    float2 _1530 = input_maskcoord;
    float4 _1531 = input_lightColor;
    float3 _1532 = input_darkColor;
    float4 _1246 = _710;
    float _1247;
    if (draw_flags.z != 0.0f)
    {
        float2 _1396;
        if (draw_sources.y != 0.0f)
        {
            _1396 = float2(_1530.x, 1.0f - _1530.y);
        }
        else
        {
            _1396 = _1530;
        }
        float4 _1417 = maskImage.Sample(_maskImage_sampler, _1396);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1422 = _1417;
            float3 _1426 = _1422.xyz * _1422.w;
            float4 _1610 = _1422;
            _1610.x = _1426.x;
            _1610.y = _1426.y;
            _1610.z = _1426.z;
            _1417 = _1610;
        }
        bool _1330;
        if (draw_flags.z == 2.0f)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw_flags.z == 4.0f;
        }
        float _1331;
        if (_1330)
        {
            _1331 = dot(_1417.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1331 = _1417.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw_flags.z == 6.0f;
        }
        if (_1330)
        {
            float3 _1332;
            if (_1417.w > 0.0f)
            {
                _1332 = clamp(_1417.xyz / _1417.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1332 = 0.0f.xxx;
            }
            float _1444;
            if (_1332.x <= 0.003130800090730190277099609375f)
            {
                _1444 = 12.9200000762939453125f * _1332.x;
            }
            else
            {
                _1444 = (1.05499994754791259765625f * pow(_1332.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1456;
            if (_1332.y <= 0.003130800090730190277099609375f)
            {
                _1456 = 12.9200000762939453125f * _1332.y;
            }
            else
            {
                _1456 = (1.05499994754791259765625f * pow(_1332.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1468;
            if (_1332.z <= 0.003130800090730190277099609375f)
            {
                _1468 = 12.9200000762939453125f * _1332.z;
            }
            else
            {
                _1468 = (1.05499994754791259765625f * pow(_1332.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1331 = dot(float3(_1444, _1456, _1468), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1417.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw_flags.z == 4.0f;
        }
        if (_1330)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw_flags.z == 6.0f;
        }
        if (_1330)
        {
            _1331 = 1.0f - _1331;
        }
        _1247 = _1331;
    }
    else
    {
        _1247 = 1.0f;
    }
    float4 _1262 = _1246;
    float3 _1277 = (_1262.xyz * _1531.xyz) + ((_1262.w.xxx - _1262.xyz) * _1532);
    float4 _1616 = _1262;
    _1616.x = _1277.x;
    _1616.y = _1277.y;
    _1616.z = _1277.z;
    float4 _1286 = _1616 * _1531.w;
    _1246 = _1286;
    float4 _1248 = (_1286 * _1247) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1249;
    if (draw_sources.w != 0.0f)
    {
        _1249 = _1248.w > 0.0f;
    }
    else
    {
        _1249 = false;
    }
    if (_1249)
    {
        float3 _1317 = clamp(_1248.xyz / _1248.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1482 = _1317.x;
        float _1489;
        if (_1482 <= 0.003130800090730190277099609375f)
        {
            _1489 = 12.9200000762939453125f * _1482;
        }
        else
        {
            _1489 = (1.05499994754791259765625f * pow(_1482, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1484 = _1317.y;
        float _1501;
        if (_1484 <= 0.003130800090730190277099609375f)
        {
            _1501 = 12.9200000762939453125f * _1484;
        }
        else
        {
            _1501 = (1.05499994754791259765625f * pow(_1484, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1486 = _1317.z;
        float _1513;
        if (_1486 <= 0.003130800090730190277099609375f)
        {
            _1513 = 12.9200000762939453125f * _1486;
        }
        else
        {
            _1513 = (1.05499994754791259765625f * pow(_1486, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1319 = _1248;
        float3 _1321 = float3(_1489, _1501, _1513) * _1319.w;
        float4 _1622 = _1319;
        _1622.x = _1321.x;
        _1622.y = _1321.y;
        _1622.z = _1321.z;
        _1248 = _1622;
    }
    entryPointParam_upscaleFragment = _1248;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_upscaleFragment = entryPointParam_upscaleFragment;
    return stage_output;
}
