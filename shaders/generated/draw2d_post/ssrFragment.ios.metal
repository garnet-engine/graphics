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

struct _Array_std140_vector_float_4_4
{
    float4 data[4];
};

struct SSRParams_std140
{
    _Array_std140_vector_float_4_4 viewProjection;
    _Array_std140_vector_float_4_4 inverseViewProjection;
    packed_float3 eye;
    float maxSteps;
    float stepSize;
    float maxDistance;
    float thickness;
    float roughnessCutoff;
    float intensity;
    float edgeFade;
    float useAux;
};

struct ssrFragment_out
{
    float4 entryPointParam_ssrFragment [[color(0)]];
};

struct ssrFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment ssrFragment_out ssrFragment(ssrFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant SSRParams_std140& ssr [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], texture2d<float> auxImage [[texture(5)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]], sampler auxImageSmplr [[sampler(5)]])
{
    ssrFragment_out out = {};
    float2 _1040;
    if (draw.sources.x != 0.0)
    {
        _1040 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _1040 = in.input_texcoord;
    }
    float4 _1064 = image.sample(imageSmplr, _1040);
    if (!(draw.flags.y != 0.0))
    {
        float4 _1069 = _1064;
        float3 _1073 = _1069.xyz * _1069.w;
        float4 _2099 = _1069;
        _2099.x = _1073.x;
        _2099.y = _1073.y;
        _2099.z = _1073.z;
        _1064 = _2099;
    }
    float4 _1083;
    do
    {
        bool _1084;
        if (ssr.intensity <= 0.0)
        {
            _1084 = true;
        }
        else
        {
            _1084 = _1064.w <= 0.0;
        }
        if (_1084)
        {
            _1083 = _1064;
            break;
        }
        int2 _1111 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
        float2 _1369;
        if (draw.sources.y != 0.0)
        {
            _1369 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1369 = in.input_texcoord;
        }
        float _1368 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1369 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        if (_1368 >= 0.99989998340606689453125)
        {
            _1083 = _1064;
            break;
        }
        float4x4 _1388 = transpose(float4x4(ssr.viewProjection.data[0], ssr.viewProjection.data[1], ssr.viewProjection.data[2], ssr.viewProjection.data[3]));
        float4x4 _1392 = transpose(float4x4(ssr.inverseViewProjection.data[0], ssr.inverseViewProjection.data[1], ssr.inverseViewProjection.data[2], ssr.inverseViewProjection.data[3]));
        float4 _1404 = float4(float2((in.input_texcoord.x * 2.0) - 1.0, 1.0 - (in.input_texcoord.y * 2.0)), _1368, 1.0) * _1392;
        float _1406 = _1404.w;
        float _1393;
        if (_1406 < 0.0)
        {
            _1393 = -1.0;
        }
        else
        {
            _1393 = 1.0;
        }
        float3 _1416 = (_1404.xyz / float3(precise::max(abs(_1406), 9.9999999747524270787835121154785e-07))) * _1393;
        float3 _1418;
        do
        {
            float2 _1427 = float2(1.0) / float2(_1111);
            float2 _1429 = float2(_1427.x, 0.0);
            float2 _1430 = in.input_texcoord - _1429;
            float2 _1503;
            if (draw.sources.y != 0.0)
            {
                _1503 = float2(_1430.x, 1.0 - _1430.y);
            }
            else
            {
                _1503 = _1430;
            }
            float _1502 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1503 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1432 = in.input_texcoord + _1429;
            float2 _1536;
            if (draw.sources.y != 0.0)
            {
                _1536 = float2(_1432.x, 1.0 - _1432.y);
            }
            else
            {
                _1536 = _1432;
            }
            float _1535 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1536 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1435 = float2(0.0, _1427.y);
            float2 _1436 = in.input_texcoord - _1435;
            float2 _1569;
            if (draw.sources.y != 0.0)
            {
                _1569 = float2(_1436.x, 1.0 - _1436.y);
            }
            else
            {
                _1569 = _1436;
            }
            float _1568 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1569 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1438 = in.input_texcoord + _1435;
            float2 _1602;
            if (draw.sources.y != 0.0)
            {
                _1602 = float2(_1438.x, 1.0 - _1438.y);
            }
            else
            {
                _1602 = _1438;
            }
            float _1601 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1602 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float4 _1628 = float4(float2((_1430.x * 2.0) - 1.0, 1.0 - (_1430.y * 2.0)), _1502, 1.0) * _1392;
            float _1630 = _1628.w;
            float _1617;
            if (_1630 < 0.0)
            {
                _1617 = -1.0;
            }
            else
            {
                _1617 = 1.0;
            }
            float4 _1652 = float4(float2((_1432.x * 2.0) - 1.0, 1.0 - (_1432.y * 2.0)), _1535, 1.0) * _1392;
            float _1654 = _1652.w;
            float _1641;
            if (_1654 < 0.0)
            {
                _1641 = -1.0;
            }
            else
            {
                _1641 = 1.0;
            }
            float4 _1676 = float4(float2((_1436.x * 2.0) - 1.0, 1.0 - (_1436.y * 2.0)), _1568, 1.0) * _1392;
            float _1678 = _1676.w;
            float _1665;
            if (_1678 < 0.0)
            {
                _1665 = -1.0;
            }
            else
            {
                _1665 = 1.0;
            }
            float4 _1700 = float4(float2((_1438.x * 2.0) - 1.0, 1.0 - (_1438.y * 2.0)), _1601, 1.0) * _1392;
            float _1702 = _1700.w;
            float _1689;
            if (_1702 < 0.0)
            {
                _1689 = -1.0;
            }
            else
            {
                _1689 = 1.0;
            }
            float3 _1419;
            if (abs(_1535 - _1368) < abs(_1502 - _1368))
            {
                _1419 = ((_1652.xyz / float3(precise::max(abs(_1654), 9.9999999747524270787835121154785e-07))) * _1641) - _1416;
            }
            else
            {
                _1419 = _1416 - ((_1628.xyz / float3(precise::max(abs(_1630), 9.9999999747524270787835121154785e-07))) * _1617);
            }
            float3 _1420;
            if (abs(_1601 - _1368) < abs(_1568 - _1368))
            {
                _1420 = ((_1700.xyz / float3(precise::max(abs(_1702), 9.9999999747524270787835121154785e-07))) * _1689) - _1416;
            }
            else
            {
                _1420 = _1416 - ((_1676.xyz / float3(precise::max(abs(_1678), 9.9999999747524270787835121154785e-07))) * _1665);
            }
            float3 _1466 = cross(_1420, _1419);
            float _1467 = dot(_1466, _1466);
            if (_1467 <= 9.9999999600419720025001879548654e-13)
            {
                _1418 = fast::normalize(float3(ssr.eye) - _1416);
                break;
            }
            float3 _1474 = _1466 * rsqrt(_1467);
            float3 _1421;
            if (dot(_1474, float3(ssr.eye) - _1416) < 0.0)
            {
                _1421 = -_1474;
            }
            else
            {
                _1421 = _1474;
            }
            _1418 = _1421;
            break;
        } while(false);
        float3 _1085;
        float _1086;
        if (ssr.useAux > 0.5)
        {
            float2 _1713;
            if (draw.target.z != 0.0)
            {
                _1713 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _1713 = in.input_texcoord;
            }
            float4 _1729 = auxImage.sample(auxImageSmplr, _1713);
            float _1148 = fast::clamp(_1729.w, 0.0, 1.0);
            float _1151 = precise::max(ssr.roughnessCutoff, 9.9999997473787516355514526367188e-05);
            if (_1148 >= _1151)
            {
                _1083 = _1064;
                break;
            }
            float3 _1161 = (_1729.xyz * 2.0) - float3(1.0);
            if (dot(_1161, _1161) > 9.9999999747524270787835121154785e-07)
            {
                _1085 = fast::normalize(_1161);
            }
            else
            {
                _1085 = _1418;
            }
            _1086 = fast::clamp(1.0 - (_1148 / _1151), 0.0, 1.0);
        }
        else
        {
            _1085 = _1418;
            _1086 = 1.0;
        }
        float3 _1171 = fast::normalize(_1416 - float3(ssr.eye));
        float3 _1173 = reflect(_1171, _1085);
        int _1178 = clamp(int(ssr.maxSteps + 0.5), 1, 64);
        float _1185 = precise::min(ssr.stepSize, ssr.maxDistance / float(_1178));
        float3 _1195 = _1416 + (_1085 * precise::max(_1185 * 0.25, 0.0199999995529651641845703125));
        int _1087 = 1;
        float _1088;
        float2 _1089;
        bool _1090;
        bool _1091;
        bool _1092;
        bool _1093;
        bool _1094;
        float2 _1749;
        for (;;)
        {
            bool _1198_ladder_break = false;
            do
            {
                if (!(_1087 <= 64))
                {
                    _1084 = false;
                    _1089 = float2(0.0);
                    _1088 = 0.0;
                    _1198_ladder_break = true;
                    break;
                }
                if (_1087 > _1178)
                {
                    _1084 = false;
                    _1089 = float2(0.0);
                    _1088 = 0.0;
                    _1198_ladder_break = true;
                    break;
                }
                float _1209 = float(_1087) * _1185;
                if (_1209 > ssr.maxDistance)
                {
                    _1084 = false;
                    _1089 = float2(0.0);
                    _1088 = 0.0;
                    _1198_ladder_break = true;
                    break;
                }
                float4 _1216 = float4(_1195 + (_1173 * _1209), 1.0) * _1388;
                float _1217 = _1216.w;
                if (_1217 <= 9.9999997473787516355514526367188e-06)
                {
                    _1084 = false;
                    _1089 = float2(0.0);
                    _1088 = 0.0;
                    _1198_ladder_break = true;
                    break;
                }
                float3 _1223 = _1216.xyz / float3(_1217);
                float _1226 = (_1223.x * 0.5) + 0.5;
                float _1228 = _1223.y * 0.5;
                float _1229 = 0.5 - _1228;
                float2 _1230 = float2(_1226, _1229);
                if (_1226 < 0.0)
                {
                    _1084 = true;
                }
                else
                {
                    _1084 = _1226 > 1.0;
                }
                if (_1084)
                {
                    _1090 = true;
                }
                else
                {
                    _1090 = _1229 < 0.0;
                }
                if (_1090)
                {
                    _1091 = true;
                }
                else
                {
                    _1091 = _1229 > 1.0;
                }
                if (_1091)
                {
                    _1092 = true;
                }
                else
                {
                    _1092 = _1223.z < 0.0;
                }
                if (_1092)
                {
                    _1093 = true;
                }
                else
                {
                    _1093 = _1223.z > 1.0;
                }
                if (_1093)
                {
                    _1084 = false;
                    _1089 = float2(0.0);
                    _1088 = 0.0;
                    _1198_ladder_break = true;
                    break;
                }
                if (draw.sources.y != 0.0)
                {
                    _1749 = float2(_1226, _1228 + 0.5);
                }
                else
                {
                    _1749 = _1230;
                }
                float _1748 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1749 * float2(_1111))), int2(0), _1111 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                if (_1748 >= 0.99989998340606689453125)
                {
                    break;
                }
                float _1266 = _1223.z - _1748;
                if (_1266 >= 0.0)
                {
                    _1094 = _1266 <= ssr.thickness;
                }
                else
                {
                    _1094 = false;
                }
                if (_1094)
                {
                    _1084 = true;
                    _1089 = _1230;
                    _1088 = _1209;
                    _1198_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1198_ladder_break)
            {
                break;
            }
            _1087++;
            continue;
        }
        if (!_1084)
        {
            _1083 = _1064;
            break;
        }
        float2 _1764;
        if (draw.sources.x != 0.0)
        {
            _1764 = float2(_1089.x, 1.0 - _1089.y);
        }
        else
        {
            _1764 = _1089;
        }
        float4 _1788 = image.sample(imageSmplr, _1764);
        if (!(draw.flags.y != 0.0))
        {
            float4 _1793 = _1788;
            float3 _1797 = _1793.xyz * _1793.w;
            float4 _2105 = _1793;
            _2105.x = _1797.x;
            _2105.y = _1797.y;
            _2105.z = _1797.z;
            _1788 = _2105;
        }
        float3 _1095;
        if (_1788.w > 0.0)
        {
            _1095 = _1788.xyz / float3(_1788.w);
        }
        else
        {
            _1095 = float3(0.0);
        }
        _1083 = float4(mix(_1064.xyz / float3(_1064.w), _1095, float3(fast::clamp((((fast::clamp(precise::min(precise::min(_1089.x, 1.0 - _1089.x), precise::min(_1089.y, 1.0 - _1089.y)) / precise::max(ssr.edgeFade, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * fast::clamp(1.0 - (_1088 / ssr.maxDistance), 0.0, 1.0)) * (0.039999999105930328369140625 + (0.959999978542327880859375 * powr(1.0 - fast::clamp(dot(_1085, -_1171), 0.0, 1.0), 4.0)))) * _1086) * ssr.intensity, 0.0, 1.0))) * _1064.w, _1064.w);
        break;
    } while(false);
    float2 _2090 = in.input_maskcoord;
    float4 _2091 = in.input_lightColor;
    float3 _2092 = in.input_darkColor;
    float4 _1806 = _1083;
    float _1807;
    if (draw.flags.z != 0.0)
    {
        float2 _1956;
        if (draw.sources.y != 0.0)
        {
            _1956 = float2(_2090.x, 1.0 - _2090.y);
        }
        else
        {
            _1956 = _2090;
        }
        float4 _1977 = maskImage.sample(maskImageSmplr, _1956);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1982 = _1977;
            float3 _1986 = _1982.xyz * _1982.w;
            float4 _2111 = _1982;
            _2111.x = _1986.x;
            _2111.y = _1986.y;
            _2111.z = _1986.z;
            _1977 = _2111;
        }
        bool _1890;
        if (draw.flags.z == 2.0)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw.flags.z == 4.0;
        }
        float _1891;
        if (_1890)
        {
            _1891 = dot(_1977.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1891 = _1977.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw.flags.z == 6.0;
        }
        if (_1890)
        {
            float3 _1892;
            if (_1977.w > 0.0)
            {
                _1892 = fast::clamp(_1977.xyz / float3(_1977.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1892 = float3(0.0);
            }
            float _2004;
            if (_1892.x <= 0.003130800090730190277099609375)
            {
                _2004 = 12.9200000762939453125 * _1892.x;
            }
            else
            {
                _2004 = (1.05499994754791259765625 * powr(_1892.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _2016;
            if (_1892.y <= 0.003130800090730190277099609375)
            {
                _2016 = 12.9200000762939453125 * _1892.y;
            }
            else
            {
                _2016 = (1.05499994754791259765625 * powr(_1892.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _2028;
            if (_1892.z <= 0.003130800090730190277099609375)
            {
                _2028 = 12.9200000762939453125 * _1892.z;
            }
            else
            {
                _2028 = (1.05499994754791259765625 * powr(_1892.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1891 = dot(float3(_2004, _2016, _2028), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1977.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw.flags.z == 4.0;
        }
        if (_1890)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw.flags.z == 6.0;
        }
        if (_1890)
        {
            _1891 = 1.0 - _1891;
        }
        _1807 = _1891;
    }
    else
    {
        _1807 = 1.0;
    }
    float4 _1822 = _1806;
    float3 _1837 = (_1822.xyz * _2091.xyz) + ((float3(_1822.w) - _1822.xyz) * _2092);
    float4 _2117 = _1822;
    _2117.x = _1837.x;
    _2117.y = _1837.y;
    _2117.z = _1837.z;
    float4 _1846 = _2117 * _2091.w;
    _1806 = _1846;
    float4 _1808 = (_1846 * _1807) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1809;
    if (draw.sources.w != 0.0)
    {
        _1809 = _1808.w > 0.0;
    }
    else
    {
        _1809 = false;
    }
    if (_1809)
    {
        float3 _1877 = fast::clamp(_1808.xyz / float3(_1808.w), float3(0.0), float3(1.0));
        float _2042 = _1877.x;
        float _2049;
        if (_2042 <= 0.003130800090730190277099609375)
        {
            _2049 = 12.9200000762939453125 * _2042;
        }
        else
        {
            _2049 = (1.05499994754791259765625 * powr(_2042, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _2044 = _1877.y;
        float _2061;
        if (_2044 <= 0.003130800090730190277099609375)
        {
            _2061 = 12.9200000762939453125 * _2044;
        }
        else
        {
            _2061 = (1.05499994754791259765625 * powr(_2044, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _2046 = _1877.z;
        float _2073;
        if (_2046 <= 0.003130800090730190277099609375)
        {
            _2073 = 12.9200000762939453125 * _2046;
        }
        else
        {
            _2073 = (1.05499994754791259765625 * powr(_2046, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1879 = _1808;
        float3 _1881 = float3(_2049, _2061, _2073) * _1879.w;
        float4 _2123 = _1879;
        _2123.x = _1881.x;
        _2123.y = _1881.y;
        _2123.z = _1881.z;
        _1808 = _2123;
    }
    out.entryPointParam_ssrFragment = _1808;
    return out;
}

