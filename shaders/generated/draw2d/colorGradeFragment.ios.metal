#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
};

struct ColorGradeParams_std140
{
    float toneMap;
    float exposure;
    float curve;
    float lutIntensity;
    float lutSize;
    float lutSrgbInput;
    float vignetteIntensity;
    float vignetteSmoothness;
    packed_float3 vignetteColor;
    float vignetteRoundness;
    float bloomIntensity;
};

struct colorGradeFragment_out
{
    float4 entryPointParam_colorGradeFragment [[color(0)]];
};

struct colorGradeFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment colorGradeFragment_out colorGradeFragment(colorGradeFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ColorGradeParams_std140& colorGrade [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorGradeFragment_out out = {};
    do
    {
        float2 _822;
        if (draw.sources.x != 0.0)
        {
            _822 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _822 = in.input_texcoord;
        }
        float4 _846 = image.sample(imageSmplr, _822);
        if (!(draw.flags.y != 0.0))
        {
            float4 _851 = _846;
            float3 _855 = _851.xyz * _851.w;
            float4 _1744 = _851;
            _1744.x = _855.x;
            _1744.y = _855.y;
            _1744.z = _855.z;
            _846 = _1744;
        }
        float4 c;
        if (colorGrade.bloomIntensity > 0.0)
        {
            float2 _889;
            if (draw.sources.y != 0.0)
            {
                _889 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _889 = in.input_texcoord;
            }
            float4 _910 = maskImage.sample(maskImageSmplr, _889);
            if (!(draw.flags.w != 0.0))
            {
                float4 _915 = _910;
                float3 _919 = _915.xyz * _915.w;
                float4 _1750 = _915;
                _1750.x = _919.x;
                _1750.y = _919.y;
                _1750.z = _919.z;
                _910 = _1750;
            }
            float3 _871 = precise::max(_910.xyz, float3(0.0)) * colorGrade.bloomIntensity;
            c = float4(_846.xyz + _871, precise::max(_846.w, fast::clamp(precise::max(_871.x, precise::max(_871.y, _871.z)), 0.0, 1.0)));
        }
        else
        {
            c = _846;
        }
        bool toneMapped = colorGrade.toneMap > 0.5;
        float4 _225 = c;
        if (_225.w <= 0.0)
        {
            if (toneMapped)
            {
                c = float4(0.0);
            }
            float2 _1716 = in.input_maskcoord;
            float4 _1717 = in.input_lightColor;
            float3 _1718 = in.input_darkColor;
            float4 _928 = c;
            float _929;
            if (draw.flags.z != 0.0)
            {
                float2 _1078;
                if (draw.sources.y != 0.0)
                {
                    _1078 = float2(_1716.x, 1.0 - _1716.y);
                }
                else
                {
                    _1078 = _1716;
                }
                float4 _1099 = maskImage.sample(maskImageSmplr, _1078);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _1104 = _1099;
                    float3 _1108 = _1104.xyz * _1104.w;
                    float4 _1756 = _1104;
                    _1756.x = _1108.x;
                    _1756.y = _1108.y;
                    _1756.z = _1108.z;
                    _1099 = _1756;
                }
                bool _1012;
                if (draw.flags.z == 2.0)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw.flags.z == 4.0;
                }
                float _1013;
                if (_1012)
                {
                    _1013 = dot(_1099.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _1013 = _1099.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw.flags.z == 6.0;
                }
                if (_1012)
                {
                    float3 _1014;
                    if (_1099.w > 0.0)
                    {
                        _1014 = fast::clamp(_1099.xyz / float3(_1099.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _1014 = float3(0.0);
                    }
                    float _1126;
                    if (_1014.x <= 0.003130800090730190277099609375)
                    {
                        _1126 = 12.9200000762939453125 * _1014.x;
                    }
                    else
                    {
                        _1126 = (1.05499994754791259765625 * powr(_1014.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1138;
                    if (_1014.y <= 0.003130800090730190277099609375)
                    {
                        _1138 = 12.9200000762939453125 * _1014.y;
                    }
                    else
                    {
                        _1138 = (1.05499994754791259765625 * powr(_1014.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1150;
                    if (_1014.z <= 0.003130800090730190277099609375)
                    {
                        _1150 = 12.9200000762939453125 * _1014.z;
                    }
                    else
                    {
                        _1150 = (1.05499994754791259765625 * powr(_1014.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _1013 = dot(float3(_1126, _1138, _1150), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1099.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw.flags.z == 4.0;
                }
                if (_1012)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw.flags.z == 6.0;
                }
                if (_1012)
                {
                    _1013 = 1.0 - _1013;
                }
                _929 = _1013;
            }
            else
            {
                _929 = 1.0;
            }
            float4 _944 = _928;
            float3 _959 = (_944.xyz * _1717.xyz) + ((float3(_944.w) - _944.xyz) * _1718);
            float4 _1762 = _944;
            _1762.x = _959.x;
            _1762.y = _959.y;
            _1762.z = _959.z;
            float4 _968 = _1762 * _1717.w;
            _928 = _968;
            float4 _930 = (_968 * _929) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _931;
            if (draw.sources.w != 0.0)
            {
                _931 = _930.w > 0.0;
            }
            else
            {
                _931 = false;
            }
            if (_931)
            {
                float3 _999 = fast::clamp(_930.xyz / float3(_930.w), float3(0.0), float3(1.0));
                float _1164 = _999.x;
                float _1171;
                if (_1164 <= 0.003130800090730190277099609375)
                {
                    _1171 = 12.9200000762939453125 * _1164;
                }
                else
                {
                    _1171 = (1.05499994754791259765625 * powr(_1164, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1166 = _999.y;
                float _1183;
                if (_1166 <= 0.003130800090730190277099609375)
                {
                    _1183 = 12.9200000762939453125 * _1166;
                }
                else
                {
                    _1183 = (1.05499994754791259765625 * powr(_1166, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1168 = _999.z;
                float _1195;
                if (_1168 <= 0.003130800090730190277099609375)
                {
                    _1195 = 12.9200000762939453125 * _1168;
                }
                else
                {
                    _1195 = (1.05499994754791259765625 * powr(_1168, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _1001 = _930;
                float3 _1003 = float3(_1171, _1183, _1195) * _1001.w;
                float4 _1768 = _1001;
                _1768.x = _1003.x;
                _1768.y = _1003.y;
                _1768.z = _1003.z;
                _930 = _1768;
            }
            out.entryPointParam_colorGradeFragment = _930;
            break;
        }
        float3 straight_1 = c.xyz / float3(_225.w);
        float3 straight;
        if (toneMapped)
        {
            float3 _516 = precise::max(straight_1, float3(0.0)) * colorGrade.exposure;
            float3 _1207;
            if (colorGrade.curve > 2.5)
            {
                float3 _1260 = fast::clamp(log2(precise::max(float3(dot(_516, float3(0.842479050159454345703125, 0.0784336030483245849609375, 0.079223744571208953857421875)), dot(_516, float3(0.0423282422125339508056640625, 0.87846863269805908203125, 0.07916612923145294189453125)), dot(_516, float3(0.0423756539821624755859375, 0.0784336030483245849609375, 0.8791429996490478515625))), float3(1.0000000133514319600180897396058e-10))), float3(-12.47393035888671875), float3(4.026069164276123046875)) + float3(12.47393035888671875);
                float3 _1262 = _1260 * float3(0.060606062412261962890625);
                float3 _1739 = _1260 * _1260;
                float3 _1263 = float3(0.0036730947904288768768310546875) * _1739;
                float3 _1264 = float3(1.3491625395545270293951034545898e-05) * (_1739 * _1739);
                float3 _1280 = (((((((_1264 * 15.5) * _1263) - ((_1264 * 40.1399993896484375) * _1262)) + (_1264 * 31.95999908447265625)) - ((_1263 * 6.868000030517578125) * _1262)) + (_1263 * 0.4298000037670135498046875)) + (_1262 * 0.119099996984004974365234375)) - float3(0.002319999970495700836181640625);
                _1207 = powr(fast::clamp(float3(dot(_1280, float3(1.19687902927398681640625, -0.0980208814144134521484375, -0.099029742181301116943359375)), dot(_1280, float3(-0.0528968535363674163818359375, 1.1519031524658203125, -0.098961174488067626953125)), dot(_1280, float3(-0.0529716350138187408447265625, -0.098043449223041534423828125, 1.1510736942291259765625))), float3(0.0), float3(1.0)), float3(2.2000000476837158203125));
            }
            else
            {
                if (colorGrade.curve > 1.5)
                {
                    _1207 = fast::clamp((_516 * ((_516 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_516 * ((_516 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
                }
                else
                {
                    if (colorGrade.curve > 0.5)
                    {
                        float _1231 = dot(_516, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                        _1207 = fast::clamp(_516 * ((_1231 / (1.0 + (_1231 * 0.550000011920928955078125))) / precise::max(_1231, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _1207 = float3(1.0) - (float3(1.0) / (float3(1.0) + _516));
                    }
                }
            }
            straight = _1207;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade.lutIntensity > 0.0)
        {
            float3 _684 = fast::clamp(straight, float3(0.0), float3(1.0));
            float3 _1287;
            if (colorGrade.lutSrgbInput > 0.5)
            {
                float _1330 = _684.x;
                float _1337;
                if (_1330 <= 0.003130800090730190277099609375)
                {
                    _1337 = 12.9200000762939453125 * _1330;
                }
                else
                {
                    _1337 = (1.05499994754791259765625 * powr(_1330, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1332 = _684.y;
                float _1349;
                if (_1332 <= 0.003130800090730190277099609375)
                {
                    _1349 = 12.9200000762939453125 * _1332;
                }
                else
                {
                    _1349 = (1.05499994754791259765625 * powr(_1332, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1334 = _684.z;
                float _1361;
                if (_1334 <= 0.003130800090730190277099609375)
                {
                    _1361 = 12.9200000762939453125 * _1334;
                }
                else
                {
                    _1361 = (1.05499994754791259765625 * powr(_1334, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1287 = float3(_1337, _1349, _1361);
            }
            else
            {
                _1287 = _684;
            }
            float _1295 = colorGrade.lutSize - 1.0;
            float _1298 = _1287.z * _1295;
            float _1299 = floor(_1298);
            float _1308 = (0.5 + (_1287.x * _1295)) / (colorGrade.lutSize * colorGrade.lutSize);
            float _1313 = (0.5 + (_1287.y * _1295)) / colorGrade.lutSize;
            float _1315 = (_1299 / colorGrade.lutSize) + _1308;
            float2 _1379;
            if (draw.sources.y != 0.0)
            {
                _1379 = float2(_1315, 1.0 - _1313);
            }
            else
            {
                _1379 = float2(_1315, _1313);
            }
            float4 _1377 = maskImage.sample(maskImageSmplr, _1379);
            float _1320 = (precise::min(_1299 + 1.0, _1295) / colorGrade.lutSize) + _1308;
            float2 _1400;
            if (draw.sources.y != 0.0)
            {
                _1400 = float2(_1320, 1.0 - _1313);
            }
            else
            {
                _1400 = float2(_1320, _1313);
            }
            straight = mix(_684, mix(_1377.xyz, maskImage.sample(maskImageSmplr, _1400).xyz, float3(_1298 - _1299)), float3(colorGrade.lutIntensity));
        }
        if (colorGrade.vignetteIntensity > 0.0)
        {
            float2 _1420 = (in.input_texcoord - float2(0.5)) * 2.0;
            _1420.x = _1420.x * colorGrade.vignetteRoundness;
            straight = mix(straight, float3(colorGrade.vignetteColor), float3(fast::clamp(smoothstep(1.0 - colorGrade.vignetteSmoothness, 1.4500000476837158203125, length(_1420)) * colorGrade.vignetteIntensity, 0.0, 1.0)));
        }
        float2 _1722 = in.input_maskcoord;
        float4 _1723 = in.input_lightColor;
        float3 _1724 = in.input_darkColor;
        float4 _1432 = float4(straight * _225.w, _225.w);
        float _1433;
        if (draw.flags.z != 0.0)
        {
            float2 _1582;
            if (draw.sources.y != 0.0)
            {
                _1582 = float2(_1722.x, 1.0 - _1722.y);
            }
            else
            {
                _1582 = _1722;
            }
            float4 _1603 = maskImage.sample(maskImageSmplr, _1582);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1608 = _1603;
                float3 _1612 = _1608.xyz * _1608.w;
                float4 _1777 = _1608;
                _1777.x = _1612.x;
                _1777.y = _1612.y;
                _1777.z = _1612.z;
                _1603 = _1777;
            }
            bool _1516;
            if (draw.flags.z == 2.0)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw.flags.z == 4.0;
            }
            float _1517;
            if (_1516)
            {
                _1517 = dot(_1603.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1517 = _1603.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw.flags.z == 6.0;
            }
            if (_1516)
            {
                float3 _1518;
                if (_1603.w > 0.0)
                {
                    _1518 = fast::clamp(_1603.xyz / float3(_1603.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1518 = float3(0.0);
                }
                float _1630;
                if (_1518.x <= 0.003130800090730190277099609375)
                {
                    _1630 = 12.9200000762939453125 * _1518.x;
                }
                else
                {
                    _1630 = (1.05499994754791259765625 * powr(_1518.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1642;
                if (_1518.y <= 0.003130800090730190277099609375)
                {
                    _1642 = 12.9200000762939453125 * _1518.y;
                }
                else
                {
                    _1642 = (1.05499994754791259765625 * powr(_1518.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1654;
                if (_1518.z <= 0.003130800090730190277099609375)
                {
                    _1654 = 12.9200000762939453125 * _1518.z;
                }
                else
                {
                    _1654 = (1.05499994754791259765625 * powr(_1518.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1517 = dot(float3(_1630, _1642, _1654), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1603.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw.flags.z == 4.0;
            }
            if (_1516)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw.flags.z == 6.0;
            }
            if (_1516)
            {
                _1517 = 1.0 - _1517;
            }
            _1433 = _1517;
        }
        else
        {
            _1433 = 1.0;
        }
        float4 _1448 = _1432;
        float3 _1463 = (_1448.xyz * _1723.xyz) + ((float3(_1448.w) - _1448.xyz) * _1724);
        float4 _1783 = _1448;
        _1783.x = _1463.x;
        _1783.y = _1463.y;
        _1783.z = _1463.z;
        float4 _1472 = _1783 * _1723.w;
        _1432 = _1472;
        float4 _1434 = (_1472 * _1433) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _1435;
        if (draw.sources.w != 0.0)
        {
            _1435 = _1434.w > 0.0;
        }
        else
        {
            _1435 = false;
        }
        if (_1435)
        {
            float3 _1503 = fast::clamp(_1434.xyz / float3(_1434.w), float3(0.0), float3(1.0));
            float _1668 = _1503.x;
            float _1675;
            if (_1668 <= 0.003130800090730190277099609375)
            {
                _1675 = 12.9200000762939453125 * _1668;
            }
            else
            {
                _1675 = (1.05499994754791259765625 * powr(_1668, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1670 = _1503.y;
            float _1687;
            if (_1670 <= 0.003130800090730190277099609375)
            {
                _1687 = 12.9200000762939453125 * _1670;
            }
            else
            {
                _1687 = (1.05499994754791259765625 * powr(_1670, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1672 = _1503.z;
            float _1699;
            if (_1672 <= 0.003130800090730190277099609375)
            {
                _1699 = 12.9200000762939453125 * _1672;
            }
            else
            {
                _1699 = (1.05499994754791259765625 * powr(_1672, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1505 = _1434;
            float3 _1507 = float3(_1675, _1687, _1699) * _1505.w;
            float4 _1789 = _1505;
            _1789.x = _1507.x;
            _1789.y = _1507.y;
            _1789.z = _1507.z;
            _1434 = _1789;
        }
        out.entryPointParam_colorGradeFragment = _1434;
        break;
    } while(false);
    return out;
}

