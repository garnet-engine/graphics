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
    bool _2504 = false;
    float2 _1194;
    if (draw_sources.x != 0.0f)
    {
        _1194 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _1194 = input_texcoord;
    }
    float4 _1218 = image.Sample(_image_sampler, _1194);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _1223 = _1218;
        float3 _1227 = _1223.xyz * _1223.w;
        float4 _3439 = _1223;
        _3439.x = _1227.x;
        _3439.y = _1227.y;
        _3439.z = _1227.z;
        _1218 = _3439;
    }
    float4 c;
    if (draw_g.data[28].z != 0.0f)
    {
        float4 _1243;
        do
        {
            float3 _1249 = float3(input_paintcoord, 1.0f);
            float2 _1260 = (float2(dot(draw_g.data[25].xyz, _1249), dot(draw_g.data[26].xyz, _1249)) / draw_g.data[24].xy) * draw_g.data[27].xy;
            if (draw_g.data[28].w == 0.0f)
            {
                float4 _1319;
                do
                {
                    float2 _1320 = floor(_1260);
                    bool _1321;
                    if (draw_g.data[24].z == 3.0f)
                    {
                        if (_1320.x < 0.0f)
                        {
                            _1321 = true;
                        }
                        else
                        {
                            _1321 = _1320.x >= draw_g.data[27].x;
                        }
                    }
                    else
                    {
                        _1321 = false;
                    }
                    if (_1321)
                    {
                        _1321 = true;
                    }
                    else
                    {
                        if (draw_g.data[24].w == 3.0f)
                        {
                            if (_1320.y < 0.0f)
                            {
                                _1321 = true;
                            }
                            else
                            {
                                _1321 = _1320.y >= draw_g.data[27].y;
                            }
                        }
                        else
                        {
                            _1321 = false;
                        }
                    }
                    if (_1321)
                    {
                        _1319 = 0.0f.xxxx;
                        break;
                    }
                    float _1455;
                    do
                    {
                        if (draw_g.data[24].z == 1.0f)
                        {
                            _1455 = _1320.x - (draw_g.data[27].x * floor(_1320.x / draw_g.data[27].x));
                            break;
                        }
                        if (draw_g.data[24].z == 2.0f)
                        {
                            float _1469 = 2.0f * draw_g.data[27].x;
                            float _1473 = _1320.x - (_1469 * floor(_1320.x / _1469));
                            float _1456;
                            if (_1473 < draw_g.data[27].x)
                            {
                                _1456 = _1473;
                            }
                            else
                            {
                                _1456 = (_1469 - 1.0f) - _1473;
                            }
                            _1455 = _1456;
                            break;
                        }
                        _1455 = clamp(_1320.x, 0.0f, draw_g.data[27].x - 1.0f);
                        break;
                    } while(false);
                    float _1487;
                    do
                    {
                        if (draw_g.data[24].w == 1.0f)
                        {
                            _1487 = _1320.y - (draw_g.data[27].y * floor(_1320.y / draw_g.data[27].y));
                            break;
                        }
                        if (draw_g.data[24].w == 2.0f)
                        {
                            float _1501 = 2.0f * draw_g.data[27].y;
                            float _1505 = _1320.y - (_1501 * floor(_1320.y / _1501));
                            float _1488;
                            if (_1505 < draw_g.data[27].y)
                            {
                                _1488 = _1505;
                            }
                            else
                            {
                                _1488 = (_1501 - 1.0f) - _1505;
                            }
                            _1487 = _1488;
                            break;
                        }
                        _1487 = clamp(_1320.y, 0.0f, draw_g.data[27].y - 1.0f);
                        break;
                    } while(false);
                    _1320 = float2(_1455, _1487) - draw_g.data[27].zw;
                    float2 _1383 = draw_region.zw * draw_g.data[28].xy;
                    bool _1529 = draw_flags.x != 0.0f;
                    float2 _1322;
                    if (_1529)
                    {
                        _1322 = _1383.yx;
                    }
                    else
                    {
                        _1322 = _1383;
                    }
                    if (any(bool2(_1320.x < 0.0f.xx.x, _1320.y < 0.0f.xx.y)))
                    {
                        _1321 = true;
                    }
                    else
                    {
                        _1321 = any(bool2(_1320.x >= _1322.x, _1320.y >= _1322.y));
                    }
                    if (_1321)
                    {
                        _1319 = 0.0f.xxxx;
                        break;
                    }
                    if (_1529)
                    {
                        _1320 = float2((_1383.x - 1.0f) - _1320.y, _1320.x);
                    }
                    _1320 += (draw_region.xy * draw_g.data[28].xy);
                    if (draw_sources.x != 0.0f)
                    {
                        float2 _1425 = _1320;
                        _1425.y = (draw_g.data[28].y - 1.0f) - _1425.y;
                        _1320 = _1425;
                    }
                    float4 _1536 = image.Load(int3(int3(int2(round(_1320)), 0).xy, 0));
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _1541 = _1536;
                        float3 _1545 = _1541.xyz * _1541.w;
                        float4 _3447 = _1541;
                        _3447.x = _1545.x;
                        _3447.y = _1545.y;
                        _3447.z = _1545.z;
                        _1536 = _3447;
                    }
                    _1319 = _1536;
                    break;
                } while(false);
                _1243 = _1319;
                break;
            }
            float2 _1269 = _1260 - 0.5f.xx;
            float2 _1270 = floor(_1269);
            float2 _1271 = _1269 - _1270;
            float4 _1555;
            do
            {
                float2 _1556 = _1270;
                bool _1557;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_1556.x < 0.0f)
                    {
                        _1557 = true;
                    }
                    else
                    {
                        _1557 = _1556.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _1557 = false;
                }
                if (_1557)
                {
                    _1557 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_1556.y < 0.0f)
                        {
                            _1557 = true;
                        }
                        else
                        {
                            _1557 = _1556.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _1557 = false;
                    }
                }
                if (_1557)
                {
                    _1555 = 0.0f.xxxx;
                    break;
                }
                float _1691;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _1691 = _1556.x - (draw_g.data[27].x * floor(_1556.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _1705 = 2.0f * draw_g.data[27].x;
                        float _1709 = _1556.x - (_1705 * floor(_1556.x / _1705));
                        float _1692;
                        if (_1709 < draw_g.data[27].x)
                        {
                            _1692 = _1709;
                        }
                        else
                        {
                            _1692 = (_1705 - 1.0f) - _1709;
                        }
                        _1691 = _1692;
                        break;
                    }
                    _1691 = clamp(_1556.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _1723;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _1723 = _1556.y - (draw_g.data[27].y * floor(_1556.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _1737 = 2.0f * draw_g.data[27].y;
                        float _1741 = _1556.y - (_1737 * floor(_1556.y / _1737));
                        float _1724;
                        if (_1741 < draw_g.data[27].y)
                        {
                            _1724 = _1741;
                        }
                        else
                        {
                            _1724 = (_1737 - 1.0f) - _1741;
                        }
                        _1723 = _1724;
                        break;
                    }
                    _1723 = clamp(_1556.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _1556 = float2(_1691, _1723) - draw_g.data[27].zw;
                float2 _1619 = draw_region.zw * draw_g.data[28].xy;
                bool _1765 = draw_flags.x != 0.0f;
                float2 _1558;
                if (_1765)
                {
                    _1558 = _1619.yx;
                }
                else
                {
                    _1558 = _1619;
                }
                if (any(bool2(_1556.x < 0.0f.xx.x, _1556.y < 0.0f.xx.y)))
                {
                    _1557 = true;
                }
                else
                {
                    _1557 = any(bool2(_1556.x >= _1558.x, _1556.y >= _1558.y));
                }
                if (_1557)
                {
                    _1555 = 0.0f.xxxx;
                    break;
                }
                if (_1765)
                {
                    _1556 = float2((_1619.x - 1.0f) - _1556.y, _1556.x);
                }
                _1556 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1661 = _1556;
                    _1661.y = (draw_g.data[28].y - 1.0f) - _1661.y;
                    _1556 = _1661;
                }
                float4 _1772 = image.Load(int3(int3(int2(round(_1556)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _1777 = _1772;
                    float3 _1781 = _1777.xyz * _1777.w;
                    float4 _3455 = _1777;
                    _3455.x = _1781.x;
                    _3455.y = _1781.y;
                    _3455.z = _1781.z;
                    _1772 = _3455;
                }
                _1555 = _1772;
                break;
            } while(false);
            float4 _1791;
            do
            {
                float2 _1792 = _1270 + float2(1.0f, 0.0f);
                bool _1793;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_1792.x < 0.0f)
                    {
                        _1793 = true;
                    }
                    else
                    {
                        _1793 = _1792.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _1793 = false;
                }
                if (_1793)
                {
                    _1793 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_1792.y < 0.0f)
                        {
                            _1793 = true;
                        }
                        else
                        {
                            _1793 = _1792.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _1793 = false;
                    }
                }
                if (_1793)
                {
                    _1791 = 0.0f.xxxx;
                    break;
                }
                float _1927;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _1927 = _1792.x - (draw_g.data[27].x * floor(_1792.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _1941 = 2.0f * draw_g.data[27].x;
                        float _1945 = _1792.x - (_1941 * floor(_1792.x / _1941));
                        float _1928;
                        if (_1945 < draw_g.data[27].x)
                        {
                            _1928 = _1945;
                        }
                        else
                        {
                            _1928 = (_1941 - 1.0f) - _1945;
                        }
                        _1927 = _1928;
                        break;
                    }
                    _1927 = clamp(_1792.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _1959;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _1959 = _1792.y - (draw_g.data[27].y * floor(_1792.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _1973 = 2.0f * draw_g.data[27].y;
                        float _1977 = _1792.y - (_1973 * floor(_1792.y / _1973));
                        float _1960;
                        if (_1977 < draw_g.data[27].y)
                        {
                            _1960 = _1977;
                        }
                        else
                        {
                            _1960 = (_1973 - 1.0f) - _1977;
                        }
                        _1959 = _1960;
                        break;
                    }
                    _1959 = clamp(_1792.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _1792 = float2(_1927, _1959) - draw_g.data[27].zw;
                float2 _1855 = draw_region.zw * draw_g.data[28].xy;
                bool _2001 = draw_flags.x != 0.0f;
                float2 _1794;
                if (_2001)
                {
                    _1794 = _1855.yx;
                }
                else
                {
                    _1794 = _1855;
                }
                if (any(bool2(_1792.x < 0.0f.xx.x, _1792.y < 0.0f.xx.y)))
                {
                    _1793 = true;
                }
                else
                {
                    _1793 = any(bool2(_1792.x >= _1794.x, _1792.y >= _1794.y));
                }
                if (_1793)
                {
                    _1791 = 0.0f.xxxx;
                    break;
                }
                if (_2001)
                {
                    _1792 = float2((_1855.x - 1.0f) - _1792.y, _1792.x);
                }
                _1792 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _1897 = _1792;
                    _1897.y = (draw_g.data[28].y - 1.0f) - _1897.y;
                    _1792 = _1897;
                }
                float4 _2008 = image.Load(int3(int3(int2(round(_1792)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2013 = _2008;
                    float3 _2017 = _2013.xyz * _2013.w;
                    float4 _3463 = _2013;
                    _3463.x = _2017.x;
                    _3463.y = _2017.y;
                    _3463.z = _2017.z;
                    _2008 = _3463;
                }
                _1791 = _2008;
                break;
            } while(false);
            float4 _1276 = _1271.x.xxxx;
            float4 _2027;
            do
            {
                float2 _2028 = _1270 + float2(0.0f, 1.0f);
                bool _2029;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_2028.x < 0.0f)
                    {
                        _2029 = true;
                    }
                    else
                    {
                        _2029 = _2028.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _2029 = false;
                }
                if (_2029)
                {
                    _2029 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_2028.y < 0.0f)
                        {
                            _2029 = true;
                        }
                        else
                        {
                            _2029 = _2028.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _2029 = false;
                    }
                }
                if (_2029)
                {
                    _2027 = 0.0f.xxxx;
                    break;
                }
                float _2163;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _2163 = _2028.x - (draw_g.data[27].x * floor(_2028.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _2177 = 2.0f * draw_g.data[27].x;
                        float _2181 = _2028.x - (_2177 * floor(_2028.x / _2177));
                        float _2164;
                        if (_2181 < draw_g.data[27].x)
                        {
                            _2164 = _2181;
                        }
                        else
                        {
                            _2164 = (_2177 - 1.0f) - _2181;
                        }
                        _2163 = _2164;
                        break;
                    }
                    _2163 = clamp(_2028.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _2195;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _2195 = _2028.y - (draw_g.data[27].y * floor(_2028.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _2209 = 2.0f * draw_g.data[27].y;
                        float _2213 = _2028.y - (_2209 * floor(_2028.y / _2209));
                        float _2196;
                        if (_2213 < draw_g.data[27].y)
                        {
                            _2196 = _2213;
                        }
                        else
                        {
                            _2196 = (_2209 - 1.0f) - _2213;
                        }
                        _2195 = _2196;
                        break;
                    }
                    _2195 = clamp(_2028.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _2028 = float2(_2163, _2195) - draw_g.data[27].zw;
                float2 _2091 = draw_region.zw * draw_g.data[28].xy;
                bool _2237 = draw_flags.x != 0.0f;
                float2 _2030;
                if (_2237)
                {
                    _2030 = _2091.yx;
                }
                else
                {
                    _2030 = _2091;
                }
                if (any(bool2(_2028.x < 0.0f.xx.x, _2028.y < 0.0f.xx.y)))
                {
                    _2029 = true;
                }
                else
                {
                    _2029 = any(bool2(_2028.x >= _2030.x, _2028.y >= _2030.y));
                }
                if (_2029)
                {
                    _2027 = 0.0f.xxxx;
                    break;
                }
                if (_2237)
                {
                    _2028 = float2((_2091.x - 1.0f) - _2028.y, _2028.x);
                }
                _2028 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2133 = _2028;
                    _2133.y = (draw_g.data[28].y - 1.0f) - _2133.y;
                    _2028 = _2133;
                }
                float4 _2244 = image.Load(int3(int3(int2(round(_2028)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2249 = _2244;
                    float3 _2253 = _2249.xyz * _2249.w;
                    float4 _3471 = _2249;
                    _3471.x = _2253.x;
                    _3471.y = _2253.y;
                    _3471.z = _2253.z;
                    _2244 = _3471;
                }
                _2027 = _2244;
                break;
            } while(false);
            float4 _2263;
            do
            {
                float2 _2264 = _1270 + 1.0f.xx;
                bool _2265;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_2264.x < 0.0f)
                    {
                        _2265 = true;
                    }
                    else
                    {
                        _2265 = _2264.x >= draw_g.data[27].x;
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
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_2264.y < 0.0f)
                        {
                            _2265 = true;
                        }
                        else
                        {
                            _2265 = _2264.y >= draw_g.data[27].y;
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
                float _2399;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _2399 = _2264.x - (draw_g.data[27].x * floor(_2264.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _2413 = 2.0f * draw_g.data[27].x;
                        float _2417 = _2264.x - (_2413 * floor(_2264.x / _2413));
                        float _2400;
                        if (_2417 < draw_g.data[27].x)
                        {
                            _2400 = _2417;
                        }
                        else
                        {
                            _2400 = (_2413 - 1.0f) - _2417;
                        }
                        _2399 = _2400;
                        break;
                    }
                    _2399 = clamp(_2264.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _2431;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _2431 = _2264.y - (draw_g.data[27].y * floor(_2264.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _2445 = 2.0f * draw_g.data[27].y;
                        float _2449 = _2264.y - (_2445 * floor(_2264.y / _2445));
                        float _2432;
                        if (_2449 < draw_g.data[27].y)
                        {
                            _2432 = _2449;
                        }
                        else
                        {
                            _2432 = (_2445 - 1.0f) - _2449;
                        }
                        _2431 = _2432;
                        break;
                    }
                    _2431 = clamp(_2264.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _2264 = float2(_2399, _2431) - draw_g.data[27].zw;
                float2 _2327 = draw_region.zw * draw_g.data[28].xy;
                bool _2473 = draw_flags.x != 0.0f;
                float2 _2266;
                if (_2473)
                {
                    _2266 = _2327.yx;
                }
                else
                {
                    _2266 = _2327;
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
                if (_2473)
                {
                    _2264 = float2((_2327.x - 1.0f) - _2264.y, _2264.x);
                }
                _2264 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _2369 = _2264;
                    _2369.y = (draw_g.data[28].y - 1.0f) - _2369.y;
                    _2264 = _2369;
                }
                float4 _2480 = image.Load(int3(int3(int2(round(_2264)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _2485 = _2480;
                    float3 _2489 = _2485.xyz * _2485.w;
                    float4 _3479 = _2485;
                    _3479.x = _2489.x;
                    _3479.y = _2489.y;
                    _3479.z = _2489.z;
                    _2480 = _3479;
                }
                _2263 = _2480;
                break;
            } while(false);
            _1243 = lerp(lerp(_1555, _1791, _1276), lerp(_2027, _2263, _1276), _1271.y.xxxx);
            break;
        } while(false);
        c = _1243;
    }
    else
    {
        c = _1218;
    }
    if (draw_g.data[0].x != 0.0f)
    {
        _2504 = false;
        float4 _2505;
        do
        {
            float3 _2517 = float3(input_paintcoord, 1.0f);
            float2 _2522 = float2(dot(draw_g.data[2].xyz, _2517), dot(draw_g.data[3].xyz, _2517));
            float2 _2526 = draw_g.data[1].zw - draw_g.data[1].xy;
            float _2506;
            if (draw_g.data[0].x == 1.0f)
            {
                _2506 = dot(_2522 - draw_g.data[1].xy, _2526) / dot(_2526, _2526);
            }
            else
            {
                _2506 = length(_2522 - draw_g.data[1].xy) / draw_g.data[1].z;
            }
            if (draw_g.data[0].x == 3.0f)
            {
                float2 _2545 = float2(draw_g.data[2].w, draw_g.data[3].w);
                float2 _2546 = draw_g.data[1].xy - _2545;
                float2 _2547 = _2522 - _2545;
                float _2550 = draw_g.data[1].z - draw_g.data[1].w;
                float _2556 = max(max(length(_2546), length(_2547)), max(draw_g.data[1].w, abs(_2550)));
                float2 _2558 = _2546 / _2556.xx;
                float2 _2560 = _2547 / _2556.xx;
                float _2561 = draw_g.data[1].w / _2556;
                float _2562 = _2550 / _2556;
                float _2565 = dot(_2558, _2558) - (_2562 * _2562);
                float _2568 = dot(_2560, _2558) + (_2561 * _2562);
                float _2569 = (-2.0f) * _2568;
                float _2572 = dot(_2560, _2560) - (_2561 * _2561);
                if (abs(_2565) < 9.9999999747524270787835121154785e-07f)
                {
                    if (abs(_2569) < 9.9999999747524270787835121154785e-07f)
                    {
                        if (abs(_2572) > 9.9999999747524270787835121154785e-07f)
                        {
                            _2504 = true;
                            _2505 = 0.0f.xxxx;
                            break;
                        }
                        _2506 = 0.0f;
                    }
                    else
                    {
                        _2506 = (-_2572) / _2569;
                    }
                    if ((_2561 + (_2506 * _2562)) < 0.0f)
                    {
                        _2504 = true;
                        _2505 = 0.0f.xxxx;
                        break;
                    }
                }
                else
                {
                    float _2579 = (4.0f * (_2568 * _2568)) - ((4.0f * _2565) * _2572);
                    if (_2579 < 0.0f)
                    {
                        _2504 = true;
                        _2505 = 0.0f.xxxx;
                        break;
                    }
                    if (_2569 >= 0.0f)
                    {
                        _2506 = sqrt(_2579);
                    }
                    else
                    {
                        _2506 = -sqrt(_2579);
                    }
                    float _2590 = _2506;
                    float _2592 = (-0.5f) * (_2569 + _2590);
                    float _2593 = _2592 / _2565;
                    if (_2592 == 0.0f)
                    {
                        _2506 = _2593;
                    }
                    else
                    {
                        _2506 = _2572 / _2592;
                    }
                    bool _2601 = (_2561 + (_2593 * _2562)) >= 0.0f;
                    bool _2605 = (_2561 + (_2506 * _2562)) >= 0.0f;
                    bool _2507;
                    if (!_2601)
                    {
                        _2507 = !_2605;
                    }
                    else
                    {
                        _2507 = false;
                    }
                    if (_2507)
                    {
                        _2504 = true;
                        _2505 = 0.0f.xxxx;
                        break;
                    }
                    if (_2601)
                    {
                        _2507 = _2605;
                    }
                    else
                    {
                        _2507 = false;
                    }
                    if (_2507)
                    {
                        _2506 = max(_2593, _2506);
                    }
                    else
                    {
                        if (_2601)
                        {
                            _2506 = _2593;
                        }
                    }
                }
            }
            if (draw_g.data[0].y == 1.0f)
            {
                _2506 -= floor(_2506);
            }
            if (draw_g.data[0].y == 2.0f)
            {
                _2506 = 1.0f - abs((_2506 - (2.0f * floor(_2506 * 0.5f))) - 1.0f);
            }
            int _2666 = int(draw_g.data[0].z);
            float4 _2757 = draw_g.data[4];
            if (draw_g.data[0].w == 0.0f)
            {
                float4 _2762 = _2757;
                float3 _2766 = _2762.xyz * _2762.w;
                float4 _3485 = _2762;
                _3485.x = _2766.x;
                _3485.y = _2766.y;
                _3485.z = _2766.z;
                _2757 = _3485;
            }
            if (draw_g.data[0].w == 2.0f)
            {
                float _2796;
                if (_2757.x <= 0.003130800090730190277099609375f)
                {
                    _2796 = 12.9200000762939453125f * _2757.x;
                }
                else
                {
                    _2796 = (1.05499994754791259765625f * pow(_2757.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2808;
                if (_2757.y <= 0.003130800090730190277099609375f)
                {
                    _2808 = 12.9200000762939453125f * _2757.y;
                }
                else
                {
                    _2808 = (1.05499994754791259765625f * pow(_2757.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _2820;
                if (_2757.z <= 0.003130800090730190277099609375f)
                {
                    _2820 = 12.9200000762939453125f * _2757.z;
                }
                else
                {
                    _2820 = (1.05499994754791259765625f * pow(_2757.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float3 _2795 = float3(_2796, _2808, _2820);
                float4 _3490 = _2757;
                _3490.x = _2795.x;
                _3490.y = _2795.y;
                _3490.z = _2795.z;
                _2757 = _3490;
            }
            if (_2506 < draw_g.data[20].x)
            {
                float4 _2838 = _2757;
                if (draw_g.data[0].w == 2.0f)
                {
                    float _2875;
                    if (_2838.x <= 0.040449999272823333740234375f)
                    {
                        _2875 = _2838.x * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2875 = pow((_2838.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2887;
                    if (_2838.y <= 0.040449999272823333740234375f)
                    {
                        _2887 = _2838.y * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2887 = pow((_2838.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _2899;
                    if (_2838.z <= 0.040449999272823333740234375f)
                    {
                        _2899 = _2838.z * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _2899 = pow((_2838.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float4 _3496 = _2838;
                    _3496.x = _2875;
                    _3496.y = _2887;
                    _3496.z = _2899;
                    _2838 = _3496;
                }
                if (draw_g.data[0].w != 0.0f)
                {
                    float4 _2862 = _2838;
                    float3 _2866 = _2862.xyz * _2862.w;
                    float4 _3503 = _2862;
                    _3503.x = _2866.x;
                    _3503.y = _2866.y;
                    _3503.z = _2866.z;
                    _2838 = _3503;
                }
                _2504 = true;
                _2505 = _2838;
                break;
            }
            float4 _2509 = _2757;
            float _2508 = draw_g.data[20].x;
            int _2510 = 1;
            float _2962;
            float _2974;
            float _2986;
            float _3035;
            float _3047;
            float _3059;
            for (;;)
            {
                if (!(_2510 < 16))
                {
                    break;
                }
                if (_2510 >= _2666)
                {
                    break;
                }
                float4 _2511 = draw_g.data[20 + (_2510 / 4)];
                int _2694 = _2510 - 4 * (_2510 / 4);
                float4 _2923 = draw_g.data[4 + _2510];
                if (draw_g.data[0].w == 0.0f)
                {
                    float4 _2928 = _2923;
                    float3 _2932 = _2928.xyz * _2928.w;
                    float4 _3509 = _2928;
                    _3509.x = _2932.x;
                    _3509.y = _2932.y;
                    _3509.z = _2932.z;
                    _2923 = _3509;
                }
                if (draw_g.data[0].w == 2.0f)
                {
                    if (_2923.x <= 0.003130800090730190277099609375f)
                    {
                        _2962 = 12.9200000762939453125f * _2923.x;
                    }
                    else
                    {
                        _2962 = (1.05499994754791259765625f * pow(_2923.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2923.y <= 0.003130800090730190277099609375f)
                    {
                        _2974 = 12.9200000762939453125f * _2923.y;
                    }
                    else
                    {
                        _2974 = (1.05499994754791259765625f * pow(_2923.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_2923.z <= 0.003130800090730190277099609375f)
                    {
                        _2986 = 12.9200000762939453125f * _2923.z;
                    }
                    else
                    {
                        _2986 = (1.05499994754791259765625f * pow(_2923.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float3 _2961 = float3(_2962, _2974, _2986);
                    float4 _3514 = _2923;
                    _3514.x = _2961.x;
                    _3514.y = _2961.y;
                    _3514.z = _2961.z;
                    _2923 = _3514;
                }
                if (_2506 < _2511[_2694])
                {
                    float4 _2998 = lerp(_2509, _2923, ((_2506 - _2508) / (_2511[_2694] - _2508)).xxxx);
                    if (draw_g.data[0].w == 2.0f)
                    {
                        if (_2998.x <= 0.040449999272823333740234375f)
                        {
                            _3035 = _2998.x * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3035 = pow((_2998.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2998.y <= 0.040449999272823333740234375f)
                        {
                            _3047 = _2998.y * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3047 = pow((_2998.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_2998.z <= 0.040449999272823333740234375f)
                        {
                            _3059 = _2998.z * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _3059 = pow((_2998.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        float4 _3520 = _2998;
                        _3520.x = _3035;
                        _3520.y = _3047;
                        _3520.z = _3059;
                        _2998 = _3520;
                    }
                    if (draw_g.data[0].w != 0.0f)
                    {
                        float4 _3022 = _2998;
                        float3 _3026 = _3022.xyz * _3022.w;
                        float4 _3527 = _3022;
                        _3527.x = _3026.x;
                        _3527.y = _3026.y;
                        _3527.z = _3026.z;
                        _2998 = _3527;
                    }
                    _2504 = true;
                    _2505 = _2998;
                    break;
                }
                _2509 = _2923;
                _2508 = _2511[_2694];
                _2510++;
                continue;
            }
            if (_2504)
            {
                break;
            }
            float4 _3071 = _2509;
            if (draw_g.data[0].w == 2.0f)
            {
                float _3108;
                if (_3071.x <= 0.040449999272823333740234375f)
                {
                    _3108 = _3071.x * 0.077399380505084991455078125f;
                }
                else
                {
                    _3108 = pow((_3071.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3120;
                if (_3071.y <= 0.040449999272823333740234375f)
                {
                    _3120 = _3071.y * 0.077399380505084991455078125f;
                }
                else
                {
                    _3120 = pow((_3071.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _3132;
                if (_3071.z <= 0.040449999272823333740234375f)
                {
                    _3132 = _3071.z * 0.077399380505084991455078125f;
                }
                else
                {
                    _3132 = pow((_3071.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float4 _3532 = _3071;
                _3532.x = _3108;
                _3532.y = _3120;
                _3532.z = _3132;
                _3071 = _3532;
            }
            if (draw_g.data[0].w != 0.0f)
            {
                float4 _3095 = _3071;
                float3 _3099 = _3095.xyz * _3095.w;
                float4 _3539 = _3095;
                _3539.x = _3099.x;
                _3539.y = _3099.y;
                _3539.z = _3099.z;
                _3071 = _3539;
            }
            _2504 = true;
            _2505 = _3071;
            break;
        } while(false);
        c *= _2505;
    }
    float2 _3428 = input_maskcoord;
    float4 _3429 = input_lightColor;
    float3 _3430 = input_darkColor;
    float4 _3144 = c;
    float _3145;
    if (draw_flags.z != 0.0f)
    {
        float2 _3294;
        if (draw_sources.y != 0.0f)
        {
            _3294 = float2(_3428.x, 1.0f - _3428.y);
        }
        else
        {
            _3294 = _3428;
        }
        float4 _3315 = maskImage.Sample(_maskImage_sampler, _3294);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _3320 = _3315;
            float3 _3324 = _3320.xyz * _3320.w;
            float4 _3545 = _3320;
            _3545.x = _3324.x;
            _3545.y = _3324.y;
            _3545.z = _3324.z;
            _3315 = _3545;
        }
        bool _3228;
        if (draw_flags.z == 2.0f)
        {
            _3228 = true;
        }
        else
        {
            _3228 = draw_flags.z == 4.0f;
        }
        float _3229;
        if (_3228)
        {
            _3229 = dot(_3315.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _3229 = _3315.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _3228 = true;
        }
        else
        {
            _3228 = draw_flags.z == 6.0f;
        }
        if (_3228)
        {
            float3 _3230;
            if (_3315.w > 0.0f)
            {
                _3230 = clamp(_3315.xyz / _3315.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _3230 = 0.0f.xxx;
            }
            float _3342;
            if (_3230.x <= 0.003130800090730190277099609375f)
            {
                _3342 = 12.9200000762939453125f * _3230.x;
            }
            else
            {
                _3342 = (1.05499994754791259765625f * pow(_3230.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3354;
            if (_3230.y <= 0.003130800090730190277099609375f)
            {
                _3354 = 12.9200000762939453125f * _3230.y;
            }
            else
            {
                _3354 = (1.05499994754791259765625f * pow(_3230.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _3366;
            if (_3230.z <= 0.003130800090730190277099609375f)
            {
                _3366 = 12.9200000762939453125f * _3230.z;
            }
            else
            {
                _3366 = (1.05499994754791259765625f * pow(_3230.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _3229 = dot(float3(_3342, _3354, _3366), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _3315.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _3228 = true;
        }
        else
        {
            _3228 = draw_flags.z == 4.0f;
        }
        if (_3228)
        {
            _3228 = true;
        }
        else
        {
            _3228 = draw_flags.z == 6.0f;
        }
        if (_3228)
        {
            _3229 = 1.0f - _3229;
        }
        _3145 = _3229;
    }
    else
    {
        _3145 = 1.0f;
    }
    float4 _3160 = _3144;
    float3 _3175 = (_3160.xyz * _3429.xyz) + ((_3160.w.xxx - _3160.xyz) * _3430);
    float4 _3551 = _3160;
    _3551.x = _3175.x;
    _3551.y = _3175.y;
    _3551.z = _3175.z;
    float4 _3184 = _3551 * _3429.w;
    _3144 = _3184;
    float4 _3146 = (_3184 * _3145) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _3147;
    if (draw_sources.w != 0.0f)
    {
        _3147 = _3146.w > 0.0f;
    }
    else
    {
        _3147 = false;
    }
    if (_3147)
    {
        float3 _3215 = clamp(_3146.xyz / _3146.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _3380 = _3215.x;
        float _3387;
        if (_3380 <= 0.003130800090730190277099609375f)
        {
            _3387 = 12.9200000762939453125f * _3380;
        }
        else
        {
            _3387 = (1.05499994754791259765625f * pow(_3380, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3382 = _3215.y;
        float _3399;
        if (_3382 <= 0.003130800090730190277099609375f)
        {
            _3399 = 12.9200000762939453125f * _3382;
        }
        else
        {
            _3399 = (1.05499994754791259765625f * pow(_3382, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _3384 = _3215.z;
        float _3411;
        if (_3384 <= 0.003130800090730190277099609375f)
        {
            _3411 = 12.9200000762939453125f * _3384;
        }
        else
        {
            _3411 = (1.05499994754791259765625f * pow(_3384, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _3217 = _3146;
        float3 _3219 = float3(_3387, _3399, _3411) * _3217.w;
        float4 _3557 = _3217;
        _3557.x = _3219.x;
        _3557.y = _3219.y;
        _3557.z = _3219.z;
        _3146 = _3557;
    }
    entryPointParam_draw2dFragment = _3146;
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
