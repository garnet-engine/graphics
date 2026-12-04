#version 330

struct _Array_std140_vector_float_4_35
{
    vec4 data[35];
};

struct _Array_std140_vector_float_4_2
{
    vec4 data[2];
};

struct _Array_std140_vector_float_4_16
{
    vec4 data[16];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 transform;
    vec4 region;
    vec4 tint;
    vec4 flags;
    vec4 sources;
    vec4 target;
    _Array_std140_vector_float_4_35 g;
} draw;

layout(std140) uniform garnet_block4
{
    vec4 gradient;
    vec4 geometry;
    _Array_std140_vector_float_4_2 gradientRows;
    _Array_std140_vector_float_4_16 stops;
    _Array_std140_vector_float_4_4 offsets;
    vec4 pattern;
    _Array_std140_vector_float_4_2 patternRows;
    vec4 patternSource;
    vec4 patternTexture;
} paint;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_draw2dFragment;

void main()
{
    bool _2491 = false;
    vec2 _1251;
    if (draw.sources.x != 0.0)
    {
        _1251 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _1251 = garnet_varying0;
    }
    vec4 _1275 = texture(garnet_sampler0, _1251);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _1280 = _1275;
        vec3 _1284 = _1280.xyz * _1280.w;
        vec4 _3415 = _1280;
        _3415.x = _1284.x;
        _3415.y = _1284.y;
        _3415.z = _1284.z;
        _1275 = _3415;
    }
    vec4 c;
    if (paint.patternTexture.z != 0.0)
    {
        vec4 _1294;
        do
        {
            vec3 _1303 = vec3(garnet_varying2, 1.0);
            vec2 _1317 = (vec2(dot(paint.patternRows.data[0].xyz, _1303), dot(paint.patternRows.data[1].xyz, _1303)) / paint.pattern.xy) * paint.patternSource.xy;
            if (paint.patternTexture.w == 0.0)
            {
                vec4 _1347;
                do
                {
                    vec2 _1348 = floor(_1317);
                    bool _1349;
                    if (paint.pattern.z == 3.0)
                    {
                        if (_1348.x < 0.0)
                        {
                            _1349 = true;
                        }
                        else
                        {
                            _1349 = _1348.x >= paint.patternSource.x;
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
                        if (paint.pattern.w == 3.0)
                        {
                            if (_1348.y < 0.0)
                            {
                                _1349 = true;
                            }
                            else
                            {
                                _1349 = _1348.y >= paint.patternSource.y;
                            }
                        }
                        else
                        {
                            _1349 = false;
                        }
                    }
                    if (_1349)
                    {
                        _1347 = vec4(0.0);
                        break;
                    }
                    float _1482;
                    do
                    {
                        if (paint.pattern.z == 1.0)
                        {
                            _1482 = _1348.x - (paint.patternSource.x * floor(_1348.x / paint.patternSource.x));
                            break;
                        }
                        if (paint.pattern.z == 2.0)
                        {
                            float _1496 = 2.0 * paint.patternSource.x;
                            float _1500 = _1348.x - (_1496 * floor(_1348.x / _1496));
                            float _1483;
                            if (_1500 < paint.patternSource.x)
                            {
                                _1483 = _1500;
                            }
                            else
                            {
                                _1483 = (_1496 - 1.0) - _1500;
                            }
                            _1482 = _1483;
                            break;
                        }
                        _1482 = clamp(_1348.x, 0.0, paint.patternSource.x - 1.0);
                        break;
                    } while(false);
                    float _1514;
                    do
                    {
                        if (paint.pattern.w == 1.0)
                        {
                            _1514 = _1348.y - (paint.patternSource.y * floor(_1348.y / paint.patternSource.y));
                            break;
                        }
                        if (paint.pattern.w == 2.0)
                        {
                            float _1528 = 2.0 * paint.patternSource.y;
                            float _1532 = _1348.y - (_1528 * floor(_1348.y / _1528));
                            float _1515;
                            if (_1532 < paint.patternSource.y)
                            {
                                _1515 = _1532;
                            }
                            else
                            {
                                _1515 = (_1528 - 1.0) - _1532;
                            }
                            _1514 = _1515;
                            break;
                        }
                        _1514 = clamp(_1348.y, 0.0, paint.patternSource.y - 1.0);
                        break;
                    } while(false);
                    _1348 = vec2(_1482, _1514) - paint.patternSource.zw;
                    vec2 _1419 = draw.region.zw * paint.patternTexture.xy;
                    bool _1550 = draw.flags.x != 0.0;
                    vec2 _1350;
                    if (_1550)
                    {
                        _1350 = _1419.yx;
                    }
                    else
                    {
                        _1350 = _1419;
                    }
                    if (any(lessThan(_1348, vec2(0.0))))
                    {
                        _1349 = true;
                    }
                    else
                    {
                        _1349 = any(greaterThanEqual(_1348, _1350));
                    }
                    if (_1349)
                    {
                        _1347 = vec4(0.0);
                        break;
                    }
                    if (_1550)
                    {
                        _1348 = vec2((_1419.x - 1.0) - _1348.y, _1348.x);
                    }
                    _1348 += (draw.region.xy * paint.patternTexture.xy);
                    if (draw.sources.x != 0.0)
                    {
                        vec2 _1464 = _1348;
                        _1464.y = (paint.patternTexture.y - 1.0) - _1464.y;
                        _1348 = _1464;
                    }
                    vec4 _1557 = texelFetch(garnet_sampler0, ivec3(ivec2(round(_1348)), 0).xy, 0);
                    if (!(draw.flags.y != 0.0))
                    {
                        vec4 _1562 = _1557;
                        vec3 _1566 = _1562.xyz * _1562.w;
                        vec4 _3423 = _1562;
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
            vec2 _1327 = _1317 - vec2(0.5);
            vec2 _1328 = floor(_1327);
            vec2 _1329 = _1327 - _1328;
            vec4 _1576;
            do
            {
                vec2 _1577 = _1328;
                bool _1578;
                if (paint.pattern.z == 3.0)
                {
                    if (_1577.x < 0.0)
                    {
                        _1578 = true;
                    }
                    else
                    {
                        _1578 = _1577.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_1577.y < 0.0)
                        {
                            _1578 = true;
                        }
                        else
                        {
                            _1578 = _1577.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _1578 = false;
                    }
                }
                if (_1578)
                {
                    _1576 = vec4(0.0);
                    break;
                }
                float _1711;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _1711 = _1577.x - (paint.patternSource.x * floor(_1577.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _1725 = 2.0 * paint.patternSource.x;
                        float _1729 = _1577.x - (_1725 * floor(_1577.x / _1725));
                        float _1712;
                        if (_1729 < paint.patternSource.x)
                        {
                            _1712 = _1729;
                        }
                        else
                        {
                            _1712 = (_1725 - 1.0) - _1729;
                        }
                        _1711 = _1712;
                        break;
                    }
                    _1711 = clamp(_1577.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _1743;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _1743 = _1577.y - (paint.patternSource.y * floor(_1577.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _1757 = 2.0 * paint.patternSource.y;
                        float _1761 = _1577.y - (_1757 * floor(_1577.y / _1757));
                        float _1744;
                        if (_1761 < paint.patternSource.y)
                        {
                            _1744 = _1761;
                        }
                        else
                        {
                            _1744 = (_1757 - 1.0) - _1761;
                        }
                        _1743 = _1744;
                        break;
                    }
                    _1743 = clamp(_1577.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _1577 = vec2(_1711, _1743) - paint.patternSource.zw;
                vec2 _1648 = draw.region.zw * paint.patternTexture.xy;
                bool _1779 = draw.flags.x != 0.0;
                vec2 _1579;
                if (_1779)
                {
                    _1579 = _1648.yx;
                }
                else
                {
                    _1579 = _1648;
                }
                if (any(lessThan(_1577, vec2(0.0))))
                {
                    _1578 = true;
                }
                else
                {
                    _1578 = any(greaterThanEqual(_1577, _1579));
                }
                if (_1578)
                {
                    _1576 = vec4(0.0);
                    break;
                }
                if (_1779)
                {
                    _1577 = vec2((_1648.x - 1.0) - _1577.y, _1577.x);
                }
                _1577 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    vec2 _1693 = _1577;
                    _1693.y = (paint.patternTexture.y - 1.0) - _1693.y;
                    _1577 = _1693;
                }
                vec4 _1786 = texelFetch(garnet_sampler0, ivec3(ivec2(round(_1577)), 0).xy, 0);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _1791 = _1786;
                    vec3 _1795 = _1791.xyz * _1791.w;
                    vec4 _3431 = _1791;
                    _3431.x = _1795.x;
                    _3431.y = _1795.y;
                    _3431.z = _1795.z;
                    _1786 = _3431;
                }
                _1576 = _1786;
                break;
            } while(false);
            vec4 _1805;
            do
            {
                vec2 _1806 = _1328 + vec2(1.0, 0.0);
                bool _1807;
                if (paint.pattern.z == 3.0)
                {
                    if (_1806.x < 0.0)
                    {
                        _1807 = true;
                    }
                    else
                    {
                        _1807 = _1806.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_1806.y < 0.0)
                        {
                            _1807 = true;
                        }
                        else
                        {
                            _1807 = _1806.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _1807 = false;
                    }
                }
                if (_1807)
                {
                    _1805 = vec4(0.0);
                    break;
                }
                float _1940;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _1940 = _1806.x - (paint.patternSource.x * floor(_1806.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _1954 = 2.0 * paint.patternSource.x;
                        float _1958 = _1806.x - (_1954 * floor(_1806.x / _1954));
                        float _1941;
                        if (_1958 < paint.patternSource.x)
                        {
                            _1941 = _1958;
                        }
                        else
                        {
                            _1941 = (_1954 - 1.0) - _1958;
                        }
                        _1940 = _1941;
                        break;
                    }
                    _1940 = clamp(_1806.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _1972;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _1972 = _1806.y - (paint.patternSource.y * floor(_1806.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _1986 = 2.0 * paint.patternSource.y;
                        float _1990 = _1806.y - (_1986 * floor(_1806.y / _1986));
                        float _1973;
                        if (_1990 < paint.patternSource.y)
                        {
                            _1973 = _1990;
                        }
                        else
                        {
                            _1973 = (_1986 - 1.0) - _1990;
                        }
                        _1972 = _1973;
                        break;
                    }
                    _1972 = clamp(_1806.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _1806 = vec2(_1940, _1972) - paint.patternSource.zw;
                vec2 _1877 = draw.region.zw * paint.patternTexture.xy;
                bool _2008 = draw.flags.x != 0.0;
                vec2 _1808;
                if (_2008)
                {
                    _1808 = _1877.yx;
                }
                else
                {
                    _1808 = _1877;
                }
                if (any(lessThan(_1806, vec2(0.0))))
                {
                    _1807 = true;
                }
                else
                {
                    _1807 = any(greaterThanEqual(_1806, _1808));
                }
                if (_1807)
                {
                    _1805 = vec4(0.0);
                    break;
                }
                if (_2008)
                {
                    _1806 = vec2((_1877.x - 1.0) - _1806.y, _1806.x);
                }
                _1806 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    vec2 _1922 = _1806;
                    _1922.y = (paint.patternTexture.y - 1.0) - _1922.y;
                    _1806 = _1922;
                }
                vec4 _2015 = texelFetch(garnet_sampler0, ivec3(ivec2(round(_1806)), 0).xy, 0);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _2020 = _2015;
                    vec3 _2024 = _2020.xyz * _2020.w;
                    vec4 _3439 = _2020;
                    _3439.x = _2024.x;
                    _3439.y = _2024.y;
                    _3439.z = _2024.z;
                    _2015 = _3439;
                }
                _1805 = _2015;
                break;
            } while(false);
            vec4 _1334 = vec4(_1329.x);
            vec4 _2034;
            do
            {
                vec2 _2035 = _1328 + vec2(0.0, 1.0);
                bool _2036;
                if (paint.pattern.z == 3.0)
                {
                    if (_2035.x < 0.0)
                    {
                        _2036 = true;
                    }
                    else
                    {
                        _2036 = _2035.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_2035.y < 0.0)
                        {
                            _2036 = true;
                        }
                        else
                        {
                            _2036 = _2035.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _2036 = false;
                    }
                }
                if (_2036)
                {
                    _2034 = vec4(0.0);
                    break;
                }
                float _2169;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _2169 = _2035.x - (paint.patternSource.x * floor(_2035.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _2183 = 2.0 * paint.patternSource.x;
                        float _2187 = _2035.x - (_2183 * floor(_2035.x / _2183));
                        float _2170;
                        if (_2187 < paint.patternSource.x)
                        {
                            _2170 = _2187;
                        }
                        else
                        {
                            _2170 = (_2183 - 1.0) - _2187;
                        }
                        _2169 = _2170;
                        break;
                    }
                    _2169 = clamp(_2035.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _2201;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _2201 = _2035.y - (paint.patternSource.y * floor(_2035.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _2215 = 2.0 * paint.patternSource.y;
                        float _2219 = _2035.y - (_2215 * floor(_2035.y / _2215));
                        float _2202;
                        if (_2219 < paint.patternSource.y)
                        {
                            _2202 = _2219;
                        }
                        else
                        {
                            _2202 = (_2215 - 1.0) - _2219;
                        }
                        _2201 = _2202;
                        break;
                    }
                    _2201 = clamp(_2035.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _2035 = vec2(_2169, _2201) - paint.patternSource.zw;
                vec2 _2106 = draw.region.zw * paint.patternTexture.xy;
                bool _2237 = draw.flags.x != 0.0;
                vec2 _2037;
                if (_2237)
                {
                    _2037 = _2106.yx;
                }
                else
                {
                    _2037 = _2106;
                }
                if (any(lessThan(_2035, vec2(0.0))))
                {
                    _2036 = true;
                }
                else
                {
                    _2036 = any(greaterThanEqual(_2035, _2037));
                }
                if (_2036)
                {
                    _2034 = vec4(0.0);
                    break;
                }
                if (_2237)
                {
                    _2035 = vec2((_2106.x - 1.0) - _2035.y, _2035.x);
                }
                _2035 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    vec2 _2151 = _2035;
                    _2151.y = (paint.patternTexture.y - 1.0) - _2151.y;
                    _2035 = _2151;
                }
                vec4 _2244 = texelFetch(garnet_sampler0, ivec3(ivec2(round(_2035)), 0).xy, 0);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _2249 = _2244;
                    vec3 _2253 = _2249.xyz * _2249.w;
                    vec4 _3447 = _2249;
                    _3447.x = _2253.x;
                    _3447.y = _2253.y;
                    _3447.z = _2253.z;
                    _2244 = _3447;
                }
                _2034 = _2244;
                break;
            } while(false);
            vec4 _2263;
            do
            {
                vec2 _2264 = _1328 + vec2(1.0);
                bool _2265;
                if (paint.pattern.z == 3.0)
                {
                    if (_2264.x < 0.0)
                    {
                        _2265 = true;
                    }
                    else
                    {
                        _2265 = _2264.x >= paint.patternSource.x;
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
                    if (paint.pattern.w == 3.0)
                    {
                        if (_2264.y < 0.0)
                        {
                            _2265 = true;
                        }
                        else
                        {
                            _2265 = _2264.y >= paint.patternSource.y;
                        }
                    }
                    else
                    {
                        _2265 = false;
                    }
                }
                if (_2265)
                {
                    _2263 = vec4(0.0);
                    break;
                }
                float _2398;
                do
                {
                    if (paint.pattern.z == 1.0)
                    {
                        _2398 = _2264.x - (paint.patternSource.x * floor(_2264.x / paint.patternSource.x));
                        break;
                    }
                    if (paint.pattern.z == 2.0)
                    {
                        float _2412 = 2.0 * paint.patternSource.x;
                        float _2416 = _2264.x - (_2412 * floor(_2264.x / _2412));
                        float _2399;
                        if (_2416 < paint.patternSource.x)
                        {
                            _2399 = _2416;
                        }
                        else
                        {
                            _2399 = (_2412 - 1.0) - _2416;
                        }
                        _2398 = _2399;
                        break;
                    }
                    _2398 = clamp(_2264.x, 0.0, paint.patternSource.x - 1.0);
                    break;
                } while(false);
                float _2430;
                do
                {
                    if (paint.pattern.w == 1.0)
                    {
                        _2430 = _2264.y - (paint.patternSource.y * floor(_2264.y / paint.patternSource.y));
                        break;
                    }
                    if (paint.pattern.w == 2.0)
                    {
                        float _2444 = 2.0 * paint.patternSource.y;
                        float _2448 = _2264.y - (_2444 * floor(_2264.y / _2444));
                        float _2431;
                        if (_2448 < paint.patternSource.y)
                        {
                            _2431 = _2448;
                        }
                        else
                        {
                            _2431 = (_2444 - 1.0) - _2448;
                        }
                        _2430 = _2431;
                        break;
                    }
                    _2430 = clamp(_2264.y, 0.0, paint.patternSource.y - 1.0);
                    break;
                } while(false);
                _2264 = vec2(_2398, _2430) - paint.patternSource.zw;
                vec2 _2335 = draw.region.zw * paint.patternTexture.xy;
                bool _2466 = draw.flags.x != 0.0;
                vec2 _2266;
                if (_2466)
                {
                    _2266 = _2335.yx;
                }
                else
                {
                    _2266 = _2335;
                }
                if (any(lessThan(_2264, vec2(0.0))))
                {
                    _2265 = true;
                }
                else
                {
                    _2265 = any(greaterThanEqual(_2264, _2266));
                }
                if (_2265)
                {
                    _2263 = vec4(0.0);
                    break;
                }
                if (_2466)
                {
                    _2264 = vec2((_2335.x - 1.0) - _2264.y, _2264.x);
                }
                _2264 += (draw.region.xy * paint.patternTexture.xy);
                if (draw.sources.x != 0.0)
                {
                    vec2 _2380 = _2264;
                    _2380.y = (paint.patternTexture.y - 1.0) - _2380.y;
                    _2264 = _2380;
                }
                vec4 _2473 = texelFetch(garnet_sampler0, ivec3(ivec2(round(_2264)), 0).xy, 0);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _2478 = _2473;
                    vec3 _2482 = _2478.xyz * _2478.w;
                    vec4 _3455 = _2478;
                    _3455.x = _2482.x;
                    _3455.y = _2482.y;
                    _3455.z = _2482.z;
                    _2473 = _3455;
                }
                _2263 = _2473;
                break;
            } while(false);
            _1294 = mix(mix(_1576, _1805, _1334), mix(_2034, _2263, _1334), vec4(_1329.y));
            break;
        } while(false);
        c = _1294;
    }
    else
    {
        c = _1275;
    }
    if (paint.gradient.x != 0.0)
    {
        _2491 = false;
        vec4 _2492;
        do
        {
            vec3 _2506 = vec3(garnet_varying2, 1.0);
            vec2 _2512 = vec2(dot(paint.gradientRows.data[0].xyz, _2506), dot(paint.gradientRows.data[1].xyz, _2506));
            vec2 _2518 = paint.geometry.zw - paint.geometry.xy;
            float _2493;
            if (paint.gradient.x == 1.0)
            {
                _2493 = dot(_2512 - paint.geometry.xy, _2518) / dot(_2518, _2518);
            }
            else
            {
                _2493 = length(_2512 - paint.geometry.xy) / paint.geometry.z;
            }
            if (paint.gradient.x == 3.0)
            {
                vec2 _2547 = vec2(paint.gradientRows.data[0].w, paint.gradientRows.data[1].w);
                vec2 _2550 = paint.geometry.xy - _2547;
                vec2 _2551 = _2512 - _2547;
                float _2556 = paint.geometry.z - paint.geometry.w;
                float _2562 = max(max(length(_2550), length(_2551)), max(paint.geometry.w, abs(_2556)));
                vec2 _2564 = _2550 / vec2(_2562);
                vec2 _2566 = _2551 / vec2(_2562);
                float _2567 = paint.geometry.w / _2562;
                float _2568 = _2556 / _2562;
                float _2571 = dot(_2564, _2564) - (_2568 * _2568);
                float _2574 = dot(_2566, _2564) + (_2567 * _2568);
                float _2575 = (-2.0) * _2574;
                float _2578 = dot(_2566, _2566) - (_2567 * _2567);
                if (abs(_2571) < 9.9999999747524270787835121154785e-07)
                {
                    if (abs(_2575) < 9.9999999747524270787835121154785e-07)
                    {
                        if (abs(_2578) > 9.9999999747524270787835121154785e-07)
                        {
                            _2491 = true;
                            _2492 = vec4(0.0);
                            break;
                        }
                        _2493 = 0.0;
                    }
                    else
                    {
                        _2493 = (-_2578) / _2575;
                    }
                    if ((_2567 + (_2493 * _2568)) < 0.0)
                    {
                        _2491 = true;
                        _2492 = vec4(0.0);
                        break;
                    }
                }
                else
                {
                    float _2585 = (4.0 * (_2574 * _2574)) - ((4.0 * _2571) * _2578);
                    if (_2585 < 0.0)
                    {
                        _2491 = true;
                        _2492 = vec4(0.0);
                        break;
                    }
                    if (_2575 >= 0.0)
                    {
                        _2493 = sqrt(_2585);
                    }
                    else
                    {
                        _2493 = -sqrt(_2585);
                    }
                    float _2596 = _2493;
                    float _2598 = (-0.5) * (_2575 + _2596);
                    float _2599 = _2598 / _2571;
                    if (_2598 == 0.0)
                    {
                        _2493 = _2599;
                    }
                    else
                    {
                        _2493 = _2578 / _2598;
                    }
                    bool _2607 = (_2567 + (_2599 * _2568)) >= 0.0;
                    bool _2611 = (_2567 + (_2493 * _2568)) >= 0.0;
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
                        _2492 = vec4(0.0);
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
            if (paint.gradient.y == 1.0)
            {
                _2493 -= floor(_2493);
            }
            if (paint.gradient.y == 2.0)
            {
                _2493 = 1.0 - abs((_2493 - (2.0 * floor(_2493 * 0.5))) - 1.0);
            }
            int _2676 = int(paint.gradient.z);
            vec4 _2751 = paint.stops.data[0];
            if (paint.gradient.w == 0.0)
            {
                vec4 _2756 = _2751;
                vec3 _2760 = _2756.xyz * _2756.w;
                vec4 _3461 = _2756;
                _3461.x = _2760.x;
                _3461.y = _2760.y;
                _3461.z = _2760.z;
                _2751 = _3461;
            }
            if (paint.gradient.w == 2.0)
            {
                float _2790;
                if (_2751.x <= 0.003130800090730190277099609375)
                {
                    _2790 = 12.9200000762939453125 * _2751.x;
                }
                else
                {
                    _2790 = (1.05499994754791259765625 * pow(_2751.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _2802;
                if (_2751.y <= 0.003130800090730190277099609375)
                {
                    _2802 = 12.9200000762939453125 * _2751.y;
                }
                else
                {
                    _2802 = (1.05499994754791259765625 * pow(_2751.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _2814;
                if (_2751.z <= 0.003130800090730190277099609375)
                {
                    _2814 = 12.9200000762939453125 * _2751.z;
                }
                else
                {
                    _2814 = (1.05499994754791259765625 * pow(_2751.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                vec3 _2789 = vec3(_2790, _2802, _2814);
                vec4 _3466 = _2751;
                _3466.x = _2789.x;
                _3466.y = _2789.y;
                _3466.z = _2789.z;
                _2751 = _3466;
            }
            if (_2493 < paint.offsets.data[0].x)
            {
                vec4 _2826 = _2751;
                if (paint.gradient.w == 2.0)
                {
                    float _2863;
                    if (_2826.x <= 0.040449999272823333740234375)
                    {
                        _2863 = _2826.x * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2863 = pow((_2826.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _2875;
                    if (_2826.y <= 0.040449999272823333740234375)
                    {
                        _2875 = _2826.y * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2875 = pow((_2826.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _2887;
                    if (_2826.z <= 0.040449999272823333740234375)
                    {
                        _2887 = _2826.z * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _2887 = pow((_2826.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    vec4 _3472 = _2826;
                    _3472.x = _2863;
                    _3472.y = _2875;
                    _3472.z = _2887;
                    _2826 = _3472;
                }
                if (paint.gradient.w != 0.0)
                {
                    vec4 _2850 = _2826;
                    vec3 _2854 = _2850.xyz * _2850.w;
                    vec4 _3479 = _2850;
                    _3479.x = _2854.x;
                    _3479.y = _2854.y;
                    _3479.z = _2854.z;
                    _2826 = _3479;
                }
                _2491 = true;
                _2492 = _2826;
                break;
            }
            vec4 _2496 = _2751;
            float _2495 = paint.offsets.data[0].x;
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
                vec4 _2899 = paint.stops.data[_2497];
                if (paint.gradient.w == 0.0)
                {
                    vec4 _2904 = _2899;
                    vec3 _2908 = _2904.xyz * _2904.w;
                    vec4 _3485 = _2904;
                    _3485.x = _2908.x;
                    _3485.y = _2908.y;
                    _3485.z = _2908.z;
                    _2899 = _3485;
                }
                if (paint.gradient.w == 2.0)
                {
                    if (_2899.x <= 0.003130800090730190277099609375)
                    {
                        _2938 = 12.9200000762939453125 * _2899.x;
                    }
                    else
                    {
                        _2938 = (1.05499994754791259765625 * pow(_2899.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_2899.y <= 0.003130800090730190277099609375)
                    {
                        _2950 = 12.9200000762939453125 * _2899.y;
                    }
                    else
                    {
                        _2950 = (1.05499994754791259765625 * pow(_2899.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_2899.z <= 0.003130800090730190277099609375)
                    {
                        _2962 = 12.9200000762939453125 * _2899.z;
                    }
                    else
                    {
                        _2962 = (1.05499994754791259765625 * pow(_2899.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    vec3 _2937 = vec3(_2938, _2950, _2962);
                    vec4 _3490 = _2899;
                    _3490.x = _2937.x;
                    _3490.y = _2937.y;
                    _3490.z = _2937.z;
                    _2899 = _3490;
                }
                if (_2493 < paint.offsets.data[_2709][_2712])
                {
                    vec4 _2974 = mix(_2496, _2899, vec4((_2493 - _2495) / (paint.offsets.data[_2709][_2712] - _2495)));
                    if (paint.gradient.w == 2.0)
                    {
                        if (_2974.x <= 0.040449999272823333740234375)
                        {
                            _3011 = _2974.x * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3011 = pow((_2974.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_2974.y <= 0.040449999272823333740234375)
                        {
                            _3023 = _2974.y * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3023 = pow((_2974.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_2974.z <= 0.040449999272823333740234375)
                        {
                            _3035 = _2974.z * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _3035 = pow((_2974.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        vec4 _3496 = _2974;
                        _3496.x = _3011;
                        _3496.y = _3023;
                        _3496.z = _3035;
                        _2974 = _3496;
                    }
                    if (paint.gradient.w != 0.0)
                    {
                        vec4 _2998 = _2974;
                        vec3 _3002 = _2998.xyz * _2998.w;
                        vec4 _3503 = _2998;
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
                _2495 = paint.offsets.data[_2709][_2712];
                _2497++;
                continue;
            }
            if (_2491)
            {
                break;
            }
            vec4 _3047 = _2496;
            if (paint.gradient.w == 2.0)
            {
                float _3084;
                if (_3047.x <= 0.040449999272823333740234375)
                {
                    _3084 = _3047.x * 0.077399380505084991455078125;
                }
                else
                {
                    _3084 = pow((_3047.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _3096;
                if (_3047.y <= 0.040449999272823333740234375)
                {
                    _3096 = _3047.y * 0.077399380505084991455078125;
                }
                else
                {
                    _3096 = pow((_3047.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _3108;
                if (_3047.z <= 0.040449999272823333740234375)
                {
                    _3108 = _3047.z * 0.077399380505084991455078125;
                }
                else
                {
                    _3108 = pow((_3047.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                vec4 _3508 = _3047;
                _3508.x = _3084;
                _3508.y = _3096;
                _3508.z = _3108;
                _3047 = _3508;
            }
            if (paint.gradient.w != 0.0)
            {
                vec4 _3071 = _3047;
                vec3 _3075 = _3071.xyz * _3071.w;
                vec4 _3515 = _3071;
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
    vec2 _3404 = garnet_varying1;
    vec4 _3405 = garnet_varying3;
    vec3 _3406 = garnet_varying4;
    vec4 _3120 = c;
    float _3121;
    if (draw.flags.z != 0.0)
    {
        vec2 _3270;
        if (draw.sources.y != 0.0)
        {
            _3270 = vec2(_3404.x, 1.0 - _3404.y);
        }
        else
        {
            _3270 = _3404;
        }
        vec4 _3291 = texture(garnet_sampler1, _3270);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _3296 = _3291;
            vec3 _3300 = _3296.xyz * _3296.w;
            vec4 _3521 = _3296;
            _3521.x = _3300.x;
            _3521.y = _3300.y;
            _3521.z = _3300.z;
            _3291 = _3521;
        }
        bool _3204;
        if (draw.flags.z == 2.0)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw.flags.z == 4.0;
        }
        float _3205;
        if (_3204)
        {
            _3205 = dot(_3291.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _3205 = _3291.w;
        }
        if (draw.flags.z == 5.0)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw.flags.z == 6.0;
        }
        if (_3204)
        {
            vec3 _3206;
            if (_3291.w > 0.0)
            {
                _3206 = clamp(_3291.xyz / vec3(_3291.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _3206 = vec3(0.0);
            }
            float _3318;
            if (_3206.x <= 0.003130800090730190277099609375)
            {
                _3318 = 12.9200000762939453125 * _3206.x;
            }
            else
            {
                _3318 = (1.05499994754791259765625 * pow(_3206.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _3330;
            if (_3206.y <= 0.003130800090730190277099609375)
            {
                _3330 = 12.9200000762939453125 * _3206.y;
            }
            else
            {
                _3330 = (1.05499994754791259765625 * pow(_3206.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _3342;
            if (_3206.z <= 0.003130800090730190277099609375)
            {
                _3342 = 12.9200000762939453125 * _3206.z;
            }
            else
            {
                _3342 = (1.05499994754791259765625 * pow(_3206.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _3205 = dot(vec3(_3318, _3330, _3342), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _3291.w;
        }
        if (draw.flags.z == 3.0)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw.flags.z == 4.0;
        }
        if (_3204)
        {
            _3204 = true;
        }
        else
        {
            _3204 = draw.flags.z == 6.0;
        }
        if (_3204)
        {
            _3205 = 1.0 - _3205;
        }
        _3121 = _3205;
    }
    else
    {
        _3121 = 1.0;
    }
    vec4 _3136 = _3120;
    vec3 _3151 = (_3136.xyz * _3405.xyz) + ((vec3(_3136.w) - _3136.xyz) * _3406);
    vec4 _3527 = _3136;
    _3527.x = _3151.x;
    _3527.y = _3151.y;
    _3527.z = _3151.z;
    vec4 _3160 = _3527 * _3405.w;
    _3120 = _3160;
    vec4 _3122 = (_3160 * _3121) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _3123;
    if (draw.sources.w != 0.0)
    {
        _3123 = _3122.w > 0.0;
    }
    else
    {
        _3123 = false;
    }
    if (_3123)
    {
        vec3 _3191 = clamp(_3122.xyz / vec3(_3122.w), vec3(0.0), vec3(1.0));
        float _3356 = _3191.x;
        float _3363;
        if (_3356 <= 0.003130800090730190277099609375)
        {
            _3363 = 12.9200000762939453125 * _3356;
        }
        else
        {
            _3363 = (1.05499994754791259765625 * pow(_3356, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _3358 = _3191.y;
        float _3375;
        if (_3358 <= 0.003130800090730190277099609375)
        {
            _3375 = 12.9200000762939453125 * _3358;
        }
        else
        {
            _3375 = (1.05499994754791259765625 * pow(_3358, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _3360 = _3191.z;
        float _3387;
        if (_3360 <= 0.003130800090730190277099609375)
        {
            _3387 = 12.9200000762939453125 * _3360;
        }
        else
        {
            _3387 = (1.05499994754791259765625 * pow(_3360, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _3193 = _3122;
        vec3 _3195 = vec3(_3363, _3375, _3387) * _3193.w;
        vec4 _3533 = _3193;
        _3533.x = _3195.x;
        _3533.y = _3195.y;
        _3533.z = _3195.z;
        _3122 = _3533;
    }
    entryPointParam_draw2dFragment = _3122;
}

