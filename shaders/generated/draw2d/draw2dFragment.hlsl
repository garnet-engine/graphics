struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct _Array_std140_vector_float_4_2
{
    float4 data[2];
};

struct _Array_std140_vector_float_4_16
{
    float4 data[16];
};

struct _Array_std140_vector_float_4_4
{
    float4 data[4];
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

cbuffer Draw2DPaint_std140 : register(b4, space0)
{
    float4 paint_gradient : packoffset(c0);
    float4 paint_geometry : packoffset(c1);
    _Array_std140_vector_float_4_2 paint_gradientRows : packoffset(c2);
    _Array_std140_vector_float_4_16 paint_stops : packoffset(c4);
    _Array_std140_vector_float_4_4 paint_offsets : packoffset(c20);
    float4 paint_pattern : packoffset(c24);
    _Array_std140_vector_float_4_2 paint_patternRows : packoffset(c25);
    float4 paint_patternSource : packoffset(c27);
    float4 paint_patternTexture : packoffset(c28);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float2 input_paintcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_draw2dFragment;

struct SPIRV_Cross_Input
{
    float2 input_texcoord : TEXCOORD0;
    float2 input_maskcoord : TEXCOORD1;
    float2 input_paintcoord : TEXCOORD2;
    float4 input_lightColor : TEXCOORD3;
    float3 input_darkColor : TEXCOORD4;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_draw2dFragment : SV_Target0;
};

void frag_main()
{
    bool _2491 = false;
    float2 _1251;
    if (draw_sources.x != 0.0f)
    {
        _1251 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _1251 = input_texcoord;
    }
    float4 _1275 = image.Sample(_image_sampler, _1251);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _1280 = _1275;
        float3 _1284 = _1280.xyz * _1280.w;
        float4 _3415 = _1280;
        _3415.x = _1284.x;
        _3415.y = _1284.y;
        _3415.z = _1284.z;
        _1275 = _3415;
    }
    float4 c;
    if (paint_patternTexture.z != 0.0f)
    {
        float4 _1294;
        do
        {
            float3 _1303 = float3(input_paintcoord, 1.0f);
            float2 _1317 = (float2(dot(paint_patternRows.data[0].xyz, _1303), dot(paint_patternRows.data[1].xyz, _1303)) / paint_pattern.xy) * paint_patternSource.xy;
            if (paint_patternTexture.w == 0.0f)
            {
                float4 _1347;
                do
                {
                    float2 _1348 = floor(_1317);
                    bool _1349;
                    if (paint_pattern.z == 3.0f)
                    {
                        if (_1348.x < 0.0f)
                        {
                            _1349 = true;
                        }
                        else
                        {
                            _1349 = _1348.x >= paint_patternSource.x;
                        }
                    }
                    else
                    {
                        _1349 = false;
                    }
                    if (_1349)
                    {
                        _1349 = true;
                    }
                    else
                    {
                        if (paint_pattern.w == 3.0f)
                        {
                            if (_1348.y < 0.0f)
                            {
                                _1349 = true;
                            }
                            else
                            {
                                _1349 = _1348.y >= paint_patternSource.y;
                            }
                        }
                        else
                        {
                            _1349 = false;
                        }
                    }
                    if (_1349)
                    {
                        _1347 = 0.0f.xxxx;
                        break;
                    }
                    float _1482;
                    do
                    {
                        if (paint_pattern.z == 1.0f)
                        {
                            _1482 = _1348.x - (paint_patternSource.x * floor(_1348.x / paint_patternSource.x));
                            break;
                        }
                        if (paint_pattern.z == 2.0f)
                        {
                            float _1496 = 2.0f * paint_patternSource.x;
                            float _1500 = _1348.x - (_1496 * floor(_1348.x / _1496));
                            float _1483;
                            if (_1500 < paint_patternSource.x)
                            {
                                _1483 = _1500;
                            }
                            else
                            {
                                _1483 = (_1496 - 1.0f) - _1500;
                            }
                            _1482 = _1483;
                            break;
                        }
                        _1482 = clamp(_1348.x, 0.0f, paint_patternSource.x - 1.0f);
                        break;
                    } while(false);
                    float _1514;
                    do
                    {
                        if (paint_pattern.w == 1.0f)
                        {
                            _1514 = _1348.y - (paint_patternSource.y * floor(_1348.y / paint_patternSource.y));
                            break;
                        }
                        if (paint_pattern.w == 2.0f)
                        {
                            float _1528 = 2.0f * paint_patternSource.y;
                            float _1532 = _1348.y - (_1528 * floor(_1348.y / _1528));
                            float _1515;
                            if (_1532 < paint_patternSource.y)
                            {
                                _1515 = _1532;
                            }
                            else
                            {
                                _1515 = (_1528 - 1.0f) - _1532;
                            }
                            _1514 = _1515;
                            break;
                        }
                        _1514 = clamp(_1348.y, 0.0f, paint_patternSource.y - 1.0f);
                        break;
                    } while(false);
                    _1348 = float2(_1482, _1514) - paint_patternSource.zw;
                    float2 _1419 = draw_region.zw * paint_patternTexture.xy;
                    bool _1550 = draw_flags.x != 0.0f;
                    float2 _1350;
                    if (_1550)
                    {
                        _1350 = _1419.yx;
                    }
                    else
                    {
                        _1350 = _1419;
                    }
                    if (any(bool2(_1348.x < 0.0f.xx.x, _1348.y < 0.0f.xx.y)))
                    {
                        _1349 = true;
                    }
                    else
                    {
                        _1349 = any(bool2(_1348.x >= _1350.x, _1348.y >= _1350.y));
                    }
                    if (_1349)
                    {
                        _1347 = 0.0f.xxxx;
                        break;
                    }
                    if (_1550)
                    {
                        _1348 = float2((_1419.x - 1.0f) - _1348.y, _1348.x);
                    }
                    _1348 += (draw_region.xy * paint_patternTexture.xy);
                    if (draw_sources.x != 0.0f)
                    {
                        float2 _1464 = _1348;
                        _1464.y = (paint_patternTexture.y - 1.0f) - _1464.y;
                        _1348 = _1464;
                    }
                    float4 _1557 = image.Load(int3(int3(int2(round(_1348)), 0).xy, 0));
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _1562 = _1557;
                        float3 _1566 = _1562.xyz * _1562.w;
                        float4 _3423 = _1562;
                        _3423.x = _1566.x;
                        _3423.y = _1566.y;
                        _3423.z = _1566.z;
                        _1557 = _3423;
                    }
                    _1347 = _1557;
                    break;
                } while(false);
                _1294 = _1347;
                break;
            }
            float2 _1327 = _1317 - 0.5f.xx;
            float2 _1328 = floor(_1327);
            float2 _1329 = _1327 - _1328;
            float4 _1576;
            do
            {
                float2 _1577 = _1328;
                bool _1578;
                if (paint_pattern.z == 3.0f)
                {
                    if (_1577.x < 0.0f)
                    {
                        _1578 = true;
                    }
                    else
                    {
                        _1578 = _1577.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _1578 = false;
                }
                if (_1578)
                {
                    _1578 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_1577.y < 0.0f)
                        {
                            _1578 = true;
                        }
                        else
                        {
                            _1578 = _1577.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _1578 = false;
                    }
                }
                if (_1578)
                {
                    _1576 = 0.0f.xxxx;
                    break;
                }
                float _1711;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _1711 = _1577.x - (paint_patternSource.x * floor(_1577.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _1725 = 2.0f * paint_patternSource.x;
                        float _1729 = _1577.x - (_1725 * floor(_1577.x / _1725));
                        float _1712;
                        if (_1729 < paint_patternSource.x)
                        {
                            _1712 = _1729;
                        }
                        else
                        {
                            _1712 = (_1725 - 1.0f) - _1729;
                        }
                        _1711 = _1712;
                        break;
                    }
                    _1711 = clamp(_1577.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _1743;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _1743 = _1577.y - (paint_patternSource.y * floor(_1577.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _1757 = 2.0f * paint_patternSource.y;
                        float _1761 = _1577.y - (_1757 * floor(_1577.y / _1757));
                        float _1744;
                        if (_1761 < paint_patternSource.y)
                        {
                            _1744 = _1761;
                        }
                        else
                        {
                            _1744 = (_1757 - 1.0f) - _1761;
                        }
                        _1743 = _1744;
                        break;
                    }
                    _1743 = clamp(_1577.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _1577 = float2(_1711, _1743) - paint_patternSource.zw;
                float2 _1648 = draw_region.zw * paint_patternTexture.xy;
                bool _1779 = draw_flags.x != 0.0f;
                float2 _1579;
                if (_1779)
                {
                    _1579 = _1648.yx;
                }
                else
                {
                    _1579 = _1648;
                }
                if (any(bool2(_1577.x < 0.0f.xx.x, _1577.y < 0.0f.xx.y)))
                {
                    _1578 = true;
                }
                else
                {
                    _1578 = any(bool2(_1577.x >= _1579.x, _1577.y >= _1579.y));
                }
                if (_1578)
                {
                    _1576 = 0.0f.xxxx;
                    break;
                }
                if (_1779)
                {
                    _1577 = float2((_1648.x - 1.0f) - _1577.y, _1577.x);
                }
                _1577 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1693 = _1577;
                    _1693.y = (paint_patternTexture.y - 1.0f) - _1693.y;
                    _1577 = _1693;
                }
                float4 _1786 = image.Load(int3(int3(int2(round(_1577)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _1791 = _1786;
                    float3 _1795 = _1791.xyz * _1791.w;
                    float4 _3431 = _1791;
                    _3431.x = _1795.x;
                    _3431.y = _1795.y;
                    _3431.z = _1795.z;
                    _1786 = _3431;
                }
                _1576 = _1786;
                break;
            } while(false);
            float4 _1805;
            do
            {
                float2 _1806 = _1328 + float2(1.0f, 0.0f);
                bool _1807;
                if (paint_pattern.z == 3.0f)
                {
                    if (_1806.x < 0.0f)
                    {
                        _1807 = true;
                    }
                    else
                    {
                        _1807 = _1806.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _1807 = false;
                }
                if (_1807)
                {
                    _1807 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_1806.y < 0.0f)
                        {
                            _1807 = true;
                        }
                        else
                        {
                            _1807 = _1806.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _1807 = false;
                    }
                }
                if (_1807)
                {
                    _1805 = 0.0f.xxxx;
                    break;
                }
                float _1940;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _1940 = _1806.x - (paint_patternSource.x * floor(_1806.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _1954 = 2.0f * paint_patternSource.x;
                        float _1958 = _1806.x - (_1954 * floor(_1806.x / _1954));
                        float _1941;
                        if (_1958 < paint_patternSource.x)
                        {
                            _1941 = _1958;
                        }
                        else
                        {
                            _1941 = (_1954 - 1.0f) - _1958;
                        }
                        _1940 = _1941;
                        break;
                    }
                    _1940 = clamp(_1806.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _1972;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _1972 = _1806.y - (paint_patternSource.y * floor(_1806.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _1986 = 2.0f * paint_patternSource.y;
                        float _1990 = _1806.y - (_1986 * floor(_1806.y / _1986));
                        float _1973;
                        if (_1990 < paint_patternSource.y)
                        {
                            _1973 = _1990;
                        }
                        else
                        {
                            _1973 = (_1986 - 1.0f) - _1990;
                        }
                        _1972 = _1973;
                        break;
                    }
                    _1972 = clamp(_1806.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _1806 = float2(_1940, _1972) - paint_patternSource.zw;
                float2 _1877 = draw_region.zw * paint_patternTexture.xy;
                bool _2008 = draw_flags.x != 0.0f;
                float2 _1808;
                if (_2008)
                {
                    _1808 = _1877.yx;
                }
                else
                {
                    _1808 = _1877;
                }
                if (any(bool2(_1806.x < 0.0f.xx.x, _1806.y < 0.0f.xx.y)))
                {
                    _1807 = true;
                }
                else
                {
                    _1807 = any(bool2(_1806.x >= _1808.x, _1806.y >= _1808.y));
                }
                if (_1807)
                {
                    _1805 = 0.0f.xxxx;
                    break;
                }
                if (_2008)
                {
                    _1806 = float2((_1877.x - 1.0f) - _1806.y, _1806.x);
                }
                _1806 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1922 = _1806;
                    _1922.y = (paint_patternTexture.y - 1.0f) - _1922.y;
                    _1806 = _1922;
                }
                float4 _2015 = image.Load(int3(int3(int2(round(_1806)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2020 = _2015;
                    float3 _2024 = _2020.xyz * _2020.w;
                    float4 _3439 = _2020;
                    _3439.x = _2024.x;
                    _3439.y = _2024.y;
                    _3439.z = _2024.z;
                    _2015 = _3439;
                }
                _1805 = _2015;
                break;
            } while(false);
            float4 _1334 = _1329.x.xxxx;
            float4 _2034;
            do
            {
                float2 _2035 = _1328 + float2(0.0f, 1.0f);
                bool _2036;
                if (paint_pattern.z == 3.0f)
                {
                    if (_2035.x < 0.0f)
                    {
                        _2036 = true;
                    }
                    else
                    {
                        _2036 = _2035.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _2036 = false;
                }
                if (_2036)
                {
                    _2036 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_2035.y < 0.0f)
                        {
                            _2036 = true;
                        }
                        else
                        {
                            _2036 = _2035.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _2036 = false;
                    }
                }
                if (_2036)
                {
                    _2034 = 0.0f.xxxx;
                    break;
                }
                float _2169;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _2169 = _2035.x - (paint_patternSource.x * floor(_2035.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _2183 = 2.0f * paint_patternSource.x;
                        float _2187 = _2035.x - (_2183 * floor(_2035.x / _2183));
                        float _2170;
                        if (_2187 < paint_patternSource.x)
                        {
                            _2170 = _2187;
                        }
                        else
                        {
                            _2170 = (_2183 - 1.0f) - _2187;
                        }
                        _2169 = _2170;
                        break;
                    }
                    _2169 = clamp(_2035.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _2201;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _2201 = _2035.y - (paint_patternSource.y * floor(_2035.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _2215 = 2.0f * paint_patternSource.y;
                        float _2219 = _2035.y - (_2215 * floor(_2035.y / _2215));
                        float _2202;
                        if (_2219 < paint_patternSource.y)
                        {
                            _2202 = _2219;
                        }
                        else
                        {
                            _2202 = (_2215 - 1.0f) - _2219;
                        }
                        _2201 = _2202;
                        break;
                    }
                    _2201 = clamp(_2035.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _2035 = float2(_2169, _2201) - paint_patternSource.zw;
                float2 _2106 = draw_region.zw * paint_patternTexture.xy;
                bool _2237 = draw_flags.x != 0.0f;
                float2 _2037;
                if (_2237)
                {
                    _2037 = _2106.yx;
                }
                else
                {
                    _2037 = _2106;
                }
                if (any(bool2(_2035.x < 0.0f.xx.x, _2035.y < 0.0f.xx.y)))
                {
                    _2036 = true;
                }
                else
                {
                    _2036 = any(bool2(_2035.x >= _2037.x, _2035.y >= _2037.y));
                }
                if (_2036)
                {
                    _2034 = 0.0f.xxxx;
                    break;
                }
                if (_2237)
                {
                    _2035 = float2((_2106.x - 1.0f) - _2035.y, _2035.x);
                }
                _2035 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2151 = _2035;
                    _2151.y = (paint_patternTexture.y - 1.0f) - _2151.y;
                    _2035 = _2151;
                }
                float4 _2244 = image.Load(int3(int3(int2(round(_2035)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2249 = _2244;
                    float3 _2253 = _2249.xyz * _2249.w;
                    float4 _3447 = _2249;
                    _3447.x = _2253.x;
                    _3447.y = _2253.y;
                    _3447.z = _2253.z;
                    _2244 = _3447;
                }
                _2034 = _2244;
                break;
            } while(false);
            float4 _2263;
            do
            {
                float2 _2264 = _1328 + 1.0f.xx;
                bool _2265;
                if (paint_pattern.z == 3.0f)
                {
                    if (_2264.x < 0.0f)
                    {
                        _2265 = true;
                    }
                    else
                    {
                        _2265 = _2264.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _2265 = false;
                }
                if (_2265)
                {
                    _2265 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_2264.y < 0.0f)
                        {
                            _2265 = true;
                        }
                        else
                        {
                            _2265 = _2264.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _2265 = false;
                    }
                }
                if (_2265)
                {
                    _2263 = 0.0f.xxxx;
                    break;
                }
                float _2398;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _2398 = _2264.x - (paint_patternSource.x * floor(_2264.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _2412 = 2.0f * paint_patternSource.x;
                        float _2416 = _2264.x - (_2412 * floor(_2264.x / _2412));
                        float _2399;
                        if (_2416 < paint_patternSource.x)
                        {
                            _2399 = _2416;
                        }
                        else
                        {
                            _2399 = (_2412 - 1.0f) - _2416;
                        }
                        _2398 = _2399;
                        break;
                    }
                    _2398 = clamp(_2264.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _2430;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _2430 = _2264.y - (paint_patternSource.y * floor(_2264.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _2444 = 2.0f * paint_patternSource.y;
                        float _2448 = _2264.y - (_2444 * floor(_2264.y / _2444));
                        float _2431;
                        if (_2448 < paint_patternSource.y)
                        {
                            _2431 = _2448;
                        }
                        else
                        {
                            _2431 = (_2444 - 1.0f) - _2448;
                        }
                        _2430 = _2431;
                        break;
                    }
                    _2430 = clamp(_2264.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _2264 = float2(_2398, _2430) - paint_patternSource.zw;
                float2 _2335 = draw_region.zw * paint_patternTexture.xy;
                bool _2466 = draw_flags.x != 0.0f;
                float2 _2266;
                if (_2466)
                {
                    _2266 = _2335.yx;
                }
                else
                {
                    _2266 = _2335;
                }
                if (any(bool2(_2264.x < 0.0f.xx.x, _2264.y < 0.0f.xx.y)))
                {
                    _2265 = true;
                }
                else
                {
                    _2265 = any(bool2(_2264.x >= _2266.x, _2264.y >= _2266.y));
                }
                if (_2265)
                {
                    _2263 = 0.0f.xxxx;
                    break;
                }
                if (_2466)
                {
                    _2264 = float2((_2335.x - 1.0f) - _2264.y, _2264.x);
                }
                _2264 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2380 = _2264;
                    _2380.y = (paint_patternTexture.y - 1.0f) - _2380.y;
                    _2264 = _2380;
                }
                float4 _2473 = image.Load(int3(int3(int2(round(_2264)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2478 = _2473;
                    float3 _2482 = _2478.xyz * _2478.w;
                    float4 _3455 = _2478;
                    _3455.x = _2482.x;
                    _3455.y = _2482.y;
                    _3455.z = _2482.z;
                    _2473 = _3455;
                }
                _2263 = _2473;
                break;
            } while(false);
            _1294 = lerp(lerp(_1576, _1805, _1334), lerp(_2034, _2263, _1334), _1329.y.xxxx);
            break;
        } while(false);
        c = _1294;
    }
    else
    {
        c = _1275;
    }
    if (paint_gradient.x != 0.0f)
    {
        _2491 = false;
        float4 _2492;
        do
        {
            float3 _2506 = float3(input_paintcoord, 1.0f);
            float2 _2512 = float2(dot(paint_gradientRows.data[0].xyz, _2506), dot(paint_gradientRows.data[1].xyz, _2506));
            float2 _2518 = paint_geometry.zw - paint_geometry.xy;
            float _2493;
            if (paint_gradient.x == 1.0f)
            {
                _2493 = dot(_2512 - paint_geometry.xy, _2518) / dot(_2518, _2518);
            }
            else
            {
                _2493 = length(_2512 - paint_geometry.xy) / paint_geometry.z;
            }
            if (paint_gradient.x == 3.0f)
            {
                float2 _2547 = float2(paint_gradientRows.data[0].w, paint_gradientRows.data[1].w);
                float2 _2550 = paint_geometry.xy - _2547;
                float2 _2551 = _2512 - _2547;
                float _2556 = paint_geometry.z - paint_geometry.w;
                float _2562 = max(max(length(_2550), length(_2551)), max(paint_geometry.w, abs(_2556)));
                float2 _2564 = _2550 / _2562.xx;
                float2 _2566 = _2551 / _2562.xx;
                float _2567 = paint_geometry.w / _2562;
                float _2568 = _2556 / _2562;
                float _2571 = dot(_2564, _2564) - (_2568 * _2568);
                float _2574 = dot(_2566, _2564) + (_2567 * _2568);
                float _2575 = (-2.0f) * _2574;
                float _2578 = dot(_2566, _2566) - (_2567 * _2567);
                if (abs(_2571) < 9.9999999747524270787835121154785e-07f)
                {
                    if (abs(_2575) < 9.9999999747524270787835121154785e-07f)
                    {
                        if (abs(_2578) > 9.9999999747524270787835121154785e-07f)
                        {
                            _2491 = true;
                            _2492 = 0.0f.xxxx;
                            break;
                        }
                        _2493 = 0.0f;
                    }
                    else
                    {
                        _2493 = (-_2578) / _2575;
                    }
                    if ((_2567 + (_2493 * _2568)) < 0.0f)
                    {
                        _2491 = true;
                        _2492 = 0.0f.xxxx;
                        break;
                    }
                }
                else
                {
                    float _2585 = (4.0f * (_2574 * _2574)) - ((4.0f * _2571) * _2578);
                    if (_2585 < 0.0f)
                    {
                        _2491 = true;
                        _2492 = 0.0f.xxxx;
                        break;
                    }
                    if (_2575 >= 0.0f)
                    {
                        _2493 = sqrt(_2585);
                    }
                    else
                    {
                        _2493 = -sqrt(_2585);
                    }
                    float _2596 = _2493;
                    float _2598 = (-0.5f) * (_2575 + _2596);
                    float _2599 = _2598 / _2571;
                    if (_2598 == 0.0f)
                    {
                        _2493 = _2599;
                    }
                    else
                    {
                        _2493 = _2578 / _2598;
                    }
                    bool _2607 = (_2567 + (_2599 * _2568)) >= 0.0f;
                    bool _2611 = (_2567 + (_2493 * _2568)) >= 0.0f;
                    bool _2494;
                    if (!_2607)
                    {
                        _2494 = !_2611;
                    }
                    else
                    {
                        _2494 = false;
                    }
                    if (_2494)
                    {
                        _2491 = true;
                        _2492 = 0.0f.xxxx;
                        break;
                    }
                    if (_2607)
                    {
                        _2494 = _2611;
                    }
                    else
                    {
                        _2494 = false;
                    }
                    if (_2494)
                    {
                        _2493 = max(_2599, _2493);
                    }
                    else
                    {
                        if (_2607)
                        {
                            _2493 = _2599;
                        }
                    }
                }
            }
            if (paint_gradient.y == 1.0f)
            {
                _2493 -= floor(_2493);
            }
            if (paint_gradient.y == 2.0f)
            {
                _2493 = 1.0f - abs((_2493 - (2.0f * floor(_2493 * 0.5f))) - 1.0f);
            }
            int _2676 = int(paint_gradient.z);
            float4 _2751 = paint_stops.data[0];
            if (paint_gradient.w == 0.0f)
            {
                float4 _2756 = _2751;
                float3 _2760 = _2756.xyz * _2756.w;
                float4 _3461 = _2756;
                _3461.x = _2760.x;
                _3461.y = _2760.y;
                _3461.z = _2760.z;
                _2751 = _3461;
            }
            if (paint_gradient.w == 2.0f)
            {
                float _2790;
                if (_2751.x <= 0.003130800090730190277099609375f)
                {
                    _2790 = 12.9200000762939453125f * _2751.x;
                }
                else
                {
                    _2790 = (1.05499994754791259765625f * pow(_2751.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2802;
                if (_2751.y <= 0.003130800090730190277099609375f)
                {
                    _2802 = 12.9200000762939453125f * _2751.y;
                }
                else
                {
                    _2802 = (1.05499994754791259765625f * pow(_2751.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2814;
                if (_2751.z <= 0.003130800090730190277099609375f)
                {
                    _2814 = 12.9200000762939453125f * _2751.z;
                }
                else
                {
                    _2814 = (1.05499994754791259765625f * pow(_2751.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float3 _2789 = float3(_2790, _2802, _2814);
                float4 _3466 = _2751;
                _3466.x = _2789.x;
                _3466.y = _2789.y;
                _3466.z = _2789.z;
                _2751 = _3466;
            }
            if (_2493 < paint_offsets.data[0].x)
            {
                float4 _2826 = _2751;
                if (paint_gradient.w == 2.0f)
                {
                    float _2863;
                    if (_2826.x <= 0.040449999272823333740234375f)
                    {
                        _2863 = _2826.x * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2863 = pow((_2826.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2875;
                    if (_2826.y <= 0.040449999272823333740234375f)
                    {
                        _2875 = _2826.y * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2875 = pow((_2826.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2887;
                    if (_2826.z <= 0.040449999272823333740234375f)
                    {
                        _2887 = _2826.z * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2887 = pow((_2826.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float4 _3472 = _2826;
                    _3472.x = _2863;
                    _3472.y = _2875;
                    _3472.z = _2887;
                    _2826 = _3472;
                }
                if (paint_gradient.w != 0.0f)
                {
                    float4 _2850 = _2826;
                    float3 _2854 = _2850.xyz * _2850.w;
                    float4 _3479 = _2850;
                    _3479.x = _2854.x;
                    _3479.y = _2854.y;
                    _3479.z = _2854.z;
                    _2826 = _3479;
                }
                _2491 = true;
                _2492 = _2826;
                break;
            }
            float4 _2496 = _2751;
            float _2495 = paint_offsets.data[0].x;
            int _2497 = 1;
            float _2938;
            float _2950;
            float _2962;
            float _3011;
            float _3023;
            float _3035;
            for (;;)
            {
                if (!(_2497 < 16))
                {
                    break;
                }
                if (_2497 >= _2676)
                {
                    break;
                }
                int _2709 = _2497 / 4;
                int _2712 = _2497 - 4 * (_2497 / 4);
                float4 _2899 = paint_stops.data[_2497];
                if (paint_gradient.w == 0.0f)
                {
                    float4 _2904 = _2899;
                    float3 _2908 = _2904.xyz * _2904.w;
                    float4 _3485 = _2904;
                    _3485.x = _2908.x;
                    _3485.y = _2908.y;
                    _3485.z = _2908.z;
                    _2899 = _3485;
                }
                if (paint_gradient.w == 2.0f)
                {
                    if (_2899.x <= 0.003130800090730190277099609375f)
                    {
                        _2938 = 12.9200000762939453125f * _2899.x;
                    }
                    else
                    {
                        _2938 = (1.05499994754791259765625f * pow(_2899.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2899.y <= 0.003130800090730190277099609375f)
                    {
                        _2950 = 12.9200000762939453125f * _2899.y;
                    }
                    else
                    {
                        _2950 = (1.05499994754791259765625f * pow(_2899.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2899.z <= 0.003130800090730190277099609375f)
                    {
                        _2962 = 12.9200000762939453125f * _2899.z;
                    }
                    else
                    {
                        _2962 = (1.05499994754791259765625f * pow(_2899.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float3 _2937 = float3(_2938, _2950, _2962);
                    float4 _3490 = _2899;
                    _3490.x = _2937.x;
                    _3490.y = _2937.y;
                    _3490.z = _2937.z;
                    _2899 = _3490;
                }
                if (_2493 < paint_offsets.data[_2709][_2712])
                {
                    float4 _2974 = lerp(_2496, _2899, ((_2493 - _2495) / (paint_offsets.data[_2709][_2712] - _2495)).xxxx);
                    if (paint_gradient.w == 2.0f)
                    {
                        if (_2974.x <= 0.040449999272823333740234375f)
                        {
                            _3011 = _2974.x * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3011 = pow((_2974.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2974.y <= 0.040449999272823333740234375f)
                        {
                            _3023 = _2974.y * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3023 = pow((_2974.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2974.z <= 0.040449999272823333740234375f)
                        {
                            _3035 = _2974.z * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3035 = pow((_2974.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        float4 _3496 = _2974;
                        _3496.x = _3011;
                        _3496.y = _3023;
                        _3496.z = _3035;
                        _2974 = _3496;
                    }
                    if (paint_gradient.w != 0.0f)
                    {
                        float4 _2998 = _2974;
                        float3 _3002 = _2998.xyz * _2998.w;
                        float4 _3503 = _2998;
                        _3503.x = _3002.x;
                        _3503.y = _3002.y;
                        _3503.z = _3002.z;
                        _2974 = _3503;
                    }
                    _2491 = true;
                    _2492 = _2974;
                    break;
                }
                _2496 = _2899;
                _2495 = paint_offsets.data[_2709][_2712];
                _2497++;
                continue;
            }
            if (_2491)
            {
                break;
            }
            float4 _3047 = _2496;
            if (paint_gradient.w == 2.0f)
            {
                float _3084;
                if (_3047.x <= 0.040449999272823333740234375f)
                {
                    _3084 = _3047.x * 0.077399380505084991455078125f;
                }
                else
                {
                    _3084 = pow((_3047.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3096;
                if (_3047.y <= 0.040449999272823333740234375f)
                {
                    _3096 = _3047.y * 0.077399380505084991455078125f;
                }
                else
                {
                    _3096 = pow((_3047.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3108;
                if (_3047.z <= 0.040449999272823333740234375f)
                {
                    _3108 = _3047.z * 0.077399380505084991455078125f;
                }
                else
                {
                    _3108 = pow((_3047.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float4 _3508 = _3047;
                _3508.x = _3084;
                _3508.y = _3096;
                _3508.z = _3108;
                _3047 = _3508;
            }
            if (paint_gradient.w != 0.0f)
            {
                float4 _3071 = _3047;
                float3 _3075 = _3071.xyz * _3071.w;
                float4 _3515 = _3071;
                _3515.x = _3075.x;
                _3515.y = _3075.y;
                _3515.z = _3075.z;
                _3047 = _3515;
            }
            _2491 = true;
            _2492 = _3047;
            break;
        } while(false);
        c *= _2492;
    }
    float2 _3404 = input_maskcoord;
    float4 _3405 = input_lightColor;
    float3 _3406 = input_darkColor;
    float4 _3120 = c;
    float _3121;
    if (draw_flags.z != 0.0f)
    {
        float2 _3270;
        if (draw_sources.y != 0.0f)
        {
            _3270 = float2(_3404.x, 1.0f - _3404.y);
        }
        else
        {
            _3270 = _3404;
        }
        float4 _3291 = maskImage.Sample(_maskImage_sampler, _3270);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _3296 = _3291;
            float3 _3300 = _3296.xyz * _3296.w;
            float4 _3521 = _3296;
            _3521.x = _3300.x;
            _3521.y = _3300.y;
            _3521.z = _3300.z;
            _3291 = _3521;
        }
        bool _3204;
        if (draw_flags.z == 2.0f)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw_flags.z == 4.0f;
        }
        float _3205;
        if (_3204)
        {
            _3205 = dot(_3291.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _3205 = _3291.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw_flags.z == 6.0f;
        }
        if (_3204)
        {
            float3 _3206;
            if (_3291.w > 0.0f)
            {
                _3206 = clamp(_3291.xyz / _3291.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _3206 = 0.0f.xxx;
            }
            float _3318;
            if (_3206.x <= 0.003130800090730190277099609375f)
            {
                _3318 = 12.9200000762939453125f * _3206.x;
            }
            else
            {
                _3318 = (1.05499994754791259765625f * pow(_3206.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3330;
            if (_3206.y <= 0.003130800090730190277099609375f)
            {
                _3330 = 12.9200000762939453125f * _3206.y;
            }
            else
            {
                _3330 = (1.05499994754791259765625f * pow(_3206.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3342;
            if (_3206.z <= 0.003130800090730190277099609375f)
            {
                _3342 = 12.9200000762939453125f * _3206.z;
            }
            else
            {
                _3342 = (1.05499994754791259765625f * pow(_3206.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _3205 = dot(float3(_3318, _3330, _3342), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _3291.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw_flags.z == 4.0f;
        }
        if (_3204)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw_flags.z == 6.0f;
        }
        if (_3204)
        {
            _3205 = 1.0f - _3205;
        }
        _3121 = _3205;
    }
    else
    {
        _3121 = 1.0f;
    }
    float4 _3136 = _3120;
    float3 _3151 = (_3136.xyz * _3405.xyz) + ((_3136.w.xxx - _3136.xyz) * _3406);
    float4 _3527 = _3136;
    _3527.x = _3151.x;
    _3527.y = _3151.y;
    _3527.z = _3151.z;
    float4 _3160 = _3527 * _3405.w;
    _3120 = _3160;
    float4 _3122 = (_3160 * _3121) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _3123;
    if (draw_sources.w != 0.0f)
    {
        _3123 = _3122.w > 0.0f;
    }
    else
    {
        _3123 = false;
    }
    if (_3123)
    {
        float3 _3191 = clamp(_3122.xyz / _3122.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _3356 = _3191.x;
        float _3363;
        if (_3356 <= 0.003130800090730190277099609375f)
        {
            _3363 = 12.9200000762939453125f * _3356;
        }
        else
        {
            _3363 = (1.05499994754791259765625f * pow(_3356, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3358 = _3191.y;
        float _3375;
        if (_3358 <= 0.003130800090730190277099609375f)
        {
            _3375 = 12.9200000762939453125f * _3358;
        }
        else
        {
            _3375 = (1.05499994754791259765625f * pow(_3358, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3360 = _3191.z;
        float _3387;
        if (_3360 <= 0.003130800090730190277099609375f)
        {
            _3387 = 12.9200000762939453125f * _3360;
        }
        else
        {
            _3387 = (1.05499994754791259765625f * pow(_3360, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _3193 = _3122;
        float3 _3195 = float3(_3363, _3375, _3387) * _3193.w;
        float4 _3533 = _3193;
        _3533.x = _3195.x;
        _3533.y = _3195.y;
        _3533.z = _3195.z;
        _3122 = _3533;
    }
    entryPointParam_draw2dFragment = _3122;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_paintcoord = stage_input.input_paintcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_draw2dFragment = entryPointParam_draw2dFragment;
    return stage_output;
}
