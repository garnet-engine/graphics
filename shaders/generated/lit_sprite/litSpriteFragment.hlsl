struct _Array_std140_matrix_float_4_4_32
{
    column_major float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    column_major float4x4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    float4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    float4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    float4 data[2];
};

cbuffer Draw3D_std140 : register(b2, space0)
{
    column_major float4x4 draw_viewProjection : packoffset(c0);
    _Array_std140_matrix_float_4_4_32 draw_models : packoffset(c4);
    float4 draw_tint : packoffset(c132);
    float4 draw_material : packoffset(c133);
    float4 draw_attributes : packoffset(c134);
    float4 draw_uvU : packoffset(c135);
    float4 draw_uvV : packoffset(c136);
    _Array_std140_vector_float_4_23 draw_environment : packoffset(c137);
    float4 draw_options : packoffset(c160);
    column_major float4x4 draw_shadowView : packoffset(c161);
    float4 draw_shadow : packoffset(c165);
    _Array_std140_matrix_float_4_4_128 draw_joints : packoffset(c166);
    float4 draw_physical : packoffset(c678);
    float4 draw_emission : packoffset(c679);
    float4 draw_mapFlags : packoffset(c680);
    _Array_std140_vector_float_4_6 draw_diffuseProbe : packoffset(c681);
    _Array_std140_vector_float_4_8 draw_spotCones : packoffset(c687);
    _Array_std140_vector_float_4_48 draw_boundShadow : packoffset(c695);
    float4 draw_outline : packoffset(c743);
    float4 draw_clipPlane : packoffset(c744);
    column_major float4x4 draw_inverseViewProjection : packoffset(c745);
    float4 draw_sceneDepthParams : packoffset(c749);
    _Array_std140_vector_float_4_15 draw_cascadeShadow : packoffset(c750);
    _Array_std140_vector_float_4_2 draw_sceneEnv : packoffset(c765);
    float4 draw_uvSets : packoffset(c767);
};

