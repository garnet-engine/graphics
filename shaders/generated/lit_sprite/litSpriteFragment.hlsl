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
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
};

cbuffer LitSpriteParameters_std140 : register(b9, space0)
{
    float parameters_wrapAmount : packoffset(c0);
    float parameters_rimStrength : packoffset(c0.y);
    float parameters_shadowStrength : packoffset(c0.z);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_litSpriteFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 input_texcoord1 : TEXCOORD5;
    float2 input_texcoord2 : TEXCOORD6;
    float2 input_texcoord3 : TEXCOORD7;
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
    bool _2820 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 _1695 = float3(input_texcoord, 1.0f);
    float _1699 = dot(draw_uvU.xyz, _1695);
    float _1703 = dot(draw_uvV.xyz, _1695);
    float2 _1692;
    if (draw_options.y > 0.0f)
    {
        _1692 = float2(_1699, 1.0f - _1703);
    }
    else
    {
        _1692 = float2(_1699, _1703);
    }
    float4 texel = base.Sample(_base_sampler, _1692);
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
        float4 _169 = texel;
        float3 _174 = _169.xyz / _169.w.xxx;
        float4 _2918 = _169;
        _2918.x = _174.x;
        _2918.y = _174.y;
        _2918.z = _174.z;
        texel = _2918;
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
    float _225 = smoothstep(0.014999999664723873138427734375f, 0.07999999821186065673828125f, dot(albedo, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)));
    float3 _243 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float _250 = clamp((input_texcoord.x - 0.5f) * 1.60000002384185791015625f, -0.85000002384185791015625f, 0.85000002384185791015625f);
    float3 _267 = normalize(((_243 * sqrt(max(1.0f - (_250 * _250), 0.1500000059604644775390625f))) + (normalize(cross(float3(0.0f, 1.0f, 0.0f), _243)) * _250)) + float3(0.0f, 0.25f, 0.0f));
    float _274 = max(parameters_wrapAmount, 0.3499999940395355224609375f);
    float2 _2905 = input_texcoord;
    float2 _2906 = input_texcoord1;
    float2 _2907 = input_texcoord2;
    float2 _2908 = input_texcoord3;
    float3 _1722;
    if (draw_lightmap.x != 0.0f)
    {
        float _1769 = abs(draw_lightmap.x) - 1.0f;
        float2 _1771;
        do
        {
            if (_1769 > 2.5f)
            {
                _1771 = _2908;
                break;
            }
            if (_1769 > 1.5f)
            {
                _1771 = _2907;
                break;
            }
            if (_1769 > 0.5f)
            {
                _1771 = _2906;
                break;
            }
            _1771 = _2905;
            break;
        } while(false);
        float2 _1755 = (_1771 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
        float2 _1794;
        if (draw_lightmap.x < 0.0f)
        {
            _1794 = float2(_1755.x, 1.0f - _1755.y);
        }
        else
        {
            _1794 = _1755;
        }
        _1722 = lightmapImage.Sample(_lightmapImage_sampler, _1794).xyz * draw_lightmap.y;
    }
    else
    {
        _1722 = draw_environment.data[0].xyz;
    }
    int _1813 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (_1722 * 1.14999997615814208984375f);
    bool _24;
    float vis;
    float3 _1814;
    float _1815;
    float _1882;
    bool _1883;
    int _1884;
    int _1885;
    float _1886;
    float _1887;
    float4x4 _1888;
    bool _1889;
    bool _1890;
    bool _1891;
    float _1892;
    float4x4 _1893;
    float _2289;
    bool _2290;
    float _2492;
    bool _2493;
    float2 _2694;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1813)
        {
            break;
        }
        int _1818 = 2 * i;
        int _1819 = 4 + _1818;
        bool _1824 = draw_environment.data[_1819].w > 0.0f;
        if (_1824)
        {
            _1814 = draw_environment.data[_1819].xyz - input_worldPosition;
        }
        else
        {
            _1814 = draw_environment.data[_1819].xyz;
        }
        float _1833 = max(length(_1814), 9.9999999747524270787835121154785e-07f);
        float3 L = _1814 / _1833.xxx;
        if (_1824)
        {
            _1815 = max(1.0f - (_1833 / draw_environment.data[_1819].w), 0.0f);
        }
        else
        {
            _1815 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _1815 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _1818].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _1818].xyz * _1815) * _1815;
        if (!shadowed)
        {
            _24 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _24 = false;
        }
        if (_24)
        {
            do
            {
                float _1898 = clamp(L.y, 0.0f, 1.0f);
                float _1900 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = draw_shadow.w == 5.0f;
                }
                if (_1883)
                {
                    int _1918 = int(draw_cascadeShadow.data[13].x);
                    if (_1918 < 2)
                    {
                        _1882 = 1.0f;
                        break;
                    }
                    float4x4 _2279 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2283 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2287 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _1949 = 1.0f - _1898;
                    float3 _1953 = input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _1949)));
                    _1884 = 0;
                    for (;;)
                    {
                        if (!(_1884 < 3))
                        {
                            _1885 = -1;
                            _1886 = 0.0f;
                            break;
                        }
                        if (_1884 >= _1918)
                        {
                            _1885 = -1;
                            _1886 = 0.0f;
                            break;
                        }
                        if (_1884 == 0)
                        {
                            _1888 = _2279;
                        }
                        else
                        {
                            if (_1884 == 1)
                            {
                                _1888 = _2283;
                            }
                            else
                            {
                                _1888 = _2287;
                            }
                        }
                        float4 _1978 = mul(_1888, float4(_1953, 1.0f));
                        float _1980 = _1978.w;
                        float3 _1982 = _1978.xyz / _1980.xxx;
                        if (_1980 > 0.0f)
                        {
                            _1883 = abs(_1982.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1883 = false;
                        }
                        if (_1883)
                        {
                            _1889 = abs(_1982.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1889 = false;
                        }
                        if (_1889)
                        {
                            _1890 = _1982.z >= 0.0f;
                        }
                        else
                        {
                            _1890 = false;
                        }
                        if (_1890)
                        {
                            _1891 = _1982.z <= 1.0f;
                        }
                        else
                        {
                            _1891 = false;
                        }
                        if (_1891)
                        {
                            _1885 = _1884;
                            _1886 = max(abs(_1982.x), abs(_1982.y));
                            break;
                        }
                        _1884++;
                        continue;
                    }
                    if (_1885 < 0)
                    {
                        _1882 = 1.0f;
                        break;
                    }
                    float _2032 = draw_cascadeShadow.data[14].z / float(_1918);
                    float _2037 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _1949));
                    bool _2041 = _1885 == 0;
                    if (_2041)
                    {
                        _1887 = 1.0f;
                    }
                    else
                    {
                        if (_1885 == 1)
                        {
                            _1887 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _1887 = 3.0f;
                        }
                    }
                    float _2051 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _1949);
                    if (_2041)
                    {
                        _1888 = _2279;
                    }
                    else
                    {
                        if (_1885 == 1)
                        {
                            _1888 = _2283;
                        }
                        else
                        {
                            _1888 = _2287;
                        }
                    }
                    float4 _2071 = float4(draw_cascadeShadow.data[14].x + (float(_1885) * _2032), draw_cascadeShadow.data[14].y, _2032, draw_cascadeShadow.data[14].w);
                    float _2073 = _2037 * _1887;
                    do
                    {
                        float4 _2301 = mul(_1888, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_2051 * _1887)), 1.0f));
                        float _2303 = _2301.w;
                        float3 _2305 = _2301.xyz / _2303.xxx;
                        if (_2303 <= 0.0f)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            float2 _2309 = abs(_2305.xy);
                            _2290 = any(bool2(_2309.x > 0.99500000476837158203125f.xx.x, _2309.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2290)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            _2290 = _2305.z < 0.0f;
                        }
                        if (_2290)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            _2290 = _2305.z > 1.0f;
                        }
                        if (_2290)
                        {
                            _2289 = 1.0f;
                            break;
                        }
                        uint _2451_dummy_parameter;
                        uint2 _2451 = spvTextureSize(shadowImage, uint(0), _2451_dummy_parameter);
                        float2 _2458 = float2(float(_2451.x), float(_2451.y));
                        float2 _2331 = _2071.zw * _2458;
                        float2 _2336 = ((_2305.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2331;
                        int _2291 = 0;
                        float _2293 = 0.0f;
                        int _2292 = 0;
                        for (;;)
                        {
                            if (!(_2291 < 8))
                            {
                                break;
                            }
                            float _2461 = float(_2291);
                            float _2467 = (_2461 * 2.3999631404876708984375f) + _1900;
                            float2 _2357 = _2071.xy + (clamp(_2336 + ((float2(cos(_2467), sin(_2467)) * sqrt((_2461 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2331 - 0.5f.xx) / _2458);
                            float _2359 = _2357.y;
                            _2357.y = lerp(_2359, 1.0f - _2359, draw_options.z);
                            float _2474 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2357, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_2474 < (_2305.z - _2073))
                            {
                                _2293 += _2474;
                                _2292++;
                            }
                            _2291++;
                            continue;
                        }
                        if (_2292 == 0)
                        {
                            _2289 = 1.0f;
                            break;
                        }
                        float _2391 = _2305.z;
                        float _2396 = clamp(1.14999997615814208984375f + (max(_2391 - (_2293 / float(_2292)), 0.0f) * (130.0f / _1887)), 1.14999997615814208984375f, 7.5f);
                        _2291 = 0;
                        float _2295 = 0.0f;
                        for (;;)
                        {
                            if (!(_2291 < 16))
                            {
                                break;
                            }
                            float _2477 = float(_2291);
                            float _2483 = (_2477 * 2.3999631404876708984375f) + _1900;
                            float2 _2414 = _2071.xy + (clamp(_2336 + ((float2(cos(_2483), sin(_2483)) * sqrt((_2477 + 0.5f) * 0.0625f)) * _2396), 0.5f.xx, _2331 - 0.5f.xx) / _2458);
                            float _2416 = _2414.y;
                            _2414.y = lerp(_2416, 1.0f - _2416, draw_options.z);
                            if ((_2391 - _2073) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2414, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2293 = 1.0f;
                            }
                            else
                            {
                                _2293 = 0.0f;
                            }
                            _2291++;
                            _2295 += _2293;
                            continue;
                        }
                        _2289 = 1.0f - (draw_cascadeShadow.data[13].z * (_2295 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _1883 = (_1885 + 1) < _1918;
                    }
                    else
                    {
                        _1883 = false;
                    }
                    if (_1883)
                    {
                        float _2092 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _1886);
                        if (_2092 > 0.0f)
                        {
                            int _2096 = _1885 + 1;
                            bool _2097 = _2096 == 1;
                            if (_2097)
                            {
                                _1892 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _1892 = 3.0f;
                            }
                            if (_2097)
                            {
                                _1893 = _2283;
                            }
                            else
                            {
                                _1893 = _2287;
                            }
                            float4 _2111 = float4(draw_cascadeShadow.data[14].x + (float(_2096) * _2032), draw_cascadeShadow.data[14].y, _2032, draw_cascadeShadow.data[14].w);
                            float _2113 = _2037 * _1892;
                            do
                            {
                                float4 _2504 = mul(_1893, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_2051 * _1892)), 1.0f));
                                float _2506 = _2504.w;
                                float3 _2508 = _2504.xyz / _2506.xxx;
                                if (_2506 <= 0.0f)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    float2 _2512 = abs(_2508.xy);
                                    _2493 = any(bool2(_2512.x > 0.99500000476837158203125f.xx.x, _2512.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_2493)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    _2493 = _2508.z < 0.0f;
                                }
                                if (_2493)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    _2493 = _2508.z > 1.0f;
                                }
                                if (_2493)
                                {
                                    _2492 = 1.0f;
                                    break;
                                }
                                uint _2654_dummy_parameter;
                                uint2 _2654 = spvTextureSize(shadowImage, uint(0), _2654_dummy_parameter);
                                float2 _2661 = float2(float(_2654.x), float(_2654.y));
                                float2 _2534 = _2111.zw * _2661;
                                float2 _2539 = ((_2508.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2534;
                                int _2494 = 0;
                                float _2496 = 0.0f;
                                int _2495 = 0;
                                for (;;)
                                {
                                    if (!(_2494 < 8))
                                    {
                                        break;
                                    }
                                    float _2664 = float(_2494);
                                    float _2670 = (_2664 * 2.3999631404876708984375f) + _1900;
                                    float2 _2560 = _2111.xy + (clamp(_2539 + ((float2(cos(_2670), sin(_2670)) * sqrt((_2664 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2534 - 0.5f.xx) / _2661);
                                    float _2562 = _2560.y;
                                    _2560.y = lerp(_2562, 1.0f - _2562, draw_options.z);
                                    float _2677 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2560, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_2677 < (_2508.z - _2113))
                                    {
                                        _2496 += _2677;
                                        _2495++;
                                    }
                                    _2494++;
                                    continue;
                                }
                                if (_2495 == 0)
                                {
                                    _2492 = 1.0f;
                                    break;
                                }
                                float _2594 = _2508.z;
                                float _2599 = clamp(1.14999997615814208984375f + (max(_2594 - (_2496 / float(_2495)), 0.0f) * (130.0f / _1892)), 1.14999997615814208984375f, 7.5f);
                                _2494 = 0;
                                float _2498 = 0.0f;
                                for (;;)
                                {
                                    if (!(_2494 < 16))
                                    {
                                        break;
                                    }
                                    float _2680 = float(_2494);
                                    float _2686 = (_2680 * 2.3999631404876708984375f) + _1900;
                                    float2 _2617 = _2111.xy + (clamp(_2539 + ((float2(cos(_2686), sin(_2686)) * sqrt((_2680 + 0.5f) * 0.0625f)) * _2599), 0.5f.xx, _2534 - 0.5f.xx) / _2661);
                                    float _2619 = _2617.y;
                                    _2617.y = lerp(_2619, 1.0f - _2619, draw_options.z);
                                    if ((_2594 - _2113) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2617, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _2496 = 1.0f;
                                    }
                                    else
                                    {
                                        _2496 = 0.0f;
                                    }
                                    _2494++;
                                    _2498 += _2496;
                                    continue;
                                }
                                _2492 = 1.0f - (draw_cascadeShadow.data[13].z * (_2498 * 0.0625f));
                                break;
                            } while(false);
                            _1882 = lerp(_2289, _2492, _2092);
                            break;
                        }
                    }
                    _1882 = _2289;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = draw_shadow.w == 3.0f;
                }
                if (!_1883)
                {
                    _1882 = 1.0f;
                    break;
                }
                float _2135 = 1.0f - _1898;
                float _2144 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2135));
                float4 _2148 = mul(draw_shadowView, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2135))), 1.0f));
                float _2150 = _2148.w;
                float3 _2152 = _2148.xyz / _2150.xxx;
                if (_2150 <= 0.0f)
                {
                    _1883 = true;
                }
                else
                {
                    float2 _2156 = abs(_2152.xy);
                    _1883 = any(bool2(_2156.x > 0.99500000476837158203125f.xx.x, _2156.y > 0.99500000476837158203125f.xx.y));
                }
                if (_1883)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = _2152.z < 0.0f;
                }
                if (_1883)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = _2152.z > 1.0f;
                }
                if (_1883)
                {
                    _1882 = 1.0f;
                    break;
                }
                float2 _2699 = (_2152.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _2694 = float2(_2699.x, 1.0f - _2699.y);
                }
                else
                {
                    _2694 = _2699;
                }
                uint _2718_dummy_parameter;
                uint2 _2718 = spvTextureSize(shadowImage, uint(0), _2718_dummy_parameter);
                float2 _2180 = 1.0f.xx / float2(float(_2718.x), float(_2718.y));
                _1884 = 0;
                _1886 = 0.0f;
                _1885 = 0;
                for (;;)
                {
                    if (!(_1884 < 8))
                    {
                        break;
                    }
                    float _2728 = float(_1884);
                    float _2734 = (_2728 * 2.3999631404876708984375f) + _1900;
                    float _2741 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2694 + (((float2(cos(_2734), sin(_2734)) * sqrt((_2728 + 0.5f) * 0.125f)) * 6.5f) * _2180), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_2741 < (_2152.z - _2144))
                    {
                        _1886 += _2741;
                        _1885++;
                    }
                    _1884++;
                    continue;
                }
                if (_1885 == 0)
                {
                    _1882 = 1.0f;
                    break;
                }
                float _2219 = _2152.z;
                float _2228 = clamp(1.25f + (max(_2219 - (_1886 / float(_1885)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _1884 = 0;
                _1887 = 0.0f;
                for (;;)
                {
                    if (!(_1884 < 16))
                    {
                        break;
                    }
                    float _2744 = float(_1884);
                    float _2750 = (_2744 * 2.3999631404876708984375f) + _1900;
                    if ((_2219 - _2144) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2694 + (((float2(cos(_2750), sin(_2750)) * sqrt((_2744 + 0.5f) * 0.0625f)) * _2228) * _2180), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _1886 = 1.0f;
                    }
                    else
                    {
                        _1886 = 0.0f;
                    }
                    _1884++;
                    _1887 += _1886;
                    continue;
                }
                _1882 = 1.0f - (draw_shadow.y * (_1887 * 0.0625f));
                break;
            } while(false);
            vis = lerp(1.0f, _1882, clamp(parameters_shadowStrength, 0.0f, 1.0f));
            shadowed = true;
        }
        else
        {
            vis = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_267, L) + _274) / (1.0f + _274), 0.0f) + ((pow(1.0f - max(dot(_267, _243), 0.0f), 2.5f) * parameters_rimStrength) * _225))) * vis);
        continue;
    }
    float3 _2770 = input_worldPosition - draw_environment.data[2].xyz;
    float _2774 = length(_2770);
    float _2782 = (draw_environment.data[1].w * _2774) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _2785 = _2770 / max(_2774, 9.9999999747524270787835121154785e-07f).xxx;
    _2820 = false;
    float3 _2821;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _2820 = true;
            _2821 = draw_environment.data[1].xyz;
            break;
        }
        int _2822 = 0;
        float3 _2823;
        for (;;)
        {
            bool _2840_ladder_break = false;
            do
            {
                if (!(_2822 < int(draw_environment.data[0].w)))
                {
                    _2840_ladder_break = true;
                    break;
                }
                int _2851 = 2 * _2822;
                int _2852 = 4 + _2851;
                if (draw_environment.data[_2852].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _2823 = draw_environment.data[22].xyz;
                }
                else
                {
                    _2823 = draw_environment.data[_2852].xyz;
                }
                float _2875 = draw_environment.data[3].z * draw_environment.data[3].z;
                _2820 = true;
                _2821 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _2851].xyz * draw_environment.data[3].y) * ((1.0f - _2875) / pow(max((1.0f + _2875) - ((2.0f * draw_environment.data[3].z) * dot(_2785, normalize(_2823))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _2840_ladder_break = true;
                break;
            } while(false);
            if (_2840_ladder_break)
            {
                break;
            }
            _2822++;
            continue;
        }
        if (_2820)
        {
            break;
        }
        _2820 = true;
        _2821 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _2811 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_litSpriteFragment = float4(lerp(lerp(lerp(albedo * 0.550000011920928955078125f, lit, _225.xxx), _2821, (1.0f - exp((-_2782) * _2782)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_2811) * _2811)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_litSpriteFragment = entryPointParam_litSpriteFragment;
    return stage_output;
}
