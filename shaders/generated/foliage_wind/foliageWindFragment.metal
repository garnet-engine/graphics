#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_matrix_float_4_4_32
{
    float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    float4x4 data[128];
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

struct Draw3D_std140
{
    float4x4 viewProjection;
    _Array_std140_matrix_float_4_4_32 models;
    float4 tint;
    float4 material;
    float4 attributes;
    float4 uvU;
    float4 uvV;
    _Array_std140_vector_float_4_23 environment;
    float4 options;
    float4x4 shadowView;
    float4 shadow;
    _Array_std140_matrix_float_4_4_128 joints;
    float4 physical;
    float4 emission;
    float4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    float4 outline;
    float4 clipPlane;
    float4x4 inverseViewProjection;
    float4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    float4 lightmap;
    float4 lightmapRect;
};

struct FoliageWindParameters_std140
{
    int mode;
    float swayAmplitude;
    float translucency;
};

struct foliageWindFragment_out
{
    float4 entryPointParam_foliageWindFragment [[color(0)]];
};

struct foliageWindFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment foliageWindFragment_out foliageWindFragment(foliageWindFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant FoliageWindParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> lightmapImage [[texture(10)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler lightmapImageSmplr [[sampler(10)]], float4 gl_FragCoord [[position]])
{
    bool _2988 = false;
    foliageWindFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float amp = precise::max(parameters.swayAmplitude, 0.0199999995529651641845703125) * precise::max(draw.sceneEnv.data[0].w, 0.3499999940395355224609375);
    float2 localUV = in.input_texcoord;
    bool _177 = parameters.mode < 1;
    float push;
    if (_177)
    {
        float _183 = fast::clamp(1.0 - localUV.y, 0.0, 1.0);
        if (draw.sceneEnv.data[1].w > 0.00999999977648258209228515625)
        {
            float2 delta = in.input_worldPosition.xz - draw.sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05))) * (1.0 - smoothstep(0.0, draw.sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875;
        }
        else
        {
            push = 0.0;
        }
        float2 _220 = localUV;
        _220.x = fast::clamp(_220.x + ((((sin((draw.sceneEnv.data[0].x * 2.2000000476837158203125) + (dot(in.input_worldPosition.xz, draw.sceneEnv.data[0].yz) * 0.449999988079071044921875)) * 0.064999997615814208984375) * amp) + push) * (_183 * _183)), 0.00200000009499490261077880859375, 0.99800002574920654296875);
        localUV = _220;
    }
    else
    {
        if (parameters.mode < 2)
        {
            float flutter = ((sin(((draw.sceneEnv.data[0].x * 2.599999904632568359375) + (in.input_worldPosition.x * 0.699999988079071044921875)) + (in.input_worldPosition.z * 0.5)) * 0.0320000015199184417724609375) * amp) * length(localUV - float2(0.5));
            localUV = fast::clamp(localUV + float2(flutter, flutter * 0.60000002384185791015625), float2(0.00200000009499490261077880859375), float2(0.99800002574920654296875));
        }
        else
        {
            float2 _262 = localUV;
            float _265 = fast::clamp(1.0 - _262.y, 0.0, 1.0);
            _262.x = fast::clamp(_262.x + (((sin(((draw.sceneEnv.data[0].x * 1.89999997615814208984375) + (in.input_worldPosition.x * 0.60000002384185791015625)) - (_265 * 3.2000000476837158203125)) * 0.10999999940395355224609375) * amp) * _265), 0.00200000009499490261077880859375, 0.99800002574920654296875);
            localUV = _262;
        }
    }
    float3 _1863 = float3(localUV, 1.0);
    float _1867 = dot(draw.uvU.xyz, _1863);
    float _1871 = dot(draw.uvV.xyz, _1863);
    float2 _1860;
    if (draw.options.y > 0.0)
    {
        _1860 = float2(_1867, 1.0 - _1871);
    }
    else
    {
        _1860 = float2(_1867, _1871);
    }
    float4 texel = base.sample(baseSmplr, _1860);
    bool shadowed;
    if (draw.attributes.z > 0.0)
    {
        shadowed = texel.w > 0.0;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _345 = texel;
        float3 _350 = _345.xyz / float3(_345.w);
        float4 _3091 = _345;
        _3091.x = _350.x;
        _3091.y = _350.y;
        _3091.z = _350.z;
        texel = _3091;
    }
    float alpha = (draw.tint.w * texel.w) * in.input_vertexColor.w;
    if (draw.material.x == 1.0)
    {
        shadowed = alpha < draw.material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard_fragment();
    }
    float3 albedo_1 = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 albedo;
    if (_177)
    {
        albedo = albedo_1 * mix(0.7200000286102294921875, 0.959999978542327880859375, fast::clamp(1.0 - localUV.y, 0.0, 1.0));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 _20;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        _20 = fast::normalize(in.input_worldNormal);
    }
    else
    {
        _20 = float3(0.0, 1.0, 0.0);
    }
    float3 _433 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    float2 _3073 = in.input_texcoord;
    float2 _3074 = in.input_texcoord1;
    float2 _3075 = in.input_texcoord2;
    float2 _3076 = in.input_texcoord3;
    float3 _1890;
    if (draw.lightmap.x != 0.0)
    {
        float _1937 = abs(draw.lightmap.x) - 1.0;
        float2 _1939;
        do
        {
            if (_1937 > 2.5)
            {
                _1939 = _3076;
                break;
            }
            if (_1937 > 1.5)
            {
                _1939 = _3075;
                break;
            }
            if (_1937 > 0.5)
            {
                _1939 = _3074;
                break;
            }
            _1939 = _3073;
            break;
        } while(false);
        float2 _1923 = (_1939 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
        float2 _1962;
        if (draw.lightmap.x < 0.0)
        {
            _1962 = float2(_1923.x, 1.0 - _1923.y);
        }
        else
        {
            _1962 = _1923;
        }
        _1890 = lightmapImage.sample(lightmapImageSmplr, _1962).xyz * draw.lightmap.y;
    }
    else
    {
        _1890 = draw.environment.data[0].xyz;
    }
    int _1981 = int(draw.environment.data[0].w);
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
        bool _1992 = draw.environment.data[_1987].w > 0.0;
        if (_1992)
        {
            _1982 = draw.environment.data[_1987].xyz - in.input_worldPosition;
        }
        else
        {
            _1982 = draw.environment.data[_1987].xyz;
        }
        float _2001 = precise::max(length(_1982), 9.9999999747524270787835121154785e-07);
        float3 L = _1982 / float3(_2001);
        if (_1992)
        {
            _1983 = precise::max(1.0 - (_2001 / draw.environment.data[_1987].w), 0.0);
        }
        else
        {
            _1983 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _1983 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _1986].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _1986].xyz * _1983) * _1983;
        if (!shadowed)
        {
            _30 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _30 = false;
        }
        if (_30)
        {
            do
            {
                float _2066 = fast::clamp(dot(_20, L), 0.0, 1.0);
                float _2068 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = draw.shadow.w == 5.0;
                }
                if (_2051)
                {
                    int _2086 = int(draw.cascadeShadow.data[13].x);
                    if (_2086 < 2)
                    {
                        _2050 = 1.0;
                        break;
                    }
                    float4x4 _2447 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _2451 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _2455 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2117 = 1.0 - _2066;
                    float3 _2121 = in.input_worldPosition + (_20 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2117)));
                    _2052 = 0;
                    for (;;)
                    {
                        if (!(_2052 < 3))
                        {
                            _2053 = -1;
                            _2054 = 0.0;
                            break;
                        }
                        if (_2052 >= _2086)
                        {
                            _2053 = -1;
                            _2054 = 0.0;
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
                        float4 _2146 = float4(_2121, 1.0) * _2056;
                        float _2148 = _2146.w;
                        float3 _2150 = _2146.xyz / float3(_2148);
                        if (_2148 > 0.0)
                        {
                            _2051 = abs(_2150.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2051 = false;
                        }
                        if (_2051)
                        {
                            _2057 = abs(_2150.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2057 = false;
                        }
                        if (_2057)
                        {
                            _2058 = _2150.z >= 0.0;
                        }
                        else
                        {
                            _2058 = false;
                        }
                        if (_2058)
                        {
                            _2059 = _2150.z <= 1.0;
                        }
                        else
                        {
                            _2059 = false;
                        }
                        if (_2059)
                        {
                            _2053 = _2052;
                            _2054 = precise::max(abs(_2150.x), abs(_2150.y));
                            break;
                        }
                        _2052++;
                        continue;
                    }
                    if (_2053 < 0)
                    {
                        _2050 = 1.0;
                        break;
                    }
                    float _2200 = draw.cascadeShadow.data[14].z / float(_2086);
                    float _2205 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2117));
                    bool _2209 = _2053 == 0;
                    if (_2209)
                    {
                        _2055 = 1.0;
                    }
                    else
                    {
                        if (_2053 == 1)
                        {
                            _2055 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2055 = 3.0;
                        }
                    }
                    float _2219 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2117);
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
                    float4 _2239 = float4(draw.cascadeShadow.data[14].x + (float(_2053) * _2200), draw.cascadeShadow.data[14].y, _2200, draw.cascadeShadow.data[14].w);
                    float _2241 = _2205 * _2055;
                    do
                    {
                        float4 _2469 = float4(in.input_worldPosition + (_20 * (_2219 * _2055)), 1.0) * _2056;
                        float _2471 = _2469.w;
                        float3 _2473 = _2469.xyz / float3(_2471);
                        if (_2471 <= 0.0)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            _2458 = any(abs(_2473.xy) > float2(0.99500000476837158203125));
                        }
                        if (_2458)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            _2458 = _2473.z < 0.0;
                        }
                        if (_2458)
                        {
                            _2458 = true;
                        }
                        else
                        {
                            _2458 = _2473.z > 1.0;
                        }
                        if (_2458)
                        {
                            _2457 = 1.0;
                            break;
                        }
                        uint2 _2619 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2626 = float2(float(_2619.x), float(_2619.y));
                        float2 _2499 = _2239.zw * _2626;
                        float2 _2504 = ((_2473.xy * float2(0.5, -0.5)) + float2(0.5)) * _2499;
                        int _2459 = 0;
                        float _2461 = 0.0;
                        int _2460 = 0;
                        for (;;)
                        {
                            if (!(_2459 < 8))
                            {
                                break;
                            }
                            float _2629 = float(_2459);
                            float _2635 = (_2629 * 2.3999631404876708984375) + _2068;
                            float2 _2525 = _2239.xy + (fast::clamp(_2504 + ((float2(cos(_2635), sin(_2635)) * sqrt((_2629 + 0.5) * 0.125)) * 5.5), float2(0.5), _2499 - float2(0.5)) / _2626);
                            float _2527 = _2525.y;
                            _2525.y = mix(_2527, 1.0 - _2527, draw.options.z);
                            float _2642 = dot(shadowImage.sample(shadowImageSmplr, _2525, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _2457 = 1.0;
                            break;
                        }
                        float _2559 = _2473.z;
                        float _2564 = fast::clamp(1.14999997615814208984375 + (precise::max(_2559 - (_2461 / float(_2460)), 0.0) * (130.0 / _2055)), 1.14999997615814208984375, 7.5);
                        _2459 = 0;
                        float _2463 = 0.0;
                        for (;;)
                        {
                            if (!(_2459 < 16))
                            {
                                break;
                            }
                            float _2645 = float(_2459);
                            float _2651 = (_2645 * 2.3999631404876708984375) + _2068;
                            float2 _2582 = _2239.xy + (fast::clamp(_2504 + ((float2(cos(_2651), sin(_2651)) * sqrt((_2645 + 0.5) * 0.0625)) * _2564), float2(0.5), _2499 - float2(0.5)) / _2626);
                            float _2584 = _2582.y;
                            _2582.y = mix(_2584, 1.0 - _2584, draw.options.z);
                            if ((_2559 - _2241) > dot(shadowImage.sample(shadowImageSmplr, _2582, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2461 = 1.0;
                            }
                            else
                            {
                                _2461 = 0.0;
                            }
                            _2459++;
                            _2463 += _2461;
                            continue;
                        }
                        _2457 = 1.0 - (draw.cascadeShadow.data[13].z * (_2463 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2051 = (_2053 + 1) < _2086;
                    }
                    else
                    {
                        _2051 = false;
                    }
                    if (_2051)
                    {
                        float _2260 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2054);
                        if (_2260 > 0.0)
                        {
                            int _2264 = _2053 + 1;
                            bool _2265 = _2264 == 1;
                            if (_2265)
                            {
                                _2060 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2060 = 3.0;
                            }
                            if (_2265)
                            {
                                _2061 = _2451;
                            }
                            else
                            {
                                _2061 = _2455;
                            }
                            float4 _2279 = float4(draw.cascadeShadow.data[14].x + (float(_2264) * _2200), draw.cascadeShadow.data[14].y, _2200, draw.cascadeShadow.data[14].w);
                            float _2281 = _2205 * _2060;
                            do
                            {
                                float4 _2672 = float4(in.input_worldPosition + (_20 * (_2219 * _2060)), 1.0) * _2061;
                                float _2674 = _2672.w;
                                float3 _2676 = _2672.xyz / float3(_2674);
                                if (_2674 <= 0.0)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    _2661 = any(abs(_2676.xy) > float2(0.99500000476837158203125));
                                }
                                if (_2661)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    _2661 = _2676.z < 0.0;
                                }
                                if (_2661)
                                {
                                    _2661 = true;
                                }
                                else
                                {
                                    _2661 = _2676.z > 1.0;
                                }
                                if (_2661)
                                {
                                    _2660 = 1.0;
                                    break;
                                }
                                uint2 _2822 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _2829 = float2(float(_2822.x), float(_2822.y));
                                float2 _2702 = _2279.zw * _2829;
                                float2 _2707 = ((_2676.xy * float2(0.5, -0.5)) + float2(0.5)) * _2702;
                                int _2662 = 0;
                                float _2664 = 0.0;
                                int _2663 = 0;
                                for (;;)
                                {
                                    if (!(_2662 < 8))
                                    {
                                        break;
                                    }
                                    float _2832 = float(_2662);
                                    float _2838 = (_2832 * 2.3999631404876708984375) + _2068;
                                    float2 _2728 = _2279.xy + (fast::clamp(_2707 + ((float2(cos(_2838), sin(_2838)) * sqrt((_2832 + 0.5) * 0.125)) * 5.5), float2(0.5), _2702 - float2(0.5)) / _2829);
                                    float _2730 = _2728.y;
                                    _2728.y = mix(_2730, 1.0 - _2730, draw.options.z);
                                    float _2845 = dot(shadowImage.sample(shadowImageSmplr, _2728, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _2660 = 1.0;
                                    break;
                                }
                                float _2762 = _2676.z;
                                float _2767 = fast::clamp(1.14999997615814208984375 + (precise::max(_2762 - (_2664 / float(_2663)), 0.0) * (130.0 / _2060)), 1.14999997615814208984375, 7.5);
                                _2662 = 0;
                                float _2666 = 0.0;
                                for (;;)
                                {
                                    if (!(_2662 < 16))
                                    {
                                        break;
                                    }
                                    float _2848 = float(_2662);
                                    float _2854 = (_2848 * 2.3999631404876708984375) + _2068;
                                    float2 _2785 = _2279.xy + (fast::clamp(_2707 + ((float2(cos(_2854), sin(_2854)) * sqrt((_2848 + 0.5) * 0.0625)) * _2767), float2(0.5), _2702 - float2(0.5)) / _2829);
                                    float _2787 = _2785.y;
                                    _2785.y = mix(_2787, 1.0 - _2787, draw.options.z);
                                    if ((_2762 - _2281) > dot(shadowImage.sample(shadowImageSmplr, _2785, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _2664 = 1.0;
                                    }
                                    else
                                    {
                                        _2664 = 0.0;
                                    }
                                    _2662++;
                                    _2666 += _2664;
                                    continue;
                                }
                                _2660 = 1.0 - (draw.cascadeShadow.data[13].z * (_2666 * 0.0625));
                                break;
                            } while(false);
                            _2050 = mix(_2457, _2660, _2260);
                            break;
                        }
                    }
                    _2050 = _2457;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = draw.shadow.w == 3.0;
                }
                if (!_2051)
                {
                    _2050 = 1.0;
                    break;
                }
                float _2303 = 1.0 - _2066;
                float _2312 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2303));
                float4 _2316 = draw.shadowView * float4(in.input_worldPosition + (_20 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2303))), 1.0);
                float _2318 = _2316.w;
                float3 _2320 = _2316.xyz / float3(_2318);
                if (_2318 <= 0.0)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = any(abs(_2320.xy) > float2(0.99500000476837158203125));
                }
                if (_2051)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = _2320.z < 0.0;
                }
                if (_2051)
                {
                    _2051 = true;
                }
                else
                {
                    _2051 = _2320.z > 1.0;
                }
                if (_2051)
                {
                    _2050 = 1.0;
                    break;
                }
                float2 _2867 = (_2320.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _2862 = float2(_2867.x, 1.0 - _2867.y);
                }
                else
                {
                    _2862 = _2867;
                }
                uint2 _2886 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _2348 = float2(1.0) / float2(float(_2886.x), float(_2886.y));
                _2052 = 0;
                _2054 = 0.0;
                _2053 = 0;
                for (;;)
                {
                    if (!(_2052 < 8))
                    {
                        break;
                    }
                    float _2896 = float(_2052);
                    float _2902 = (_2896 * 2.3999631404876708984375) + _2068;
                    float _2909 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_2862 + (((float2(cos(_2902), sin(_2902)) * sqrt((_2896 + 0.5) * 0.125)) * 6.5) * _2348), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _2050 = 1.0;
                    break;
                }
                float _2387 = _2320.z;
                float _2396 = fast::clamp(1.25 + (precise::max(_2387 - (_2054 / float(_2053)), 0.0) * 140.0), 1.25, 8.5);
                _2052 = 0;
                _2055 = 0.0;
                for (;;)
                {
                    if (!(_2052 < 16))
                    {
                        break;
                    }
                    float _2912 = float(_2052);
                    float _2918 = (_2912 * 2.3999631404876708984375) + _2068;
                    if ((_2387 - _2312) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_2862 + (((float2(cos(_2918), sin(_2918)) * sqrt((_2912 + 0.5) * 0.0625)) * _2396) * _2348), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2054 = 1.0;
                    }
                    else
                    {
                        _2054 = 0.0;
                    }
                    _2052++;
                    _2055 += _2054;
                    continue;
                }
                _2050 = 1.0 - (draw.shadow.y * (_2055 * 0.0625));
                break;
            } while(false);
            push = _2050;
            shadowed = true;
        }
        else
        {
            push = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (precise::max((dot(_20, L) + 0.3499999940395355224609375) * 0.740740716457366943359375, 0.0) + (powr(fast::clamp(dot(_433, -L), 0.0, 1.0), 2.5) * parameters.translucency))) * push);
        continue;
    }
    float3 _2938 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _2942 = length(_2938);
    float _2950 = (draw.environment.data[1].w * _2942) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _2953 = _2938 / float3(precise::max(_2942, 9.9999999747524270787835121154785e-07));
    _2988 = false;
    float3 _2989;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _2988 = true;
            _2989 = draw.environment.data[1].xyz;
            break;
        }
        int _2990 = 0;
        float3 _2991;
        for (;;)
        {
            bool _3008_ladder_break = false;
            do
            {
                if (!(_2990 < int(draw.environment.data[0].w)))
                {
                    _3008_ladder_break = true;
                    break;
                }
                int _3019 = 2 * _2990;
                int _3020 = 4 + _3019;
                if (draw.environment.data[_3020].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _2991 = draw.environment.data[22].xyz;
                }
                else
                {
                    _2991 = draw.environment.data[_3020].xyz;
                }
                float _3043 = draw.environment.data[3].z * draw.environment.data[3].z;
                _2988 = true;
                _2989 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3019].xyz * draw.environment.data[3].y) * ((1.0 - _3043) / powr(precise::max((1.0 + _3043) - ((2.0 * draw.environment.data[3].z) * dot(_2953, fast::normalize(_2991))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _2989 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _2979 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_foliageWindFragment = float4(mix(mix(lit, _2989, float3(1.0 - exp((-_2950) * _2950))), draw.environment.data[20].xyz, float3(1.0 - exp((-_2979) * _2979))) * alpha, alpha);
    return out;
}

