cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer BlendParams_std140 : register(b4, space0)
{
    float blend_mode : packoffset(c0);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_blendFragment;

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
    float4 entryPointParam_blendFragment : SV_Target0;
};

void frag_main()
{
    float2 _900;
    if (draw_sources.x != 0.0f)
    {
        _900 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _900 = input_texcoord;
    }
    float4 _924 = image.Sample(_image_sampler, _900);
    if (!(draw_flags.y != 0.0f))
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
    if (draw_sources.y != 0.0f)
    {
        _948 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _948 = input_texcoord;
    }
    float4 _969 = maskImage.Sample(_maskImage_sampler, _948);
    if (!(draw_flags.w != 0.0f))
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
        if (blend_mode == 16.0f)
        {
            _988 = min(_924 + _969, 1.0f.xxxx);
            break;
        }
        float3 _989;
        if (_924.w > 0.0f)
        {
            _989 = clamp(_924.xyz / _924.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _989 = 0.0f.xxx;
        }
        float3 _990;
        if (_969.w > 0.0f)
        {
            _990 = clamp(_969.xyz / _969.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _990 = 0.0f.xxx;
        }
        float _1086;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1086 = _990.x * _989.x;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1086 = (_990.x + _989.x) - (_990.x * _989.x);
                break;
            }
            float _1087;
            if (blend_mode == 3.0f)
            {
                if (_990.x <= 0.5f)
                {
                    _1087 = (2.0f * _990.x) * _989.x;
                }
                else
                {
                    _1087 = 1.0f - ((2.0f * (1.0f - _990.x)) * (1.0f - _989.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1086 = min(_990.x, _989.x);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1086 = max(_990.x, _989.x);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_990.x == 0.0f)
                {
                    _1087 = 0.0f;
                }
                else
                {
                    if (_989.x == 1.0f)
                    {
                        _1087 = 1.0f;
                    }
                    else
                    {
                        _1087 = min(1.0f, _990.x / (1.0f - _989.x));
                    }
                }
                _1086 = _1087;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_990.x == 1.0f)
                {
                    _1087 = 1.0f;
                }
                else
                {
                    if (_989.x == 0.0f)
                    {
                        _1087 = 0.0f;
                    }
                    else
                    {
                        _1087 = 1.0f - min(1.0f, (1.0f - _990.x) / _989.x);
                    }
                }
                _1086 = _1087;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_989.x <= 0.5f)
                {
                    _1087 = (2.0f * _990.x) * _989.x;
                }
                else
                {
                    _1087 = 1.0f - ((2.0f * (1.0f - _990.x)) * (1.0f - _989.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_990.x <= 0.25f)
                {
                    _1087 = ((((16.0f * _990.x) - 12.0f) * _990.x) + 4.0f) * _990.x;
                }
                else
                {
                    _1087 = sqrt(_990.x);
                }
                if (_989.x <= 0.5f)
                {
                    _1087 = _990.x - (((1.0f - (2.0f * _989.x)) * _990.x) * (1.0f - _990.x));
                }
                else
                {
                    _1087 = _990.x + (((2.0f * _989.x) - 1.0f) * (_1087 - _990.x));
                }
                _1086 = _1087;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1086 = abs(_990.x - _989.x);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1086 = (_990.x + _989.x) - ((2.0f * _990.x) * _989.x);
                break;
            }
            _1086 = _989.x;
            break;
        } while(false);
        float _1215;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1215 = _990.y * _989.y;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1215 = (_990.y + _989.y) - (_990.y * _989.y);
                break;
            }
            float _1216;
            if (blend_mode == 3.0f)
            {
                if (_990.y <= 0.5f)
                {
                    _1216 = (2.0f * _990.y) * _989.y;
                }
                else
                {
                    _1216 = 1.0f - ((2.0f * (1.0f - _990.y)) * (1.0f - _989.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1215 = min(_990.y, _989.y);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1215 = max(_990.y, _989.y);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_990.y == 0.0f)
                {
                    _1216 = 0.0f;
                }
                else
                {
                    if (_989.y == 1.0f)
                    {
                        _1216 = 1.0f;
                    }
                    else
                    {
                        _1216 = min(1.0f, _990.y / (1.0f - _989.y));
                    }
                }
                _1215 = _1216;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_990.y == 1.0f)
                {
                    _1216 = 1.0f;
                }
                else
                {
                    if (_989.y == 0.0f)
                    {
                        _1216 = 0.0f;
                    }
                    else
                    {
                        _1216 = 1.0f - min(1.0f, (1.0f - _990.y) / _989.y);
                    }
                }
                _1215 = _1216;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_989.y <= 0.5f)
                {
                    _1216 = (2.0f * _990.y) * _989.y;
                }
                else
                {
                    _1216 = 1.0f - ((2.0f * (1.0f - _990.y)) * (1.0f - _989.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_990.y <= 0.25f)
                {
                    _1216 = ((((16.0f * _990.y) - 12.0f) * _990.y) + 4.0f) * _990.y;
                }
                else
                {
                    _1216 = sqrt(_990.y);
                }
                if (_989.y <= 0.5f)
                {
                    _1216 = _990.y - (((1.0f - (2.0f * _989.y)) * _990.y) * (1.0f - _990.y));
                }
                else
                {
                    _1216 = _990.y + (((2.0f * _989.y) - 1.0f) * (_1216 - _990.y));
                }
                _1215 = _1216;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1215 = abs(_990.y - _989.y);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1215 = (_990.y + _989.y) - ((2.0f * _990.y) * _989.y);
                break;
            }
            _1215 = _989.y;
            break;
        } while(false);
        float _1344;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1344 = _990.z * _989.z;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1344 = (_990.z + _989.z) - (_990.z * _989.z);
                break;
            }
            float _1345;
            if (blend_mode == 3.0f)
            {
                if (_990.z <= 0.5f)
                {
                    _1345 = (2.0f * _990.z) * _989.z;
                }
                else
                {
                    _1345 = 1.0f - ((2.0f * (1.0f - _990.z)) * (1.0f - _989.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1344 = min(_990.z, _989.z);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1344 = max(_990.z, _989.z);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_990.z == 0.0f)
                {
                    _1345 = 0.0f;
                }
                else
                {
                    if (_989.z == 1.0f)
                    {
                        _1345 = 1.0f;
                    }
                    else
                    {
                        _1345 = min(1.0f, _990.z / (1.0f - _989.z));
                    }
                }
                _1344 = _1345;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_990.z == 1.0f)
                {
                    _1345 = 1.0f;
                }
                else
                {
                    if (_989.z == 0.0f)
                    {
                        _1345 = 0.0f;
                    }
                    else
                    {
                        _1345 = 1.0f - min(1.0f, (1.0f - _990.z) / _989.z);
                    }
                }
                _1344 = _1345;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_989.z <= 0.5f)
                {
                    _1345 = (2.0f * _990.z) * _989.z;
                }
                else
                {
                    _1345 = 1.0f - ((2.0f * (1.0f - _990.z)) * (1.0f - _989.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_990.z <= 0.25f)
                {
                    _1345 = ((((16.0f * _990.z) - 12.0f) * _990.z) + 4.0f) * _990.z;
                }
                else
                {
                    _1345 = sqrt(_990.z);
                }
                if (_989.z <= 0.5f)
                {
                    _1345 = _990.z - (((1.0f - (2.0f * _989.z)) * _990.z) * (1.0f - _990.z));
                }
                else
                {
                    _1345 = _990.z + (((2.0f * _989.z) - 1.0f) * (_1345 - _990.z));
                }
                _1344 = _1345;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1344 = abs(_990.z - _989.z);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1344 = (_990.z + _989.z) - ((2.0f * _990.z) * _989.z);
                break;
            }
            _1344 = _989.z;
            break;
        } while(false);
        float3 _991;
        if (blend_mode == 12.0f)
        {
            float _1510 = max(_989.x, max(_989.y, _989.z)) - min(_989.x, min(_989.y, _989.z));
            float3 _1482;
            if (_1510 > 0.0f)
            {
                _1482 = ((_989 - min(_989.x, min(_989.y, _989.z)).xxx) * (max(_990.x, max(_990.y, _990.z)) - min(_990.x, min(_990.y, _990.z)))) / _1510.xxx;
            }
            else
            {
                _1482 = 0.0f.xxx;
            }
            float _1513 = dot(_990, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1520 = _1482 + (_1513 - dot(_1482, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1521 = _1520.x;
            float _1522 = _1520.y;
            float _1523 = _1520.z;
            float _1525 = min(_1521, min(_1522, _1523));
            float _1527 = max(_1521, max(_1522, _1523));
            float3 _1514;
            if (_1525 < 0.0f)
            {
                _1514 = _1513.xxx + (((_1520 - _1513.xxx) * _1513) / (_1513 - _1525).xxx);
            }
            else
            {
                _1514 = _1520;
            }
            if (_1527 > 1.0f)
            {
                _1514 = _1513.xxx + (((_1514 - _1513.xxx) * (1.0f - _1513)) / (_1527 - _1513).xxx);
            }
            _991 = _1514;
        }
        else
        {
            _991 = float3(_1086, _1215, _1344);
        }
        if (blend_mode == 13.0f)
        {
            float _1595 = max(_990.x, max(_990.y, _990.z)) - min(_990.x, min(_990.y, _990.z));
            float3 _1567;
            if (_1595 > 0.0f)
            {
                _1567 = ((_990 - min(_990.x, min(_990.y, _990.z)).xxx) * (max(_989.x, max(_989.y, _989.z)) - min(_989.x, min(_989.y, _989.z)))) / _1595.xxx;
            }
            else
            {
                _1567 = 0.0f.xxx;
            }
            float _1598 = dot(_990, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1605 = _1567 + (_1598 - dot(_1567, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1606 = _1605.x;
            float _1607 = _1605.y;
            float _1608 = _1605.z;
            float _1610 = min(_1606, min(_1607, _1608));
            float _1612 = max(_1606, max(_1607, _1608));
            float3 _1599;
            if (_1610 < 0.0f)
            {
                _1599 = _1598.xxx + (((_1605 - _1598.xxx) * _1598) / (_1598 - _1610).xxx);
            }
            else
            {
                _1599 = _1605;
            }
            if (_1612 > 1.0f)
            {
                _1599 = _1598.xxx + (((_1599 - _1598.xxx) * (1.0f - _1598)) / (_1612 - _1598).xxx);
            }
            _991 = _1599;
        }
        if (blend_mode == 14.0f)
        {
            float _1644 = dot(_990, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1651 = _989 + (_1644 - dot(_989, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1652 = _1651.x;
            float _1653 = _1651.y;
            float _1654 = _1651.z;
            float _1656 = min(_1652, min(_1653, _1654));
            float _1658 = max(_1652, max(_1653, _1654));
            float3 _1645;
            if (_1656 < 0.0f)
            {
                _1645 = _1644.xxx + (((_1651 - _1644.xxx) * _1644) / (_1644 - _1656).xxx);
            }
            else
            {
                _1645 = _1651;
            }
            if (_1658 > 1.0f)
            {
                _1645 = _1644.xxx + (((_1645 - _1644.xxx) * (1.0f - _1644)) / (_1658 - _1644).xxx);
            }
            _991 = _1645;
        }
        if (blend_mode == 15.0f)
        {
            float _1690 = dot(_989, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1697 = _990 + (_1690 - dot(_990, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1698 = _1697.x;
            float _1699 = _1697.y;
            float _1700 = _1697.z;
            float _1702 = min(_1698, min(_1699, _1700));
            float _1704 = max(_1698, max(_1699, _1700));
            float3 _1691;
            if (_1702 < 0.0f)
            {
                _1691 = _1690.xxx + (((_1697 - _1690.xxx) * _1690) / (_1690 - _1702).xxx);
            }
            else
            {
                _1691 = _1697;
            }
            if (_1704 > 1.0f)
            {
                _1691 = _1690.xxx + (((_1691 - _1690.xxx) * (1.0f - _1690)) / (_1704 - _1690).xxx);
            }
            _991 = _1691;
        }
        float _1069 = 1.0f - _924.w;
        _988 = float4(((_969.xyz * _1069) + (_924.xyz * (1.0f - _969.w))) + (_991 * (_924.w * _969.w)), _924.w + (_969.w * _1069));
        break;
    } while(false);
    float2 _2018 = input_maskcoord;
    float4 _2019 = input_lightColor;
    float3 _2020 = input_darkColor;
    float4 _1734 = _988;
    float _1735;
    if (draw_flags.z != 0.0f)
    {
        float2 _1884;
        if (draw_sources.y != 0.0f)
        {
            _1884 = float2(_2018.x, 1.0f - _2018.y);
        }
        else
        {
            _1884 = _2018;
        }
        float4 _1905 = maskImage.Sample(_maskImage_sampler, _1884);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw_flags.z == 4.0f;
        }
        float _1819;
        if (_1818)
        {
            _1819 = dot(_1905.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1819 = _1905.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw_flags.z == 6.0f;
        }
        if (_1818)
        {
            float3 _1820;
            if (_1905.w > 0.0f)
            {
                _1820 = clamp(_1905.xyz / _1905.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1820 = 0.0f.xxx;
            }
            float _1932;
            if (_1820.x <= 0.003130800090730190277099609375f)
            {
                _1932 = 12.9200000762939453125f * _1820.x;
            }
            else
            {
                _1932 = (1.05499994754791259765625f * pow(_1820.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1944;
            if (_1820.y <= 0.003130800090730190277099609375f)
            {
                _1944 = 12.9200000762939453125f * _1820.y;
            }
            else
            {
                _1944 = (1.05499994754791259765625f * pow(_1820.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1956;
            if (_1820.z <= 0.003130800090730190277099609375f)
            {
                _1956 = 12.9200000762939453125f * _1820.z;
            }
            else
            {
                _1956 = (1.05499994754791259765625f * pow(_1820.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1819 = dot(float3(_1932, _1944, _1956), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1905.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw_flags.z == 4.0f;
        }
        if (_1818)
        {
            _1818 = true;
        }
        else
        {
            _1818 = draw_flags.z == 6.0f;
        }
        if (_1818)
        {
            _1819 = 1.0f - _1819;
        }
        _1735 = _1819;
    }
    else
    {
        _1735 = 1.0f;
    }
    float4 _1750 = _1734;
    float3 _1765 = (_1750.xyz * _2019.xyz) + ((_1750.w.xxx - _1750.xyz) * _2020);
    float4 _2043 = _1750;
    _2043.x = _1765.x;
    _2043.y = _1765.y;
    _2043.z = _1765.z;
    float4 _1774 = _2043 * _2019.w;
    _1734 = _1774;
    float4 _1736 = (_1774 * _1735) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1737;
    if (draw_sources.w != 0.0f)
    {
        _1737 = _1736.w > 0.0f;
    }
    else
    {
        _1737 = false;
    }
    if (_1737)
    {
        float3 _1805 = clamp(_1736.xyz / _1736.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1970 = _1805.x;
        float _1977;
        if (_1970 <= 0.003130800090730190277099609375f)
        {
            _1977 = 12.9200000762939453125f * _1970;
        }
        else
        {
            _1977 = (1.05499994754791259765625f * pow(_1970, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1972 = _1805.y;
        float _1989;
        if (_1972 <= 0.003130800090730190277099609375f)
        {
            _1989 = 12.9200000762939453125f * _1972;
        }
        else
        {
            _1989 = (1.05499994754791259765625f * pow(_1972, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1974 = _1805.z;
        float _2001;
        if (_1974 <= 0.003130800090730190277099609375f)
        {
            _2001 = 12.9200000762939453125f * _1974;
        }
        else
        {
            _2001 = (1.05499994754791259765625f * pow(_1974, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1807 = _1736;
        float3 _1809 = float3(_1977, _1989, _2001) * _1807.w;
        float4 _2049 = _1807;
        _2049.x = _1809.x;
        _2049.y = _1809.y;
        _2049.z = _1809.z;
        _1736 = _2049;
    }
    entryPointParam_blendFragment = _1736;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_blendFragment = entryPointParam_blendFragment;
    return stage_output;
}
