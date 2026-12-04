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

struct blendFragment_out
{
    float4 entryPointParam_blendFragment [[color(0)]];
};

struct blendFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment blendFragment_out blendFragment(blendFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    blendFragment_out out = {};
    float2 _912;
    if (draw.sources.x != 0.0)
    {
        _912 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _912 = in.input_texcoord;
    }
    float4 _936 = image.sample(imageSmplr, _912);
    if (!(draw.flags.y != 0.0))
    {
        float4 _941 = _936;
        float3 _945 = _941.xyz * _941.w;
        float4 _2043 = _941;
        _2043.x = _945.x;
        _2043.y = _945.y;
        _2043.z = _945.z;
        _936 = _2043;
    }
    float2 _960;
    if (draw.sources.y != 0.0)
    {
        _960 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _960 = in.input_texcoord;
    }
    float4 _981 = maskImage.sample(maskImageSmplr, _960);
    if (!(draw.flags.w != 0.0))
    {
        float4 _986 = _981;
        float3 _990 = _986.xyz * _986.w;
        float4 _2049 = _986;
        _2049.x = _990.x;
        _2049.y = _990.y;
        _2049.z = _990.z;
        _981 = _2049;
    }
    float4 _1006;
    do
    {
        if (draw.g.data[29].y == 16.0)
        {
            _1006 = precise::min(_936 + _981, float4(1.0));
            break;
        }
        float3 _1007;
        if (_936.w > 0.0)
        {
            _1007 = fast::clamp(_936.xyz / float3(_936.w), float3(0.0), float3(1.0));
        }
        else
        {
            _1007 = float3(0.0);
        }
        float3 _1008;
        if (_981.w > 0.0)
        {
            _1008 = fast::clamp(_981.xyz / float3(_981.w), float3(0.0), float3(1.0));
        }
        else
        {
            _1008 = float3(0.0);
        }
        float _1104;
        do
        {
            if (draw.g.data[29].y == 1.0)
            {
                _1104 = _1008.x * _1007.x;
                break;
            }
            if (draw.g.data[29].y == 2.0)
            {
                _1104 = (_1008.x + _1007.x) - (_1008.x * _1007.x);
                break;
            }
            float _1105;
            if (draw.g.data[29].y == 3.0)
            {
                if (_1008.x <= 0.5)
                {
                    _1105 = (2.0 * _1008.x) * _1007.x;
                }
                else
                {
                    _1105 = 1.0 - ((2.0 * (1.0 - _1008.x)) * (1.0 - _1007.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw.g.data[29].y == 4.0)
            {
                _1104 = precise::min(_1008.x, _1007.x);
                break;
            }
            if (draw.g.data[29].y == 5.0)
            {
                _1104 = precise::max(_1008.x, _1007.x);
                break;
            }
            if (draw.g.data[29].y == 6.0)
            {
                if (_1008.x == 0.0)
                {
                    _1105 = 0.0;
                }
                else
                {
                    if (_1007.x == 1.0)
                    {
                        _1105 = 1.0;
                    }
                    else
                    {
                        _1105 = precise::min(1.0, _1008.x / (1.0 - _1007.x));
                    }
                }
                _1104 = _1105;
                break;
            }
            if (draw.g.data[29].y == 7.0)
            {
                if (_1008.x == 1.0)
                {
                    _1105 = 1.0;
                }
                else
                {
                    if (_1007.x == 0.0)
                    {
                        _1105 = 0.0;
                    }
                    else
                    {
                        _1105 = 1.0 - precise::min(1.0, (1.0 - _1008.x) / _1007.x);
                    }
                }
                _1104 = _1105;
                break;
            }
            if (draw.g.data[29].y == 8.0)
            {
                if (_1007.x <= 0.5)
                {
                    _1105 = (2.0 * _1008.x) * _1007.x;
                }
                else
                {
                    _1105 = 1.0 - ((2.0 * (1.0 - _1008.x)) * (1.0 - _1007.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw.g.data[29].y == 9.0)
            {
                if (_1008.x <= 0.25)
                {
                    _1105 = ((((16.0 * _1008.x) - 12.0) * _1008.x) + 4.0) * _1008.x;
                }
                else
                {
                    _1105 = sqrt(_1008.x);
                }
                if (_1007.x <= 0.5)
                {
                    _1105 = _1008.x - (((1.0 - (2.0 * _1007.x)) * _1008.x) * (1.0 - _1008.x));
                }
                else
                {
                    _1105 = _1008.x + (((2.0 * _1007.x) - 1.0) * (_1105 - _1008.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw.g.data[29].y == 10.0)
            {
                _1104 = abs(_1008.x - _1007.x);
                break;
            }
            if (draw.g.data[29].y == 11.0)
            {
                _1104 = (_1008.x + _1007.x) - ((2.0 * _1008.x) * _1007.x);
                break;
            }
            _1104 = _1007.x;
            break;
        } while(false);
        float _1233;
        do
        {
            if (draw.g.data[29].y == 1.0)
            {
                _1233 = _1008.y * _1007.y;
                break;
            }
            if (draw.g.data[29].y == 2.0)
            {
                _1233 = (_1008.y + _1007.y) - (_1008.y * _1007.y);
                break;
            }
            float _1234;
            if (draw.g.data[29].y == 3.0)
            {
                if (_1008.y <= 0.5)
                {
                    _1234 = (2.0 * _1008.y) * _1007.y;
                }
                else
                {
                    _1234 = 1.0 - ((2.0 * (1.0 - _1008.y)) * (1.0 - _1007.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw.g.data[29].y == 4.0)
            {
                _1233 = precise::min(_1008.y, _1007.y);
                break;
            }
            if (draw.g.data[29].y == 5.0)
            {
                _1233 = precise::max(_1008.y, _1007.y);
                break;
            }
            if (draw.g.data[29].y == 6.0)
            {
                if (_1008.y == 0.0)
                {
                    _1234 = 0.0;
                }
                else
                {
                    if (_1007.y == 1.0)
                    {
                        _1234 = 1.0;
                    }
                    else
                    {
                        _1234 = precise::min(1.0, _1008.y / (1.0 - _1007.y));
                    }
                }
                _1233 = _1234;
                break;
            }
            if (draw.g.data[29].y == 7.0)
            {
                if (_1008.y == 1.0)
                {
                    _1234 = 1.0;
                }
                else
                {
                    if (_1007.y == 0.0)
                    {
                        _1234 = 0.0;
                    }
                    else
                    {
                        _1234 = 1.0 - precise::min(1.0, (1.0 - _1008.y) / _1007.y);
                    }
                }
                _1233 = _1234;
                break;
            }
            if (draw.g.data[29].y == 8.0)
            {
                if (_1007.y <= 0.5)
                {
                    _1234 = (2.0 * _1008.y) * _1007.y;
                }
                else
                {
                    _1234 = 1.0 - ((2.0 * (1.0 - _1008.y)) * (1.0 - _1007.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw.g.data[29].y == 9.0)
            {
                if (_1008.y <= 0.25)
                {
                    _1234 = ((((16.0 * _1008.y) - 12.0) * _1008.y) + 4.0) * _1008.y;
                }
                else
                {
                    _1234 = sqrt(_1008.y);
                }
                if (_1007.y <= 0.5)
                {
                    _1234 = _1008.y - (((1.0 - (2.0 * _1007.y)) * _1008.y) * (1.0 - _1008.y));
                }
                else
                {
                    _1234 = _1008.y + (((2.0 * _1007.y) - 1.0) * (_1234 - _1008.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw.g.data[29].y == 10.0)
            {
                _1233 = abs(_1008.y - _1007.y);
                break;
            }
            if (draw.g.data[29].y == 11.0)
            {
                _1233 = (_1008.y + _1007.y) - ((2.0 * _1008.y) * _1007.y);
                break;
            }
            _1233 = _1007.y;
            break;
        } while(false);
        float _1362;
        do
        {
            if (draw.g.data[29].y == 1.0)
            {
                _1362 = _1008.z * _1007.z;
                break;
            }
            if (draw.g.data[29].y == 2.0)
            {
                _1362 = (_1008.z + _1007.z) - (_1008.z * _1007.z);
                break;
            }
            float _1363;
            if (draw.g.data[29].y == 3.0)
            {
                if (_1008.z <= 0.5)
                {
                    _1363 = (2.0 * _1008.z) * _1007.z;
                }
                else
                {
                    _1363 = 1.0 - ((2.0 * (1.0 - _1008.z)) * (1.0 - _1007.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw.g.data[29].y == 4.0)
            {
                _1362 = precise::min(_1008.z, _1007.z);
                break;
            }
            if (draw.g.data[29].y == 5.0)
            {
                _1362 = precise::max(_1008.z, _1007.z);
                break;
            }
            if (draw.g.data[29].y == 6.0)
            {
                if (_1008.z == 0.0)
                {
                    _1363 = 0.0;
                }
                else
                {
                    if (_1007.z == 1.0)
                    {
                        _1363 = 1.0;
                    }
                    else
                    {
                        _1363 = precise::min(1.0, _1008.z / (1.0 - _1007.z));
                    }
                }
                _1362 = _1363;
                break;
            }
            if (draw.g.data[29].y == 7.0)
            {
                if (_1008.z == 1.0)
                {
                    _1363 = 1.0;
                }
                else
                {
                    if (_1007.z == 0.0)
                    {
                        _1363 = 0.0;
                    }
                    else
                    {
                        _1363 = 1.0 - precise::min(1.0, (1.0 - _1008.z) / _1007.z);
                    }
                }
                _1362 = _1363;
                break;
            }
            if (draw.g.data[29].y == 8.0)
            {
                if (_1007.z <= 0.5)
                {
                    _1363 = (2.0 * _1008.z) * _1007.z;
                }
                else
                {
                    _1363 = 1.0 - ((2.0 * (1.0 - _1008.z)) * (1.0 - _1007.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw.g.data[29].y == 9.0)
            {
                if (_1008.z <= 0.25)
                {
                    _1363 = ((((16.0 * _1008.z) - 12.0) * _1008.z) + 4.0) * _1008.z;
                }
                else
                {
                    _1363 = sqrt(_1008.z);
                }
                if (_1007.z <= 0.5)
                {
                    _1363 = _1008.z - (((1.0 - (2.0 * _1007.z)) * _1008.z) * (1.0 - _1008.z));
                }
                else
                {
                    _1363 = _1008.z + (((2.0 * _1007.z) - 1.0) * (_1363 - _1008.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw.g.data[29].y == 10.0)
            {
                _1362 = abs(_1008.z - _1007.z);
                break;
            }
            if (draw.g.data[29].y == 11.0)
            {
                _1362 = (_1008.z + _1007.z) - ((2.0 * _1008.z) * _1007.z);
                break;
            }
            _1362 = _1007.z;
            break;
        } while(false);
        float3 _1009;
        if (draw.g.data[29].y == 12.0)
        {
            float _1528 = precise::max(_1007.x, precise::max(_1007.y, _1007.z)) - precise::min(_1007.x, precise::min(_1007.y, _1007.z));
            float3 _1500;
            if (_1528 > 0.0)
            {
                _1500 = ((_1007 - float3(precise::min(_1007.x, precise::min(_1007.y, _1007.z)))) * (precise::max(_1008.x, precise::max(_1008.y, _1008.z)) - precise::min(_1008.x, precise::min(_1008.y, _1008.z)))) / float3(_1528);
            }
            else
            {
                _1500 = float3(0.0);
            }
            float _1531 = dot(_1008, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1538 = _1500 + float3(_1531 - dot(_1500, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1539 = _1538.x;
            float _1540 = _1538.y;
            float _1541 = _1538.z;
            float _1543 = precise::min(_1539, precise::min(_1540, _1541));
            float _1545 = precise::max(_1539, precise::max(_1540, _1541));
            float3 _1532;
            if (_1543 < 0.0)
            {
                _1532 = float3(_1531) + (((_1538 - float3(_1531)) * _1531) / float3(_1531 - _1543));
            }
            else
            {
                _1532 = _1538;
            }
            if (_1545 > 1.0)
            {
                _1532 = float3(_1531) + (((_1532 - float3(_1531)) * (1.0 - _1531)) / float3(_1545 - _1531));
            }
            _1009 = _1532;
        }
        else
        {
            _1009 = float3(_1104, _1233, _1362);
        }
        if (draw.g.data[29].y == 13.0)
        {
            float _1613 = precise::max(_1008.x, precise::max(_1008.y, _1008.z)) - precise::min(_1008.x, precise::min(_1008.y, _1008.z));
            float3 _1585;
            if (_1613 > 0.0)
            {
                _1585 = ((_1008 - float3(precise::min(_1008.x, precise::min(_1008.y, _1008.z)))) * (precise::max(_1007.x, precise::max(_1007.y, _1007.z)) - precise::min(_1007.x, precise::min(_1007.y, _1007.z)))) / float3(_1613);
            }
            else
            {
                _1585 = float3(0.0);
            }
            float _1616 = dot(_1008, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1623 = _1585 + float3(_1616 - dot(_1585, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1624 = _1623.x;
            float _1625 = _1623.y;
            float _1626 = _1623.z;
            float _1628 = precise::min(_1624, precise::min(_1625, _1626));
            float _1630 = precise::max(_1624, precise::max(_1625, _1626));
            float3 _1617;
            if (_1628 < 0.0)
            {
                _1617 = float3(_1616) + (((_1623 - float3(_1616)) * _1616) / float3(_1616 - _1628));
            }
            else
            {
                _1617 = _1623;
            }
            if (_1630 > 1.0)
            {
                _1617 = float3(_1616) + (((_1617 - float3(_1616)) * (1.0 - _1616)) / float3(_1630 - _1616));
            }
            _1009 = _1617;
        }
        if (draw.g.data[29].y == 14.0)
        {
            float _1662 = dot(_1008, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1669 = _1007 + float3(_1662 - dot(_1007, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1670 = _1669.x;
            float _1671 = _1669.y;
            float _1672 = _1669.z;
            float _1674 = precise::min(_1670, precise::min(_1671, _1672));
            float _1676 = precise::max(_1670, precise::max(_1671, _1672));
            float3 _1663;
            if (_1674 < 0.0)
            {
                _1663 = float3(_1662) + (((_1669 - float3(_1662)) * _1662) / float3(_1662 - _1674));
            }
            else
            {
                _1663 = _1669;
            }
            if (_1676 > 1.0)
            {
                _1663 = float3(_1662) + (((_1663 - float3(_1662)) * (1.0 - _1662)) / float3(_1676 - _1662));
            }
            _1009 = _1663;
        }
        if (draw.g.data[29].y == 15.0)
        {
            float _1708 = dot(_1007, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1715 = _1008 + float3(_1708 - dot(_1008, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1716 = _1715.x;
            float _1717 = _1715.y;
            float _1718 = _1715.z;
            float _1720 = precise::min(_1716, precise::min(_1717, _1718));
            float _1722 = precise::max(_1716, precise::max(_1717, _1718));
            float3 _1709;
            if (_1720 < 0.0)
            {
                _1709 = float3(_1708) + (((_1715 - float3(_1708)) * _1708) / float3(_1708 - _1720));
            }
            else
            {
                _1709 = _1715;
            }
            if (_1722 > 1.0)
            {
                _1709 = float3(_1708) + (((_1709 - float3(_1708)) * (1.0 - _1708)) / float3(_1722 - _1708));
            }
            _1009 = _1709;
        }
        float _1087 = 1.0 - _936.w;
        _1006 = float4(((_981.xyz * _1087) + (_936.xyz * (1.0 - _981.w))) + (_1009 * (_936.w * _981.w)), _936.w + (_981.w * _1087));
        break;
    } while(false);
    float2 _2036 = in.input_maskcoord;
    float4 _2037 = in.input_lightColor;
    float3 _2038 = in.input_darkColor;
    float4 _1752 = _1006;
    float _1753;
    if (draw.flags.z != 0.0)
    {
        float2 _1902;
        if (draw.sources.y != 0.0)
        {
            _1902 = float2(_2036.x, 1.0 - _2036.y);
        }
        else
        {
            _1902 = _2036;
        }
        float4 _1923 = maskImage.sample(maskImageSmplr, _1902);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1928 = _1923;
            float3 _1932 = _1928.xyz * _1928.w;
            float4 _2055 = _1928;
            _2055.x = _1932.x;
            _2055.y = _1932.y;
            _2055.z = _1932.z;
            _1923 = _2055;
        }
        bool _1836;
        if (draw.flags.z == 2.0)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw.flags.z == 4.0;
        }
        float _1837;
        if (_1836)
        {
            _1837 = dot(_1923.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1837 = _1923.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw.flags.z == 6.0;
        }
        if (_1836)
        {
            float3 _1838;
            if (_1923.w > 0.0)
            {
                _1838 = fast::clamp(_1923.xyz / float3(_1923.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1838 = float3(0.0);
            }
            float _1950;
            if (_1838.x <= 0.003130800090730190277099609375)
            {
                _1950 = 12.9200000762939453125 * _1838.x;
            }
            else
            {
                _1950 = (1.05499994754791259765625 * powr(_1838.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1962;
            if (_1838.y <= 0.003130800090730190277099609375)
            {
                _1962 = 12.9200000762939453125 * _1838.y;
            }
            else
            {
                _1962 = (1.05499994754791259765625 * powr(_1838.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1974;
            if (_1838.z <= 0.003130800090730190277099609375)
            {
                _1974 = 12.9200000762939453125 * _1838.z;
            }
            else
            {
                _1974 = (1.05499994754791259765625 * powr(_1838.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1837 = dot(float3(_1950, _1962, _1974), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1923.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw.flags.z == 4.0;
        }
        if (_1836)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw.flags.z == 6.0;
        }
        if (_1836)
        {
            _1837 = 1.0 - _1837;
        }
        _1753 = _1837;
    }
    else
    {
        _1753 = 1.0;
    }
    float4 _1768 = _1752;
    float3 _1783 = (_1768.xyz * _2037.xyz) + ((float3(_1768.w) - _1768.xyz) * _2038);
    float4 _2061 = _1768;
    _2061.x = _1783.x;
    _2061.y = _1783.y;
    _2061.z = _1783.z;
    float4 _1792 = _2061 * _2037.w;
    _1752 = _1792;
    float4 _1754 = (_1792 * _1753) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1755;
    if (draw.sources.w != 0.0)
    {
        _1755 = _1754.w > 0.0;
    }
    else
    {
        _1755 = false;
    }
    if (_1755)
    {
        float3 _1823 = fast::clamp(_1754.xyz / float3(_1754.w), float3(0.0), float3(1.0));
        float _1988 = _1823.x;
        float _1995;
        if (_1988 <= 0.003130800090730190277099609375)
        {
            _1995 = 12.9200000762939453125 * _1988;
        }
        else
        {
            _1995 = (1.05499994754791259765625 * powr(_1988, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1990 = _1823.y;
        float _2007;
        if (_1990 <= 0.003130800090730190277099609375)
        {
            _2007 = 12.9200000762939453125 * _1990;
        }
        else
        {
            _2007 = (1.05499994754791259765625 * powr(_1990, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1992 = _1823.z;
        float _2019;
        if (_1992 <= 0.003130800090730190277099609375)
        {
            _2019 = 12.9200000762939453125 * _1992;
        }
        else
        {
            _2019 = (1.05499994754791259765625 * powr(_1992, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1825 = _1754;
        float3 _1827 = float3(_1995, _2007, _2019) * _1825.w;
        float4 _2067 = _1825;
        _2067.x = _1827.x;
        _2067.y = _1827.y;
        _2067.z = _1827.z;
        _1754 = _2067;
    }
    out.entryPointParam_blendFragment = _1754;
    return out;
}

