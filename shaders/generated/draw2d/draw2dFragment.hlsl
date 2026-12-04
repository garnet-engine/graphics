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
    bool _2488 = false;
    float2 _1248;
    if (draw_sources.x != 0.0f)
    {
        _1248 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _1248 = input_texcoord;
    }
    float4 _1272 = image.Sample(_image_sampler, _1248);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _1277 = _1272;
        float3 _1281 = _1277.xyz * _1277.w;
        float4 _3412 = _1277;
        _3412.x = _1281.x;
        _3412.y = _1281.y;
        _3412.z = _1281.z;
        _1272 = _3412;
    }
    float4 c;
    if (paint_patternTexture.z != 0.0f)
    {
        float4 _1291;
        do
        {
            float3 _1300 = float3(input_paintcoord, 1.0f);
            float2 _1314 = (float2(dot(paint_patternRows.data[0].xyz, _1300), dot(paint_patternRows.data[1].xyz, _1300)) / paint_pattern.xy) * paint_patternSource.xy;
            if (paint_patternTexture.w == 0.0f)
            {
                float4 _1344;
                do
                {
                    float2 _1345 = floor(_1314);
                    bool _1346;
                    if (paint_pattern.z == 3.0f)
                    {
                        if (_1345.x < 0.0f)
                        {
                            _1346 = true;
                        }
                        else
                        {
                            _1346 = _1345.x >= paint_patternSource.x;
                        }
                    }
                    else
                    {
                        _1346 = false;
                    }
                    if (_1346)
                    {
                        _1346 = true;
                    }
                    else
                    {
                        if (paint_pattern.w == 3.0f)
                        {
                            if (_1345.y < 0.0f)
                            {
                                _1346 = true;
                            }
                            else
                            {
                                _1346 = _1345.y >= paint_patternSource.y;
                            }
                        }
                        else
                        {
                            _1346 = false;
                        }
                    }
                    if (_1346)
                    {
                        _1344 = 0.0f.xxxx;
                        break;
                    }
                    float _1479;
                    do
                    {
                        if (paint_pattern.z == 1.0f)
                        {
                            _1479 = _1345.x - (paint_patternSource.x * floor(_1345.x / paint_patternSource.x));
                            break;
                        }
                        if (paint_pattern.z == 2.0f)
                        {
                            float _1493 = 2.0f * paint_patternSource.x;
                            float _1497 = _1345.x - (_1493 * floor(_1345.x / _1493));
                            float _1480;
                            if (_1497 < paint_patternSource.x)
                            {
                                _1480 = _1497;
                            }
                            else
                            {
                                _1480 = (_1493 - 1.0f) - _1497;
                            }
                            _1479 = _1480;
                            break;
                        }
                        _1479 = clamp(_1345.x, 0.0f, paint_patternSource.x - 1.0f);
                        break;
                    } while(false);
                    float _1511;
                    do
                    {
                        if (paint_pattern.w == 1.0f)
                        {
                            _1511 = _1345.y - (paint_patternSource.y * floor(_1345.y / paint_patternSource.y));
                            break;
                        }
                        if (paint_pattern.w == 2.0f)
                        {
                            float _1525 = 2.0f * paint_patternSource.y;
                            float _1529 = _1345.y - (_1525 * floor(_1345.y / _1525));
                            float _1512;
                            if (_1529 < paint_patternSource.y)
                            {
                                _1512 = _1529;
                            }
                            else
                            {
                                _1512 = (_1525 - 1.0f) - _1529;
                            }
                            _1511 = _1512;
                            break;
                        }
                        _1511 = clamp(_1345.y, 0.0f, paint_patternSource.y - 1.0f);
                        break;
                    } while(false);
                    _1345 = float2(_1479, _1511) - paint_patternSource.zw;
                    float2 _1416 = draw_region.zw * paint_patternTexture.xy;
                    bool _1547 = draw_flags.x != 0.0f;
                    float2 _1347;
                    if (_1547)
                    {
                        _1347 = _1416.yx;
                    }
                    else
                    {
                        _1347 = _1416;
                    }
                    if (any(bool2(_1345.x < 0.0f.xx.x, _1345.y < 0.0f.xx.y)))
                    {
                        _1346 = true;
                    }
                    else
                    {
                        _1346 = any(bool2(_1345.x >= _1347.x, _1345.y >= _1347.y));
                    }
                    if (_1346)
                    {
                        _1344 = 0.0f.xxxx;
                        break;
                    }
                    if (_1547)
                    {
                        _1345 = float2((_1416.x - 1.0f) - _1345.y, _1345.x);
                    }
                    _1345 += (draw_region.xy * paint_patternTexture.xy);
                    if (draw_sources.x != 0.0f)
                    {
                        float2 _1461 = _1345;
                        _1461.y = (paint_patternTexture.y - 1.0f) - _1461.y;
                        _1345 = _1461;
                    }
                    float4 _1554 = image.Load(int3(int3(int2(round(_1345)), 0).xy, 0));
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _1559 = _1554;
                        float3 _1563 = _1559.xyz * _1559.w;
                        float4 _3420 = _1559;
                        _3420.x = _1563.x;
                        _3420.y = _1563.y;
                        _3420.z = _1563.z;
                        _1554 = _3420;
                    }
                    _1344 = _1554;
                    break;
                } while(false);
                _1291 = _1344;
                break;
            }
            float2 _1324 = _1314 - 0.5f.xx;
            float2 _1325 = floor(_1324);
            float2 _1326 = _1324 - _1325;
            float4 _1573;
            do
            {
                float2 _1574 = _1325;
                bool _1575;
                if (paint_pattern.z == 3.0f)
                {
                    if (_1574.x < 0.0f)
                    {
                        _1575 = true;
                    }
                    else
                    {
                        _1575 = _1574.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _1575 = false;
                }
                if (_1575)
                {
                    _1575 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_1574.y < 0.0f)
                        {
                            _1575 = true;
                        }
                        else
                        {
                            _1575 = _1574.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _1575 = false;
                    }
                }
                if (_1575)
                {
                    _1573 = 0.0f.xxxx;
                    break;
                }
                float _1708;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _1708 = _1574.x - (paint_patternSource.x * floor(_1574.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _1722 = 2.0f * paint_patternSource.x;
                        float _1726 = _1574.x - (_1722 * floor(_1574.x / _1722));
                        float _1709;
                        if (_1726 < paint_patternSource.x)
                        {
                            _1709 = _1726;
                        }
                        else
                        {
                            _1709 = (_1722 - 1.0f) - _1726;
                        }
                        _1708 = _1709;
                        break;
                    }
                    _1708 = clamp(_1574.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _1740;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _1740 = _1574.y - (paint_patternSource.y * floor(_1574.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _1754 = 2.0f * paint_patternSource.y;
                        float _1758 = _1574.y - (_1754 * floor(_1574.y / _1754));
                        float _1741;
                        if (_1758 < paint_patternSource.y)
                        {
                            _1741 = _1758;
                        }
                        else
                        {
                            _1741 = (_1754 - 1.0f) - _1758;
                        }
                        _1740 = _1741;
                        break;
                    }
                    _1740 = clamp(_1574.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _1574 = float2(_1708, _1740) - paint_patternSource.zw;
                float2 _1645 = draw_region.zw * paint_patternTexture.xy;
                bool _1776 = draw_flags.x != 0.0f;
                float2 _1576;
                if (_1776)
                {
                    _1576 = _1645.yx;
                }
                else
                {
                    _1576 = _1645;
                }
                if (any(bool2(_1574.x < 0.0f.xx.x, _1574.y < 0.0f.xx.y)))
                {
                    _1575 = true;
                }
                else
                {
                    _1575 = any(bool2(_1574.x >= _1576.x, _1574.y >= _1576.y));
                }
                if (_1575)
                {
                    _1573 = 0.0f.xxxx;
                    break;
                }
                if (_1776)
                {
                    _1574 = float2((_1645.x - 1.0f) - _1574.y, _1574.x);
                }
                _1574 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1690 = _1574;
                    _1690.y = (paint_patternTexture.y - 1.0f) - _1690.y;
                    _1574 = _1690;
                }
                float4 _1783 = image.Load(int3(int3(int2(round(_1574)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _1788 = _1783;
                    float3 _1792 = _1788.xyz * _1788.w;
                    float4 _3428 = _1788;
                    _3428.x = _1792.x;
                    _3428.y = _1792.y;
                    _3428.z = _1792.z;
                    _1783 = _3428;
                }
                _1573 = _1783;
                break;
            } while(false);
            float4 _1802;
            do
            {
                float2 _1803 = _1325 + float2(1.0f, 0.0f);
                bool _1804;
                if (paint_pattern.z == 3.0f)
                {
                    if (_1803.x < 0.0f)
                    {
                        _1804 = true;
                    }
                    else
                    {
                        _1804 = _1803.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _1804 = false;
                }
                if (_1804)
                {
                    _1804 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_1803.y < 0.0f)
                        {
                            _1804 = true;
                        }
                        else
                        {
                            _1804 = _1803.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _1804 = false;
                    }
                }
                if (_1804)
                {
                    _1802 = 0.0f.xxxx;
                    break;
                }
                float _1937;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _1937 = _1803.x - (paint_patternSource.x * floor(_1803.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _1951 = 2.0f * paint_patternSource.x;
                        float _1955 = _1803.x - (_1951 * floor(_1803.x / _1951));
                        float _1938;
                        if (_1955 < paint_patternSource.x)
                        {
                            _1938 = _1955;
                        }
                        else
                        {
                            _1938 = (_1951 - 1.0f) - _1955;
                        }
                        _1937 = _1938;
                        break;
                    }
                    _1937 = clamp(_1803.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _1969;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _1969 = _1803.y - (paint_patternSource.y * floor(_1803.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _1983 = 2.0f * paint_patternSource.y;
                        float _1987 = _1803.y - (_1983 * floor(_1803.y / _1983));
                        float _1970;
                        if (_1987 < paint_patternSource.y)
                        {
                            _1970 = _1987;
                        }
                        else
                        {
                            _1970 = (_1983 - 1.0f) - _1987;
                        }
                        _1969 = _1970;
                        break;
                    }
                    _1969 = clamp(_1803.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _1803 = float2(_1937, _1969) - paint_patternSource.zw;
                float2 _1874 = draw_region.zw * paint_patternTexture.xy;
                bool _2005 = draw_flags.x != 0.0f;
                float2 _1805;
                if (_2005)
                {
                    _1805 = _1874.yx;
                }
                else
                {
                    _1805 = _1874;
                }
                if (any(bool2(_1803.x < 0.0f.xx.x, _1803.y < 0.0f.xx.y)))
                {
                    _1804 = true;
                }
                else
                {
                    _1804 = any(bool2(_1803.x >= _1805.x, _1803.y >= _1805.y));
                }
                if (_1804)
                {
                    _1802 = 0.0f.xxxx;
                    break;
                }
                if (_2005)
                {
                    _1803 = float2((_1874.x - 1.0f) - _1803.y, _1803.x);
                }
                _1803 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1919 = _1803;
                    _1919.y = (paint_patternTexture.y - 1.0f) - _1919.y;
                    _1803 = _1919;
                }
                float4 _2012 = image.Load(int3(int3(int2(round(_1803)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2017 = _2012;
                    float3 _2021 = _2017.xyz * _2017.w;
                    float4 _3436 = _2017;
                    _3436.x = _2021.x;
                    _3436.y = _2021.y;
                    _3436.z = _2021.z;
                    _2012 = _3436;
                }
                _1802 = _2012;
                break;
            } while(false);
            float4 _1331 = _1326.x.xxxx;
            float4 _2031;
            do
            {
                float2 _2032 = _1325 + float2(0.0f, 1.0f);
                bool _2033;
                if (paint_pattern.z == 3.0f)
                {
                    if (_2032.x < 0.0f)
                    {
                        _2033 = true;
                    }
                    else
                    {
                        _2033 = _2032.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _2033 = false;
                }
                if (_2033)
                {
                    _2033 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_2032.y < 0.0f)
                        {
                            _2033 = true;
                        }
                        else
                        {
                            _2033 = _2032.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _2033 = false;
                    }
                }
                if (_2033)
                {
                    _2031 = 0.0f.xxxx;
                    break;
                }
                float _2166;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _2166 = _2032.x - (paint_patternSource.x * floor(_2032.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _2180 = 2.0f * paint_patternSource.x;
                        float _2184 = _2032.x - (_2180 * floor(_2032.x / _2180));
                        float _2167;
                        if (_2184 < paint_patternSource.x)
                        {
                            _2167 = _2184;
                        }
                        else
                        {
                            _2167 = (_2180 - 1.0f) - _2184;
                        }
                        _2166 = _2167;
                        break;
                    }
                    _2166 = clamp(_2032.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _2198;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _2198 = _2032.y - (paint_patternSource.y * floor(_2032.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _2212 = 2.0f * paint_patternSource.y;
                        float _2216 = _2032.y - (_2212 * floor(_2032.y / _2212));
                        float _2199;
                        if (_2216 < paint_patternSource.y)
                        {
                            _2199 = _2216;
                        }
                        else
                        {
                            _2199 = (_2212 - 1.0f) - _2216;
                        }
                        _2198 = _2199;
                        break;
                    }
                    _2198 = clamp(_2032.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _2032 = float2(_2166, _2198) - paint_patternSource.zw;
                float2 _2103 = draw_region.zw * paint_patternTexture.xy;
                bool _2234 = draw_flags.x != 0.0f;
                float2 _2034;
                if (_2234)
                {
                    _2034 = _2103.yx;
                }
                else
                {
                    _2034 = _2103;
                }
                if (any(bool2(_2032.x < 0.0f.xx.x, _2032.y < 0.0f.xx.y)))
                {
                    _2033 = true;
                }
                else
                {
                    _2033 = any(bool2(_2032.x >= _2034.x, _2032.y >= _2034.y));
                }
                if (_2033)
                {
                    _2031 = 0.0f.xxxx;
                    break;
                }
                if (_2234)
                {
                    _2032 = float2((_2103.x - 1.0f) - _2032.y, _2032.x);
                }
                _2032 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2148 = _2032;
                    _2148.y = (paint_patternTexture.y - 1.0f) - _2148.y;
                    _2032 = _2148;
                }
                float4 _2241 = image.Load(int3(int3(int2(round(_2032)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2246 = _2241;
                    float3 _2250 = _2246.xyz * _2246.w;
                    float4 _3444 = _2246;
                    _3444.x = _2250.x;
                    _3444.y = _2250.y;
                    _3444.z = _2250.z;
                    _2241 = _3444;
                }
                _2031 = _2241;
                break;
            } while(false);
            float4 _2260;
            do
            {
                float2 _2261 = _1325 + 1.0f.xx;
                bool _2262;
                if (paint_pattern.z == 3.0f)
                {
                    if (_2261.x < 0.0f)
                    {
                        _2262 = true;
                    }
                    else
                    {
                        _2262 = _2261.x >= paint_patternSource.x;
                    }
                }
                else
                {
                    _2262 = false;
                }
                if (_2262)
                {
                    _2262 = true;
                }
                else
                {
                    if (paint_pattern.w == 3.0f)
                    {
                        if (_2261.y < 0.0f)
                        {
                            _2262 = true;
                        }
                        else
                        {
                            _2262 = _2261.y >= paint_patternSource.y;
                        }
                    }
                    else
                    {
                        _2262 = false;
                    }
                }
                if (_2262)
                {
                    _2260 = 0.0f.xxxx;
                    break;
                }
                float _2395;
                do
                {
                    if (paint_pattern.z == 1.0f)
                    {
                        _2395 = _2261.x - (paint_patternSource.x * floor(_2261.x / paint_patternSource.x));
                        break;
                    }
                    if (paint_pattern.z == 2.0f)
                    {
                        float _2409 = 2.0f * paint_patternSource.x;
                        float _2413 = _2261.x - (_2409 * floor(_2261.x / _2409));
                        float _2396;
                        if (_2413 < paint_patternSource.x)
                        {
                            _2396 = _2413;
                        }
                        else
                        {
                            _2396 = (_2409 - 1.0f) - _2413;
                        }
                        _2395 = _2396;
                        break;
                    }
                    _2395 = clamp(_2261.x, 0.0f, paint_patternSource.x - 1.0f);
                    break;
                } while(false);
                float _2427;
                do
                {
                    if (paint_pattern.w == 1.0f)
                    {
                        _2427 = _2261.y - (paint_patternSource.y * floor(_2261.y / paint_patternSource.y));
                        break;
                    }
                    if (paint_pattern.w == 2.0f)
                    {
                        float _2441 = 2.0f * paint_patternSource.y;
                        float _2445 = _2261.y - (_2441 * floor(_2261.y / _2441));
                        float _2428;
                        if (_2445 < paint_patternSource.y)
                        {
                            _2428 = _2445;
                        }
                        else
                        {
                            _2428 = (_2441 - 1.0f) - _2445;
                        }
                        _2427 = _2428;
                        break;
                    }
                    _2427 = clamp(_2261.y, 0.0f, paint_patternSource.y - 1.0f);
                    break;
                } while(false);
                _2261 = float2(_2395, _2427) - paint_patternSource.zw;
                float2 _2332 = draw_region.zw * paint_patternTexture.xy;
                bool _2463 = draw_flags.x != 0.0f;
                float2 _2263;
                if (_2463)
                {
                    _2263 = _2332.yx;
                }
                else
                {
                    _2263 = _2332;
                }
                if (any(bool2(_2261.x < 0.0f.xx.x, _2261.y < 0.0f.xx.y)))
                {
                    _2262 = true;
                }
                else
                {
                    _2262 = any(bool2(_2261.x >= _2263.x, _2261.y >= _2263.y));
                }
                if (_2262)
                {
                    _2260 = 0.0f.xxxx;
                    break;
                }
                if (_2463)
                {
                    _2261 = float2((_2332.x - 1.0f) - _2261.y, _2261.x);
                }
                _2261 += (draw_region.xy * paint_patternTexture.xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2377 = _2261;
                    _2377.y = (paint_patternTexture.y - 1.0f) - _2377.y;
                    _2261 = _2377;
                }
                float4 _2470 = image.Load(int3(int3(int2(round(_2261)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2475 = _2470;
                    float3 _2479 = _2475.xyz * _2475.w;
                    float4 _3452 = _2475;
                    _3452.x = _2479.x;
                    _3452.y = _2479.y;
                    _3452.z = _2479.z;
                    _2470 = _3452;
                }
                _2260 = _2470;
                break;
            } while(false);
            _1291 = lerp(lerp(_1573, _1802, _1331), lerp(_2031, _2260, _1331), _1326.y.xxxx);
            break;
        } while(false);
        c = _1291;
    }
    else
    {
        c = _1272;
    }
    if (paint_gradient.x != 0.0f)
    {
        _2488 = false;
        float4 _2489;
        do
        {
            float3 _2503 = float3(input_paintcoord, 1.0f);
            float2 _2509 = float2(dot(paint_gradientRows.data[0].xyz, _2503), dot(paint_gradientRows.data[1].xyz, _2503));
            float2 _2515 = paint_geometry.zw - paint_geometry.xy;
            float _2490;
            if (paint_gradient.x == 1.0f)
            {
                _2490 = dot(_2509 - paint_geometry.xy, _2515) / dot(_2515, _2515);
            }
            else
            {
                _2490 = length(_2509 - paint_geometry.xy) / paint_geometry.z;
            }
            if (paint_gradient.x == 3.0f)
            {
                float2 _2544 = float2(paint_gradientRows.data[0].w, paint_gradientRows.data[1].w);
                float2 _2547 = paint_geometry.xy - _2544;
                float2 _2548 = _2509 - _2544;
                float _2553 = paint_geometry.z - paint_geometry.w;
                float _2559 = max(max(length(_2547), length(_2548)), max(paint_geometry.w, abs(_2553)));
                float2 _2561 = _2547 / _2559.xx;
                float2 _2563 = _2548 / _2559.xx;
                float _2564 = paint_geometry.w / _2559;
                float _2565 = _2553 / _2559;
                float _2568 = dot(_2561, _2561) - (_2565 * _2565);
                float _2571 = dot(_2563, _2561) + (_2564 * _2565);
                float _2572 = (-2.0f) * _2571;
                float _2575 = dot(_2563, _2563) - (_2564 * _2564);
                if (abs(_2568) < 9.9999999747524270787835121154785e-07f)
                {
                    if (abs(_2572) < 9.9999999747524270787835121154785e-07f)
                    {
                        if (abs(_2575) > 9.9999999747524270787835121154785e-07f)
                        {
                            _2488 = true;
                            _2489 = 0.0f.xxxx;
                            break;
                        }
                        _2490 = 0.0f;
                    }
                    else
                    {
                        _2490 = (-_2575) / _2572;
                    }
                    if ((_2564 + (_2490 * _2565)) < 0.0f)
                    {
                        _2488 = true;
                        _2489 = 0.0f.xxxx;
                        break;
                    }
                }
                else
                {
                    float _2582 = (4.0f * (_2571 * _2571)) - ((4.0f * _2568) * _2575);
                    if (_2582 < 0.0f)
                    {
                        _2488 = true;
                        _2489 = 0.0f.xxxx;
                        break;
                    }
                    if (_2572 >= 0.0f)
                    {
                        _2490 = sqrt(_2582);
                    }
                    else
                    {
                        _2490 = -sqrt(_2582);
                    }
                    float _2593 = _2490;
                    float _2595 = (-0.5f) * (_2572 + _2593);
                    float _2596 = _2595 / _2568;
                    if (_2595 == 0.0f)
                    {
                        _2490 = _2596;
                    }
                    else
                    {
                        _2490 = _2575 / _2595;
                    }
                    bool _2604 = (_2564 + (_2596 * _2565)) >= 0.0f;
                    bool _2608 = (_2564 + (_2490 * _2565)) >= 0.0f;
                    bool _2491;
                    if (!_2604)
                    {
                        _2491 = !_2608;
                    }
                    else
                    {
                        _2491 = false;
                    }
                    if (_2491)
                    {
                        _2488 = true;
                        _2489 = 0.0f.xxxx;
                        break;
                    }
                    if (_2604)
                    {
                        _2491 = _2608;
                    }
                    else
                    {
                        _2491 = false;
                    }
                    if (_2491)
                    {
                        _2490 = max(_2596, _2490);
                    }
                    else
                    {
                        if (_2604)
                        {
                            _2490 = _2596;
                        }
                    }
                }
            }
            if (paint_gradient.y == 1.0f)
            {
                _2490 -= floor(_2490);
            }
            if (paint_gradient.y == 2.0f)
            {
                _2490 = 1.0f - abs((_2490 - (2.0f * floor(_2490 * 0.5f))) - 1.0f);
            }
            int _2673 = int(paint_gradient.z);
            float4 _2748 = paint_stops.data[0];
            if (paint_gradient.w == 0.0f)
            {
                float4 _2753 = _2748;
                float3 _2757 = _2753.xyz * _2753.w;
                float4 _3458 = _2753;
                _3458.x = _2757.x;
                _3458.y = _2757.y;
                _3458.z = _2757.z;
                _2748 = _3458;
            }
            if (paint_gradient.w == 2.0f)
            {
                float _2787;
                if (_2748.x <= 0.003130800090730190277099609375f)
                {
                    _2787 = 12.9200000762939453125f * _2748.x;
                }
                else
                {
                    _2787 = (1.05499994754791259765625f * pow(_2748.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2799;
                if (_2748.y <= 0.003130800090730190277099609375f)
                {
                    _2799 = 12.9200000762939453125f * _2748.y;
                }
                else
                {
                    _2799 = (1.05499994754791259765625f * pow(_2748.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2811;
                if (_2748.z <= 0.003130800090730190277099609375f)
                {
                    _2811 = 12.9200000762939453125f * _2748.z;
                }
                else
                {
                    _2811 = (1.05499994754791259765625f * pow(_2748.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float3 _2786 = float3(_2787, _2799, _2811);
                float4 _3463 = _2748;
                _3463.x = _2786.x;
                _3463.y = _2786.y;
                _3463.z = _2786.z;
                _2748 = _3463;
            }
            if (_2490 < paint_offsets.data[0].x)
            {
                float4 _2823 = _2748;
                if (paint_gradient.w == 2.0f)
                {
                    float _2860;
                    if (_2823.x <= 0.040449999272823333740234375f)
                    {
                        _2860 = _2823.x * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2860 = pow((_2823.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2872;
                    if (_2823.y <= 0.040449999272823333740234375f)
                    {
                        _2872 = _2823.y * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2872 = pow((_2823.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2884;
                    if (_2823.z <= 0.040449999272823333740234375f)
                    {
                        _2884 = _2823.z * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2884 = pow((_2823.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float4 _3469 = _2823;
                    _3469.x = _2860;
                    _3469.y = _2872;
                    _3469.z = _2884;
                    _2823 = _3469;
                }
                if (paint_gradient.w != 0.0f)
                {
                    float4 _2847 = _2823;
                    float3 _2851 = _2847.xyz * _2847.w;
                    float4 _3476 = _2847;
                    _3476.x = _2851.x;
                    _3476.y = _2851.y;
                    _3476.z = _2851.z;
                    _2823 = _3476;
                }
                _2488 = true;
                _2489 = _2823;
                break;
            }
            float4 _2493 = _2748;
            float _2492 = paint_offsets.data[0].x;
            int _2494 = 1;
            float _2935;
            float _2947;
            float _2959;
            float _3008;
            float _3020;
            float _3032;
            for (;;)
            {
                if (!(_2494 < 16))
                {
                    break;
                }
                if (_2494 >= _2673)
                {
                    break;
                }
                int _2706 = _2494 / 4;
                int _2709 = _2494 - 4 * (_2494 / 4);
                float4 _2896 = paint_stops.data[_2494];
                if (paint_gradient.w == 0.0f)
                {
                    float4 _2901 = _2896;
                    float3 _2905 = _2901.xyz * _2901.w;
                    float4 _3482 = _2901;
                    _3482.x = _2905.x;
                    _3482.y = _2905.y;
                    _3482.z = _2905.z;
                    _2896 = _3482;
                }
                if (paint_gradient.w == 2.0f)
                {
                    if (_2896.x <= 0.003130800090730190277099609375f)
                    {
                        _2935 = 12.9200000762939453125f * _2896.x;
                    }
                    else
                    {
                        _2935 = (1.05499994754791259765625f * pow(_2896.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2896.y <= 0.003130800090730190277099609375f)
                    {
                        _2947 = 12.9200000762939453125f * _2896.y;
                    }
                    else
                    {
                        _2947 = (1.05499994754791259765625f * pow(_2896.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2896.z <= 0.003130800090730190277099609375f)
                    {
                        _2959 = 12.9200000762939453125f * _2896.z;
                    }
                    else
                    {
                        _2959 = (1.05499994754791259765625f * pow(_2896.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float3 _2934 = float3(_2935, _2947, _2959);
                    float4 _3487 = _2896;
                    _3487.x = _2934.x;
                    _3487.y = _2934.y;
                    _3487.z = _2934.z;
                    _2896 = _3487;
                }
                if (_2490 < paint_offsets.data[_2706][_2709])
                {
                    float4 _2971 = lerp(_2493, _2896, ((_2490 - _2492) / (paint_offsets.data[_2706][_2709] - _2492)).xxxx);
                    if (paint_gradient.w == 2.0f)
                    {
                        if (_2971.x <= 0.040449999272823333740234375f)
                        {
                            _3008 = _2971.x * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3008 = pow((_2971.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2971.y <= 0.040449999272823333740234375f)
                        {
                            _3020 = _2971.y * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3020 = pow((_2971.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2971.z <= 0.040449999272823333740234375f)
                        {
                            _3032 = _2971.z * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3032 = pow((_2971.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        float4 _3493 = _2971;
                        _3493.x = _3008;
                        _3493.y = _3020;
                        _3493.z = _3032;
                        _2971 = _3493;
                    }
                    if (paint_gradient.w != 0.0f)
                    {
                        float4 _2995 = _2971;
                        float3 _2999 = _2995.xyz * _2995.w;
                        float4 _3500 = _2995;
                        _3500.x = _2999.x;
                        _3500.y = _2999.y;
                        _3500.z = _2999.z;
                        _2971 = _3500;
                    }
                    _2488 = true;
                    _2489 = _2971;
                    break;
                }
                _2493 = _2896;
                _2492 = paint_offsets.data[_2706][_2709];
                _2494++;
                continue;
            }
            if (_2488)
            {
                break;
            }
            float4 _3044 = _2493;
            if (paint_gradient.w == 2.0f)
            {
                float _3081;
                if (_3044.x <= 0.040449999272823333740234375f)
                {
                    _3081 = _3044.x * 0.077399380505084991455078125f;
                }
                else
                {
                    _3081 = pow((_3044.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3093;
                if (_3044.y <= 0.040449999272823333740234375f)
                {
                    _3093 = _3044.y * 0.077399380505084991455078125f;
                }
                else
                {
                    _3093 = pow((_3044.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3105;
                if (_3044.z <= 0.040449999272823333740234375f)
                {
                    _3105 = _3044.z * 0.077399380505084991455078125f;
                }
                else
                {
                    _3105 = pow((_3044.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float4 _3505 = _3044;
                _3505.x = _3081;
                _3505.y = _3093;
                _3505.z = _3105;
                _3044 = _3505;
            }
            if (paint_gradient.w != 0.0f)
            {
                float4 _3068 = _3044;
                float3 _3072 = _3068.xyz * _3068.w;
                float4 _3512 = _3068;
                _3512.x = _3072.x;
                _3512.y = _3072.y;
                _3512.z = _3072.z;
                _3044 = _3512;
            }
            _2488 = true;
            _2489 = _3044;
            break;
        } while(false);
        c *= _2489;
    }
    float2 _3401 = input_maskcoord;
    float4 _3402 = input_lightColor;
    float3 _3403 = input_darkColor;
    float4 _3117 = c;
    float _3118;
    if (draw_flags.z != 0.0f)
    {
        float2 _3267;
        if (draw_sources.y != 0.0f)
        {
            _3267 = float2(_3401.x, 1.0f - _3401.y);
        }
        else
        {
            _3267 = _3401;
        }
        float4 _3288 = maskImage.Sample(_maskImage_sampler, _3267);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _3293 = _3288;
            float3 _3297 = _3293.xyz * _3293.w;
            float4 _3518 = _3293;
            _3518.x = _3297.x;
            _3518.y = _3297.y;
            _3518.z = _3297.z;
            _3288 = _3518;
        }
        bool _3201;
        if (draw_flags.z == 2.0f)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw_flags.z == 4.0f;
        }
        float _3202;
        if (_3201)
        {
            _3202 = dot(_3288.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _3202 = _3288.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw_flags.z == 6.0f;
        }
        if (_3201)
        {
            float3 _3203;
            if (_3288.w > 0.0f)
            {
                _3203 = clamp(_3288.xyz / _3288.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _3203 = 0.0f.xxx;
            }
            float _3315;
            if (_3203.x <= 0.003130800090730190277099609375f)
            {
                _3315 = 12.9200000762939453125f * _3203.x;
            }
            else
            {
                _3315 = (1.05499994754791259765625f * pow(_3203.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3327;
            if (_3203.y <= 0.003130800090730190277099609375f)
            {
                _3327 = 12.9200000762939453125f * _3203.y;
            }
            else
            {
                _3327 = (1.05499994754791259765625f * pow(_3203.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3339;
            if (_3203.z <= 0.003130800090730190277099609375f)
            {
                _3339 = 12.9200000762939453125f * _3203.z;
            }
            else
            {
                _3339 = (1.05499994754791259765625f * pow(_3203.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _3202 = dot(float3(_3315, _3327, _3339), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _3288.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw_flags.z == 4.0f;
        }
        if (_3201)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw_flags.z == 6.0f;
        }
        if (_3201)
        {
            _3202 = 1.0f - _3202;
        }
        _3118 = _3202;
    }
    else
    {
        _3118 = 1.0f;
    }
    float4 _3133 = _3117;
    float3 _3148 = (_3133.xyz * _3402.xyz) + ((_3133.w.xxx - _3133.xyz) * _3403);
    float4 _3524 = _3133;
    _3524.x = _3148.x;
    _3524.y = _3148.y;
    _3524.z = _3148.z;
    float4 _3157 = _3524 * _3402.w;
    _3117 = _3157;
    float4 _3119 = (_3157 * _3118) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _3120;
    if (draw_sources.w != 0.0f)
    {
        _3120 = _3119.w > 0.0f;
    }
    else
    {
        _3120 = false;
    }
    if (_3120)
    {
        float3 _3188 = clamp(_3119.xyz / _3119.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _3353 = _3188.x;
        float _3360;
        if (_3353 <= 0.003130800090730190277099609375f)
        {
            _3360 = 12.9200000762939453125f * _3353;
        }
        else
        {
            _3360 = (1.05499994754791259765625f * pow(_3353, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3355 = _3188.y;
        float _3372;
        if (_3355 <= 0.003130800090730190277099609375f)
        {
            _3372 = 12.9200000762939453125f * _3355;
        }
        else
        {
            _3372 = (1.05499994754791259765625f * pow(_3355, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3357 = _3188.z;
        float _3384;
        if (_3357 <= 0.003130800090730190277099609375f)
        {
            _3384 = 12.9200000762939453125f * _3357;
        }
        else
        {
            _3384 = (1.05499994754791259765625f * pow(_3357, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _3190 = _3119;
        float3 _3192 = float3(_3360, _3372, _3384) * _3190.w;
        float4 _3530 = _3190;
        _3530.x = _3192.x;
        _3530.y = _3192.y;
        _3530.z = _3192.z;
        _3119 = _3530;
    }
    entryPointParam_draw2dFragment = _3119;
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
