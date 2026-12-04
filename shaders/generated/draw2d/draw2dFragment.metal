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

struct Draw2DPaint_std140
{
    float4 gradient;
    float4 geometry;
    _Array_std140_vector_float_4_2 gradientRows;
    _Array_std140_vector_float_4_16 stops;
    _Array_std140_vector_float_4_4 offsets;
    float4 pattern;
    _Array_std140_vector_float_4_2 patternRows;
    float4 patternSource;
    float4 patternTexture;
};

struct draw2dFragment_out
{
    float4 entryPointParam_draw2dFragment [[color(0)]];
};

struct draw2dFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float2 input_paintcoord [[user(locn2)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment draw2dFragment_out draw2dFragment(draw2dFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant Draw2DPaint_std140& paint [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bool _2488 = false;
    draw2dFragment_out out = {};
    float2 _1248;
    if (draw.sources.x != 0.0)
    {
        _1248 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _1248 = in.input_texcoord;
    }
    float4 _1272 = image.sample(imageSmplr, _1248);
    if (!(draw.flags.y != 0.0))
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
    if (paint.patternTexture.z != 0.0)
    {
        float4 _1291;
        do
        {
            float3 _1300 = float3(in.input_paintcoord, 1.0);
            float2 _1314 = (float2(dot(paint.patternRows.data[0].xyz, _1300), dot(paint.patternRows.data[1].xyz, _1300)) / paint.pattern.xy) * paint.patternSource.xy;
            if (paint.patternTexture.w == 0.0)
            {
                float4 _1344;
                do
                {
                    float2 _1345 = floor(_1314);
                    bool _1346;
                    if (paint.pattern.z == 3.0)
                    {
                        if (_1345.x < 0.0)
                        {
                            _1346 = true;
                        }
                        else
                        {
                            _1346 = _1345.x >= paint.patternSource.x;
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
                        if (paint.pattern.w == 3.0)
                        {
                            if (_1345.y < 0.0)
                            {
                                _1346 = true;
                            }
                            else
                            {
                                _1346 = _1345.y >= paint.patternSource.y;
                            }
                        }
                        else
                        {
                            _1346 = false;
                        }
                    }
                    if (_1346)
                    {
                        _1344 = float4(0.0);
                        break;
                    }
                    float _1479;
                    do
                    {
                        if (paint.pattern.z == 1.0)
                        {
                            _1479 = _1345.x - (paint.patternSource.x * floor(_1345.x / paint.patternSource.x));
                            break;
                        }
                        if (paint.pattern.z == 2.0)
                        {
                            float _1493 = 2.0 * paint.patternSource.x;
                            float _1497 = _1345.x - (_1493 * floor(_1345.x / _1493));
                            float _1480;
                            if (_1497 < paint.patternSource.x)
                            {
                                _1480 = _1497;
                            }
                            else
                            {
                                _1480 = (_1493 - 1.0) - _1497;
                            }
                            _1479 = _1480;
                            break;
                        }
                        _1479 = fast::clamp(_1345.x, 0.0, paint.patternSource.x - 1.0);
                        break;
                    } while(false);
                    float _1511;
                    do
                    {
                        if (paint.pattern.w == 1.0)
                        {
                            _1511 = _1345.y - (paint.patternSource.y * floor(_1345.y / paint.patternSource.y));
                            break;
                        }
                        if (paint.pattern.w == 2.0)
                        {
                            float _1525 = 2.0 * paint.patternSource.y;
                            float _1529 = _1345.y - (_1525 * floor(_1345.y / _1525));
                            float _1512;
                            if (_1529 < paint.patternSource.y)
                            {
                                _1512 = _1529;
                            }
                            else
                            {
                                _1512 = (_1525 - 1.0) - _1529;
                            }
                            _1511 = _1512;
                            break;
                        }
                        _1511 = fast::clamp(_1345.y, 0.0, paint.patternSource.y - 1.0);
                        break;
                    } while(false);
                    _1345 = float2(_1479, _1511) - paint.patternSource.zw;
                    float2 _1416 = draw.region.zw * paint.patternTexture.xy;
                    bool _1547 = draw.flags.x != 0.0;
                    float2 _1347;
                    if (_1547)
                    {
                        _1347 = _1416.yx;
                    }
                    else
                    {
                        _1347 = _1416;
                    }
                    if (any(_1345 < float2(0.0)))
                    {
                        _1346 = true;
                    }
                    else
                    {
                        _1346 = any(_1345 >= _1347);
                    }
                    if (_1346)
                    {
                        _1344 = float4(0.0);
                        break;
                    }
                    if (_1547)
                    {
                        _1345 = float2((_1416.x - 1.0) - _1345.y, _1345.x);
                    }
                    _1345 += (draw.region.xy * paint.patternTexture.xy);
                    if (draw.sources.x != 0.0)
                    {
                        float2 _1461 = _1345;
                        _1461.y = (paint.patternTexture.y - 1.0) - _1461.y;
                        _1345 = _1461;
                    }
                    float4 _1554 = image.read(uint2(int3(int2(round(_1345)), 0).xy), 0);
                    if (!(draw.flags.y != 0.0))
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
            float2 _1324 = _1314 - float2(0.5);
            float2 _1325 = floor(_1324);
            float2 _1326 = _1324 - _1325;
            float4 _1573;
            do
            {
                float2 _1574 = _1325;
                bool _1575;
                if (paint.pattern.z == 3.0)
                {
                    if (_1574.x < 0.0)
                    {
                        _1575 = true;
                    }
                    else
                    {
                        _1575 = _1574.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_1574.y < 0.0)
                        {
                            _1575 = true;
                        }
                        else
                        {
                            _1575 = _1574.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _1575 = false;
                    }
                }
                if (_1575)
                {
                    _1573 = float4(0.0);
                    break;
                }
                float _1708;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _1708 = _1574.x - (paint.patternSource.x * floor(_1574.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _1722 = 2.0 * paint.patternSource.x;
                        float _1726 = _1574.x - (_1722 * floor(_1574.x / _1722));
                        float _1709;
                        if (_1726 < paint.patternSource.x)
                        {
                            _1709 = _1726;
                        }
                        else
                        {
                            _1709 = (_1722 - 1.0) - _1726;
                        }
                        _1708 = _1709;
                        break;
                    }
                    _1708 = fast::clamp(_1574.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _1740;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _1740 = _1574.y - (paint.patternSource.y * floor(_1574.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _1754 = 2.0 * paint.patternSource.y;
                        float _1758 = _1574.y - (_1754 * floor(_1574.y / _1754));
                        float _1741;
                        if (_1758 < paint.patternSource.y)
                        {
                            _1741 = _1758;
                        }
                        else
                        {
                            _1741 = (_1754 - 1.0) - _1758;
                        }
                        _1740 = _1741;
                        break;
                    }
                    _1740 = fast::clamp(_1574.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _1574 = float2(_1708, _1740) - paint.patternSource.zw;
                float2 _1645 = draw.region.zw * paint.patternTexture.xy;
                bool _1776 = draw.flags.x != 0.0;
                float2 _1576;
                if (_1776)
                {
                    _1576 = _1645.yx;
                }
                else
                {
                    _1576 = _1645;
                }
                if (any(_1574 < float2(0.0)))
                {
                    _1575 = true;
                }
                else
                {
                    _1575 = any(_1574 >= _1576);
                }
                if (_1575)
                {
                    _1573 = float4(0.0);
                    break;
                }
                if (_1776)
                {
                    _1574 = float2((_1645.x - 1.0) - _1574.y, _1574.x);
                }
                _1574 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _1690 = _1574;
                    _1690.y = (paint.patternTexture.y - 1.0) - _1690.y;
                    _1574 = _1690;
                }
                float4 _1783 = image.read(uint2(int3(int2(round(_1574)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
                float2 _1803 = _1325 + float2(1.0, 0.0);
                bool _1804;
                if (paint.pattern.z == 3.0)
                {
                    if (_1803.x < 0.0)
                    {
                        _1804 = true;
                    }
                    else
                    {
                        _1804 = _1803.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_1803.y < 0.0)
                        {
                            _1804 = true;
                        }
                        else
                        {
                            _1804 = _1803.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _1804 = false;
                    }
                }
                if (_1804)
                {
                    _1802 = float4(0.0);
                    break;
                }
                float _1937;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _1937 = _1803.x - (paint.patternSource.x * floor(_1803.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _1951 = 2.0 * paint.patternSource.x;
                        float _1955 = _1803.x - (_1951 * floor(_1803.x / _1951));
                        float _1938;
                        if (_1955 < paint.patternSource.x)
                        {
                            _1938 = _1955;
                        }
                        else
                        {
                            _1938 = (_1951 - 1.0) - _1955;
                        }
                        _1937 = _1938;
                        break;
                    }
                    _1937 = fast::clamp(_1803.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _1969;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _1969 = _1803.y - (paint.patternSource.y * floor(_1803.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _1983 = 2.0 * paint.patternSource.y;
                        float _1987 = _1803.y - (_1983 * floor(_1803.y / _1983));
                        float _1970;
                        if (_1987 < paint.patternSource.y)
                        {
                            _1970 = _1987;
                        }
                        else
                        {
                            _1970 = (_1983 - 1.0) - _1987;
                        }
                        _1969 = _1970;
                        break;
                    }
                    _1969 = fast::clamp(_1803.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _1803 = float2(_1937, _1969) - paint.patternSource.zw;
                float2 _1874 = draw.region.zw * paint.patternTexture.xy;
                bool _2005 = draw.flags.x != 0.0;
                float2 _1805;
                if (_2005)
                {
                    _1805 = _1874.yx;
                }
                else
                {
                    _1805 = _1874;
                }
                if (any(_1803 < float2(0.0)))
                {
                    _1804 = true;
                }
                else
                {
                    _1804 = any(_1803 >= _1805);
                }
                if (_1804)
                {
                    _1802 = float4(0.0);
                    break;
                }
                if (_2005)
                {
                    _1803 = float2((_1874.x - 1.0) - _1803.y, _1803.x);
                }
                _1803 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _1919 = _1803;
                    _1919.y = (paint.patternTexture.y - 1.0) - _1919.y;
                    _1803 = _1919;
                }
                float4 _2012 = image.read(uint2(int3(int2(round(_1803)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
            float4 _1331 = float4(_1326.x);
            float4 _2031;
            do
            {
                float2 _2032 = _1325 + float2(0.0, 1.0);
                bool _2033;
                if (paint.pattern.z == 3.0)
                {
                    if (_2032.x < 0.0)
                    {
                        _2033 = true;
                    }
                    else
                    {
                        _2033 = _2032.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_2032.y < 0.0)
                        {
                            _2033 = true;
                        }
                        else
                        {
                            _2033 = _2032.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _2033 = false;
                    }
                }
                if (_2033)
                {
                    _2031 = float4(0.0);
                    break;
                }
                float _2166;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _2166 = _2032.x - (paint.patternSource.x * floor(_2032.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _2180 = 2.0 * paint.patternSource.x;
                        float _2184 = _2032.x - (_2180 * floor(_2032.x / _2180));
                        float _2167;
                        if (_2184 < paint.patternSource.x)
                        {
                            _2167 = _2184;
                        }
                        else
                        {
                            _2167 = (_2180 - 1.0) - _2184;
                        }
                        _2166 = _2167;
                        break;
                    }
                    _2166 = fast::clamp(_2032.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _2198;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _2198 = _2032.y - (paint.patternSource.y * floor(_2032.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _2212 = 2.0 * paint.patternSource.y;
                        float _2216 = _2032.y - (_2212 * floor(_2032.y / _2212));
                        float _2199;
                        if (_2216 < paint.patternSource.y)
                        {
                            _2199 = _2216;
                        }
                        else
                        {
                            _2199 = (_2212 - 1.0) - _2216;
                        }
                        _2198 = _2199;
                        break;
                    }
                    _2198 = fast::clamp(_2032.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _2032 = float2(_2166, _2198) - paint.patternSource.zw;
                float2 _2103 = draw.region.zw * paint.patternTexture.xy;
                bool _2234 = draw.flags.x != 0.0;
                float2 _2034;
                if (_2234)
                {
                    _2034 = _2103.yx;
                }
                else
                {
                    _2034 = _2103;
                }
                if (any(_2032 < float2(0.0)))
                {
                    _2033 = true;
                }
                else
                {
                    _2033 = any(_2032 >= _2034);
                }
                if (_2033)
                {
                    _2031 = float4(0.0);
                    break;
                }
                if (_2234)
                {
                    _2032 = float2((_2103.x - 1.0) - _2032.y, _2032.x);
                }
                _2032 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _2148 = _2032;
                    _2148.y = (paint.patternTexture.y - 1.0) - _2148.y;
                    _2032 = _2148;
                }
                float4 _2241 = image.read(uint2(int3(int2(round(_2032)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
                float2 _2261 = _1325 + float2(1.0);
                bool _2262;
                if (paint.pattern.z == 3.0)
                {
                    if (_2261.x < 0.0)
                    {
                        _2262 = true;
                    }
                    else
                    {
                        _2262 = _2261.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_2261.y < 0.0)
                        {
                            _2262 = true;
                        }
                        else
                        {
                            _2262 = _2261.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _2262 = false;
                    }
                }
                if (_2262)
                {
                    _2260 = float4(0.0);
                    break;
                }
                float _2395;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _2395 = _2261.x - (paint.patternSource.x * floor(_2261.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _2409 = 2.0 * paint.patternSource.x;
                        float _2413 = _2261.x - (_2409 * floor(_2261.x / _2409));
                        float _2396;
                        if (_2413 < paint.patternSource.x)
                        {
                            _2396 = _2413;
                        }
                        else
                        {
                            _2396 = (_2409 - 1.0) - _2413;
                        }
                        _2395 = _2396;
                        break;
                    }
                    _2395 = fast::clamp(_2261.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _2427;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _2427 = _2261.y - (paint.patternSource.y * floor(_2261.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _2441 = 2.0 * paint.patternSource.y;
                        float _2445 = _2261.y - (_2441 * floor(_2261.y / _2441));
                        float _2428;
                        if (_2445 < paint.patternSource.y)
                        {
                            _2428 = _2445;
                        }
                        else
                        {
                            _2428 = (_2441 - 1.0) - _2445;
                        }
                        _2427 = _2428;
                        break;
                    }
                    _2427 = fast::clamp(_2261.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _2261 = float2(_2395, _2427) - paint.patternSource.zw;
                float2 _2332 = draw.region.zw * paint.patternTexture.xy;
                bool _2463 = draw.flags.x != 0.0;
                float2 _2263;
                if (_2463)
                {
                    _2263 = _2332.yx;
                }
                else
                {
                    _2263 = _2332;
                }
                if (any(_2261 < float2(0.0)))
                {
                    _2262 = true;
                }
                else
                {
                    _2262 = any(_2261 >= _2263);
                }
                if (_2262)
                {
                    _2260 = float4(0.0);
                    break;
                }
                if (_2463)
                {
                    _2261 = float2((_2332.x - 1.0) - _2261.y, _2261.x);
                }
                _2261 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _2377 = _2261;
                    _2377.y = (paint.patternTexture.y - 1.0) - _2377.y;
                    _2261 = _2377;
                }
                float4 _2470 = image.read(uint2(int3(int2(round(_2261)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
            _1291 = mix(mix(_1573, _1802, _1331), mix(_2031, _2260, _1331), float4(_1326.y));
            break;
        } while(false);
        c = _1291;
    }
    else
    {
        c = _1272;
    }
    if (paint.gradient.x != 0.0)
    {
        _2488 = false;
        float4 _2489;
        do
        {
            float3 _2503 = float3(in.input_paintcoord, 1.0);
            float2 _2509 = float2(dot(paint.gradientRows.data[0].xyz, _2503), dot(paint.gradientRows.data[1].xyz, _2503));
            float2 _2515 = paint.geometry.zw - paint.geometry.xy;
            float _2490;
            if (paint.gradient.x == 1.0)
            {
                _2490 = dot(_2509 - paint.geometry.xy, _2515) / dot(_2515, _2515);
            }
            else
            {
                _2490 = length(_2509 - paint.geometry.xy) / paint.geometry.z;
            }
            if (paint.gradient.x == 3.0)
            {
                float2 _2544 = float2(paint.gradientRows.data[0].w, paint.gradientRows.data[1].w);
                float2 _2547 = paint.geometry.xy - _2544;
                float2 _2548 = _2509 - _2544;
                float _2553 = paint.geometry.z - paint.geometry.w;
                float _2559 = precise::max(precise::max(length(_2547), length(_2548)), precise::max(paint.geometry.w, abs(_2553)));
                float2 _2561 = _2547 / float2(_2559);
                float2 _2563 = _2548 / float2(_2559);
                float _2564 = paint.geometry.w / _2559;
                float _2565 = _2553 / _2559;
                float _2568 = dot(_2561, _2561) - (_2565 * _2565);
                float _2571 = dot(_2563, _2561) + (_2564 * _2565);
                float _2572 = (-2.0) * _2571;
                float _2575 = dot(_2563, _2563) - (_2564 * _2564);
                if (abs(_2568) < 9.9999999747524270787835121154785e-07)
                {
                    if (abs(_2572) < 9.9999999747524270787835121154785e-07)
                    {
                        if (abs(_2575) > 9.9999999747524270787835121154785e-07)
                        {
                            _2488 = true;
                            _2489 = float4(0.0);
                            break;
                        }
                        _2490 = 0.0;
                    }
                    else
                    {
                        _2490 = (-_2575) / _2572;
                    }
                    if ((_2564 + (_2490 * _2565)) < 0.0)
                    {
                        _2488 = true;
                        _2489 = float4(0.0);
                        break;
                    }
                }
                else
                {
                    float _2582 = (4.0 * (_2571 * _2571)) - ((4.0 * _2568) * _2575);
                    if (_2582 < 0.0)
                    {
                        _2488 = true;
                        _2489 = float4(0.0);
                        break;
                    }
                    if (_2572 >= 0.0)
                    {
                        _2490 = sqrt(_2582);
                    }
                    else
                    {
                        _2490 = -sqrt(_2582);
                    }
                    float _2593 = _2490;
                    float _2595 = (-0.5) * (_2572 + _2593);
                    float _2596 = _2595 / _2568;
                    if (_2595 == 0.0)
                    {
                        _2490 = _2596;
                    }
                    else
                    {
                        _2490 = _2575 / _2595;
                    }
                    bool _2604 = (_2564 + (_2596 * _2565)) >= 0.0;
                    bool _2608 = (_2564 + (_2490 * _2565)) >= 0.0;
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
                        _2489 = float4(0.0);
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
                        _2490 = precise::max(_2596, _2490);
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
            if (paint.gradient.y == 1.0)
            {
                _2490 -= floor(_2490);
            }
            if (paint.gradient.y == 2.0)
            {
                _2490 = 1.0 - abs((_2490 - (2.0 * floor(_2490 * 0.5))) - 1.0);
            }
            int _2673 = int(paint.gradient.z);
            float4 _2748 = paint.stops.data[0];
            if (paint.gradient.w == 0.0)
            {
                float4 _2753 = _2748;
                float3 _2757 = _2753.xyz * _2753.w;
                float4 _3458 = _2753;
                _3458.x = _2757.x;
                _3458.y = _2757.y;
                _3458.z = _2757.z;
                _2748 = _3458;
            }
            if (paint.gradient.w == 2.0)
            {
                float _2787;
                if (_2748.x <= 0.003130800090730190277099609375)
                {
                    _2787 = 12.9200000762939453125 * _2748.x;
                }
                else
                {
                    _2787 = (1.05499994754791259765625 * powr(_2748.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _2799;
                if (_2748.y <= 0.003130800090730190277099609375)
                {
                    _2799 = 12.9200000762939453125 * _2748.y;
                }
                else
                {
                    _2799 = (1.05499994754791259765625 * powr(_2748.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _2811;
                if (_2748.z <= 0.003130800090730190277099609375)
                {
                    _2811 = 12.9200000762939453125 * _2748.z;
                }
                else
                {
                    _2811 = (1.05499994754791259765625 * powr(_2748.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float3 _2786 = float3(_2787, _2799, _2811);
                float4 _3463 = _2748;
                _3463.x = _2786.x;
                _3463.y = _2786.y;
                _3463.z = _2786.z;
                _2748 = _3463;
            }
            if (_2490 < paint.offsets.data[0].x)
            {
                float4 _2823 = _2748;
                if (paint.gradient.w == 2.0)
                {
                    float _2860;
                    if (_2823.x <= 0.040449999272823333740234375)
                    {
                        _2860 = _2823.x * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2860 = powr((_2823.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _2872;
                    if (_2823.y <= 0.040449999272823333740234375)
                    {
                        _2872 = _2823.y * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2872 = powr((_2823.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _2884;
                    if (_2823.z <= 0.040449999272823333740234375)
                    {
                        _2884 = _2823.z * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2884 = powr((_2823.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float4 _3469 = _2823;
                    _3469.x = _2860;
                    _3469.y = _2872;
                    _3469.z = _2884;
                    _2823 = _3469;
                }
                if (paint.gradient.w != 0.0)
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
            float _2492 = paint.offsets.data[0].x;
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
                float4 _2896 = paint.stops.data[_2494];
                if (paint.gradient.w == 0.0)
                {
                    float4 _2901 = _2896;
                    float3 _2905 = _2901.xyz * _2901.w;
                    float4 _3482 = _2901;
                    _3482.x = _2905.x;
                    _3482.y = _2905.y;
                    _3482.z = _2905.z;
                    _2896 = _3482;
                }
                if (paint.gradient.w == 2.0)
                {
                    if (_2896.x <= 0.003130800090730190277099609375)
                    {
                        _2935 = 12.9200000762939453125 * _2896.x;
                    }
                    else
                    {
                        _2935 = (1.05499994754791259765625 * powr(_2896.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_2896.y <= 0.003130800090730190277099609375)
                    {
                        _2947 = 12.9200000762939453125 * _2896.y;
                    }
                    else
                    {
                        _2947 = (1.05499994754791259765625 * powr(_2896.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_2896.z <= 0.003130800090730190277099609375)
                    {
                        _2959 = 12.9200000762939453125 * _2896.z;
                    }
                    else
                    {
                        _2959 = (1.05499994754791259765625 * powr(_2896.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float3 _2934 = float3(_2935, _2947, _2959);
                    float4 _3487 = _2896;
                    _3487.x = _2934.x;
                    _3487.y = _2934.y;
                    _3487.z = _2934.z;
                    _2896 = _3487;
                }
                if (_2490 < paint.offsets.data[_2706][_2709])
                {
                    float4 _2971 = mix(_2493, _2896, float4((_2490 - _2492) / (paint.offsets.data[_2706][_2709] - _2492)));
                    if (paint.gradient.w == 2.0)
                    {
                        if (_2971.x <= 0.040449999272823333740234375)
                        {
                            _3008 = _2971.x * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3008 = powr((_2971.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_2971.y <= 0.040449999272823333740234375)
                        {
                            _3020 = _2971.y * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3020 = powr((_2971.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_2971.z <= 0.040449999272823333740234375)
                        {
                            _3032 = _2971.z * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3032 = powr((_2971.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        float4 _3493 = _2971;
                        _3493.x = _3008;
                        _3493.y = _3020;
                        _3493.z = _3032;
                        _2971 = _3493;
                    }
                    if (paint.gradient.w != 0.0)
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
                _2492 = paint.offsets.data[_2706][_2709];
                _2494++;
                continue;
            }
            if (_2488)
            {
                break;
            }
            float4 _3044 = _2493;
            if (paint.gradient.w == 2.0)
            {
                float _3081;
                if (_3044.x <= 0.040449999272823333740234375)
                {
                    _3081 = _3044.x * 0.077399380505084991455078125;
                }
                else
                {
                    _3081 = powr((_3044.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _3093;
                if (_3044.y <= 0.040449999272823333740234375)
                {
                    _3093 = _3044.y * 0.077399380505084991455078125;
                }
                else
                {
                    _3093 = powr((_3044.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _3105;
                if (_3044.z <= 0.040449999272823333740234375)
                {
                    _3105 = _3044.z * 0.077399380505084991455078125;
                }
                else
                {
                    _3105 = powr((_3044.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float4 _3505 = _3044;
                _3505.x = _3081;
                _3505.y = _3093;
                _3505.z = _3105;
                _3044 = _3505;
            }
            if (paint.gradient.w != 0.0)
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
    float2 _3401 = in.input_maskcoord;
    float4 _3402 = in.input_lightColor;
    float3 _3403 = in.input_darkColor;
    float4 _3117 = c;
    float _3118;
    if (draw.flags.z != 0.0)
    {
        float2 _3267;
        if (draw.sources.y != 0.0)
        {
            _3267 = float2(_3401.x, 1.0 - _3401.y);
        }
        else
        {
            _3267 = _3401;
        }
        float4 _3288 = maskImage.sample(maskImageSmplr, _3267);
        if (!(draw.flags.w != 0.0))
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
        if (draw.flags.z == 2.0)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw.flags.z == 4.0;
        }
        float _3202;
        if (_3201)
        {
            _3202 = dot(_3288.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _3202 = _3288.w;
        }
        if (draw.flags.z == 5.0)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw.flags.z == 6.0;
        }
        if (_3201)
        {
            float3 _3203;
            if (_3288.w > 0.0)
            {
                _3203 = fast::clamp(_3288.xyz / float3(_3288.w), float3(0.0), float3(1.0));
            }
            else
            {
                _3203 = float3(0.0);
            }
            float _3315;
            if (_3203.x <= 0.003130800090730190277099609375)
            {
                _3315 = 12.9200000762939453125 * _3203.x;
            }
            else
            {
                _3315 = (1.05499994754791259765625 * powr(_3203.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _3327;
            if (_3203.y <= 0.003130800090730190277099609375)
            {
                _3327 = 12.9200000762939453125 * _3203.y;
            }
            else
            {
                _3327 = (1.05499994754791259765625 * powr(_3203.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _3339;
            if (_3203.z <= 0.003130800090730190277099609375)
            {
                _3339 = 12.9200000762939453125 * _3203.z;
            }
            else
            {
                _3339 = (1.05499994754791259765625 * powr(_3203.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _3202 = dot(float3(_3315, _3327, _3339), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _3288.w;
        }
        if (draw.flags.z == 3.0)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw.flags.z == 4.0;
        }
        if (_3201)
        {
            _3201 = true;
        }
        else
        {
            _3201 = draw.flags.z == 6.0;
        }
        if (_3201)
        {
            _3202 = 1.0 - _3202;
        }
        _3118 = _3202;
    }
    else
    {
        _3118 = 1.0;
    }
    float4 _3133 = _3117;
    float3 _3148 = (_3133.xyz * _3402.xyz) + ((float3(_3133.w) - _3133.xyz) * _3403);
    float4 _3524 = _3133;
    _3524.x = _3148.x;
    _3524.y = _3148.y;
    _3524.z = _3148.z;
    float4 _3157 = _3524 * _3402.w;
    _3117 = _3157;
    float4 _3119 = (_3157 * _3118) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _3120;
    if (draw.sources.w != 0.0)
    {
        _3120 = _3119.w > 0.0;
    }
    else
    {
        _3120 = false;
    }
    if (_3120)
    {
        float3 _3188 = fast::clamp(_3119.xyz / float3(_3119.w), float3(0.0), float3(1.0));
        float _3353 = _3188.x;
        float _3360;
        if (_3353 <= 0.003130800090730190277099609375)
        {
            _3360 = 12.9200000762939453125 * _3353;
        }
        else
        {
            _3360 = (1.05499994754791259765625 * powr(_3353, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _3355 = _3188.y;
        float _3372;
        if (_3355 <= 0.003130800090730190277099609375)
        {
            _3372 = 12.9200000762939453125 * _3355;
        }
        else
        {
            _3372 = (1.05499994754791259765625 * powr(_3355, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _3357 = _3188.z;
        float _3384;
        if (_3357 <= 0.003130800090730190277099609375)
        {
            _3384 = 12.9200000762939453125 * _3357;
        }
        else
        {
            _3384 = (1.05499994754791259765625 * powr(_3357, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _3190 = _3119;
        float3 _3192 = float3(_3360, _3372, _3384) * _3190.w;
        float4 _3530 = _3190;
        _3530.x = _3192.x;
        _3530.y = _3192.y;
        _3530.z = _3192.z;
        _3119 = _3530;
    }
    out.entryPointParam_draw2dFragment = _3119;
    return out;
}

