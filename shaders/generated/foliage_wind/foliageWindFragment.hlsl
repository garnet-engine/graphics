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

cbuffer FoliageWindParameters_std140 : register(b9, space0)
{
    int parameters_mode : packoffset(c0);
    float parameters_swayAmplitude : packoffset(c0.y);
    float parameters_translucency : packoffset(c0.z);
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
static float3 input_worldNormal;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_foliageWindFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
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
    float4 entryPointParam_foliageWindFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _2988 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float amp = max(parameters_swayAmplitude, 0.0199999995529651641845703125f) * max(draw_sceneEnv.data[0].w, 0.3499999940395355224609375f);
    float2 localUV = input_texcoord;
    bool _177 = parameters_mode < 1;
    float push;
    if (_177)
    {
        float _183 = clamp(1.0f - localUV.y, 0.0f, 1.0f);
        if (draw_sceneEnv.data[1].w > 0.00999999977648258209228515625f)
        {
            float2 delta = input_worldPosition.xz - draw_sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05f))) * (1.0f - smoothstep(0.0f, draw_sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875f;
        }
        else
        {
            push = 0.0f;
        }
        float2 _220 = localUV;
        _220.x = clamp(_220.x + ((((sin((draw_sceneEnv.data[0].x * 2.2000000476837158203125f) + (dot(input_worldPosition.xz, draw_sceneEnv.data[0].yz) * 0.449999988079071044921875f)) * 0.064999997615814208984375f) * amp) + push) * (_183 * _183)), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
        localUV = _220;
    }
    else
    {
        if (parameters_mode < 2)
        {
            float flutter = ((sin(((draw_sceneEnv.data[0].x * 2.599999904632568359375f) + (input_worldPosition.x * 0.699999988079071044921875f)) + (input_worldPosition.z * 0.5f)) * 0.0320000015199184417724609375f) * amp) * length(localUV - 0.5f.xx);
            localUV = clamp(localUV + float2(flutter, flutter * 0.60000002384185791015625f), 0.00200000009499490261077880859375f.xx, 0.99800002574920654296875f.xx);
        }
        else
        {
            float2 _262 = localUV;
            float _265 = clamp(1.0f - _262.y, 0.0f, 1.0f);
            _262.x = clamp(_262.x + (((sin(((draw_sceneEnv.data[0].x * 1.89999997615814208984375f) + (input_worldPosition.x * 0.60000002384185791015625f)) - (_265 * 3.2000000476837158203125f)) * 0.10999999940395355224609375f) * amp) * _265), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
            localUV = _262;
        }
    }
    float3 _1863 = float3(localUV, 1.0f);
    float _1867 = dot(draw_uvU.xyz, _1863);
    float _1871 = dot(draw_uvV.xyz, _1863);
    float2 _1860;
    if (draw_options.y > 0.0f)
    {
        _1860 = float2(_1867, 1.0f - _1871);
    }
    else
    {
        _1860 = float2(_1867, _1871);
    }
    float4 texel = base.Sample(_base_sampler, _1860);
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
        float4 _345 = texel;
        float3 _350 = _345.xyz / _345.w.xxx;
        float4 _3091 = _345;
        _3091.x = _350.x;
        _3091.y = _350.y;
        _3091.z = _350.z;
        texel = _3091;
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
    float3 albedo_1 = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float3 albedo;
    if (_177)
    {
        albedo = albedo_1 * lerp(0.7200000286102294921875f, 0.959999978542327880859375f, clamp(1.0f - localUV.y, 0.0f, 1.0f));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 _20;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        _20 = normalize(input_worldNormal);
    }
    else
    {
        _20 = float3(0.0f, 1.0f, 0.0f);
    }
    float3 _433 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float2 _3073 = input_texcoord;
    float2 _3074 = input_texcoord1;
    float2 _3075 = input_texcoord2;
    float2 _3076 = input_texcoord3;
    float3 _1890;
    if (draw_lightmap.x != 0.0f)
    {
        float _1937 = abs(draw_lightmap.x) - 1.0f;
        float2 _1939;
        do
        {
            if (_1937 > 2.5f)
            {
                _1939 = _3076;
                break;
            }
            if (_1937 > 1.5f)
            {
                _1939 = _3075;
                break;
            }
            if (_1937 > 0.5f)
            {
                _1939 = _3074;
                break;
            }
            _1939 = _3073;
            break;
        } while(false);
        float2 _1923 = (_1939 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
        float2 _1962;
        if (draw_lightmap.x < 0.0f)
        {
            _1962 = float2(_1923.x, 1.0f - _1923.y);
        }
        else
        {
            _1962 = _1923;
        }
        _1890 = lightmapImage.Sample(_lightmapImage_sampler, _1962).xyz * draw_lightmap.y;
    }
    else
    {
        _1890 = draw_environment.data[0].xyz;
    }
    int _1981 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * _1890;
    bool _30;
    float3 _1982;
    float _1983;
    float _2050;
    bool _2051;
    int _2052;
    int _2053;
    float _2054;
    float _2055;
    float4x4 _2056;
    bool _2057;
    bool _2058;
    bool _2059;
    float _2060;
    float4x4 _2061;
    float _2457;
    bool _2458;
    float _2660;
    bool _2661;
    float2 _2862;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1981)
        {
            break;
        }
        int _1986 = 2 * i;
        int _1987 = 4 + _1986;
        bool _1992 = draw_environment.data[_1987].w > 0.0f;
        if (_1992)
        {
            _1982 = draw_environment.data[_1987].xyz - input_worldPosition;
        }
        else
        {
            _1982 = draw_environment.data[_1987].xyz;
        }
        float _2001 = max(length(_1982), 9.9999999747524270787835121154785e-07f);
        float3 L = _1982 / _2001.xxx;
        if (_1992)
        {
            _1983 = max(1.0f - (_2001 / draw_environment.data[_1987].w), 0.0f);
        }
        else
        {
            _1983 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _1983 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _1986].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _1986].xyz * _1983) * _1983;
        if (!shadowed)
        {
            _30 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _30 = false;
        }
        if (_30)
        {
            do
            {
                float _2066 = clamp(dot(_20, L), 0.0f, 1.0f);
                float _2068 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = draw_shadow.w == 5.0f;
                }
                if (_2051)
                {
                    int _2086 = int(draw_cascadeShadow.data[13].x);
                    if (_2086 < 2)
                    {
                        _2050 = 1.0f;
                        break;
                    }
                    float4x4 _2447 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2451 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2455 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _2117 = 1.0f - _2066;
                    float3 _2121 = input_worldPosition + (_20 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _2117)));
                    _2052 = 0;
                    for (;;)
                    {
                        if (!(_2052 < 3))
                        {
                            _2053 = -1;
                            _2054 = 0.0f;
                            break;
                        }
                        if (_2052 >= _2086)
                        {
                            _2053 = -1;
                            _2054 = 0.0f;
                            break;
                        }
                        if (_2052 == 0)
                        {
                            _2056 = _2447;
                        }
                        else
                        {
                            if (_2052 == 1)
                            {
                                _2056 = _2451;
                            }
                            else
                            {
                                _2056 = _2455;
                            }
                        }
                        float4 _2146 = mul(_2056, float4(_2121, 1.0f));
                        float _2148 = _2146.w;
                        float3 _2150 = _2146.xyz / _2148.xxx;
                        if (_2148 > 0.0f)
                        {
                            _2051 = abs(_2150.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2051 = false;
                        }
                        if (_2051)
                        {
                            _2057 = abs(_2150.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2057 = false;
                        }
                        if (_2057)
                        {
                            _2058 = _2150.z >= 0.0f;
                        }
                        else
                        {
                            _2058 = false;
                        }
                        if (_2058)
                        {
                            _2059 = _2150.z <= 1.0f;
                        }
                        else
                        {
                            _2059 = false;
                        }
                        if (_2059)
                        {
                            _2053 = _2052;
                            _2054 = max(abs(_2150.x), abs(_2150.y));
                            break;
                        }
                        _2052++;
                        continue;
                    }
                    if (_2053 < 0)
                    {
                        _2050 = 1.0f;
                        break;
                    }
                    float _2200 = draw_cascadeShadow.data[14].z / float(_2086);
                    float _2205 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _2117));
                    bool _2209 = _2053 == 0;
                    if (_2209)
                    {
                        _2055 = 1.0f;
                    }
                    else
                    {
                        if (_2053 == 1)
                        {
                            _2055 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _2055 = 3.0f;
                        }
                    }
                    float _2219 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _2117);
                    if (_2209)
                    {
                        _2056 = _2447;
                    }
                    else
                    {
                        if (_2053 == 1)
                        {
                            _2056 = _2451;
                        }
                        else
                        {
                            _2056 = _2455;
                        }
                    }
                    float4 _2239 = float4(draw_cascadeShadow.data[14].x + (float(_2053) * _2200), draw_cascadeShadow.data[14].y, _2200, draw_cascadeShadow.data[14].w);
                    float _2241 = _2205 * _2055;
                    do
                    {
                        float4 _2469 = mul(_2056, float4(input_worldPosition + (_20 * (_2219 * _2055)), 1.0f));
                        float _2471 = _2469.w;
                        float3 _2473 = _2469.xyz / _2471.xxx;
                        if (_2471 <= 0.0f)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            float2 _2477 = abs(_2473.xy);
                            _2458 = any(bool2(_2477.x > 0.99500000476837158203125f.xx.x, _2477.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2458)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            _2458 = _2473.z < 0.0f;
                        }
                        if (_2458)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            _2458 = _2473.z > 1.0f;
                        }
                        if (_2458)
                        {
                            _2457 = 1.0f;
                            break;
                        }
                        uint _2619_dummy_parameter;
                        uint2 _2619 = spvTextureSize(shadowImage, uint(0), _2619_dummy_parameter);
                        float2 _2626 = float2(float(_2619.x), float(_2619.y));
                        float2 _2499 = _2239.zw * _2626;
                        float2 _2504 = ((_2473.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2499;
                        int _2459 = 0;
                        float _2461 = 0.0f;
                        int _2460 = 0;
                        for (;;)
                        {
                            if (!(_2459 < 8))
                            {
                                break;
                            }
                            float _2629 = float(_2459);
                            float _2635 = (_2629 * 2.3999631404876708984375f) + _2068;
                            float2 _2525 = _2239.xy + (clamp(_2504 + ((float2(cos(_2635), sin(_2635)) * sqrt((_2629 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2499 - 0.5f.xx) / _2626);
                            float _2527 = _2525.y;
                            _2525.y = lerp(_2527, 1.0f - _2527, draw_options.z);
                            float _2642 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2525, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_2642 < (_2473.z - _2241))
                            {
                                _2461 += _2642;
                                _2460++;
                            }
                            _2459++;
                            continue;
                        }
                        if (_2460 == 0)
                        {
                            _2457 = 1.0f;
                            break;
                        }
                        float _2559 = _2473.z;
                        float _2564 = clamp(1.14999997615814208984375f + (max(_2559 - (_2461 / float(_2460)), 0.0f) * (130.0f / _2055)), 1.14999997615814208984375f, 7.5f);
                        _2459 = 0;
                        float _2463 = 0.0f;
                        for (;;)
                        {
                            if (!(_2459 < 16))
                            {
                                break;
                            }
                            float _2645 = float(_2459);
                            float _2651 = (_2645 * 2.3999631404876708984375f) + _2068;
                            float2 _2582 = _2239.xy + (clamp(_2504 + ((float2(cos(_2651), sin(_2651)) * sqrt((_2645 + 0.5f) * 0.0625f)) * _2564), 0.5f.xx, _2499 - 0.5f.xx) / _2626);
                            float _2584 = _2582.y;
                            _2582.y = lerp(_2584, 1.0f - _2584, draw_options.z);
                            if ((_2559 - _2241) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2582, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2461 = 1.0f;
                            }
                            else
                            {
                                _2461 = 0.0f;
                            }
                            _2459++;
                            _2463 += _2461;
                            continue;
                        }
                        _2457 = 1.0f - (draw_cascadeShadow.data[13].z * (_2463 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _2051 = (_2053 + 1) < _2086;
                    }
                    else
                    {
                        _2051 = false;
                    }
                    if (_2051)
                    {
                        float _2260 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _2054);
                        if (_2260 > 0.0f)
                        {
                            int _2264 = _2053 + 1;
                            bool _2265 = _2264 == 1;
                            if (_2265)
                            {
                                _2060 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _2060 = 3.0f;
                            }
                            if (_2265)
                            {
                                _2061 = _2451;
                            }
                            else
                            {
                                _2061 = _2455;
                            }
                            float4 _2279 = float4(draw_cascadeShadow.data[14].x + (float(_2264) * _2200), draw_cascadeShadow.data[14].y, _2200, draw_cascadeShadow.data[14].w);
                            float _2281 = _2205 * _2060;
                            do
                            {
                                float4 _2672 = mul(_2061, float4(input_worldPosition + (_20 * (_2219 * _2060)), 1.0f));
                                float _2674 = _2672.w;
                                float3 _2676 = _2672.xyz / _2674.xxx;
                                if (_2674 <= 0.0f)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    float2 _2680 = abs(_2676.xy);
                                    _2661 = any(bool2(_2680.x > 0.99500000476837158203125f.xx.x, _2680.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_2661)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    _2661 = _2676.z < 0.0f;
                                }
                                if (_2661)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    _2661 = _2676.z > 1.0f;
                                }
                                if (_2661)
                                {
                                    _2660 = 1.0f;
                                    break;
                                }
                                uint _2822_dummy_parameter;
                                uint2 _2822 = spvTextureSize(shadowImage, uint(0), _2822_dummy_parameter);
                                float2 _2829 = float2(float(_2822.x), float(_2822.y));
                                float2 _2702 = _2279.zw * _2829;
                                float2 _2707 = ((_2676.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2702;
                                int _2662 = 0;
                                float _2664 = 0.0f;
                                int _2663 = 0;
                                for (;;)
                                {
                                    if (!(_2662 < 8))
                                    {
                                        break;
                                    }
                                    float _2832 = float(_2662);
                                    float _2838 = (_2832 * 2.3999631404876708984375f) + _2068;
                                    float2 _2728 = _2279.xy + (clamp(_2707 + ((float2(cos(_2838), sin(_2838)) * sqrt((_2832 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2702 - 0.5f.xx) / _2829);
                                    float _2730 = _2728.y;
                                    _2728.y = lerp(_2730, 1.0f - _2730, draw_options.z);
                                    float _2845 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2728, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_2845 < (_2676.z - _2281))
                                    {
                                        _2664 += _2845;
                                        _2663++;
                                    }
                                    _2662++;
                                    continue;
                                }
                                if (_2663 == 0)
                                {
                                    _2660 = 1.0f;
                                    break;
                                }
                                float _2762 = _2676.z;
                                float _2767 = clamp(1.14999997615814208984375f + (max(_2762 - (_2664 / float(_2663)), 0.0f) * (130.0f / _2060)), 1.14999997615814208984375f, 7.5f);
                                _2662 = 0;
                                float _2666 = 0.0f;
                                for (;;)
                                {
                                    if (!(_2662 < 16))
                                    {
                                        break;
                                    }
                                    float _2848 = float(_2662);
                                    float _2854 = (_2848 * 2.3999631404876708984375f) + _2068;
                                    float2 _2785 = _2279.xy + (clamp(_2707 + ((float2(cos(_2854), sin(_2854)) * sqrt((_2848 + 0.5f) * 0.0625f)) * _2767), 0.5f.xx, _2702 - 0.5f.xx) / _2829);
                                    float _2787 = _2785.y;
                                    _2785.y = lerp(_2787, 1.0f - _2787, draw_options.z);
                                    if ((_2762 - _2281) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2785, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _2664 = 1.0f;
                                    }
                                    else
                                    {
                                        _2664 = 0.0f;
                                    }
                                    _2662++;
                                    _2666 += _2664;
                                    continue;
                                }
                                _2660 = 1.0f - (draw_cascadeShadow.data[13].z * (_2666 * 0.0625f));
                                break;
                            } while(false);
                            _2050 = lerp(_2457, _2660, _2260);
                            break;
                        }
                    }
                    _2050 = _2457;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = draw_shadow.w == 3.0f;
                }
                if (!_2051)
                {
                    _2050 = 1.0f;
                    break;
                }
                float _2303 = 1.0f - _2066;
                float _2312 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2303));
                float4 _2316 = mul(draw_shadowView, float4(input_worldPosition + (_20 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2303))), 1.0f));
                float _2318 = _2316.w;
                float3 _2320 = _2316.xyz / _2318.xxx;
                if (_2318 <= 0.0f)
                {
                    _2051 = true;
                }
                else
                {
                    float2 _2324 = abs(_2320.xy);
                    _2051 = any(bool2(_2324.x > 0.99500000476837158203125f.xx.x, _2324.y > 0.99500000476837158203125f.xx.y));
                }
                if (_2051)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = _2320.z < 0.0f;
                }
                if (_2051)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = _2320.z > 1.0f;
                }
                if (_2051)
                {
                    _2050 = 1.0f;
                    break;
                }
                float2 _2867 = (_2320.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _2862 = float2(_2867.x, 1.0f - _2867.y);
                }
                else
                {
                    _2862 = _2867;
                }
                uint _2886_dummy_parameter;
                uint2 _2886 = spvTextureSize(shadowImage, uint(0), _2886_dummy_parameter);
                float2 _2348 = 1.0f.xx / float2(float(_2886.x), float(_2886.y));
                _2052 = 0;
                _2054 = 0.0f;
                _2053 = 0;
                for (;;)
                {
                    if (!(_2052 < 8))
                    {
                        break;
                    }
                    float _2896 = float(_2052);
                    float _2902 = (_2896 * 2.3999631404876708984375f) + _2068;
                    float _2909 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2862 + (((float2(cos(_2902), sin(_2902)) * sqrt((_2896 + 0.5f) * 0.125f)) * 6.5f) * _2348), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_2909 < (_2320.z - _2312))
                    {
                        _2054 += _2909;
                        _2053++;
                    }
                    _2052++;
                    continue;
                }
                if (_2053 == 0)
                {
                    _2050 = 1.0f;
                    break;
                }
                float _2387 = _2320.z;
                float _2396 = clamp(1.25f + (max(_2387 - (_2054 / float(_2053)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _2052 = 0;
                _2055 = 0.0f;
                for (;;)
                {
                    if (!(_2052 < 16))
                    {
                        break;
                    }
                    float _2912 = float(_2052);
                    float _2918 = (_2912 * 2.3999631404876708984375f) + _2068;
                    if ((_2387 - _2312) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2862 + (((float2(cos(_2918), sin(_2918)) * sqrt((_2912 + 0.5f) * 0.0625f)) * _2396) * _2348), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _2054 = 1.0f;
                    }
                    else
                    {
                        _2054 = 0.0f;
                    }
                    _2052++;
                    _2055 += _2054;
                    continue;
                }
                _2050 = 1.0f - (draw_shadow.y * (_2055 * 0.0625f));
                break;
            } while(false);
            push = _2050;
            shadowed = true;
        }
        else
        {
            push = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_20, L) + 0.3499999940395355224609375f) * 0.740740716457366943359375f, 0.0f) + (pow(clamp(dot(_433, -L), 0.0f, 1.0f), 2.5f) * parameters_translucency))) * push);
        continue;
    }
    float3 _2938 = input_worldPosition - draw_environment.data[2].xyz;
    float _2942 = length(_2938);
    float _2950 = (draw_environment.data[1].w * _2942) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _2953 = _2938 / max(_2942, 9.9999999747524270787835121154785e-07f).xxx;
    _2988 = false;
    float3 _2989;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _2988 = true;
            _2989 = draw_environment.data[1].xyz;
            break;
        }
        int _2990 = 0;
        float3 _2991;
        for (;;)
        {
            bool _3008_ladder_break = false;
            do
            {
                if (!(_2990 < int(draw_environment.data[0].w)))
                {
                    _3008_ladder_break = true;
                    break;
                }
                int _3019 = 2 * _2990;
                int _3020 = 4 + _3019;
                if (draw_environment.data[_3020].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _2991 = draw_environment.data[22].xyz;
                }
                else
                {
                    _2991 = draw_environment.data[_3020].xyz;
                }
                float _3043 = draw_environment.data[3].z * draw_environment.data[3].z;
                _2988 = true;
                _2989 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3019].xyz * draw_environment.data[3].y) * ((1.0f - _3043) / pow(max((1.0f + _3043) - ((2.0f * draw_environment.data[3].z) * dot(_2953, normalize(_2991))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _3008_ladder_break = true;
                break;
            } while(false);
            if (_3008_ladder_break)
            {
                break;
            }
            _2990++;
            continue;
        }
        if (_2988)
        {
            break;
        }
        _2988 = true;
        _2989 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _2979 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_foliageWindFragment = float4(lerp(lerp(lit, _2989, (1.0f - exp((-_2950) * _2950)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_2979) * _2979)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_foliageWindFragment = entryPointParam_foliageWindFragment;
    return stage_output;
}
