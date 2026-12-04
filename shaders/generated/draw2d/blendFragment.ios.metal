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
    float2 _900;
    if (draw.sources.x != 0.0)
    {
        _900 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _900 = in.input_texcoord;
    }
    float4 _924 = image.sample(imageSmplr, _900);
    if (!(draw.flags.y != 0.0))
    {
        float4 _929 = _924;
        float3 _933 = _929.xyz * _929.w;
        float4 _2025 = _929;
        _2025.x = _933.x;
        _2025.y = _933.y;
        _2025.z = _933.z;
        _924 = _2025;
    }
    float2 _948;
    if (draw.sources.y != 0.0)
    {
        _948 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _948 = in.input_texcoord;
    }
    float4 _969 = maskImage.sample(maskImageSmplr, _948);
    if (!(draw.flags.w != 0.0))
    {
        float4 _974 = _969;
        float3 _978 = _974.xyz * _974.w;
        float4 _2031 = _974;
        _2031.x = _978.x;
        _2031.y = _978.y;
        _2031.z = _978.z;
        _969 = _2031;
    }
    float4 _988;
    do
    {
        if (blend.mode == 16.0)
        {
            _988 = precise::min(_924 + _969, float4(1.0));
            break;
        }
        float3 _989;
        if (_924.w > 0.0)
        {
            _989 = fast::clamp(_924.xyz / float3(_924.w), float3(0.0), float3(1.0));
        }
        else
        {
            _989 = float3(0.0);
        }
        float3 _990;
        if (_969.w > 0.0)
        {
            _990 = fast::clamp(_969.xyz / float3(_969.w), float3(0.0), float3(1.0));
        }
        else
        {
            _990 = float3(0.0);
        }
        float _1086;
        do
        {
            if (blend.mode == 1.0)
            {
                _1086 = _990.x * _989.x;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1086 = (_990.x + _989.x) - (_990.x * _989.x);
                break;
            }
            float _1087;
            if (blend.mode == 3.0)
            {
                if (_990.x <= 0.5)
                {
                    _1087 = (2.0 * _990.x) * _989.x;
                }
                else
                {
                    _1087 = 1.0 - ((2.0 * (1.0 - _990.x)) * (1.0 - _989.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1086 = precise::min(_990.x, _989.x);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1086 = precise::max(_990.x, _989.x);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_990.x == 0.0)
                {
                    _1087 = 0.0;
                }
                else
                {
                    if (_989.x == 1.0)
                    {
                        _1087 = 1.0;
                    }
                    else
                    {
                        _1087 = precise::min(1.0, _990.x / (1.0 - _989.x));
                    }
                }
                _1086 = _1087;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_990.x == 1.0)
                {
                    _1087 = 1.0;
                }
                else
                {
                    if (_989.x == 0.0)
                    {
                        _1087 = 0.0;
                    }
                    else
                    {
                        _1087 = 1.0 - precise::min(1.0, (1.0 - _990.x) / _989.x);
                    }
                }
                _1086 = _1087;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_989.x <= 0.5)
                {
                    _1087 = (2.0 * _990.x) * _989.x;
                }
                else
                {
                    _1087 = 1.0 - ((2.0 * (1.0 - _990.x)) * (1.0 - _989.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_990.x <= 0.25)
                {
                    _1087 = ((((16.0 * _990.x) - 12.0) * _990.x) + 4.0) * _990.x;
                }
                else
                {
                    _1087 = sqrt(_990.x);
                }
                if (_989.x <= 0.5)
                {
                    _1087 = _990.x - (((1.0 - (2.0 * _989.x)) * _990.x) * (1.0 - _990.x));
                }
                else
                {
                    _1087 = _990.x + (((2.0 * _989.x) - 1.0) * (_1087 - _990.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1086 = abs(_990.x - _989.x);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1086 = (_990.x + _989.x) - ((2.0 * _990.x) * _989.x);
                break;
            }
            _1086 = _989.x;
            break;
        } while(false);
        float _1215;
        do
        {
            if (blend.mode == 1.0)
            {
                _1215 = _990.y * _989.y;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1215 = (_990.y + _989.y) - (_990.y * _989.y);
                break;
            }
            float _1216;
            if (blend.mode == 3.0)
            {
                if (_990.y <= 0.5)
                {
                    _1216 = (2.0 * _990.y) * _989.y;
                }
                else
                {
                    _1216 = 1.0 - ((2.0 * (1.0 - _990.y)) * (1.0 - _989.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1215 = precise::min(_990.y, _989.y);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1215 = precise::max(_990.y, _989.y);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_990.y == 0.0)
                {
                    _1216 = 0.0;
                }
                else
                {
                    if (_989.y == 1.0)
                    {
                        _1216 = 1.0;
                    }
                    else
                    {
                        _1216 = precise::min(1.0, _990.y / (1.0 - _989.y));
                    }
                }
                _1215 = _1216;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_990.y == 1.0)
                {
                    _1216 = 1.0;
                }
                else
                {
                    if (_989.y == 0.0)
                    {
                        _1216 = 0.0;
                    }
                    else
                    {
                        _1216 = 1.0 - precise::min(1.0, (1.0 - _990.y) / _989.y);
                    }
                }
                _1215 = _1216;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_989.y <= 0.5)
                {
                    _1216 = (2.0 * _990.y) * _989.y;
                }
                else
                {
                    _1216 = 1.0 - ((2.0 * (1.0 - _990.y)) * (1.0 - _989.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_990.y <= 0.25)
                {
                    _1216 = ((((16.0 * _990.y) - 12.0) * _990.y) + 4.0) * _990.y;
                }
                else
                {
                    _1216 = sqrt(_990.y);
                }
                if (_989.y <= 0.5)
                {
                    _1216 = _990.y - (((1.0 - (2.0 * _989.y)) * _990.y) * (1.0 - _990.y));
                }
                else
                {
                    _1216 = _990.y + (((2.0 * _989.y) - 1.0) * (_1216 - _990.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1215 = abs(_990.y - _989.y);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1215 = (_990.y + _989.y) - ((2.0 * _990.y) * _989.y);
                break;
            }
            _1215 = _989.y;
            break;
        } while(false);
        float _1344;
        do
        {
            if (blend.mode == 1.0)
            {
                _1344 = _990.z * _989.z;
                break;
            }
            if (blend.mode == 2.0)
            {
                _1344 = (_990.z + _989.z) - (_990.z * _989.z);
                break;
            }
            float _1345;
            if (blend.mode == 3.0)
            {
                if (_990.z <= 0.5)
                {
                    _1345 = (2.0 * _990.z) * _989.z;
                }
                else
                {
                    _1345 = 1.0 - ((2.0 * (1.0 - _990.z)) * (1.0 - _989.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend.mode == 4.0)
            {
                _1344 = precise::min(_990.z, _989.z);
                break;
            }
            if (blend.mode == 5.0)
            {
                _1344 = precise::max(_990.z, _989.z);
                break;
            }
            if (blend.mode == 6.0)
            {
                if (_990.z == 0.0)
                {
                    _1345 = 0.0;
                }
                else
                {
                    if (_989.z == 1.0)
                    {
                        _1345 = 1.0;
                    }
                    else
                    {
                        _1345 = precise::min(1.0, _990.z / (1.0 - _989.z));
                    }
                }
                _1344 = _1345;
                break;
            }
            if (blend.mode == 7.0)
            {
                if (_990.z == 1.0)
                {
                    _1345 = 1.0;
                }
                else
                {
                    if (_989.z == 0.0)
                    {
                        _1345 = 0.0;
                    }
                    else
                    {
                        _1345 = 1.0 - precise::min(1.0, (1.0 - _990.z) / _989.z);
                    }
                }
                _1344 = _1345;
                break;
            }
            if (blend.mode == 8.0)
            {
                if (_989.z <= 0.5)
                {
                    _1345 = (2.0 * _990.z) * _989.z;
                }
                else
                {
                    _1345 = 1.0 - ((2.0 * (1.0 - _990.z)) * (1.0 - _989.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend.mode == 9.0)
            {
                if (_990.z <= 0.25)
                {
                    _1345 = ((((16.0 * _990.z) - 12.0) * _990.z) + 4.0) * _990.z;
                }
                else
                {
                    _1345 = sqrt(_990.z);
                }
                if (_989.z <= 0.5)
                {
                    _1345 = _990.z - (((1.0 - (2.0 * _989.z)) * _990.z) * (1.0 - _990.z));
                }
                else
                {
                    _1345 = _990.z + (((2.0 * _989.z) - 1.0) * (_1345 - _990.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend.mode == 10.0)
            {
                _1344 = abs(_990.z - _989.z);
                break;
            }
            if (blend.mode == 11.0)
            {
                _1344 = (_990.z + _989.z) - ((2.0 * _990.z) * _989.z);
                break;
            }
            _1344 = _989.z;
            break;
        } while(false);
        float3 _991;
        if (blend.mode == 12.0)
        {
            float _1510 = precise::max(_989.x, precise::max(_989.y, _989.z)) - precise::min(_989.x, precise::min(_989.y, _989.z));
            float3 _1482;
            if (_1510 > 0.0)
            {
                _1482 = ((_989 - float3(precise::min(_989.x, precise::min(_989.y, _989.z)))) * (precise::max(_990.x, precise::max(_990.y, _990.z)) - precise::min(_990.x, precise::min(_990.y, _990.z)))) / float3(_1510);
            }
            else
            {
                _1482 = float3(0.0);
            }
            float _1513 = dot(_990, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1520 = _1482 + float3(_1513 - dot(_1482, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1521 = _1520.x;
            float _1522 = _1520.y;
            float _1523 = _1520.z;
            float _1525 = precise::min(_1521, precise::min(_1522, _1523));
            float _1527 = precise::max(_1521, precise::max(_1522, _1523));
            float3 _1514;
            if (_1525 < 0.0)
            {
                _1514 = float3(_1513) + (((_1520 - float3(_1513)) * _1513) / float3(_1513 - _1525));
            }
            else
            {
                _1514 = _1520;
            }
            if (_1527 > 1.0)
            {
                _1514 = float3(_1513) + (((_1514 - float3(_1513)) * (1.0 - _1513)) / float3(_1527 - _1513));
            }
            _991 = _1514;
        }
        else
        {
            _991 = float3(_1086, _1215, _1344);
        }
        if (blend.mode == 13.0)
        {
            float _1595 = precise::max(_990.x, precise::max(_990.y, _990.z)) - precise::min(_990.x, precise::min(_990.y, _990.z));
            float3 _1567;
            if (_1595 > 0.0)
            {
                _1567 = ((_990 - float3(precise::min(_990.x, precise::min(_990.y, _990.z)))) * (precise::max(_989.x, precise::max(_989.y, _989.z)) - precise::min(_989.x, precise::min(_989.y, _989.z)))) / float3(_1595);
            }
            else
            {
                _1567 = float3(0.0);
            }
            float _1598 = dot(_990, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1605 = _1567 + float3(_1598 - dot(_1567, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1606 = _1605.x;
            float _1607 = _1605.y;
            float _1608 = _1605.z;
            float _1610 = precise::min(_1606, precise::min(_1607, _1608));
            float _1612 = precise::max(_1606, precise::max(_1607, _1608));
            float3 _1599;
            if (_1610 < 0.0)
            {
                _1599 = float3(_1598) + (((_1605 - float3(_1598)) * _1598) / float3(_1598 - _1610));
            }
            else
            {
                _1599 = _1605;
            }
            if (_1612 > 1.0)
            {
                _1599 = float3(_1598) + (((_1599 - float3(_1598)) * (1.0 - _1598)) / float3(_1612 - _1598));
            }
            _991 = _1599;
        }
        if (blend.mode == 14.0)
        {
            float _1644 = dot(_990, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1651 = _989 + float3(_1644 - dot(_989, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1652 = _1651.x;
            float _1653 = _1651.y;
            float _1654 = _1651.z;
            float _1656 = precise::min(_1652, precise::min(_1653, _1654));
            float _1658 = precise::max(_1652, precise::max(_1653, _1654));
            float3 _1645;
            if (_1656 < 0.0)
            {
                _1645 = float3(_1644) + (((_1651 - float3(_1644)) * _1644) / float3(_1644 - _1656));
            }
            else
            {
                _1645 = _1651;
            }
            if (_1658 > 1.0)
            {
                _1645 = float3(_1644) + (((_1645 - float3(_1644)) * (1.0 - _1644)) / float3(_1658 - _1644));
            }
            _991 = _1645;
        }
        if (blend.mode == 15.0)
        {
            float _1690 = dot(_989, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
            float3 _1697 = _990 + float3(_1690 - dot(_990, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
            float _1698 = _1697.x;
            float _1699 = _1697.y;
            float _1700 = _1697.z;
            float _1702 = precise::min(_1698, precise::min(_1699, _1700));
            float _1704 = precise::max(_1698, precise::max(_1699, _1700));
            float3 _1691;
            if (_1702 < 0.0)
            {
                _1691 = float3(_1690) + (((_1697 - float3(_1690)) * _1690) / float3(_1690 - _1702));
            }
            else
            {
                _1691 = _1697;
            }
            if (_1704 > 1.0)
            {
                _1691 = float3(_1690) + (((_1691 - float3(_1690)) * (1.0 - _1690)) / float3(_1704 - _1690));
            }
            _991 = _1691;
        }
        float _1069 = 1.0 - _924.w;
        _988 = float4(((_969.xyz * _1069) + (_924.xyz * (1.0 - _969.w))) + (_991 * (_924.w * _969.w)), _924.w + (_969.w * _1069));
        break;
    } while(false);
    float2 _2018 = in.input_maskcoord;
    float4 _2019 = in.input_lightColor;
    float3 _2020 = in.input_darkColor;
    float4 _1734 = _988;
    float _1735;
    if (draw.flags.z != 0.0)
    {
        float2 _1884;
        if (draw.sources.y != 0.0)
        {
            _1884 = float2(_2018.x, 1.0 - _2018.y);
        }
        else
        {
            _1884 = _2018;
        }
        float4 _1905 = maskImage.sample(maskImageSmplr, _1884);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1910 = _1905;
            float3 _1914 = _1910.xyz * _1910.w;
            float4 _2037 = _1910;
            _2037.x = _1914.x;
            _2037.y = _1914.y;
            _2037.z = _1914.z;
            _1905 = _2037;
        }
        bool _1818;
        if (draw.flags.z == 2.0)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw.flags.z == 4.0;
        }
        float _1819;
        if (_1818)
        {
            _1819 = dot(_1905.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1819 = _1905.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw.flags.z == 6.0;
        }
        if (_1818)
        {
            float3 _1820;
            if (_1905.w > 0.0)
            {
                _1820 = fast::clamp(_1905.xyz / float3(_1905.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1820 = float3(0.0);
            }
            float _1932;
            if (_1820.x <= 0.003130800090730190277099609375)
            {
                _1932 = 12.9200000762939453125 * _1820.x;
            }
            else
            {
                _1932 = (1.05499994754791259765625 * powr(_1820.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1944;
            if (_1820.y <= 0.003130800090730190277099609375)
            {
                _1944 = 12.9200000762939453125 * _1820.y;
            }
            else
            {
                _1944 = (1.05499994754791259765625 * powr(_1820.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1956;
            if (_1820.z <= 0.003130800090730190277099609375)
            {
                _1956 = 12.9200000762939453125 * _1820.z;
            }
            else
            {
                _1956 = (1.05499994754791259765625 * powr(_1820.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1819 = dot(float3(_1932, _1944, _1956), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1905.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw.flags.z == 4.0;
        }
        if (_1818)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw.flags.z == 6.0;
        }
        if (_1818)
        {
            _1819 = 1.0 - _1819;
        }
        _1735 = _1819;
    }
    else
    {
        _1735 = 1.0;
    }
    float4 _1750 = _1734;
    float3 _1765 = (_1750.xyz * _2019.xyz) + ((float3(_1750.w) - _1750.xyz) * _2020);
    float4 _2043 = _1750;
    _2043.x = _1765.x;
    _2043.y = _1765.y;
    _2043.z = _1765.z;
    float4 _1774 = _2043 * _2019.w;
    _1734 = _1774;
    float4 _1736 = (_1774 * _1735) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1737;
    if (draw.sources.w != 0.0)
    {
        _1737 = _1736.w > 0.0;
    }
    else
    {
        _1737 = false;
    }
    if (_1737)
    {
        float3 _1805 = fast::clamp(_1736.xyz / float3(_1736.w), float3(0.0), float3(1.0));
        float _1970 = _1805.x;
        float _1977;
        if (_1970 <= 0.003130800090730190277099609375)
        {
            _1977 = 12.9200000762939453125 * _1970;
        }
        else
        {
            _1977 = (1.05499994754791259765625 * powr(_1970, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1972 = _1805.y;
        float _1989;
        if (_1972 <= 0.003130800090730190277099609375)
        {
            _1989 = 12.9200000762939453125 * _1972;
        }
        else
        {
            _1989 = (1.05499994754791259765625 * powr(_1972, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1974 = _1805.z;
        float _2001;
        if (_1974 <= 0.003130800090730190277099609375)
        {
            _2001 = 12.9200000762939453125 * _1974;
        }
        else
        {
            _2001 = (1.05499994754791259765625 * powr(_1974, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1807 = _1736;
        float3 _1809 = float3(_1977, _1989, _2001) * _1807.w;
        float4 _2049 = _1807;
        _2049.x = _1809.x;
        _2049.y = _1809.y;
        _2049.z = _1809.z;
        _1736 = _2049;
    }
    out.entryPointParam_blendFragment = _1736;
    return out;
}

