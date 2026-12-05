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

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct _Array_std140_vector_float_4_64
{
    float4 data[64];
};

struct Lighting2DParams_std140
{
    float lightCount;
    float2 viewport;
    float normalMap;
    char _m3_pad[12];
    packed_float3 ambient;
    float occluderCount;
    _Array_std140_vector_float_4_8 lightPlacement;
    _Array_std140_vector_float_4_8 lightColor;
    _Array_std140_vector_float_4_8 lightShape;
    float4 materialParams;
    _Array_std140_vector_float_4_8 lightFlags;
    _Array_std140_vector_float_4_64 occluders;
};

struct lighting2dFragment_out
{
    float4 entryPointParam_lighting2dFragment [[color(0)]];
};

struct lighting2dFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment lighting2dFragment_out lighting2dFragment(lighting2dFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant Lighting2DParams_std140& lighting2d [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], texture2d<float> auxImage [[texture(5)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]], sampler auxImageSmplr [[sampler(5)]])
{
    bool _1842 = false;
    bool _1756 = false;
    bool _1670 = false;
    bool _1584 = false;
    bool _1498 = false;
    bool _1412 = false;
    lighting2dFragment_out out = {};
    float2 _1026;
    if (draw.sources.x != 0.0)
    {
        _1026 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _1026 = in.input_texcoord;
    }
    float4 _1050 = image.sample(imageSmplr, _1026);
    if (!(draw.flags.y != 0.0))
    {
        float4 _1055 = _1050;
        float3 _1059 = _1055.xyz * _1055.w;
        float4 _2219 = _1055;
        _2219.x = _1059.x;
        _2219.y = _1059.y;
        _2219.z = _1059.z;
        _1050 = _2219;
    }
    float4 _1069;
    do
    {
        if (_1050.w <= 0.0)
        {
            _1069 = _1050;
            break;
        }
        int _1092 = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
        int _1097 = clamp(int(lighting2d.occluderCount + 0.5), 0, 64);
        float2 _1107 = float2(in.input_texcoord.x * lighting2d.viewport.x, in.input_texcoord.y * lighting2d.viewport.y);
        float3 _1070;
        if (lighting2d.normalMap > 0.5)
        {
            float2 _1339;
            if (draw.sources.y != 0.0)
            {
                _1339 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _1339 = in.input_texcoord;
            }
            float3 _1117 = (maskImage.sample(maskImageSmplr, _1339).xyz * 2.0) - float3(1.0);
            _1070 = fast::normalize(float3(_1117.x * lighting2d.materialParams.y, _1117.y * lighting2d.materialParams.y, precise::max(_1117.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _1070 = float3(0.0, 0.0, 1.0);
        }
        bool _1133 = lighting2d.materialParams.x > 0.5;
        float3 _1071;
        if (_1133)
        {
            float2 _1354;
            if (draw.target.z != 0.0)
            {
                _1354 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _1354 = in.input_texcoord;
            }
            _1071 = auxImage.sample(auxImageSmplr, _1354).xyz;
        }
        else
        {
            _1071 = float3(0.0);
        }
        float _1141 = precise::max(lighting2d.materialParams.z, 1.0);
        float _1144 = precise::max(lighting2d.materialParams.w, 0.0);
        int _1074 = 0;
        float3 _1072 = float3(lighting2d.ambient);
        float3 _1073 = float3(0.0);
        float3 _1075;
        float3 _1076;
        bool _1077;
        float _1078;
        float _1079;
        bool _1080;
        float _1373;
        float _1413;
        bool _1451;
        bool _1452;
        float _1499;
        bool _1537;
        bool _1538;
        float _1585;
        bool _1623;
        bool _1624;
        float _1671;
        bool _1709;
        bool _1710;
        float _1757;
        bool _1795;
        bool _1796;
        float _1843;
        bool _1881;
        bool _1882;
        for (;;)
        {
            bool _1149_ladder_break = false;
            do
            {
                if (!(_1074 < 8))
                {
                    _1149_ladder_break = true;
                    break;
                }
                if (_1074 >= _1092)
                {
                    _1149_ladder_break = true;
                    break;
                }
                if (lighting2d.lightShape.data[_1074].w < (-1.5))
                {
                    float3 _1280 = fast::normalize(float3(-lighting2d.lightShape.data[_1074].x, -lighting2d.lightShape.data[_1074].y, precise::max(lighting2d.lightPlacement.data[_1074].w, 0.00999999977648258209228515625)));
                    float _1283 = precise::max(dot(_1070, _1280), 0.0);
                    if (_1133)
                    {
                        _1077 = _1283 > 0.0;
                    }
                    else
                    {
                        _1077 = false;
                    }
                    if (_1077)
                    {
                        _1075 = _1073 + ((lighting2d.lightColor.data[_1074].xyz * _1071) * (lighting2d.lightColor.data[_1074].w * powr(precise::max(dot(_1070, fast::normalize(_1280 + float3(0.0, 0.0, 1.0))), 0.0), _1141)));
                    }
                    else
                    {
                        _1075 = _1073;
                    }
                    float3 _1311 = _1075;
                    _1075 = _1072 + (lighting2d.lightColor.data[_1074].xyz * (lighting2d.lightColor.data[_1074].w * _1283));
                    _1076 = _1311;
                }
                else
                {
                    float2 _1184 = lighting2d.lightPlacement.data[_1074].xy - _1107;
                    float _1185 = length(_1184);
                    if (_1185 >= lighting2d.lightPlacement.data[_1074].z)
                    {
                        _1075 = _1073;
                        break;
                    }
                    if (lighting2d.lightFlags.data[_1074].x > 0.5)
                    {
                        do
                        {
                            if (_1097 <= 0)
                            {
                                _1373 = 1.0;
                                break;
                            }
                            if (_1144 <= 0.0)
                            {
                                _1412 = false;
                                do
                                {
                                    int _1414 = 0;
                                    for (;;)
                                    {
                                        if (!(_1414 < 64))
                                        {
                                            break;
                                        }
                                        if (_1414 >= _1097)
                                        {
                                            break;
                                        }
                                        do
                                        {
                                            float2 _1456 = _1107 - lighting2d.lightPlacement.data[_1074].xy;
                                            float2 _1457 = lighting2d.occluders.data[_1414].zw - lighting2d.occluders.data[_1414].xy;
                                            float _1458 = _1456.x;
                                            float _1459 = _1457.y;
                                            float _1461 = _1456.y;
                                            float _1462 = _1457.x;
                                            float _1464 = (_1458 * _1459) - (_1461 * _1462);
                                            if (abs(_1464) < 9.9999997473787516355514526367188e-06)
                                            {
                                                _1451 = false;
                                                break;
                                            }
                                            float2 _1469 = lighting2d.occluders.data[_1414].xy - lighting2d.lightPlacement.data[_1074].xy;
                                            float _1470 = _1469.x;
                                            float _1472 = _1469.y;
                                            float _1475 = ((_1470 * _1459) - (_1472 * _1462)) / _1464;
                                            float _1479 = ((_1470 * _1461) - (_1472 * _1458)) / _1464;
                                            if (_1475 > 9.9999997473787516355514526367188e-05)
                                            {
                                                _1452 = _1475 < 0.99989998340606689453125;
                                            }
                                            else
                                            {
                                                _1452 = false;
                                            }
                                            if (_1452)
                                            {
                                                _1452 = _1479 >= 0.0;
                                            }
                                            else
                                            {
                                                _1452 = false;
                                            }
                                            if (_1452)
                                            {
                                                _1452 = _1479 <= 1.0;
                                            }
                                            else
                                            {
                                                _1452 = false;
                                            }
                                            _1451 = _1452;
                                            break;
                                        } while(false);
                                        if (_1451)
                                        {
                                            _1412 = true;
                                            _1413 = 0.0;
                                            break;
                                        }
                                        _1414++;
                                        continue;
                                    }
                                    if (_1412)
                                    {
                                        break;
                                    }
                                    _1412 = true;
                                    _1413 = 1.0;
                                    break;
                                } while(false);
                                _1373 = _1413;
                                break;
                            }
                            float2 _1384 = _1107 - lighting2d.lightPlacement.data[_1074].xy;
                            float _1385 = length(_1384);
                            if (_1385 < 9.9999997473787516355514526367188e-05)
                            {
                                _1373 = 1.0;
                                break;
                            }
                            float2 _1394 = float2(-_1384.y, _1384.x) * (_1144 / _1385);
                            float2 _1395 = lighting2d.lightPlacement.data[_1074].xy - _1394;
                            _1498 = false;
                            do
                            {
                                int _1500 = 0;
                                for (;;)
                                {
                                    if (!(_1500 < 64))
                                    {
                                        break;
                                    }
                                    if (_1500 >= _1097)
                                    {
                                        break;
                                    }
                                    do
                                    {
                                        float2 _1542 = _1107 - _1395;
                                        float2 _1543 = lighting2d.occluders.data[_1500].zw - lighting2d.occluders.data[_1500].xy;
                                        float _1544 = _1542.x;
                                        float _1545 = _1543.y;
                                        float _1547 = _1542.y;
                                        float _1548 = _1543.x;
                                        float _1550 = (_1544 * _1545) - (_1547 * _1548);
                                        if (abs(_1550) < 9.9999997473787516355514526367188e-06)
                                        {
                                            _1537 = false;
                                            break;
                                        }
                                        float2 _1555 = lighting2d.occluders.data[_1500].xy - _1395;
                                        float _1556 = _1555.x;
                                        float _1558 = _1555.y;
                                        float _1561 = ((_1556 * _1545) - (_1558 * _1548)) / _1550;
                                        float _1565 = ((_1556 * _1547) - (_1558 * _1544)) / _1550;
                                        if (_1561 > 9.9999997473787516355514526367188e-05)
                                        {
                                            _1538 = _1561 < 0.99989998340606689453125;
                                        }
                                        else
                                        {
                                            _1538 = false;
                                        }
                                        if (_1538)
                                        {
                                            _1538 = _1565 >= 0.0;
                                        }
                                        else
                                        {
                                            _1538 = false;
                                        }
                                        if (_1538)
                                        {
                                            _1538 = _1565 <= 1.0;
                                        }
                                        else
                                        {
                                            _1538 = false;
                                        }
                                        _1537 = _1538;
                                        break;
                                    } while(false);
                                    if (_1537)
                                    {
                                        _1498 = true;
                                        _1499 = 0.0;
                                        break;
                                    }
                                    _1500++;
                                    continue;
                                }
                                if (_1498)
                                {
                                    break;
                                }
                                _1498 = true;
                                _1499 = 1.0;
                                break;
                            } while(false);
                            float2 _1397 = _1394 * 0.5;
                            float2 _1398 = lighting2d.lightPlacement.data[_1074].xy - _1397;
                            _1584 = false;
                            do
                            {
                                int _1586 = 0;
                                for (;;)
                                {
                                    if (!(_1586 < 64))
                                    {
                                        break;
                                    }
                                    if (_1586 >= _1097)
                                    {
                                        break;
                                    }
                                    do
                                    {
                                        float2 _1628 = _1107 - _1398;
                                        float2 _1629 = lighting2d.occluders.data[_1586].zw - lighting2d.occluders.data[_1586].xy;
                                        float _1630 = _1628.x;
                                        float _1631 = _1629.y;
                                        float _1633 = _1628.y;
                                        float _1634 = _1629.x;
                                        float _1636 = (_1630 * _1631) - (_1633 * _1634);
                                        if (abs(_1636) < 9.9999997473787516355514526367188e-06)
                                        {
                                            _1623 = false;
                                            break;
                                        }
                                        float2 _1641 = lighting2d.occluders.data[_1586].xy - _1398;
                                        float _1642 = _1641.x;
                                        float _1644 = _1641.y;
                                        float _1647 = ((_1642 * _1631) - (_1644 * _1634)) / _1636;
                                        float _1651 = ((_1642 * _1633) - (_1644 * _1630)) / _1636;
                                        if (_1647 > 9.9999997473787516355514526367188e-05)
                                        {
                                            _1624 = _1647 < 0.99989998340606689453125;
                                        }
                                        else
                                        {
                                            _1624 = false;
                                        }
                                        if (_1624)
                                        {
                                            _1624 = _1651 >= 0.0;
                                        }
                                        else
                                        {
                                            _1624 = false;
                                        }
                                        if (_1624)
                                        {
                                            _1624 = _1651 <= 1.0;
                                        }
                                        else
                                        {
                                            _1624 = false;
                                        }
                                        _1623 = _1624;
                                        break;
                                    } while(false);
                                    if (_1623)
                                    {
                                        _1584 = true;
                                        _1585 = 0.0;
                                        break;
                                    }
                                    _1586++;
                                    continue;
                                }
                                if (_1584)
                                {
                                    break;
                                }
                                _1584 = true;
                                _1585 = 1.0;
                                break;
                            } while(false);
                            _1670 = false;
                            do
                            {
                                int _1672 = 0;
                                for (;;)
                                {
                                    if (!(_1672 < 64))
                                    {
                                        break;
                                    }
                                    if (_1672 >= _1097)
                                    {
                                        break;
                                    }
                                    do
                                    {
                                        float2 _1714 = _1107 - lighting2d.lightPlacement.data[_1074].xy;
                                        float2 _1715 = lighting2d.occluders.data[_1672].zw - lighting2d.occluders.data[_1672].xy;
                                        float _1716 = _1714.x;
                                        float _1717 = _1715.y;
                                        float _1719 = _1714.y;
                                        float _1720 = _1715.x;
                                        float _1722 = (_1716 * _1717) - (_1719 * _1720);
                                        if (abs(_1722) < 9.9999997473787516355514526367188e-06)
                                        {
                                            _1709 = false;
                                            break;
                                        }
                                        float2 _1727 = lighting2d.occluders.data[_1672].xy - lighting2d.lightPlacement.data[_1074].xy;
                                        float _1728 = _1727.x;
                                        float _1730 = _1727.y;
                                        float _1733 = ((_1728 * _1717) - (_1730 * _1720)) / _1722;
                                        float _1737 = ((_1728 * _1719) - (_1730 * _1716)) / _1722;
                                        if (_1733 > 9.9999997473787516355514526367188e-05)
                                        {
                                            _1710 = _1733 < 0.99989998340606689453125;
                                        }
                                        else
                                        {
                                            _1710 = false;
                                        }
                                        if (_1710)
                                        {
                                            _1710 = _1737 >= 0.0;
                                        }
                                        else
                                        {
                                            _1710 = false;
                                        }
                                        if (_1710)
                                        {
                                            _1710 = _1737 <= 1.0;
                                        }
                                        else
                                        {
                                            _1710 = false;
                                        }
                                        _1709 = _1710;
                                        break;
                                    } while(false);
                                    if (_1709)
                                    {
                                        _1670 = true;
                                        _1671 = 0.0;
                                        break;
                                    }
                                    _1672++;
                                    continue;
                                }
                                if (_1670)
                                {
                                    break;
                                }
                                _1670 = true;
                                _1671 = 1.0;
                                break;
                            } while(false);
                            float2 _1403 = lighting2d.lightPlacement.data[_1074].xy + _1397;
                            _1756 = false;
                            do
                            {
                                int _1758 = 0;
                                for (;;)
                                {
                                    if (!(_1758 < 64))
                                    {
                                        break;
                                    }
                                    if (_1758 >= _1097)
                                    {
                                        break;
                                    }
                                    do
                                    {
                                        float2 _1800 = _1107 - _1403;
                                        float2 _1801 = lighting2d.occluders.data[_1758].zw - lighting2d.occluders.data[_1758].xy;
                                        float _1802 = _1800.x;
                                        float _1803 = _1801.y;
                                        float _1805 = _1800.y;
                                        float _1806 = _1801.x;
                                        float _1808 = (_1802 * _1803) - (_1805 * _1806);
                                        if (abs(_1808) < 9.9999997473787516355514526367188e-06)
                                        {
                                            _1795 = false;
                                            break;
                                        }
                                        float2 _1813 = lighting2d.occluders.data[_1758].xy - _1403;
                                        float _1814 = _1813.x;
                                        float _1816 = _1813.y;
                                        float _1819 = ((_1814 * _1803) - (_1816 * _1806)) / _1808;
                                        float _1823 = ((_1814 * _1805) - (_1816 * _1802)) / _1808;
                                        if (_1819 > 9.9999997473787516355514526367188e-05)
                                        {
                                            _1796 = _1819 < 0.99989998340606689453125;
                                        }
                                        else
                                        {
                                            _1796 = false;
                                        }
                                        if (_1796)
                                        {
                                            _1796 = _1823 >= 0.0;
                                        }
                                        else
                                        {
                                            _1796 = false;
                                        }
                                        if (_1796)
                                        {
                                            _1796 = _1823 <= 1.0;
                                        }
                                        else
                                        {
                                            _1796 = false;
                                        }
                                        _1795 = _1796;
                                        break;
                                    } while(false);
                                    if (_1795)
                                    {
                                        _1756 = true;
                                        _1757 = 0.0;
                                        break;
                                    }
                                    _1758++;
                                    continue;
                                }
                                if (_1756)
                                {
                                    break;
                                }
                                _1756 = true;
                                _1757 = 1.0;
                                break;
                            } while(false);
                            float2 _1406 = lighting2d.lightPlacement.data[_1074].xy + _1394;
                            _1842 = false;
                            do
                            {
                                int _1844 = 0;
                                for (;;)
                                {
                                    if (!(_1844 < 64))
                                    {
                                        break;
                                    }
                                    if (_1844 >= _1097)
                                    {
                                        break;
                                    }
                                    do
                                    {
                                        float2 _1886 = _1107 - _1406;
                                        float2 _1887 = lighting2d.occluders.data[_1844].zw - lighting2d.occluders.data[_1844].xy;
                                        float _1888 = _1886.x;
                                        float _1889 = _1887.y;
                                        float _1891 = _1886.y;
                                        float _1892 = _1887.x;
                                        float _1894 = (_1888 * _1889) - (_1891 * _1892);
                                        if (abs(_1894) < 9.9999997473787516355514526367188e-06)
                                        {
                                            _1881 = false;
                                            break;
                                        }
                                        float2 _1899 = lighting2d.occluders.data[_1844].xy - _1406;
                                        float _1900 = _1899.x;
                                        float _1902 = _1899.y;
                                        float _1905 = ((_1900 * _1889) - (_1902 * _1892)) / _1894;
                                        float _1909 = ((_1900 * _1891) - (_1902 * _1888)) / _1894;
                                        if (_1905 > 9.9999997473787516355514526367188e-05)
                                        {
                                            _1882 = _1905 < 0.99989998340606689453125;
                                        }
                                        else
                                        {
                                            _1882 = false;
                                        }
                                        if (_1882)
                                        {
                                            _1882 = _1909 >= 0.0;
                                        }
                                        else
                                        {
                                            _1882 = false;
                                        }
                                        if (_1882)
                                        {
                                            _1882 = _1909 <= 1.0;
                                        }
                                        else
                                        {
                                            _1882 = false;
                                        }
                                        _1881 = _1882;
                                        break;
                                    } while(false);
                                    if (_1881)
                                    {
                                        _1842 = true;
                                        _1843 = 0.0;
                                        break;
                                    }
                                    _1844++;
                                    continue;
                                }
                                if (_1842)
                                {
                                    break;
                                }
                                _1842 = true;
                                _1843 = 1.0;
                                break;
                            } while(false);
                            _1373 = ((((_1499 + _1585) + _1671) + _1757) + _1843) * 0.20000000298023223876953125;
                            break;
                        } while(false);
                        _1078 = _1373;
                    }
                    else
                    {
                        _1078 = 1.0;
                    }
                    if (_1078 <= 0.0)
                    {
                        _1075 = _1073;
                        break;
                    }
                    float _1203 = 1.0 - (_1185 / precise::max(lighting2d.lightPlacement.data[_1074].z, 9.9999997473787516355514526367188e-05));
                    float _1206 = _1203 * (_1203 * _1078);
                    if (lighting2d.lightShape.data[_1074].w <= 1.5)
                    {
                        _1077 = _1185 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _1077 = false;
                    }
                    if (_1077)
                    {
                        float _1226 = fast::clamp((dot((_1107 - lighting2d.lightPlacement.data[_1074].xy) / float2(_1185), fast::normalize(lighting2d.lightShape.data[_1074].xy)) - lighting2d.lightShape.data[_1074].w) / precise::max(lighting2d.lightShape.data[_1074].z - lighting2d.lightShape.data[_1074].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _1079 = _1206 * ((_1226 * _1226) * (3.0 - (2.0 * _1226)));
                    }
                    else
                    {
                        _1079 = _1206;
                    }
                    float3 _1238 = fast::normalize(float3(_1184, precise::max(lighting2d.lightPlacement.data[_1074].w, 0.00999999977648258209228515625)));
                    float _1241 = precise::max(dot(_1070, _1238), 0.0);
                    float _1245 = lighting2d.lightColor.data[_1074].w * _1079;
                    if (_1133)
                    {
                        _1080 = _1241 > 0.0;
                    }
                    else
                    {
                        _1080 = false;
                    }
                    if (_1080)
                    {
                        _1075 = _1073 + ((lighting2d.lightColor.data[_1074].xyz * _1071) * (_1245 * powr(precise::max(dot(_1070, fast::normalize(_1238 + float3(0.0, 0.0, 1.0))), 0.0), _1141)));
                    }
                    else
                    {
                        _1075 = _1073;
                    }
                    float3 _1271 = _1075;
                    _1075 = _1072 + (lighting2d.lightColor.data[_1074].xyz * (_1245 * _1241));
                    _1076 = _1271;
                }
                _1072 = _1075;
                _1075 = _1076;
                break;
            } while(false);
            if (_1149_ladder_break)
            {
                break;
            }
            _1074++;
            _1073 = _1075;
            continue;
        }
        _1069 = float4((((_1050.xyz / float3(_1050.w)) * _1072) + _1073) * _1050.w, _1050.w);
        break;
    } while(false);
    float2 _2212 = in.input_maskcoord;
    float4 _2213 = in.input_lightColor;
    float3 _2214 = in.input_darkColor;
    float4 _1928 = _1069;
    float _1929;
    if (draw.flags.z != 0.0)
    {
        float2 _2078;
        if (draw.sources.y != 0.0)
        {
            _2078 = float2(_2212.x, 1.0 - _2212.y);
        }
        else
        {
            _2078 = _2212;
        }
        float4 _2099 = maskImage.sample(maskImageSmplr, _2078);
        if (!(draw.flags.w != 0.0))
        {
            float4 _2104 = _2099;
            float3 _2108 = _2104.xyz * _2104.w;
            float4 _2225 = _2104;
            _2225.x = _2108.x;
            _2225.y = _2108.y;
            _2225.z = _2108.z;
            _2099 = _2225;
        }
        bool _2012;
        if (draw.flags.z == 2.0)
        {
            _2012 = true;
        }
        else
        {
            _2012 = draw.flags.z == 4.0;
        }
        float _2013;
        if (_2012)
        {
            _2013 = dot(_2099.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _2013 = _2099.w;
        }
        if (draw.flags.z == 5.0)
        {
            _2012 = true;
        }
        else
        {
            _2012 = draw.flags.z == 6.0;
        }
        if (_2012)
        {
            float3 _2014;
            if (_2099.w > 0.0)
            {
                _2014 = fast::clamp(_2099.xyz / float3(_2099.w), float3(0.0), float3(1.0));
            }
            else
            {
                _2014 = float3(0.0);
            }
            float _2126;
            if (_2014.x <= 0.003130800090730190277099609375)
            {
                _2126 = 12.9200000762939453125 * _2014.x;
            }
            else
            {
                _2126 = (1.05499994754791259765625 * powr(_2014.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _2138;
            if (_2014.y <= 0.003130800090730190277099609375)
            {
                _2138 = 12.9200000762939453125 * _2014.y;
            }
            else
            {
                _2138 = (1.05499994754791259765625 * powr(_2014.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _2150;
            if (_2014.z <= 0.003130800090730190277099609375)
            {
                _2150 = 12.9200000762939453125 * _2014.z;
            }
            else
            {
                _2150 = (1.05499994754791259765625 * powr(_2014.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _2013 = dot(float3(_2126, _2138, _2150), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _2099.w;
        }
        if (draw.flags.z == 3.0)
        {
            _2012 = true;
        }
        else
        {
            _2012 = draw.flags.z == 4.0;
        }
        if (_2012)
        {
            _2012 = true;
        }
        else
        {
            _2012 = draw.flags.z == 6.0;
        }
        if (_2012)
        {
            _2013 = 1.0 - _2013;
        }
        _1929 = _2013;
    }
    else
    {
        _1929 = 1.0;
    }
    float4 _1944 = _1928;
    float3 _1959 = (_1944.xyz * _2213.xyz) + ((float3(_1944.w) - _1944.xyz) * _2214);
    float4 _2231 = _1944;
    _2231.x = _1959.x;
    _2231.y = _1959.y;
    _2231.z = _1959.z;
    float4 _1968 = _2231 * _2213.w;
    _1928 = _1968;
    float4 _1930 = (_1968 * _1929) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1931;
    if (draw.sources.w != 0.0)
    {
        _1931 = _1930.w > 0.0;
    }
    else
    {
        _1931 = false;
    }
    if (_1931)
    {
        float3 _1999 = fast::clamp(_1930.xyz / float3(_1930.w), float3(0.0), float3(1.0));
        float _2164 = _1999.x;
        float _2171;
        if (_2164 <= 0.003130800090730190277099609375)
        {
            _2171 = 12.9200000762939453125 * _2164;
        }
        else
        {
            _2171 = (1.05499994754791259765625 * powr(_2164, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _2166 = _1999.y;
        float _2183;
        if (_2166 <= 0.003130800090730190277099609375)
        {
            _2183 = 12.9200000762939453125 * _2166;
        }
        else
        {
            _2183 = (1.05499994754791259765625 * powr(_2166, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _2168 = _1999.z;
        float _2195;
        if (_2168 <= 0.003130800090730190277099609375)
        {
            _2195 = 12.9200000762939453125 * _2168;
        }
        else
        {
            _2195 = (1.05499994754791259765625 * powr(_2168, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _2001 = _1930;
        float3 _2003 = float3(_2171, _2183, _2195) * _2001.w;
        float4 _2237 = _2001;
        _2237.x = _2003.x;
        _2237.y = _2003.y;
        _2237.z = _2003.z;
        _1930 = _2237;
    }
    out.entryPointParam_lighting2dFragment = _1930;
    return out;
}

