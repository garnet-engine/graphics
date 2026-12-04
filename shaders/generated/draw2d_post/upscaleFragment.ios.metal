#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
    _Array_std140_vector_float_4_35 g;
};

struct UpscaleParams_std140
{
    float sharpness;
    float mode;
};

struct upscaleFragment_out
{
    float4 entryPointParam_upscaleFragment [[color(0)]];
};

struct upscaleFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment upscaleFragment_out upscaleFragment(upscaleFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant UpscaleParams_std140& upscale [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    upscaleFragment_out out = {};
    float2 _667;
    if (draw.sources.x != 0.0)
    {
        _667 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _667 = in.input_texcoord;
    }
    float4 _691 = image.sample(imageSmplr, _667);
    if (!(draw.flags.y != 0.0))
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
        float _718 = fast::clamp(upscale.sharpness, 0.0, 1.0);
        if (upscale.mode < 0.5)
        {
            _710 = _691;
            break;
        }
        float2 _725 = float2(uint2(uint2(image.get_width(), image.get_height())));
        float2 _727 = float2(1.0) / _725;
        float2 _730 = (in.input_texcoord * _725) - float2(0.5);
        float2 _731 = floor(_730);
        float2 _732 = _730 - _731;
        float2 _735 = fast::clamp((_731 + float2(0.5)) * _727, float2(0.0), float2(1.0));
        float2 _880;
        if (draw.sources.x != 0.0)
        {
            _880 = float2(_735.x, 1.0 - _735.y);
        }
        else
        {
            _880 = _735;
        }
        bool _903 = draw.flags.y != 0.0;
        float4 _904 = image.sample(imageSmplr, _880);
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
        float2 _741 = fast::clamp((_731 + float2(1.5, 0.5)) * _727, float2(0.0), float2(1.0));
        float2 _922;
        if (draw.sources.x != 0.0)
        {
            _922 = float2(_741.x, 1.0 - _741.y);
        }
        else
        {
            _922 = _741;
        }
        float4 _940 = image.sample(imageSmplr, _922);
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
        float2 _746 = fast::clamp((_731 + float2(0.5, 1.5)) * _727, float2(0.0), float2(1.0));
        float2 _958;
        if (draw.sources.x != 0.0)
        {
            _958 = float2(_746.x, 1.0 - _746.y);
        }
        else
        {
            _958 = _746;
        }
        float4 _976 = image.sample(imageSmplr, _958);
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
        float2 _751 = fast::clamp((_731 + float2(1.5)) * _727, float2(0.0), float2(1.0));
        float2 _994;
        if (draw.sources.x != 0.0)
        {
            _994 = float2(_751.x, 1.0 - _751.y);
        }
        else
        {
            _994 = _751;
        }
        float4 _1012 = image.sample(imageSmplr, _994);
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
        float2 _756 = fast::clamp((_731 + float2(0.5, -0.5)) * _727, float2(0.0), float2(1.0));
        float2 _1030;
        if (draw.sources.x != 0.0)
        {
            _1030 = float2(_756.x, 1.0 - _756.y);
        }
        else
        {
            _1030 = _756;
        }
        float4 _1048 = image.sample(imageSmplr, _1030);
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
        float2 _761 = fast::clamp((_731 + float2(0.5, 2.5)) * _727, float2(0.0), float2(1.0));
        float2 _1066;
        if (draw.sources.x != 0.0)
        {
            _1066 = float2(_761.x, 1.0 - _761.y);
        }
        else
        {
            _1066 = _761;
        }
        float4 _1084 = image.sample(imageSmplr, _1066);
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
        float2 _766 = fast::clamp((_731 + float2(-0.5, 0.5)) * _727, float2(0.0), float2(1.0));
        float2 _1102;
        if (draw.sources.x != 0.0)
        {
            _1102 = float2(_766.x, 1.0 - _766.y);
        }
        else
        {
            _1102 = _766;
        }
        float4 _1120 = image.sample(imageSmplr, _1102);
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
        float2 _771 = fast::clamp((_731 + float2(2.5, 0.5)) * _727, float2(0.0), float2(1.0));
        float2 _1138;
        if (draw.sources.x != 0.0)
        {
            _1138 = float2(_771.x, 1.0 - _771.y);
        }
        else
        {
            _1138 = _771;
        }
        float4 _1156 = image.sample(imageSmplr, _1138);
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
        float _784 = abs(dot(_940.xyz - _1120.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))) + abs(dot(_1156.xyz - _904.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
        float _794 = abs(dot(_976.xyz - _1048.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))) + abs(dot(_1084.xyz - _904.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
        float2 _711;
        if (_784 > _794)
        {
            _711 = float2(0.0, 1.0);
        }
        else
        {
            _711 = float2(1.0, 0.0);
        }
        float2 _809 = (_732 * _732) * (float2(3.0) - (_732 * 2.0));
        float4 _811 = float4(_809.x);
        float4 _819 = precise::min(precise::min(_904, _940), precise::min(_976, _1012));
        float4 _822 = precise::max(precise::max(_904, _940), precise::max(_976, _1012));
        float2 _825 = (_711 * _727) * 0.5;
        float2 _827 = fast::clamp(in.input_texcoord - _825, float2(0.0), float2(1.0));
        float2 _1174;
        if (draw.sources.x != 0.0)
        {
            _1174 = float2(_827.x, 1.0 - _827.y);
        }
        else
        {
            _1174 = _827;
        }
        float4 _1192 = image.sample(imageSmplr, _1174);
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
        float2 _831 = fast::clamp(in.input_texcoord + _825, float2(0.0), float2(1.0));
        float2 _1210;
        if (draw.sources.x != 0.0)
        {
            _1210 = float2(_831.x, 1.0 - _831.y);
        }
        else
        {
            _1210 = _831;
        }
        float4 _1228 = image.sample(imageSmplr, _1210);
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
        float4 _712 = fast::clamp(mix(mix(mix(_904, _940, _811), mix(_976, _1012, _811), float4(_809.y)), (_1192 + _1228) * 0.5, float4(fast::clamp(abs(_784 - _794) / precise::max(_784 + _794, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * 0.25)), _819, _822);
        if (_718 > 0.0)
        {
            float4 _846 = _712;
            float3 _856 = fast::clamp(_846.xyz + ((_846.xyz - ((((_1048.xyz + _1084.xyz) + _1120.xyz) + _1156.xyz) * 0.25)) * (_718 * 0.85000002384185791015625)), _819.xyz, _822.xyz);
            float4 _1604 = _846;
            _1604.x = _856.x;
            _1604.y = _856.y;
            _1604.z = _856.z;
            _712 = _1604;
        }
        _710 = _712;
        break;
    } while(false);
    float2 _1530 = in.input_maskcoord;
    float4 _1531 = in.input_lightColor;
    float3 _1532 = in.input_darkColor;
    float4 _1246 = _710;
    float _1247;
    if (draw.flags.z != 0.0)
    {
        float2 _1396;
        if (draw.sources.y != 0.0)
        {
            _1396 = float2(_1530.x, 1.0 - _1530.y);
        }
        else
        {
            _1396 = _1530;
        }
        float4 _1417 = maskImage.sample(maskImageSmplr, _1396);
        if (!(draw.flags.w != 0.0))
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
        if (draw.flags.z == 2.0)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw.flags.z == 4.0;
        }
        float _1331;
        if (_1330)
        {
            _1331 = dot(_1417.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1331 = _1417.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw.flags.z == 6.0;
        }
        if (_1330)
        {
            float3 _1332;
            if (_1417.w > 0.0)
            {
                _1332 = fast::clamp(_1417.xyz / float3(_1417.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1332 = float3(0.0);
            }
            float _1444;
            if (_1332.x <= 0.003130800090730190277099609375)
            {
                _1444 = 12.9200000762939453125 * _1332.x;
            }
            else
            {
                _1444 = (1.05499994754791259765625 * powr(_1332.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1456;
            if (_1332.y <= 0.003130800090730190277099609375)
            {
                _1456 = 12.9200000762939453125 * _1332.y;
            }
            else
            {
                _1456 = (1.05499994754791259765625 * powr(_1332.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1468;
            if (_1332.z <= 0.003130800090730190277099609375)
            {
                _1468 = 12.9200000762939453125 * _1332.z;
            }
            else
            {
                _1468 = (1.05499994754791259765625 * powr(_1332.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1331 = dot(float3(_1444, _1456, _1468), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1417.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw.flags.z == 4.0;
        }
        if (_1330)
        {
            _1330 = true;
        }
        else
        {
            _1330 = draw.flags.z == 6.0;
        }
        if (_1330)
        {
            _1331 = 1.0 - _1331;
        }
        _1247 = _1331;
    }
    else
    {
        _1247 = 1.0;
    }
    float4 _1262 = _1246;
    float3 _1277 = (_1262.xyz * _1531.xyz) + ((float3(_1262.w) - _1262.xyz) * _1532);
    float4 _1616 = _1262;
    _1616.x = _1277.x;
    _1616.y = _1277.y;
    _1616.z = _1277.z;
    float4 _1286 = _1616 * _1531.w;
    _1246 = _1286;
    float4 _1248 = (_1286 * _1247) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1249;
    if (draw.sources.w != 0.0)
    {
        _1249 = _1248.w > 0.0;
    }
    else
    {
        _1249 = false;
    }
    if (_1249)
    {
        float3 _1317 = fast::clamp(_1248.xyz / float3(_1248.w), float3(0.0), float3(1.0));
        float _1482 = _1317.x;
        float _1489;
        if (_1482 <= 0.003130800090730190277099609375)
        {
            _1489 = 12.9200000762939453125 * _1482;
        }
        else
        {
            _1489 = (1.05499994754791259765625 * powr(_1482, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1484 = _1317.y;
        float _1501;
        if (_1484 <= 0.003130800090730190277099609375)
        {
            _1501 = 12.9200000762939453125 * _1484;
        }
        else
        {
            _1501 = (1.05499994754791259765625 * powr(_1484, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1486 = _1317.z;
        float _1513;
        if (_1486 <= 0.003130800090730190277099609375)
        {
            _1513 = 12.9200000762939453125 * _1486;
        }
        else
        {
            _1513 = (1.05499994754791259765625 * powr(_1486, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1319 = _1248;
        float3 _1321 = float3(_1489, _1501, _1513) * _1319.w;
        float4 _1622 = _1319;
        _1622.x = _1321.x;
        _1622.y = _1321.y;
        _1622.z = _1321.z;
        _1248 = _1622;
    }
    out.entryPointParam_upscaleFragment = _1248;
    return out;
}

