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
    float2 _903;
    if (draw_sources.x != 0.0f)
    {
        _903 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _903 = input_texcoord;
    }
    float4 _927 = image.Sample(_image_sampler, _903);
    if (!(draw_flags.y != 0.0f))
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
    if (draw_sources.y != 0.0f)
    {
        _951 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _951 = input_texcoord;
    }
    float4 _972 = maskImage.Sample(_maskImage_sampler, _951);
    if (!(draw_flags.w != 0.0f))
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
        if (blend_mode == 16.0f)
        {
            _991 = min(_927 + _972, 1.0f.xxxx);
            break;
        }
        float3 _992;
        if (_927.w > 0.0f)
        {
            _992 = clamp(_927.xyz / _927.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _992 = 0.0f.xxx;
        }
        float3 _993;
        if (_972.w > 0.0f)
        {
            _993 = clamp(_972.xyz / _972.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _993 = 0.0f.xxx;
        }
        float _1089;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1089 = _993.x * _992.x;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1089 = (_993.x + _992.x) - (_993.x * _992.x);
                break;
            }
            float _1090;
            if (blend_mode == 3.0f)
            {
                if (_993.x <= 0.5f)
                {
                    _1090 = (2.0f * _993.x) * _992.x;
                }
                else
                {
                    _1090 = 1.0f - ((2.0f * (1.0f - _993.x)) * (1.0f - _992.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1089 = min(_993.x, _992.x);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1089 = max(_993.x, _992.x);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_993.x == 0.0f)
                {
                    _1090 = 0.0f;
                }
                else
                {
                    if (_992.x == 1.0f)
                    {
                        _1090 = 1.0f;
                    }
                    else
                    {
                        _1090 = min(1.0f, _993.x / (1.0f - _992.x));
                    }
                }
                _1089 = _1090;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_993.x == 1.0f)
                {
                    _1090 = 1.0f;
                }
                else
                {
                    if (_992.x == 0.0f)
                    {
                        _1090 = 0.0f;
                    }
                    else
                    {
                        _1090 = 1.0f - min(1.0f, (1.0f - _993.x) / _992.x);
                    }
                }
                _1089 = _1090;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_992.x <= 0.5f)
                {
                    _1090 = (2.0f * _993.x) * _992.x;
                }
                else
                {
                    _1090 = 1.0f - ((2.0f * (1.0f - _993.x)) * (1.0f - _992.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_993.x <= 0.25f)
                {
                    _1090 = ((((16.0f * _993.x) - 12.0f) * _993.x) + 4.0f) * _993.x;
                }
                else
                {
                    _1090 = sqrt(_993.x);
                }
                if (_992.x <= 0.5f)
                {
                    _1090 = _993.x - (((1.0f - (2.0f * _992.x)) * _993.x) * (1.0f - _993.x));
                }
                else
                {
                    _1090 = _993.x + (((2.0f * _992.x) - 1.0f) * (_1090 - _993.x));
                }
                _1089 = _1090;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1089 = abs(_993.x - _992.x);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1089 = (_993.x + _992.x) - ((2.0f * _993.x) * _992.x);
                break;
            }
            _1089 = _992.x;
            break;
        } while(false);
        float _1218;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1218 = _993.y * _992.y;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1218 = (_993.y + _992.y) - (_993.y * _992.y);
                break;
            }
            float _1219;
            if (blend_mode == 3.0f)
            {
                if (_993.y <= 0.5f)
                {
                    _1219 = (2.0f * _993.y) * _992.y;
                }
                else
                {
                    _1219 = 1.0f - ((2.0f * (1.0f - _993.y)) * (1.0f - _992.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1218 = min(_993.y, _992.y);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1218 = max(_993.y, _992.y);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_993.y == 0.0f)
                {
                    _1219 = 0.0f;
                }
                else
                {
                    if (_992.y == 1.0f)
                    {
                        _1219 = 1.0f;
                    }
                    else
                    {
                        _1219 = min(1.0f, _993.y / (1.0f - _992.y));
                    }
                }
                _1218 = _1219;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_993.y == 1.0f)
                {
                    _1219 = 1.0f;
                }
                else
                {
                    if (_992.y == 0.0f)
                    {
                        _1219 = 0.0f;
                    }
                    else
                    {
                        _1219 = 1.0f - min(1.0f, (1.0f - _993.y) / _992.y);
                    }
                }
                _1218 = _1219;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_992.y <= 0.5f)
                {
                    _1219 = (2.0f * _993.y) * _992.y;
                }
                else
                {
                    _1219 = 1.0f - ((2.0f * (1.0f - _993.y)) * (1.0f - _992.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_993.y <= 0.25f)
                {
                    _1219 = ((((16.0f * _993.y) - 12.0f) * _993.y) + 4.0f) * _993.y;
                }
                else
                {
                    _1219 = sqrt(_993.y);
                }
                if (_992.y <= 0.5f)
                {
                    _1219 = _993.y - (((1.0f - (2.0f * _992.y)) * _993.y) * (1.0f - _993.y));
                }
                else
                {
                    _1219 = _993.y + (((2.0f * _992.y) - 1.0f) * (_1219 - _993.y));
                }
                _1218 = _1219;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1218 = abs(_993.y - _992.y);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1218 = (_993.y + _992.y) - ((2.0f * _993.y) * _992.y);
                break;
            }
            _1218 = _992.y;
            break;
        } while(false);
        float _1347;
        do
        {
            if (blend_mode == 1.0f)
            {
                _1347 = _993.z * _992.z;
                break;
            }
            if (blend_mode == 2.0f)
            {
                _1347 = (_993.z + _992.z) - (_993.z * _992.z);
                break;
            }
            float _1348;
            if (blend_mode == 3.0f)
            {
                if (_993.z <= 0.5f)
                {
                    _1348 = (2.0f * _993.z) * _992.z;
                }
                else
                {
                    _1348 = 1.0f - ((2.0f * (1.0f - _993.z)) * (1.0f - _992.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend_mode == 4.0f)
            {
                _1347 = min(_993.z, _992.z);
                break;
            }
            if (blend_mode == 5.0f)
            {
                _1347 = max(_993.z, _992.z);
                break;
            }
            if (blend_mode == 6.0f)
            {
                if (_993.z == 0.0f)
                {
                    _1348 = 0.0f;
                }
                else
                {
                    if (_992.z == 1.0f)
                    {
                        _1348 = 1.0f;
                    }
                    else
                    {
                        _1348 = min(1.0f, _993.z / (1.0f - _992.z));
                    }
                }
                _1347 = _1348;
                break;
            }
            if (blend_mode == 7.0f)
            {
                if (_993.z == 1.0f)
                {
                    _1348 = 1.0f;
                }
                else
                {
                    if (_992.z == 0.0f)
                    {
                        _1348 = 0.0f;
                    }
                    else
                    {
                        _1348 = 1.0f - min(1.0f, (1.0f - _993.z) / _992.z);
                    }
                }
                _1347 = _1348;
                break;
            }
            if (blend_mode == 8.0f)
            {
                if (_992.z <= 0.5f)
                {
                    _1348 = (2.0f * _993.z) * _992.z;
                }
                else
                {
                    _1348 = 1.0f - ((2.0f * (1.0f - _993.z)) * (1.0f - _992.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend_mode == 9.0f)
            {
                if (_993.z <= 0.25f)
                {
                    _1348 = ((((16.0f * _993.z) - 12.0f) * _993.z) + 4.0f) * _993.z;
                }
                else
                {
                    _1348 = sqrt(_993.z);
                }
                if (_992.z <= 0.5f)
                {
                    _1348 = _993.z - (((1.0f - (2.0f * _992.z)) * _993.z) * (1.0f - _993.z));
                }
                else
                {
                    _1348 = _993.z + (((2.0f * _992.z) - 1.0f) * (_1348 - _993.z));
                }
                _1347 = _1348;
                break;
            }
            if (blend_mode == 10.0f)
            {
                _1347 = abs(_993.z - _992.z);
                break;
            }
            if (blend_mode == 11.0f)
            {
                _1347 = (_993.z + _992.z) - ((2.0f * _993.z) * _992.z);
                break;
            }
            _1347 = _992.z;
            break;
        } while(false);
        float3 _994;
        if (blend_mode == 12.0f)
        {
            float _1513 = max(_992.x, max(_992.y, _992.z)) - min(_992.x, min(_992.y, _992.z));
            float3 _1485;
            if (_1513 > 0.0f)
            {
                _1485 = ((_992 - min(_992.x, min(_992.y, _992.z)).xxx) * (max(_993.x, max(_993.y, _993.z)) - min(_993.x, min(_993.y, _993.z)))) / _1513.xxx;
            }
            else
            {
                _1485 = 0.0f.xxx;
            }
            float _1516 = dot(_993, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1523 = _1485 + (_1516 - dot(_1485, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1524 = _1523.x;
            float _1525 = _1523.y;
            float _1526 = _1523.z;
            float _1528 = min(_1524, min(_1525, _1526));
            float _1530 = max(_1524, max(_1525, _1526));
            float3 _1517;
            if (_1528 < 0.0f)
            {
                _1517 = _1516.xxx + (((_1523 - _1516.xxx) * _1516) / (_1516 - _1528).xxx);
            }
            else
            {
                _1517 = _1523;
            }
            if (_1530 > 1.0f)
            {
                _1517 = _1516.xxx + (((_1517 - _1516.xxx) * (1.0f - _1516)) / (_1530 - _1516).xxx);
            }
            _994 = _1517;
        }
        else
        {
            _994 = float3(_1089, _1218, _1347);
        }
        if (blend_mode == 13.0f)
        {
            float _1598 = max(_993.x, max(_993.y, _993.z)) - min(_993.x, min(_993.y, _993.z));
            float3 _1570;
            if (_1598 > 0.0f)
            {
                _1570 = ((_993 - min(_993.x, min(_993.y, _993.z)).xxx) * (max(_992.x, max(_992.y, _992.z)) - min(_992.x, min(_992.y, _992.z)))) / _1598.xxx;
            }
            else
            {
                _1570 = 0.0f.xxx;
            }
            float _1601 = dot(_993, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1608 = _1570 + (_1601 - dot(_1570, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1609 = _1608.x;
            float _1610 = _1608.y;
            float _1611 = _1608.z;
            float _1613 = min(_1609, min(_1610, _1611));
            float _1615 = max(_1609, max(_1610, _1611));
            float3 _1602;
            if (_1613 < 0.0f)
            {
                _1602 = _1601.xxx + (((_1608 - _1601.xxx) * _1601) / (_1601 - _1613).xxx);
            }
            else
            {
                _1602 = _1608;
            }
            if (_1615 > 1.0f)
            {
                _1602 = _1601.xxx + (((_1602 - _1601.xxx) * (1.0f - _1601)) / (_1615 - _1601).xxx);
            }
            _994 = _1602;
        }
        if (blend_mode == 14.0f)
        {
            float _1647 = dot(_993, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1654 = _992 + (_1647 - dot(_992, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1655 = _1654.x;
            float _1656 = _1654.y;
            float _1657 = _1654.z;
            float _1659 = min(_1655, min(_1656, _1657));
            float _1661 = max(_1655, max(_1656, _1657));
            float3 _1648;
            if (_1659 < 0.0f)
            {
                _1648 = _1647.xxx + (((_1654 - _1647.xxx) * _1647) / (_1647 - _1659).xxx);
            }
            else
            {
                _1648 = _1654;
            }
            if (_1661 > 1.0f)
            {
                _1648 = _1647.xxx + (((_1648 - _1647.xxx) * (1.0f - _1647)) / (_1661 - _1647).xxx);
            }
            _994 = _1648;
        }
        if (blend_mode == 15.0f)
        {
            float _1693 = dot(_992, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1700 = _993 + (_1693 - dot(_993, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1701 = _1700.x;
            float _1702 = _1700.y;
            float _1703 = _1700.z;
            float _1705 = min(_1701, min(_1702, _1703));
            float _1707 = max(_1701, max(_1702, _1703));
            float3 _1694;
            if (_1705 < 0.0f)
            {
                _1694 = _1693.xxx + (((_1700 - _1693.xxx) * _1693) / (_1693 - _1705).xxx);
            }
            else
            {
                _1694 = _1700;
            }
            if (_1707 > 1.0f)
            {
                _1694 = _1693.xxx + (((_1694 - _1693.xxx) * (1.0f - _1693)) / (_1707 - _1693).xxx);
            }
            _994 = _1694;
        }
        float _1072 = 1.0f - _927.w;
        _991 = float4(((_972.xyz * _1072) + (_927.xyz * (1.0f - _972.w))) + (_994 * (_927.w * _972.w)), _927.w + (_972.w * _1072));
        break;
    } while(false);
    float2 _2021 = input_maskcoord;
    float4 _2022 = input_lightColor;
    float3 _2023 = input_darkColor;
    float4 _1737 = _991;
    float _1738;
    if (draw_flags.z != 0.0f)
    {
        float2 _1887;
        if (draw_sources.y != 0.0f)
        {
            _1887 = float2(_2021.x, 1.0f - _2021.y);
        }
        else
        {
            _1887 = _2021;
        }
        float4 _1908 = maskImage.Sample(_maskImage_sampler, _1887);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw_flags.z == 4.0f;
        }
        float _1822;
        if (_1821)
        {
            _1822 = dot(_1908.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1822 = _1908.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw_flags.z == 6.0f;
        }
        if (_1821)
        {
            float3 _1823;
            if (_1908.w > 0.0f)
            {
                _1823 = clamp(_1908.xyz / _1908.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1823 = 0.0f.xxx;
            }
            float _1935;
            if (_1823.x <= 0.003130800090730190277099609375f)
            {
                _1935 = 12.9200000762939453125f * _1823.x;
            }
            else
            {
                _1935 = (1.05499994754791259765625f * pow(_1823.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1947;
            if (_1823.y <= 0.003130800090730190277099609375f)
            {
                _1947 = 12.9200000762939453125f * _1823.y;
            }
            else
            {
                _1947 = (1.05499994754791259765625f * pow(_1823.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1959;
            if (_1823.z <= 0.003130800090730190277099609375f)
            {
                _1959 = 12.9200000762939453125f * _1823.z;
            }
            else
            {
                _1959 = (1.05499994754791259765625f * pow(_1823.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1822 = dot(float3(_1935, _1947, _1959), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1908.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw_flags.z == 4.0f;
        }
        if (_1821)
        {
            _1821 = true;
        }
        else
        {
            _1821 = draw_flags.z == 6.0f;
        }
        if (_1821)
        {
            _1822 = 1.0f - _1822;
        }
        _1738 = _1822;
    }
    else
    {
        _1738 = 1.0f;
    }
    float4 _1753 = _1737;
    float3 _1768 = (_1753.xyz * _2022.xyz) + ((_1753.w.xxx - _1753.xyz) * _2023);
    float4 _2046 = _1753;
    _2046.x = _1768.x;
    _2046.y = _1768.y;
    _2046.z = _1768.z;
    float4 _1777 = _2046 * _2022.w;
    _1737 = _1777;
    float4 _1739 = (_1777 * _1738) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1740;
    if (draw_sources.w != 0.0f)
    {
        _1740 = _1739.w > 0.0f;
    }
    else
    {
        _1740 = false;
    }
    if (_1740)
    {
        float3 _1808 = clamp(_1739.xyz / _1739.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1973 = _1808.x;
        float _1980;
        if (_1973 <= 0.003130800090730190277099609375f)
        {
            _1980 = 12.9200000762939453125f * _1973;
        }
        else
        {
            _1980 = (1.05499994754791259765625f * pow(_1973, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1975 = _1808.y;
        float _1992;
        if (_1975 <= 0.003130800090730190277099609375f)
        {
            _1992 = 12.9200000762939453125f * _1975;
        }
        else
        {
            _1992 = (1.05499994754791259765625f * pow(_1975, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1977 = _1808.z;
        float _2004;
        if (_1977 <= 0.003130800090730190277099609375f)
        {
            _2004 = 12.9200000762939453125f * _1977;
        }
        else
        {
            _2004 = (1.05499994754791259765625f * pow(_1977, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1810 = _1739;
        float3 _1812 = float3(_1980, _1992, _2004) * _1810.w;
        float4 _2052 = _1810;
        _2052.x = _1812.x;
        _2052.y = _1812.y;
        _2052.z = _1812.z;
        _1739 = _2052;
    }
    entryPointParam_blendFragment = _1739;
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
