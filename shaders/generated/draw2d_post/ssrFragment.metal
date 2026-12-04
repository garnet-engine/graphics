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

fragment ssrFragment_out ssrFragment(ssrFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant SSRParams_std140& ssr [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    ssrFragment_out out = {};
    float2 _967;
    if (draw.sources.x != 0.0)
    {
        _967 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _967 = in.input_texcoord;
    }
    float4 _991 = image.sample(imageSmplr, _967);
    if (!(draw.flags.y != 0.0))
    {
        float4 _996 = _991;
        float3 _1000 = _996.xyz * _996.w;
        float4 _1973 = _996;
        _1973.x = _1000.x;
        _1973.y = _1000.y;
        _1973.z = _1000.z;
        _991 = _1973;
    }
    float4 _1010;
    do
    {
        bool _1011;
        if (ssr.intensity <= 0.0)
        {
            _1011 = true;
        }
        else
        {
            _1011 = _991.w <= 0.0;
        }
        if (_1011)
        {
            _1010 = _991;
            break;
        }
        int2 _1036 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
        float2 _1261;
        if (draw.sources.y != 0.0)
        {
            _1261 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1261 = in.input_texcoord;
        }
        float _1260 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1261 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        if (_1260 >= 0.99989998340606689453125)
        {
            _1010 = _991;
            break;
        }
        float4x4 _1280 = transpose(float4x4(ssr.viewProjection.data[0], ssr.viewProjection.data[1], ssr.viewProjection.data[2], ssr.viewProjection.data[3]));
        float4x4 _1284 = transpose(float4x4(ssr.inverseViewProjection.data[0], ssr.inverseViewProjection.data[1], ssr.inverseViewProjection.data[2], ssr.inverseViewProjection.data[3]));
        float4 _1296 = float4(float2((in.input_texcoord.x * 2.0) - 1.0, 1.0 - (in.input_texcoord.y * 2.0)), _1260, 1.0) * _1284;
        float _1298 = _1296.w;
        float _1285;
        if (_1298 < 0.0)
        {
            _1285 = -1.0;
        }
        else
        {
            _1285 = 1.0;
        }
        float3 _1308 = (_1296.xyz / float3(precise::max(abs(_1298), 9.9999999747524270787835121154785e-07))) * _1285;
        float3 _1310;
        do
        {
            float2 _1319 = float2(1.0) / float2(_1036);
            float2 _1321 = float2(_1319.x, 0.0);
            float2 _1322 = in.input_texcoord - _1321;
            float2 _1395;
            if (draw.sources.y != 0.0)
            {
                _1395 = float2(_1322.x, 1.0 - _1322.y);
            }
            else
            {
                _1395 = _1322;
            }
            float _1394 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1395 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1324 = in.input_texcoord + _1321;
            float2 _1428;
            if (draw.sources.y != 0.0)
            {
                _1428 = float2(_1324.x, 1.0 - _1324.y);
            }
            else
            {
                _1428 = _1324;
            }
            float _1427 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1428 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1327 = float2(0.0, _1319.y);
            float2 _1328 = in.input_texcoord - _1327;
            float2 _1461;
            if (draw.sources.y != 0.0)
            {
                _1461 = float2(_1328.x, 1.0 - _1328.y);
            }
            else
            {
                _1461 = _1328;
            }
            float _1460 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1461 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float2 _1330 = in.input_texcoord + _1327;
            float2 _1494;
            if (draw.sources.y != 0.0)
            {
                _1494 = float2(_1330.x, 1.0 - _1330.y);
            }
            else
            {
                _1494 = _1330;
            }
            float _1493 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1494 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            float4 _1520 = float4(float2((_1322.x * 2.0) - 1.0, 1.0 - (_1322.y * 2.0)), _1394, 1.0) * _1284;
            float _1522 = _1520.w;
            float _1509;
            if (_1522 < 0.0)
            {
                _1509 = -1.0;
            }
            else
            {
                _1509 = 1.0;
            }
            float4 _1544 = float4(float2((_1324.x * 2.0) - 1.0, 1.0 - (_1324.y * 2.0)), _1427, 1.0) * _1284;
            float _1546 = _1544.w;
            float _1533;
            if (_1546 < 0.0)
            {
                _1533 = -1.0;
            }
            else
            {
                _1533 = 1.0;
            }
            float4 _1568 = float4(float2((_1328.x * 2.0) - 1.0, 1.0 - (_1328.y * 2.0)), _1460, 1.0) * _1284;
            float _1570 = _1568.w;
            float _1557;
            if (_1570 < 0.0)
            {
                _1557 = -1.0;
            }
            else
            {
                _1557 = 1.0;
            }
            float4 _1592 = float4(float2((_1330.x * 2.0) - 1.0, 1.0 - (_1330.y * 2.0)), _1493, 1.0) * _1284;
            float _1594 = _1592.w;
            float _1581;
            if (_1594 < 0.0)
            {
                _1581 = -1.0;
            }
            else
            {
                _1581 = 1.0;
            }
            float3 _1311;
            if (abs(_1427 - _1260) < abs(_1394 - _1260))
            {
                _1311 = ((_1544.xyz / float3(precise::max(abs(_1546), 9.9999999747524270787835121154785e-07))) * _1533) - _1308;
            }
            else
            {
                _1311 = _1308 - ((_1520.xyz / float3(precise::max(abs(_1522), 9.9999999747524270787835121154785e-07))) * _1509);
            }
            float3 _1312;
            if (abs(_1493 - _1260) < abs(_1460 - _1260))
            {
                _1312 = ((_1592.xyz / float3(precise::max(abs(_1594), 9.9999999747524270787835121154785e-07))) * _1581) - _1308;
            }
            else
            {
                _1312 = _1308 - ((_1568.xyz / float3(precise::max(abs(_1570), 9.9999999747524270787835121154785e-07))) * _1557);
            }
            float3 _1358 = cross(_1312, _1311);
            float _1359 = dot(_1358, _1358);
            if (_1359 <= 9.9999999600419720025001879548654e-13)
            {
                _1310 = fast::normalize(float3(ssr.eye) - _1308);
                break;
            }
            float3 _1366 = _1358 * rsqrt(_1359);
            float3 _1313;
            if (dot(_1366, float3(ssr.eye) - _1308) < 0.0)
            {
                _1313 = -_1366;
            }
            else
            {
                _1313 = _1366;
            }
            _1310 = _1313;
            break;
        } while(false);
        float3 _1068 = fast::normalize(_1308 - float3(ssr.eye));
        float3 _1069 = reflect(_1068, _1310);
        int _1074 = clamp(int(ssr.maxSteps + 0.5), 1, 64);
        float _1081 = precise::min(ssr.stepSize, ssr.maxDistance / float(_1074));
        float3 _1090 = _1308 + (_1310 * precise::max(_1081 * 0.25, 0.0199999995529651641845703125));
        int _1012 = 1;
        float2 _1013;
        float _1014;
        bool _1015;
        bool _1016;
        bool _1017;
        bool _1018;
        bool _1019;
        float2 _1623;
        for (;;)
        {
            bool _1093_ladder_break = false;
            do
            {
                if (!(_1012 <= 64))
                {
                    _1011 = false;
                    _1013 = float2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                if (_1012 > _1074)
                {
                    _1011 = false;
                    _1013 = float2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                float _1104 = float(_1012) * _1081;
                if (_1104 > ssr.maxDistance)
                {
                    _1011 = false;
                    _1013 = float2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                float4 _1111 = float4(_1090 + (_1069 * _1104), 1.0) * _1280;
                float _1112 = _1111.w;
                if (_1112 <= 9.9999997473787516355514526367188e-06)
                {
                    _1011 = false;
                    _1013 = float2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                float3 _1118 = _1111.xyz / float3(_1112);
                float _1121 = (_1118.x * 0.5) + 0.5;
                float _1123 = _1118.y * 0.5;
                float _1124 = 0.5 - _1123;
                float2 _1125 = float2(_1121, _1124);
                if (_1121 < 0.0)
                {
                    _1011 = true;
                }
                else
                {
                    _1011 = _1121 > 1.0;
                }
                if (_1011)
                {
                    _1015 = true;
                }
                else
                {
                    _1015 = _1124 < 0.0;
                }
                if (_1015)
                {
                    _1016 = true;
                }
                else
                {
                    _1016 = _1124 > 1.0;
                }
                if (_1016)
                {
                    _1017 = true;
                }
                else
                {
                    _1017 = _1118.z < 0.0;
                }
                if (_1017)
                {
                    _1018 = true;
                }
                else
                {
                    _1018 = _1118.z > 1.0;
                }
                if (_1018)
                {
                    _1011 = false;
                    _1013 = float2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                if (draw.sources.y != 0.0)
                {
                    _1623 = float2(_1121, _1123 + 0.5);
                }
                else
                {
                    _1623 = _1125;
                }
                float _1622 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1623 * float2(_1036))), int2(0), _1036 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                if (_1622 >= 0.99989998340606689453125)
                {
                    break;
                }
                float _1161 = _1118.z - _1622;
                if (_1161 >= 0.0)
                {
                    _1019 = _1161 <= ssr.thickness;
                }
                else
                {
                    _1019 = false;
                }
                if (_1019)
                {
                    _1011 = true;
                    _1013 = _1125;
                    _1014 = _1104;
                    _1093_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1093_ladder_break)
            {
                break;
            }
            _1012++;
            continue;
        }
        if (!_1011)
        {
            _1010 = _991;
            break;
        }
        float2 _1638;
        if (draw.sources.x != 0.0)
        {
            _1638 = float2(_1013.x, 1.0 - _1013.y);
        }
        else
        {
            _1638 = _1013;
        }
        float4 _1662 = image.sample(imageSmplr, _1638);
        if (!(draw.flags.y != 0.0))
        {
            float4 _1667 = _1662;
            float3 _1671 = _1667.xyz * _1667.w;
            float4 _1979 = _1667;
            _1979.x = _1671.x;
            _1979.y = _1671.y;
            _1979.z = _1671.z;
            _1662 = _1979;
        }
        float3 _1020;
        if (_1662.w > 0.0)
        {
            _1020 = _1662.xyz / float3(_1662.w);
        }
        else
        {
            _1020 = float3(0.0);
        }
        _1010 = float4(mix(_991.xyz / float3(_991.w), _1020, float3(fast::clamp(((fast::clamp(precise::min(precise::min(_1013.x, 1.0 - _1013.x), precise::min(_1013.y, 1.0 - _1013.y)) / precise::max(ssr.edgeFade, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * fast::clamp(1.0 - (_1014 / ssr.maxDistance), 0.0, 1.0)) * (0.039999999105930328369140625 + (0.959999978542327880859375 * powr(1.0 - fast::clamp(dot(_1310, -_1068), 0.0, 1.0), 4.0)))) * ssr.intensity, 0.0, 1.0))) * _991.w, _991.w);
        break;
    } while(false);
    float2 _1964 = in.input_maskcoord;
    float4 _1965 = in.input_lightColor;
    float3 _1966 = in.input_darkColor;
    float4 _1680 = _1010;
    float _1681;
    if (draw.flags.z != 0.0)
    {
        float2 _1830;
        if (draw.sources.y != 0.0)
        {
            _1830 = float2(_1964.x, 1.0 - _1964.y);
        }
        else
        {
            _1830 = _1964;
        }
        float4 _1851 = maskImage.sample(maskImageSmplr, _1830);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1856 = _1851;
            float3 _1860 = _1856.xyz * _1856.w;
            float4 _1985 = _1856;
            _1985.x = _1860.x;
            _1985.y = _1860.y;
            _1985.z = _1860.z;
            _1851 = _1985;
        }
        bool _1764;
        if (draw.flags.z == 2.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 4.0;
        }
        float _1765;
        if (_1764)
        {
            _1765 = dot(_1851.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1765 = _1851.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 6.0;
        }
        if (_1764)
        {
            float3 _1766;
            if (_1851.w > 0.0)
            {
                _1766 = fast::clamp(_1851.xyz / float3(_1851.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1766 = float3(0.0);
            }
            float _1878;
            if (_1766.x <= 0.003130800090730190277099609375)
            {
                _1878 = 12.9200000762939453125 * _1766.x;
            }
            else
            {
                _1878 = (1.05499994754791259765625 * powr(_1766.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1890;
            if (_1766.y <= 0.003130800090730190277099609375)
            {
                _1890 = 12.9200000762939453125 * _1766.y;
            }
            else
            {
                _1890 = (1.05499994754791259765625 * powr(_1766.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1902;
            if (_1766.z <= 0.003130800090730190277099609375)
            {
                _1902 = 12.9200000762939453125 * _1766.z;
            }
            else
            {
                _1902 = (1.05499994754791259765625 * powr(_1766.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1765 = dot(float3(_1878, _1890, _1902), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1851.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 4.0;
        }
        if (_1764)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 6.0;
        }
        if (_1764)
        {
            _1765 = 1.0 - _1765;
        }
        _1681 = _1765;
    }
    else
    {
        _1681 = 1.0;
    }
    float4 _1696 = _1680;
    float3 _1711 = (_1696.xyz * _1965.xyz) + ((float3(_1696.w) - _1696.xyz) * _1966);
    float4 _1991 = _1696;
    _1991.x = _1711.x;
    _1991.y = _1711.y;
    _1991.z = _1711.z;
    float4 _1720 = _1991 * _1965.w;
    _1680 = _1720;
    float4 _1682 = (_1720 * _1681) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1683;
    if (draw.sources.w != 0.0)
    {
        _1683 = _1682.w > 0.0;
    }
    else
    {
        _1683 = false;
    }
    if (_1683)
    {
        float3 _1751 = fast::clamp(_1682.xyz / float3(_1682.w), float3(0.0), float3(1.0));
        float _1916 = _1751.x;
        float _1923;
        if (_1916 <= 0.003130800090730190277099609375)
        {
            _1923 = 12.9200000762939453125 * _1916;
        }
        else
        {
            _1923 = (1.05499994754791259765625 * powr(_1916, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1918 = _1751.y;
        float _1935;
        if (_1918 <= 0.003130800090730190277099609375)
        {
            _1935 = 12.9200000762939453125 * _1918;
        }
        else
        {
            _1935 = (1.05499994754791259765625 * powr(_1918, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1920 = _1751.z;
        float _1947;
        if (_1920 <= 0.003130800090730190277099609375)
        {
            _1947 = 12.9200000762939453125 * _1920;
        }
        else
        {
            _1947 = (1.05499994754791259765625 * powr(_1920, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1753 = _1682;
        float3 _1755 = float3(_1923, _1935, _1947) * _1753.w;
        float4 _1997 = _1753;
        _1997.x = _1755.x;
        _1997.y = _1755.y;
        _1997.z = _1755.z;
        _1682 = _1997;
    }
    out.entryPointParam_ssrFragment = _1682;
    return out;
}