cbuffer LitSpriteParameters_std140 : register(b9, space0)
{
    float parameters_wrapAmount : packoffset(c0);
    float parameters_rimStrength : packoffset(c0.y);
    float parameters_shadowStrength : packoffset(c0.z);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 input_vertexColor;
static float4 entryPointParam_litSpriteFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_litSpriteFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _2611 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 _1563 = float3(input_texcoord, 1.0f);
    float _1567 = dot(draw_uvU.xyz, _1563);
    float _1571 = dot(draw_uvV.xyz, _1563);
    float2 _1560;
    if (draw_options.y > 0.0f)
    {
        _1560 = float2(_1567, 1.0f - _1571);
    }
    else
    {
        _1560 = float2(_1567, _1571);
    }
    float4 texel = base.Sample(_base_sampler, _1560);
    bool shadowed;
    if (draw_attributes.z > 0.0f)
    {
        shadowed = texel.w > 0.0f;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _166 = texel;
        float3 _171 = _166.xyz / _166.w.xxx;
        float4 _2699 = _166;
        _2699.x = _171.x;
        _2699.y = _171.y;
        _2699.z = _171.z;
        texel = _2699;
    }
    float alpha = (draw_tint.w * texel.w) * input_vertexColor.w;
    if (draw_material.x == 1.0f)
    {
        shadowed = alpha < draw_material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard;
    }
    float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float _222 = smoothstep(0.014999999664723873138427734375f, 0.07999999821186065673828125f, dot(albedo, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)));
    float3 _240 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float _247 = clamp((input_texcoord.x - 0.5f) * 1.60000002384185791015625f, -0.85000002384185791015625f, 0.85000002384185791015625f);
    float3 _264 = normalize(((_240 * sqrt(max(1.0f - (_247 * _247), 0.1500000059604644775390625f))) + (normalize(cross(float3(0.0f, 1.0f, 0.0f), _240)) * _247)) + float3(0.0f, 0.25f, 0.0f));
    float _271 = max(parameters_wrapAmount, 0.3499999940395355224609375f);
    int _1604 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (draw_environment.data[0].xyz * 1.14999997615814208984375f);
    bool _20;
    float vis;
    float3 _1605;
    float _1606;
    float _1673;
    bool _1674;
    int _1675;
    int _1676;
    float _1677;
    float _1678;
    float4x4 _1679;
    bool _1680;
    bool _1681;
    bool _1682;
    float _1683;
    float4x4 _1684;
    float _2080;
    bool _2081;
    float _2283;
    bool _2284;
    float2 _2485;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1604)
        {
            break;
        }
        int _1609 = 2 * i;
        int _1610 = 4 + _1609;
        bool _1615 = draw_environment.data[_1610].w > 0.0f;
        if (_1615)
        {
            _1605 = draw_environment.data[_1610].xyz - input_worldPosition;
        }
        else
        {
            _1605 = draw_environment.data[_1610].xyz;
        }
        float _1624 = max(length(_1605), 9.9999999747524270787835121154785e-07f);
        float3 L = _1605 / _1624.xxx;
        if (_1615)
        {
            _1606 = max(1.0f - (_1624 / draw_environment.data[_1610].w), 0.0f);
        }
        else
        {
            _1606 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _1606 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _1609].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _1609].xyz * _1606) * _1606;
        if (!shadowed)
        {
            _20 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _20 = false;
        }
        if (_20)
        {
            do
            {
                float _1689 = clamp(L.y, 0.0f, 1.0f);
                float _1691 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = draw_shadow.w == 5.0f;
                }
                if (_1674)
                {
                    int _1709 = int(draw_cascadeShadow.data[13].x);
                    if (_1709 < 2)
                    {
                        _1673 = 1.0f;
                        break;
                    }
                    float4x4 _2070 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2074 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2078 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _1740 = 1.0f - _1689;
                    float3 _1744 = input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _1740)));
                    _1675 = 0;
                    for (;;)
                    {
                        if (!(_1675 < 3))
                        {
                            _1676 = -1;
                            _1677 = 0.0f;
                            break;
                        }
                        if (_1675 >= _1709)
                        {
                            _1676 = -1;
                            _1677 = 0.0f;
                            break;
                        }
                        if (_1675 == 0)
                        {
                            _1679 = _2070;
                        }
                        else
                        {
                            if (_1675 == 1)
                            {
                                _1679 = _2074;
                            }
                            else
                            {
                                _1679 = _2078;
                            }
                        }
                        float4 _1769 = mul(_1679, float4(_1744, 1.0f));
                        float _1771 = _1769.w;
                        float3 _1773 = _1769.xyz / _1771.xxx;
                        if (_1771 > 0.0f)
                        {
                            _1674 = abs(_1773.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1674 = false;
                        }
                        if (_1674)
                        {
                            _1680 = abs(_1773.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1680 = false;
                        }
                        if (_1680)
                        {
                            _1681 = _1773.z >= 0.0f;
                        }
                        else
                        {
                            _1681 = false;
                        }
                        if (_1681)
                        {
                            _1682 = _1773.z <= 1.0f;
                        }
                        else
                        {
                            _1682 = false;
                        }
                        if (_1682)
                        {
                            _1676 = _1675;
                            _1677 = max(abs(_1773.x), abs(_1773.y));
                            break;
                        }
                        _1675++;
                        continue;
                    }
                    if (_1676 < 0)
                    {
                        _1673 = 1.0f;
                        break;
                    }
                    float _1823 = draw_cascadeShadow.data[14].z / float(_1709);
                    float _1828 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _1740));
                    bool _1832 = _1676 == 0;
                    if (_1832)
                    {
                        _1678 = 1.0f;
                    }
                    else
                    {
                        if (_1676 == 1)
                        {
                            _1678 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _1678 = 3.0f;
                        }
                    }
                    float _1842 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _1740);
                    if (_1832)
                    {
                        _1679 = _2070;
                    }
                    else
                    {
                        if (_1676 == 1)
                        {
                            _1679 = _2074;
                        }
                        else
                        {
                            _1679 = _2078;
                        }
                    }
                    float4 _1862 = float4(draw_cascadeShadow.data[14].x + (float(_1676) * _1823), draw_cascadeShadow.data[14].y, _1823, draw_cascadeShadow.data[14].w);
                    float _1864 = _1828 * _1678;
                    do
                    {
                        float4 _2092 = mul(_1679, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_1842 * _1678)), 1.0f));
                        float _2094 = _2092.w;
                        float3 _2096 = _2092.xyz / _2094.xxx;
                        if (_2094 <= 0.0f)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            float2 _2100 = abs(_2096.xy);
                            _2081 = any(bool2(_2100.x > 0.99500000476837158203125f.xx.x, _2100.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2081)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            _2081 = _2096.z < 0.0f;
                        }
                        if (_2081)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            _2081 = _2096.z > 1.0f;
                        }
                        if (_2081)
                        {
                            _2080 = 1.0f;
                            break;
                        }
                        uint _2242_dummy_parameter;
                        uint2 _2242 = spvTextureSize(shadowImage, uint(0), _2242_dummy_parameter);
                        float2 _2249 = float2(float(_2242.x), float(_2242.y));
                        float2 _2122 = _1862.zw * _2249;
                        float2 _2127 = ((_2096.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2122;
                        int _2082 = 0;
                        float _2084 = 0.0f;
                        int _2083 = 0;
                        for (;;)
                        {
                            if (!(_2082 < 8))
                            {
                                break;
                            }
                            float _2252 = float(_2082);
                            float _2258 = (_2252 * 2.3999631404876708984375f) + _1691;
                            float2 _2148 = _1862.xy + (clamp(_2127 + ((float2(cos(_2258), sin(_2258)) * sqrt((_2252 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2122 - 0.5f.xx) / _2249);
                            float _2150 = _2148.y;
                            _2148.y = lerp(_2150, 1.0f - _2150, draw_options.z);
                            float _2265 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2148, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_2265 < (_2096.z - _1864))
                            {
                                _2084 += _2265;
                                _2083++;
                            }
                            _2082++;
                            continue;
                        }
                        if (_2083 == 0)
                        {
                            _2080 = 1.0f;
                            break;
                        }
                        float _2182 = _2096.z;
                        float _2187 = clamp(1.14999997615814208984375f + (max(_2182 - (_2084 / float(_2083)), 0.0f) * (130.0f / _1678)), 1.14999997615814208984375f, 7.5f);
                        _2082 = 0;
                        float _2086 = 0.0f;
                        for (;;)
                        {
                            if (!(_2082 < 16))
                            {
                                break;
                            }
                            float _2268 = float(_2082);
                            float _2274 = (_2268 * 2.3999631404876708984375f) + _1691;
                            float2 _2205 = _1862.xy + (clamp(_2127 + ((float2(cos(_2274), sin(_2274)) * sqrt((_2268 + 0.5f) * 0.0625f)) * _2187), 0.5f.xx, _2122 - 0.5f.xx) / _2249);
                            float _2207 = _2205.y;
                            _2205.y = lerp(_2207, 1.0f - _2207, draw_options.z);
                            if ((_2182 - _1864) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2205, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2084 = 1.0f;
                            }
                            else
                            {
                                _2084 = 0.0f;
                            }
                            _2082++;
                            _2086 += _2084;
                            continue;
                        }
                        _2080 = 1.0f - (draw_cascadeShadow.data[13].z * (_2086 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _1674 = (_1676 + 1) < _1709;
                    }
                    else
                    {
                        _1674 = false;
                    }
                    if (_1674)
                    {
                        float _1883 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _1677);
                        if (_1883 > 0.0f)
                        {
                            int _1887 = _1676 + 1;
                            bool _1888 = _1887 == 1;
                            if (_1888)
                            {
                                _1683 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _1683 = 3.0f;
                            }
                            if (_1888)
                            {
                                _1684 = _2074;
                            }
                            else
                            {
                                _1684 = _2078;
                            }
                            float4 _1902 = float4(draw_cascadeShadow.data[14].x + (float(_1887) * _1823), draw_cascadeShadow.data[14].y, _1823, draw_cascadeShadow.data[14].w);
                            float _1904 = _1828 * _1683;
                            do
                            {
                                float4 _2295 = mul(_1684, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_1842 * _1683)), 1.0f));
                                float _2297 = _2295.w;
                                float3 _2299 = _2295.xyz / _2297.xxx;
                                if (_2297 <= 0.0f)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    float2 _2303 = abs(_2299.xy);
                                    _2284 = any(bool2(_2303.x > 0.99500000476837158203125f.xx.x, _2303.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_2284)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    _2284 = _2299.z < 0.0f;
                                }
                                if (_2284)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    _2284 = _2299.z > 1.0f;
                                }
                                if (_2284)
                                {
                                    _2283 = 1.0f;
                                    break;
                                }
                                uint _2445_dummy_parameter;
                                uint2 _2445 = spvTextureSize(shadowImage, uint(0), _2445_dummy_parameter);
                                float2 _2452 = float2(float(_2445.x), float(_2445.y));
                                float2 _2325 = _1902.zw * _2452;
                                float2 _2330 = ((_2299.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2325;
                                int _2285 = 0;
                                float _2287 = 0.0f;
                                int _2286 = 0;
                                for (;;)
                                {
                                    if (!(_2285 < 8))
                                    {
                                        break;
                                    }
                                    float _2455 = float(_2285);
                                    float _2461 = (_2455 * 2.3999631404876708984375f) + _1691;
                                    float2 _2351 = _1902.xy + (clamp(_2330 + ((float2(cos(_2461), sin(_2461)) * sqrt((_2455 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2325 - 0.5f.xx) / _2452);
                                    float _2353 = _2351.y;
                                    _2351.y = lerp(_2353, 1.0f - _2353, draw_options.z);
                                    float _2468 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2351, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_2468 < (_2299.z - _1904))
                                    {
                                        _2287 += _2468;
                                        _2286++;
                                    }
                                    _2285++;
                                    continue;
                                }
                                if (_2286 == 0)
                                {
                                    _2283 = 1.0f;
                                    break;
                                }
                                float _2385 = _2299.z;
                                float _2390 = clamp(1.14999997615814208984375f + (max(_2385 - (_2287 / float(_2286)), 0.0f) * (130.0f / _1683)), 1.14999997615814208984375f, 7.5f);
                                _2285 = 0;
                                float _2289 = 0.0f;
                                for (;;)
                                {
                                    if (!(_2285 < 16))
                                    {
                                        break;
                                    }
                                    float _2471 = float(_2285);
                                    float _2477 = (_2471 * 2.3999631404876708984375f) + _1691;
                                    float2 _2408 = _1902.xy + (clamp(_2330 + ((float2(cos(_2477), sin(_2477)) * sqrt((_2471 + 0.5f) * 0.0625f)) * _2390), 0.5f.xx, _2325 - 0.5f.xx) / _2452);
                                    float _2410 = _2408.y;
                                    _2408.y = lerp(_2410, 1.0f - _2410, draw_options.z);
                                    if ((_2385 - _1904) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2408, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _2287 = 1.0f;
                                    }
                                    else
                                    {
                                        _2287 = 0.0f;
                                    }
                                    _2285++;
                                    _2289 += _2287;
                                    continue;
                                }
                                _2283 = 1.0f - (draw_cascadeShadow.data[13].z * (_2289 * 0.0625f));
                                break;
                            } while(false);
                            _1673 = lerp(_2080, _2283, _1883);
                            break;
                        }
                    }
                    _1673 = _2080;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = draw_shadow.w == 3.0f;
                }
                if (!_1674)
                {
                    _1673 = 1.0f;
                    break;
                }
                float _1926 = 1.0f - _1689;
                float _1935 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _1926));
                float4 _1939 = mul(draw_shadowView, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _1926))), 1.0f));
                float _1941 = _1939.w;
                float3 _1943 = _1939.xyz / _1941.xxx;
                if (_1941 <= 0.0f)
                {
                    _1674 = true;
                }
                else
                {
                    float2 _1947 = abs(_1943.xy);
                    _1674 = any(bool2(_1947.x > 0.99500000476837158203125f.xx.x, _1947.y > 0.99500000476837158203125f.xx.y));
                }
                if (_1674)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = _1943.z < 0.0f;
                }
                if (_1674)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = _1943.z > 1.0f;
                }
                if (_1674)
                {
                    _1673 = 1.0f;
                    break;
                }
                float2 _2490 = (_1943.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _2485 = float2(_2490.x, 1.0f - _2490.y);
                }
                else
                {
                    _2485 = _2490;
                }
                uint _2509_dummy_parameter;
                uint2 _2509 = spvTextureSize(shadowImage, uint(0), _2509_dummy_parameter);
                float2 _1971 = 1.0f.xx / float2(float(_2509.x), float(_2509.y));
                _1675 = 0;
                _1677 = 0.0f;
                _1676 = 0;
                for (;;)
                {
                    if (!(_1675 < 8))
                    {
                        break;
                    }
                    float _2519 = float(_1675);
                    float _2525 = (_2519 * 2.3999631404876708984375f) + _1691;
                    float _2532 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2485 + (((float2(cos(_2525), sin(_2525)) * sqrt((_2519 + 0.5f) * 0.125f)) * 6.5f) * _1971), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_2532 < (_1943.z - _1935))
                    {
                        _1677 += _2532;
                        _1676++;
                    }
                    _1675++;
                    continue;
                }
                if (_1676 == 0)
                {
                    _1673 = 1.0f;
                    break;
                }
                float _2010 = _1943.z;
                float _2019 = clamp(1.25f + (max(_2010 - (_1677 / float(_1676)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _1675 = 0;
                _1678 = 0.0f;
                for (;;)
                {
                    if (!(_1675 < 16))
                    {
                        break;
                    }
                    float _2535 = float(_1675);
                    float _2541 = (_2535 * 2.3999631404876708984375f) + _1691;
                    if ((_2010 - _1935) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2485 + (((float2(cos(_2541), sin(_2541)) * sqrt((_2535 + 0.5f) * 0.0625f)) * _2019) * _1971), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _1677 = 1.0f;
                    }
                    else
                    {
                        _1677 = 0.0f;
                    }
                    _1675++;
                    _1678 += _1677;
                    continue;
                }
                _1673 = 1.0f - (draw_shadow.y * (_1678 * 0.0625f));
                break;
            } while(false);
            vis = lerp(1.0f, _1673, clamp(parameters_shadowStrength, 0.0f, 1.0f));
            shadowed = true;
        }
        else
        {
            vis = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_264, L) + _271) / (1.0f + _271), 0.0f) + ((pow(1.0f - max(dot(_264, _240), 0.0f), 2.5f) * parameters_rimStrength) * _222))) * vis);
        continue;
    }
    float3 _2561 = input_worldPosition - draw_environment.data[2].xyz;
    float _2565 = length(_2561);
    float _2573 = (draw_environment.data[1].w * _2565) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _2576 = _2561 / max(_2565, 9.9999999747524270787835121154785e-07f).xxx;
    _2611 = false;
    float3 _2612;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _2611 = true;
            _2612 = draw_environment.data[1].xyz;
            break;
        }
        int _2613 = 0;
        float3 _2614;
        for (;;)
        {
            bool _2631_ladder_break = false;
            do
            {
                if (!(_2613 < int(draw_environment.data[0].w)))
                {
                    _2631_ladder_break = true;
                    break;
                }
                int _2642 = 2 * _2613;
                int _2643 = 4 + _2642;
                if (draw_environment.data[_2643].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _2614 = draw_environment.data[22].xyz;
                }
                else
                {
                    _2614 = draw_environment.data[_2643].xyz;
                }
                float _2666 = draw_environment.data[3].z * draw_environment.data[3].z;
                _2611 = true;
                _2612 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _2642].xyz * draw_environment.data[3].y) * ((1.0f - _2666) / pow(max((1.0f + _2666) - ((2.0f * draw_environment.data[3].z) * dot(_2576, normalize(_2614))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _2631_ladder_break = true;
                break;
            } while(false);
            if (_2631_ladder_break)
            {
                break;
            }
            _2613++;
            continue;
        }
        if (_2611)
        {
            break;
        }
        _2611 = true;
        _2612 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _2602 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_litSpriteFragment = float4(lerp(lerp(lerp(albedo * 0.550000011920928955078125f, lit, _222.xxx), _2612, (1.0f - exp((-_2573) * _2573)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_2602) * _2602)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_litSpriteFragment = entryPointParam_litSpriteFragment;
    return stage_output;
}
