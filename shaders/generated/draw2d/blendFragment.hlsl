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
    float2 _912;
    if (draw_sources.x != 0.0f)
    {
        _912 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _912 = input_texcoord;
    }
    float4 _936 = image.Sample(_image_sampler, _912);
    if (!(draw_flags.y != 0.0f))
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
    if (draw_sources.y != 0.0f)
    {
        _960 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _960 = input_texcoord;
    }
    float4 _981 = maskImage.Sample(_maskImage_sampler, _960);
    if (!(draw_flags.w != 0.0f))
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
        if (draw_g.data[29].y == 16.0f)
        {
            _1006 = min(_936 + _981, 1.0f.xxxx);
            break;
        }
        float3 _1007;
        if (_936.w > 0.0f)
        {
            _1007 = clamp(_936.xyz / _936.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _1007 = 0.0f.xxx;
        }
        float3 _1008;
        if (_981.w > 0.0f)
        {
            _1008 = clamp(_981.xyz / _981.w.xxx, 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            _1008 = 0.0f.xxx;
        }
        float _1104;
        do
        {
            if (draw_g.data[29].y == 1.0f)
            {
                _1104 = _1008.x * _1007.x;
                break;
            }
            if (draw_g.data[29].y == 2.0f)
            {
                _1104 = (_1008.x + _1007.x) - (_1008.x * _1007.x);
                break;
            }
            float _1105;
            if (draw_g.data[29].y == 3.0f)
            {
                if (_1008.x <= 0.5f)
                {
                    _1105 = (2.0f * _1008.x) * _1007.x;
                }
                else
                {
                    _1105 = 1.0f - ((2.0f * (1.0f - _1008.x)) * (1.0f - _1007.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw_g.data[29].y == 4.0f)
            {
                _1104 = min(_1008.x, _1007.x);
                break;
            }
            if (draw_g.data[29].y == 5.0f)
            {
                _1104 = max(_1008.x, _1007.x);
                break;
            }
            if (draw_g.data[29].y == 6.0f)
            {
                if (_1008.x == 0.0f)
                {
                    _1105 = 0.0f;
                }
                else
                {
                    if (_1007.x == 1.0f)
                    {
                        _1105 = 1.0f;
                    }
                    else
                    {
                        _1105 = min(1.0f, _1008.x / (1.0f - _1007.x));
                    }
                }
                _1104 = _1105;
                break;
            }
            if (draw_g.data[29].y == 7.0f)
            {
                if (_1008.x == 1.0f)
                {
                    _1105 = 1.0f;
                }
                else
                {
                    if (_1007.x == 0.0f)
                    {
                        _1105 = 0.0f;
                    }
                    else
                    {
                        _1105 = 1.0f - min(1.0f, (1.0f - _1008.x) / _1007.x);
                    }
                }
                _1104 = _1105;
                break;
            }
            if (draw_g.data[29].y == 8.0f)
            {
                if (_1007.x <= 0.5f)
                {
                    _1105 = (2.0f * _1008.x) * _1007.x;
                }
                else
                {
                    _1105 = 1.0f - ((2.0f * (1.0f - _1008.x)) * (1.0f - _1007.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw_g.data[29].y == 9.0f)
            {
                if (_1008.x <= 0.25f)
                {
                    _1105 = ((((16.0f * _1008.x) - 12.0f) * _1008.x) + 4.0f) * _1008.x;
                }
                else
                {
                    _1105 = sqrt(_1008.x);
                }
                if (_1007.x <= 0.5f)
                {
                    _1105 = _1008.x - (((1.0f - (2.0f * _1007.x)) * _1008.x) * (1.0f - _1008.x));
                }
                else
                {
                    _1105 = _1008.x + (((2.0f * _1007.x) - 1.0f) * (_1105 - _1008.x));
                }
                _1104 = _1105;
                break;
            }
            if (draw_g.data[29].y == 10.0f)
            {
                _1104 = abs(_1008.x - _1007.x);
                break;
            }
            if (draw_g.data[29].y == 11.0f)
            {
                _1104 = (_1008.x + _1007.x) - ((2.0f * _1008.x) * _1007.x);
                break;
            }
            _1104 = _1007.x;
            break;
        } while(false);
        float _1233;
        do
        {
            if (draw_g.data[29].y == 1.0f)
            {
                _1233 = _1008.y * _1007.y;
                break;
            }
            if (draw_g.data[29].y == 2.0f)
            {
                _1233 = (_1008.y + _1007.y) - (_1008.y * _1007.y);
                break;
            }
            float _1234;
            if (draw_g.data[29].y == 3.0f)
            {
                if (_1008.y <= 0.5f)
                {
                    _1234 = (2.0f * _1008.y) * _1007.y;
                }
                else
                {
                    _1234 = 1.0f - ((2.0f * (1.0f - _1008.y)) * (1.0f - _1007.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw_g.data[29].y == 4.0f)
            {
                _1233 = min(_1008.y, _1007.y);
                break;
            }
            if (draw_g.data[29].y == 5.0f)
            {
                _1233 = max(_1008.y, _1007.y);
                break;
            }
            if (draw_g.data[29].y == 6.0f)
            {
                if (_1008.y == 0.0f)
                {
                    _1234 = 0.0f;
                }
                else
                {
                    if (_1007.y == 1.0f)
                    {
                        _1234 = 1.0f;
                    }
                    else
                    {
                        _1234 = min(1.0f, _1008.y / (1.0f - _1007.y));
                    }
                }
                _1233 = _1234;
                break;
            }
            if (draw_g.data[29].y == 7.0f)
            {
                if (_1008.y == 1.0f)
                {
                    _1234 = 1.0f;
                }
                else
                {
                    if (_1007.y == 0.0f)
                    {
                        _1234 = 0.0f;
                    }
                    else
                    {
                        _1234 = 1.0f - min(1.0f, (1.0f - _1008.y) / _1007.y);
                    }
                }
                _1233 = _1234;
                break;
            }
            if (draw_g.data[29].y == 8.0f)
            {
                if (_1007.y <= 0.5f)
                {
                    _1234 = (2.0f * _1008.y) * _1007.y;
                }
                else
                {
                    _1234 = 1.0f - ((2.0f * (1.0f - _1008.y)) * (1.0f - _1007.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw_g.data[29].y == 9.0f)
            {
                if (_1008.y <= 0.25f)
                {
                    _1234 = ((((16.0f * _1008.y) - 12.0f) * _1008.y) + 4.0f) * _1008.y;
                }
                else
                {
                    _1234 = sqrt(_1008.y);
                }
                if (_1007.y <= 0.5f)
                {
                    _1234 = _1008.y - (((1.0f - (2.0f * _1007.y)) * _1008.y) * (1.0f - _1008.y));
                }
                else
                {
                    _1234 = _1008.y + (((2.0f * _1007.y) - 1.0f) * (_1234 - _1008.y));
                }
                _1233 = _1234;
                break;
            }
            if (draw_g.data[29].y == 10.0f)
            {
                _1233 = abs(_1008.y - _1007.y);
                break;
            }
            if (draw_g.data[29].y == 11.0f)
            {
                _1233 = (_1008.y + _1007.y) - ((2.0f * _1008.y) * _1007.y);
                break;
            }
            _1233 = _1007.y;
            break;
        } while(false);
        float _1362;
        do
        {
            if (draw_g.data[29].y == 1.0f)
            {
                _1362 = _1008.z * _1007.z;
                break;
            }
            if (draw_g.data[29].y == 2.0f)
            {
                _1362 = (_1008.z + _1007.z) - (_1008.z * _1007.z);
                break;
            }
            float _1363;
            if (draw_g.data[29].y == 3.0f)
            {
                if (_1008.z <= 0.5f)
                {
                    _1363 = (2.0f * _1008.z) * _1007.z;
                }
                else
                {
                    _1363 = 1.0f - ((2.0f * (1.0f - _1008.z)) * (1.0f - _1007.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw_g.data[29].y == 4.0f)
            {
                _1362 = min(_1008.z, _1007.z);
                break;
            }
            if (draw_g.data[29].y == 5.0f)
            {
                _1362 = max(_1008.z, _1007.z);
                break;
            }
            if (draw_g.data[29].y == 6.0f)
            {
                if (_1008.z == 0.0f)
                {
                    _1363 = 0.0f;
                }
                else
                {
                    if (_1007.z == 1.0f)
                    {
                        _1363 = 1.0f;
                    }
                    else
                    {
                        _1363 = min(1.0f, _1008.z / (1.0f - _1007.z));
                    }
                }
                _1362 = _1363;
                break;
            }
            if (draw_g.data[29].y == 7.0f)
            {
                if (_1008.z == 1.0f)
                {
                    _1363 = 1.0f;
                }
                else
                {
                    if (_1007.z == 0.0f)
                    {
                        _1363 = 0.0f;
                    }
                    else
                    {
                        _1363 = 1.0f - min(1.0f, (1.0f - _1008.z) / _1007.z);
                    }
                }
                _1362 = _1363;
                break;
            }
            if (draw_g.data[29].y == 8.0f)
            {
                if (_1007.z <= 0.5f)
                {
                    _1363 = (2.0f * _1008.z) * _1007.z;
                }
                else
                {
                    _1363 = 1.0f - ((2.0f * (1.0f - _1008.z)) * (1.0f - _1007.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw_g.data[29].y == 9.0f)
            {
                if (_1008.z <= 0.25f)
                {
                    _1363 = ((((16.0f * _1008.z) - 12.0f) * _1008.z) + 4.0f) * _1008.z;
                }
                else
                {
                    _1363 = sqrt(_1008.z);
                }
                if (_1007.z <= 0.5f)
                {
                    _1363 = _1008.z - (((1.0f - (2.0f * _1007.z)) * _1008.z) * (1.0f - _1008.z));
                }
                else
                {
                    _1363 = _1008.z + (((2.0f * _1007.z) - 1.0f) * (_1363 - _1008.z));
                }
                _1362 = _1363;
                break;
            }
            if (draw_g.data[29].y == 10.0f)
            {
                _1362 = abs(_1008.z - _1007.z);
                break;
            }
            if (draw_g.data[29].y == 11.0f)
            {
                _1362 = (_1008.z + _1007.z) - ((2.0f * _1008.z) * _1007.z);
                break;
            }
            _1362 = _1007.z;
            break;
        } while(false);
        float3 _1009;
        if (draw_g.data[29].y == 12.0f)
        {
            float _1528 = max(_1007.x, max(_1007.y, _1007.z)) - min(_1007.x, min(_1007.y, _1007.z));
            float3 _1500;
            if (_1528 > 0.0f)
            {
                _1500 = ((_1007 - min(_1007.x, min(_1007.y, _1007.z)).xxx) * (max(_1008.x, max(_1008.y, _1008.z)) - min(_1008.x, min(_1008.y, _1008.z)))) / _1528.xxx;
            }
            else
            {
                _1500 = 0.0f.xxx;
            }
            float _1531 = dot(_1008, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1538 = _1500 + (_1531 - dot(_1500, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1539 = _1538.x;
            float _1540 = _1538.y;
            float _1541 = _1538.z;
            float _1543 = min(_1539, min(_1540, _1541));
            float _1545 = max(_1539, max(_1540, _1541));
            float3 _1532;
            if (_1543 < 0.0f)
            {
                _1532 = _1531.xxx + (((_1538 - _1531.xxx) * _1531) / (_1531 - _1543).xxx);
            }
            else
            {
                _1532 = _1538;
            }
            if (_1545 > 1.0f)
            {
                _1532 = _1531.xxx + (((_1532 - _1531.xxx) * (1.0f - _1531)) / (_1545 - _1531).xxx);
            }
            _1009 = _1532;
        }
        else
        {
            _1009 = float3(_1104, _1233, _1362);
        }
        if (draw_g.data[29].y == 13.0f)
        {
            float _1613 = max(_1008.x, max(_1008.y, _1008.z)) - min(_1008.x, min(_1008.y, _1008.z));
            float3 _1585;
            if (_1613 > 0.0f)
            {
                _1585 = ((_1008 - min(_1008.x, min(_1008.y, _1008.z)).xxx) * (max(_1007.x, max(_1007.y, _1007.z)) - min(_1007.x, min(_1007.y, _1007.z)))) / _1613.xxx;
            }
            else
            {
                _1585 = 0.0f.xxx;
            }
            float _1616 = dot(_1008, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1623 = _1585 + (_1616 - dot(_1585, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1624 = _1623.x;
            float _1625 = _1623.y;
            float _1626 = _1623.z;
            float _1628 = min(_1624, min(_1625, _1626));
            float _1630 = max(_1624, max(_1625, _1626));
            float3 _1617;
            if (_1628 < 0.0f)
            {
                _1617 = _1616.xxx + (((_1623 - _1616.xxx) * _1616) / (_1616 - _1628).xxx);
            }
            else
            {
                _1617 = _1623;
            }
            if (_1630 > 1.0f)
            {
                _1617 = _1616.xxx + (((_1617 - _1616.xxx) * (1.0f - _1616)) / (_1630 - _1616).xxx);
            }
            _1009 = _1617;
        }
        if (draw_g.data[29].y == 14.0f)
        {
            float _1662 = dot(_1008, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1669 = _1007 + (_1662 - dot(_1007, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1670 = _1669.x;
            float _1671 = _1669.y;
            float _1672 = _1669.z;
            float _1674 = min(_1670, min(_1671, _1672));
            float _1676 = max(_1670, max(_1671, _1672));
            float3 _1663;
            if (_1674 < 0.0f)
            {
                _1663 = _1662.xxx + (((_1669 - _1662.xxx) * _1662) / (_1662 - _1674).xxx);
            }
            else
            {
                _1663 = _1669;
            }
            if (_1676 > 1.0f)
            {
                _1663 = _1662.xxx + (((_1663 - _1662.xxx) * (1.0f - _1662)) / (_1676 - _1662).xxx);
            }
            _1009 = _1663;
        }
        if (draw_g.data[29].y == 15.0f)
        {
            float _1708 = dot(_1007, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
            float3 _1715 = _1008 + (_1708 - dot(_1008, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
            float _1716 = _1715.x;
            float _1717 = _1715.y;
            float _1718 = _1715.z;
            float _1720 = min(_1716, min(_1717, _1718));
            float _1722 = max(_1716, max(_1717, _1718));
            float3 _1709;
            if (_1720 < 0.0f)
            {
                _1709 = _1708.xxx + (((_1715 - _1708.xxx) * _1708) / (_1708 - _1720).xxx);
            }
            else
            {
                _1709 = _1715;
            }
            if (_1722 > 1.0f)
            {
                _1709 = _1708.xxx + (((_1709 - _1708.xxx) * (1.0f - _1708)) / (_1722 - _1708).xxx);
            }
            _1009 = _1709;
        }
        float _1087 = 1.0f - _936.w;
        _1006 = float4(((_981.xyz * _1087) + (_936.xyz * (1.0f - _981.w))) + (_1009 * (_936.w * _981.w)), _936.w + (_981.w * _1087));
        break;
    } while(false);
    float2 _2036 = input_maskcoord;
    float4 _2037 = input_lightColor;
    float3 _2038 = input_darkColor;
    float4 _1752 = _1006;
    float _1753;
    if (draw_flags.z != 0.0f)
    {
        float2 _1902;
        if (draw_sources.y != 0.0f)
        {
            _1902 = float2(_2036.x, 1.0f - _2036.y);
        }
        else
        {
            _1902 = _2036;
        }
        float4 _1923 = maskImage.Sample(_maskImage_sampler, _1902);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw_flags.z == 4.0f;
        }
        float _1837;
        if (_1836)
        {
            _1837 = dot(_1923.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1837 = _1923.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw_flags.z == 6.0f;
        }
        if (_1836)
        {
            float3 _1838;
            if (_1923.w > 0.0f)
            {
                _1838 = clamp(_1923.xyz / _1923.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1838 = 0.0f.xxx;
            }
            float _1950;
            if (_1838.x <= 0.003130800090730190277099609375f)
            {
                _1950 = 12.9200000762939453125f * _1838.x;
            }
            else
            {
                _1950 = (1.05499994754791259765625f * pow(_1838.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1962;
            if (_1838.y <= 0.003130800090730190277099609375f)
            {
                _1962 = 12.9200000762939453125f * _1838.y;
            }
            else
            {
                _1962 = (1.05499994754791259765625f * pow(_1838.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1974;
            if (_1838.z <= 0.003130800090730190277099609375f)
            {
                _1974 = 12.9200000762939453125f * _1838.z;
            }
            else
            {
                _1974 = (1.05499994754791259765625f * pow(_1838.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1837 = dot(float3(_1950, _1962, _1974), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1923.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw_flags.z == 4.0f;
        }
        if (_1836)
        {
            _1836 = true;
        }
        else
        {
            _1836 = draw_flags.z == 6.0f;
        }
        if (_1836)
        {
            _1837 = 1.0f - _1837;
        }
        _1753 = _1837;
    }
    else
    {
        _1753 = 1.0f;
    }
    float4 _1768 = _1752;
    float3 _1783 = (_1768.xyz * _2037.xyz) + ((_1768.w.xxx - _1768.xyz) * _2038);
    float4 _2061 = _1768;
    _2061.x = _1783.x;
    _2061.y = _1783.y;
    _2061.z = _1783.z;
    float4 _1792 = _2061 * _2037.w;
    _1752 = _1792;
    float4 _1754 = (_1792 * _1753) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1755;
    if (draw_sources.w != 0.0f)
    {
        _1755 = _1754.w > 0.0f;
    }
    else
    {
        _1755 = false;
    }
    if (_1755)
    {
        float3 _1823 = clamp(_1754.xyz / _1754.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1988 = _1823.x;
        float _1995;
        if (_1988 <= 0.003130800090730190277099609375f)
        {
            _1995 = 12.9200000762939453125f * _1988;
        }
        else
        {
            _1995 = (1.05499994754791259765625f * pow(_1988, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1990 = _1823.y;
        float _2007;
        if (_1990 <= 0.003130800090730190277099609375f)
        {
            _2007 = 12.9200000762939453125f * _1990;
        }
        else
        {
            _2007 = (1.05499994754791259765625f * pow(_1990, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1992 = _1823.z;
        float _2019;
        if (_1992 <= 0.003130800090730190277099609375f)
        {
            _2019 = 12.9200000762939453125f * _1992;
        }
        else
        {
            _2019 = (1.05499994754791259765625f * pow(_1992, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1825 = _1754;
        float3 _1827 = float3(_1995, _2007, _2019) * _1825.w;
        float4 _2067 = _1825;
        _2067.x = _1827.x;
        _2067.y = _1827.y;
        _2067.z = _1827.z;
        _1754 = _2067;
    }
    entryPointParam_blendFragment = _1754;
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
