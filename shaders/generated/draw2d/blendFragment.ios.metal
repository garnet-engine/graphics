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

struct BlendParams_std140
{
    float mode;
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

fragment blendFragment_out blendFragment(blendFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant BlendParams_std140& blend [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    blendFragment_out out = {};
    float2 _903;
    if (draw.sources.x != 0.0)
    {
        _903 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _903 = in.input_texcoord;
    }
    float4 _927 = image.sample(imageSmplr, _903);
    if (!(draw.flags.y != 0.0))
    {
        float4 _932 = _927;
        float3 _936 = _932.xyz * _932.w;
        float4 _2028 = _932;
        _2028.x = _936.x;
        _2028.y = _936.y;
        _2028.z = _936.z;
        _927 = _2028;
    }
    float2 _951;
    if (draw.sources.y != 0.0)
    {
        _951 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _951 = in.input_texcoord;
    }
    float4 _972 = maskImage.sample(maskImageSmplr, _951);
    if (!(draw.flags.w != 0.0))
    {
        float4 _977 = _972;
        float3 _981 = _977.xyz * _977.w;
        float4 _2034 = _977;
        _2034.x = _981.x;
        _2034.y = _981.y;
        _2034.z = _981.z;
        _972 = _2034;
    }
    float4 _991;
    do
    {
        if (blend.mode == 16.0)
        {
            _991 = precise::min(_927 + _972, float4(1.0));
            break;
        }
        float3 _992;
        if (_927.w > 0.0)
        {
            _992 = fast::clamp(_927.xyz / float3(_927.w), float3(0.0), float3(1.0));
        }
        else
        {
            _992 = float3(0.0);
        }
        float3 _993;
        if (_972.w > 0.0)
        {
            _993 = fast::clamp(_972.xyz / float3(_972.w), float3(0.0), float3(1.0));
        }
        else
        {
            _993 = float3(0.0);
        }
        float _1089;
        do
        {
            if (blend.mode == 1.0)
            {
                _1089 = _993.x * _992.x;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1089 = (_993.x + _992.x) - (_993.x * _992.x);
                break;
            }
            float _1090;
            if (blend.mode == 3.0)
            {
                if (_993.x <= 0.5)
                {
                    _1090 = (2.0 * _993.x) * _992.x;
                }
                else
                {
                    _1090 = 1.0 - ((2.0 * (1.0 - _993.x)) * (1.0 - _992.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1089 = precise::min(_993.x, _992.x);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1089 = precise::max(_993.x, _992.x);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_993.x == 0.0)
                {
                    _1090 = 0.0;
                }
                else
                {
                    if (_992.x == 1.0)
                    {
                        _1090 = 1.0;
                    }
                    else
                    {
                        _1090 = precise::min(1.0, _993.x / (1.0 - _992.x));
                    }
                }
                _1089 = _1090;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_993.x == 1.0)
                {
                    _1090 = 1.0;
                }
                else
                {
                    if (_992.x == 0.0)
                    {
                        _1090 = 0.0;
                    }
                    else
                    {
                        _1090 = 1.0 - precise::min(1.0, (1.0 - _993.x) / _992.x);
                    }
                }
                _1089 = _1090;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_992.x <= 0.5)
                {
                    _1090 = (2.0 * _993.x) * _992.x;
                }
                else
                {
                    _1090 = 1.0 - ((2.0 * (1.0 - _993.x)) * (1.0 - _992.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_993.x <= 0.25)
                {
                    _1090 = ((((16.0 * _993.x) - 12.0) * _993.x) + 4.0) * _993.x;
                }
                else
                {
                    _1090 = sqrt(_993.x);
                }
                if (_992.x <= 0.5)
                {
                    _1090 = _993.x - (((1.0 - (2.0 * _992.x)) * _993.x) * (1.0 - _993.x));
                }
                else
                {
                    _1090 = _993.x + (((2.0 * _992.x) - 1.0) * (_1090 - _993.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1089 = abs(_993.x - _992.x);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1089 = (_993.x + _992.x) - ((2.0 * _993.x) * _992.x);
                break;
            }
            _1089 = _992.x;
            break;
        } while(false);
        float _1218;
        do
        {
            if (blend.mode == 1.0)
            {
                _1218 = _993.y * _992.y;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1218 = (_993.y + _992.y) - (_993.y * _992.y);
                break;
            }
            float _1219;
            if (blend.mode == 3.0)
            {
                if (_993.y <= 0.5)
                {
                    _1219 = (2.0 * _993.y) * _992.y;
                }
                else
                {
                    _1219 = 1.0 - ((2.0 * (1.0 - _993.y)) * (1.0 - _992.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1218 = precise::min(_993.y, _992.y);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1218 = precise::max(_993.y, _992.y);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_993.y == 0.0)
                {
                    _1219 = 0.0;
                }
                else
                {
                    if (_992.y == 1.0)
                    {
                        _1219 = 1.0;
                    }
                    else
                    {
                        _1219 = precise::min(1.0, _993.y / (1.0 - _992.y));
                    }
                }
                _1218 = _1219;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_993.y == 1.0)
                {
                    _1219 = 1.0;
                }
                else
                {
                    if (_992.y == 0.0)
                    {
                        _1219 = 0.0;
                    }
                    else
                    {
                        _1219 = 1.0 - precise::min(1.0, (1.0 - _993.y) / _992.y);
                    }
                }
                _1218 = _1219;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_992.y <= 0.5)
                {
                    _1219 = (2.0 * _993.y) * _992.y;
                }
                else
                {
                    _1219 = 1.0 - ((2.0 * (1.0 - _993.y)) * (1.0 - _992.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_993.y <= 0.25)
                {
                    _1219 = ((((16.0 * _993.y) - 12.0) * _993.y) + 4.0) * _993.y;
                }
                else
                {
                    _1219 = sqrt(_993.y);
                }
                if (_992.y <= 0.5)
                {
                    _1219 = _993.y - (((1.0 - (2.0 * _992.y)) * _993.y) * (1.0 - _993.y));
                }
                else
                {
                    _1219 = _993.y + (((2.0 * _992.y) - 1.0) * (_1219 - _993.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1218 = abs(_993.y - _992.y);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1218 = (_993.y + _992.y) - ((2.0 * _993.y) * _992.y);
                break;
            }
            _1218 = _992.y;
            break;
        } while(false);
        float _1347;
        do
        {
            if (blend.mode == 1.0)
            {
                _1347 = _993.z * _992.z;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1347 = (_993.z + _992.z) - (_993.z * _992.z);
                break;
            }
            float _1348;
            if (blend.mode == 3.0)
            {
                if (_993.z <= 0.5)
                {
                    _1348 = (2.0 * _993.z) * _992.z;
                }
                else
                {
                    _1348 = 1.0 - ((2.0 * (1.0 - _993.z)) * (1.0 - _992.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1347 = precise::min(_993.z, _992.z);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1347 = precise::max(_993.z, _992.z);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_993.z == 0.0)
                {
                    _1348 = 0.0;
                }
                else
                {
                    if (_992.z == 1.0)
                    {
                        _1348 = 1.0;
                    }
                    else
                    {
                        _1348 = precise::min(1.0, _993.z / (1.0 - _992.z));
                    }
                }
                _1347 = _1348;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_993.z == 1.0)
                {
                    _1348 = 1.0;
                }
                else
                {
                    if (_992.z == 0.0)
                    {
                        _1348 = 0.0;
                    }
                    else
                    {
                        _1348 = 1.0 - precise::min(1.0, (1.0 - _993.z) / _992.z);
                    }
                }
                _1347 = _1348;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_992.z <= 0.5)
                {
                    _1348 = (2.0 * _993.z) * _992.z;
                }
                else
                {
                    _1348 = 1.0 - ((2.0 * (1.0 - _993.z)) * (1.0 - _992.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_993.z <= 0.25)
                {
                    _1348 = ((((16.0 * _993.z) - 12.0) * _993.z) + 4.0) * _993.z;
                }
                else
                {
                    _1348 = sqrt(_993.z);
                }
                if (_992.z <= 0.5)
                {
                    _1348 = _993.z - (((1.0 - (2.0 * _992.z)) * _993.z) * (1.0 - _993.z));
                }
                else
                {
                    _1348 = _993.z + (((2.0 * _992.z) - 1.0) * (_1348 - _993.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1347 = abs(_993.z - _992.z);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1347 = (_993.z + _992.z) - ((2.0 * _993.z) * _992.z);
                break;
            }
            _1347 = _992.z;
            break;
        } while(false);
        float3 _994;
        if (blend.mode == 12.0)
        {
            float _1513 = precise::max(_992.x, precise::max(_992.y, _992.z)) - precise::min(_992.x, precise::min(_992.y, _992.z));
            float3 _1485;
            if (_1513 > 0.0)
            {
                _1485 = ((_992 - float3(precise::min(_992.x, precise::min(_992.y, _992.z)))) * (precise::max(_993.x, precise::max(_993.y, _993.z)) - precise::min(_993.x, precise::min(_993.y, _993.z)))) / float3(_1513);
            }
            else
            {
                _1485 = float3(0.0);
            }
            float _1516 = dot(_993, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1523 = _1485 + float3(_1516 - dot(_1485, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1524 = _1523.x;
            float _1525 = _1523.y;
            float _1526 = _1523.z;
            float _1528 = precise::min(_1524, precise::min(_1525, _1526));
            float _1530 = precise::max(_1524, precise::max(_1525, _1526));
            float3 _1517;
            if (_1528 < 0.0)
            {
                _1517 = float3(_1516) + (((_1523 - float3(_1516)) * _1516) / float3(_1516 - _1528));
            }
            else
            {
                _1517 = _1523;
            }
            if (_1530 > 1.0)
            {
                _1517 = float3(_1516) + (((_1517 - float3(_1516)) * (1.0 - _1516)) / float3(_1530 - _1516));
            }
            _994 = _1517;
        }
        else
        {
            _994 = float3(_1089, _1218, _1347);
        }
        if (blend.mode == 13.0)
        {
            float _1598 = precise::max(_993.x, precise::max(_993.y, _993.z)) - precise::min(_993.x, precise::min(_993.y, _993.z));
            float3 _1570;
            if (_1598 > 0.0)
            {
                _1570 = ((_993 - float3(precise::min(_993.x, precise::min(_993.y, _993.z)))) * (precise::max(_992.x, precise::max(_992.y, _992.z)) - precise::min(_992.x, precise::min(_992.y, _992.z)))) / float3(_1598);
            }
            else
            {
                _1570 = float3(0.0);
            }
            float _1601 = dot(_993, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1608 = _1570 + float3(_1601 - dot(_1570, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1609 = _1608.x;
            float _1610 = _1608.y;
            float _1611 = _1608.z;
            float _1613 = precise::min(_1609, precise::min(_1610, _1611));
            float _1615 = precise::max(_1609, precise::max(_1610, _1611));
            float3 _1602;
            if (_1613 < 0.0)
            {
                _1602 = float3(_1601) + (((_1608 - float3(_1601)) * _1601) / float3(_1601 - _1613));
            }
            else
            {
                _1602 = _1608;
            }
            if (_1615 > 1.0)
            {
                _1602 = float3(_1601) + (((_1602 - float3(_1601)) * (1.0 - _1601)) / float3(_1615 - _1601));
            }
            _994 = _1602;
        }
        if (blend.mode == 14.0)
        {
            float _1647 = dot(_993, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1654 = _992 + float3(_1647 - dot(_992, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1655 = _1654.x;
            float _1656 = _1654.y;
            float _1657 = _1654.z;
            float _1659 = precise::min(_1655, precise::min(_1656, _1657));
            float _1661 = precise::max(_1655, precise::max(_1656, _1657));
            float3 _1648;
            if (_1659 < 0.0)
            {
                _1648 = float3(_1647) + (((_1654 - float3(_1647)) * _1647) / float3(_1647 - _1659));
            }
            else
            {
                _1648 = _1654;
            }
            if (_1661 > 1.0)
            {
                _1648 = float3(_1647) + (((_1648 - float3(_1647)) * (1.0 - _1647)) / float3(_1661 - _1647));
            }
            _994 = _1648;
        }
        if (blend.mode == 15.0)
        {
            float _1693 = dot(_992, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1700 = _993 + float3(_1693 - dot(_993, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1701 = _1700.x;
            float _1702 = _1700.y;
            float _1703 = _1700.z;
            float _1705 = precise::min(_1701, precise::min(_1702, _1703));
            float _1707 = precise::max(_1701, precise::max(_1702, _1703));
            float3 _1694;
            if (_1705 < 0.0)
            {
                _1694 = float3(_1693) + (((_1700 - float3(_1693)) * _1693) / float3(_1693 - _1705));
            }
            else
            {
                _1694 = _1700;
            }
            if (_1707 > 1.0)
            {
                _1694 = float3(_1693) + (((_1694 - float3(_1693)) * (1.0 - _1693)) / float3(_1707 - _1693));
            }
            _994 = _1694;
        }
        float _1072 = 1.0 - _927.w;
        _991 = float4(((_972.xyz * _1072) + (_927.xyz * (1.0 - _972.w))) + (_994 * (_927.w * _972.w)), _927.w + (_972.w * _1072));
        break;
    } while(false);
    float2 _2021 = in.input_maskcoord;
    float4 _2022 = in.input_lightColor;
    float3 _2023 = in.input_darkColor;
    float4 _1737 = _991;
    float _1738;
    if (draw.flags.z != 0.0)
    {
        float2 _1887;
        if (draw.sources.y != 0.0)
        {
            _1887 = float2(_2021.x, 1.0 - _2021.y);
        }
        else
        {
            _1887 = _2021;
        }
        float4 _1908 = maskImage.sample(maskImageSmplr, _1887);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1913 = _1908;
            float3 _1917 = _1913.xyz * _1913.w;
            float4 _2040 = _1913;
            _2040.x = _1917.x;
            _2040.y = _1917.y;
            _2040.z = _1917.z;
            _1908 = _2040;
        }
        bool _1821;
        if (draw.flags.z == 2.0)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw.flags.z == 4.0;
        }
        float _1822;
        if (_1821)
        {
            _1822 = dot(_1908.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1822 = _1908.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw.flags.z == 6.0;
        }
        if (_1821)
        {
            float3 _1823;
            if (_1908.w > 0.0)
            {
                _1823 = fast::clamp(_1908.xyz / float3(_1908.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1823 = float3(0.0);
            }
            float _1935;
            if (_1823.x <= 0.003130800090730190277099609375)
            {
                _1935 = 12.9200000762939453125 * _1823.x;
            }
            else
            {
                _1935 = (1.05499994754791259765625 * powr(_1823.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1947;
            if (_1823.y <= 0.003130800090730190277099609375)
            {
                _1947 = 12.9200000762939453125 * _1823.y;
            }
            else
            {
                _1947 = (1.05499994754791259765625 * powr(_1823.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1959;
            if (_1823.z <= 0.003130800090730190277099609375)
            {
                _1959 = 12.9200000762939453125 * _1823.z;
            }
            else
            {
                _1959 = (1.05499994754791259765625 * powr(_1823.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1822 = dot(float3(_1935, _1947, _1959), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1908.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw.flags.z == 4.0;
        }
        if (_1821)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw.flags.z == 6.0;
        }
        if (_1821)
        {
            _1822 = 1.0 - _1822;
        }
        _1738 = _1822;
    }
    else
    {
        _1738 = 1.0;
    }
    float4 _1753 = _1737;
    float3 _1768 = (_1753.xyz * _2022.xyz) + ((float3(_1753.w) - _1753.xyz) * _2023);
    float4 _2046 = _1753;
    _2046.x = _1768.x;
    _2046.y = _1768.y;
    _2046.z = _1768.z;
    float4 _1777 = _2046 * _2022.w;
    _1737 = _1777;
    float4 _1739 = (_1777 * _1738) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1740;
    if (draw.sources.w != 0.0)
    {
        _1740 = _1739.w > 0.0;
    }
    else
    {
        _1740 = false;
    }
    if (_1740)
    {
        float3 _1808 = fast::clamp(_1739.xyz / float3(_1739.w), float3(0.0), float3(1.0));
        float _1973 = _1808.x;
        float _1980;
        if (_1973 <= 0.003130800090730190277099609375)
        {
            _1980 = 12.9200000762939453125 * _1973;
        }
        else
        {
            _1980 = (1.05499994754791259765625 * powr(_1973, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1975 = _1808.y;
        float _1992;
        if (_1975 <= 0.003130800090730190277099609375)
        {
            _1992 = 12.9200000762939453125 * _1975;
        }
        else
        {
            _1992 = (1.05499994754791259765625 * powr(_1975, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1977 = _1808.z;
        float _2004;
        if (_1977 <= 0.003130800090730190277099609375)
        {
            _2004 = 12.9200000762939453125 * _1977;
        }
        else
        {
            _2004 = (1.05499994754791259765625 * powr(_1977, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1810 = _1739;
        float3 _1812 = float3(_1980, _1992, _2004) * _1810.w;
        float4 _2052 = _1810;
        _2052.x = _1812.x;
        _2052.y = _1812.y;
        _2052.z = _1812.z;
        _1739 = _2052;
    }
    out.entryPointParam_blendFragment = _1739;
    return out;
}

