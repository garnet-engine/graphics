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
};

fragment foliageWindFragment_out foliageWindFragment(foliageWindFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant FoliageWindParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    bool _2780 = false;
    foliageWindFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float amp = precise::max(parameters.swayAmplitude, 0.0199999995529651641845703125) * precise::max(draw.sceneEnv.data[0].w, 0.3499999940395355224609375);
    float2 localUV = in.input_texcoord;
    bool _174 = parameters.mode < 1;
    float push;
    if (_174)
    {
        float _180 = fast::clamp(1.0 - localUV.y, 0.0, 1.0);
        if (draw.sceneEnv.data[1].w > 0.00999999977648258209228515625)
        {
            float2 delta = in.input_worldPosition.xz - draw.sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05))) * (1.0 - smoothstep(0.0, draw.sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875;
        }
        else
        {
            push = 0.0;
        }
        float2 _217 = localUV;
        _217.x = fast::clamp(_217.x + ((((sin((draw.sceneEnv.data[0].x * 2.2000000476837158203125) + (dot(in.input_worldPosition.xz, draw.sceneEnv.data[0].yz) * 0.449999988079071044921875)) * 0.064999997615814208984375) * amp) + push) * (_180 * _180)), 0.00200000009499490261077880859375, 0.99800002574920654296875);
        localUV = _217;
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
            float2 _259 = localUV;
            float _262 = fast::clamp(1.0 - _259.y, 0.0, 1.0);
            _259.x = fast::clamp(_259.x + (((sin(((draw.sceneEnv.data[0].x * 1.89999997615814208984375) + (in.input_worldPosition.x * 0.60000002384185791015625)) - (_262 * 3.2000000476837158203125)) * 0.10999999940395355224609375) * amp) * _262), 0.00200000009499490261077880859375, 0.99800002574920654296875);
            localUV = _259;
        }
    }
    float3 _1732 = float3(localUV, 1.0);
    float _1736 = dot(draw.uvU.xyz, _1732);
    float _1740 = dot(draw.uvV.xyz, _1732);
    float2 _1729;
    if (draw.options.y > 0.0)
    {
        _1729 = float2(_1736, 1.0 - _1740);
    }
    else
    {
        _1729 = float2(_1736, _1740);
    }
    float4 texel = base.sample(baseSmplr, _1729);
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
        float4 _342 = texel;
        float3 _347 = _342.xyz / float3(_342.w);
        float4 _2873 = _342;
        _2873.x = _347.x;
        _2873.y = _347.y;
        _2873.z = _347.z;
        texel = _2873;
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
    if (_174)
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
    float3 _430 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    int _1773 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * draw.environment.data[0].xyz;
    bool _27;
    float3 _1774;
    float _1775;
    float _1842;
    bool _1843;
    int _1844;
    int _1845;
    float _1846;
    float _1847;
    float4x4 _1848;
    bool _1849;
    bool _1850;
    bool _1851;
    float _1852;
    float4x4 _1853;
    float _2249;
    bool _2250;
    float _2452;
    bool _2453;
    float2 _2654;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1773)
        {
            break;
        }
        int _1778 = 2 * i;
        int _1779 = 4 + _1778;
        bool _1784 = draw.environment.data[_1779].w > 0.0;
        if (_1784)
        {
            _1774 = draw.environment.data[_1779].xyz - in.input_worldPosition;
        }
        else
        {
            _1774 = draw.environment.data[_1779].xyz;
        }
        float _1793 = precise::max(length(_1774), 9.9999999747524270787835121154785e-07);
        float3 L = _1774 / float3(_1793);
        if (_1784)
        {
            _1775 = precise::max(1.0 - (_1793 / draw.environment.data[_1779].w), 0.0);
        }
        else
        {
            _1775 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _1775 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _1778].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _1778].xyz * _1775) * _1775;
        if (!shadowed)
        {
            _27 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _27 = false;
        }
        if (_27)
        {
            do
            {
                float _1858 = fast::clamp(dot(_20, L), 0.0, 1.0);
                float _1860 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = draw.shadow.w == 5.0;
                }
                if (_1843)
                {
                    int _1878 = int(draw.cascadeShadow.data[13].x);
                    if (_1878 < 2)
                    {
                        _1842 = 1.0;
                        break;
                    }
                    float4x4 _2239 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _2243 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _2247 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _1909 = 1.0 - _1858;
                    float3 _1913 = in.input_worldPosition + (_20 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _1909)));
                    _1844 = 0;
                    for (;;)
                    {
                        if (!(_1844 < 3))
                        {
                            _1845 = -1;
                            _1846 = 0.0;
                            break;
                        }
                        if (_1844 >= _1878)
                        {
                            _1845 = -1;
                            _1846 = 0.0;
                            break;
                        }
                        if (_1844 == 0)
                        {
                            _1848 = _2239;
                        }
                        else
                        {
                            if (_1844 == 1)
                            {
                                _1848 = _2243;
                            }
                            else
                            {
                                _1848 = _2247;
                            }
                        }
                        float4 _1938 = float4(_1913, 1.0) * _1848;
                        float _1940 = _1938.w;
                        float3 _1942 = _1938.xyz / float3(_1940);
                        if (_1940 > 0.0)
                        {
                            _1843 = abs(_1942.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1843 = false;
                        }
                        if (_1843)
                        {
                            _1849 = abs(_1942.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1849 = false;
                        }
                        if (_1849)
                        {
                            _1850 = _1942.z >= 0.0;
                        }
                        else
                        {
                            _1850 = false;
                        }
                        if (_1850)
                        {
                            _1851 = _1942.z <= 1.0;
                        }
                        else
                        {
                            _1851 = false;
                        }
                        if (_1851)
                        {
                            _1845 = _1844;
                            _1846 = precise::max(abs(_1942.x), abs(_1942.y));
                            break;
                        }
                        _1844++;
                        continue;
                    }
                    if (_1845 < 0)
                    {
                        _1842 = 1.0;
                        break;
                    }
                    float _1992 = draw.cascadeShadow.data[14].z / float(_1878);
                    float _1997 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _1909));
                    bool _2001 = _1845 == 0;
                    if (_2001)
                    {
                        _1847 = 1.0;
                    }
                    else
                    {
                        if (_1845 == 1)
                        {
                            _1847 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _1847 = 3.0;
                        }
                    }
                    float _2011 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _1909);
                    if (_2001)
                    {
                        _1848 = _2239;
                    }
                    else
                    {
                        if (_1845 == 1)
                        {
                            _1848 = _2243;
                        }
                        else
                        {
                            _1848 = _2247;
                        }
                    }
                    float4 _2031 = float4(draw.cascadeShadow.data[14].x + (float(_1845) * _1992), draw.cascadeShadow.data[14].y, _1992, draw.cascadeShadow.data[14].w);
                    float _2033 = _1997 * _1847;
                    do
                    {
                        float4 _2261 = float4(in.input_worldPosition + (_20 * (_2011 * _1847)), 1.0) * _1848;
                        float _2263 = _2261.w;
                        float3 _2265 = _2261.xyz / float3(_2263);
                        if (_2263 <= 0.0)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            _2250 = any(abs(_2265.xy) > float2(0.99500000476837158203125));
                        }
                        if (_2250)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            _2250 = _2265.z < 0.0;
                        }
                        if (_2250)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            _2250 = _2265.z > 1.0;
                        }
                        if (_2250)
                        {
                            _2249 = 1.0;
                            break;
                        }
                        uint2 _2411 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2418 = float2(float(_2411.x), float(_2411.y));
                        float2 _2291 = _2031.zw * _2418;
                        float2 _2296 = ((_2265.xy * float2(0.5, -0.5)) + float2(0.5)) * _2291;
                        int _2251 = 0;
                        float _2253 = 0.0;
                        int _2252 = 0;
                        for (;;)
                        {
                            if (!(_2251 < 8))
                            {
                                break;
                            }
                            float _2421 = float(_2251);
                            float _2427 = (_2421 * 2.3999631404876708984375) + _1860;
                            float2 _2317 = _2031.xy + (fast::clamp(_2296 + ((float2(cos(_2427), sin(_2427)) * sqrt((_2421 + 0.5) * 0.125)) * 5.5), float2(0.5), _2291 - float2(0.5)) / _2418);
                            float _2319 = _2317.y;
                            _2317.y = mix(_2319, 1.0 - _2319, draw.options.z);
                            float4 _2324 = shadowImage.sample(shadowImageSmplr, _2317);
                            float _2434 = dot(_2324.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_2434 < (_2265.z - _2033))
                            {
                                _2253 += _2434;
                                _2252++;
                            }
                            _2251++;
                            continue;
                        }
                        if (_2252 == 0)
                        {
                            _2249 = 1.0;
                            break;
                        }
                        float _2351 = _2265.z;
                        float _2356 = fast::clamp(1.14999997615814208984375 + (precise::max(_2351 - (_2253 / float(_2252)), 0.0) * (130.0 / _1847)), 1.14999997615814208984375, 7.5);
                        _2251 = 0;
                        float _2255 = 0.0;
                        for (;;)
                        {
                            if (!(_2251 < 16))
                            {
                                break;
                            }
                            float _2437 = float(_2251);
                            float _2443 = (_2437 * 2.3999631404876708984375) + _1860;
                            float2 _2374 = _2031.xy + (fast::clamp(_2296 + ((float2(cos(_2443), sin(_2443)) * sqrt((_2437 + 0.5) * 0.0625)) * _2356), float2(0.5), _2291 - float2(0.5)) / _2418);
                            float _2376 = _2374.y;
                            _2374.y = mix(_2376, 1.0 - _2376, draw.options.z);
                            if ((_2351 - _2033) > dot(shadowImage.sample(shadowImageSmplr, _2374).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2253 = 1.0;
                            }
                            else
                            {
                                _2253 = 0.0;
                            }
                            _2251++;
                            _2255 += _2253;
                            continue;
                        }
                        _2249 = 1.0 - (draw.cascadeShadow.data[13].z * (_2255 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _1843 = (_1845 + 1) < _1878;
                    }
                    else
                    {
                        _1843 = false;
                    }
                    if (_1843)
                    {
                        float _2052 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _1846);
                        if (_2052 > 0.0)
                        {
                            int _2056 = _1845 + 1;
                            bool _2057 = _2056 == 1;
                            if (_2057)
                            {
                                _1852 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _1852 = 3.0;
                            }
                            if (_2057)
                            {
                                _1853 = _2243;
                            }
                            else
                            {
                                _1853 = _2247;
                            }
                            float4 _2071 = float4(draw.cascadeShadow.data[14].x + (float(_2056) * _1992), draw.cascadeShadow.data[14].y, _1992, draw.cascadeShadow.data[14].w);
                            float _2073 = _1997 * _1852;
                            do
                            {
                                float4 _2464 = float4(in.input_worldPosition + (_20 * (_2011 * _1852)), 1.0) * _1853;
                                float _2466 = _2464.w;
                                float3 _2468 = _2464.xyz / float3(_2466);
                                if (_2466 <= 0.0)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    _2453 = any(abs(_2468.xy) > float2(0.99500000476837158203125));
                                }
                                if (_2453)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    _2453 = _2468.z < 0.0;
                                }
                                if (_2453)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    _2453 = _2468.z > 1.0;
                                }
                                if (_2453)
                                {
                                    _2452 = 1.0;
                                    break;
                                }
                                uint2 _2614 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _2621 = float2(float(_2614.x), float(_2614.y));
                                float2 _2494 = _2071.zw * _2621;
                                float2 _2499 = ((_2468.xy * float2(0.5, -0.5)) + float2(0.5)) * _2494;
                                int _2454 = 0;
                                float _2456 = 0.0;
                                int _2455 = 0;
                                for (;;)
                                {
                                    if (!(_2454 < 8))
                                    {
                                        break;
                                    }
                                    float _2624 = float(_2454);
                                    float _2630 = (_2624 * 2.3999631404876708984375) + _1860;
                                    float2 _2520 = _2071.xy + (fast::clamp(_2499 + ((float2(cos(_2630), sin(_2630)) * sqrt((_2624 + 0.5) * 0.125)) * 5.5), float2(0.5), _2494 - float2(0.5)) / _2621);
                                    float _2522 = _2520.y;
                                    _2520.y = mix(_2522, 1.0 - _2522, draw.options.z);
                                    float4 _2527 = shadowImage.sample(shadowImageSmplr, _2520);
                                    float _2637 = dot(_2527.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_2637 < (_2468.z - _2073))
                                    {
                                        _2456 += _2637;
                                        _2455++;
                                    }
                                    _2454++;
                                    continue;
                                }
                                if (_2455 == 0)
                                {
                                    _2452 = 1.0;
                                    break;
                                }
                                float _2554 = _2468.z;
                                float _2559 = fast::clamp(1.14999997615814208984375 + (precise::max(_2554 - (_2456 / float(_2455)), 0.0) * (130.0 / _1852)), 1.14999997615814208984375, 7.5);
                                _2454 = 0;
                                float _2458 = 0.0;
                                for (;;)
                                {
                                    if (!(_2454 < 16))
                                    {
                                        break;
                                    }
                                    float _2640 = float(_2454);
                                    float _2646 = (_2640 * 2.3999631404876708984375) + _1860;
                                    float2 _2577 = _2071.xy + (fast::clamp(_2499 + ((float2(cos(_2646), sin(_2646)) * sqrt((_2640 + 0.5) * 0.0625)) * _2559), float2(0.5), _2494 - float2(0.5)) / _2621);
                                    float _2579 = _2577.y;
                                    _2577.y = mix(_2579, 1.0 - _2579, draw.options.z);
                                    if ((_2554 - _2073) > dot(shadowImage.sample(shadowImageSmplr, _2577).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _2456 = 1.0;
                                    }
                                    else
                                    {
                                        _2456 = 0.0;
                                    }
                                    _2454++;
                                    _2458 += _2456;
                                    continue;
                                }
                                _2452 = 1.0 - (draw.cascadeShadow.data[13].z * (_2458 * 0.0625));
                                break;
                            } while(false);
                            _1842 = mix(_2249, _2452, _2052);
                            break;
                        }
                    }
                    _1842 = _2249;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = draw.shadow.w == 3.0;
                }
                if (!_1843)
                {
                    _1842 = 1.0;
                    break;
                }
                float _2095 = 1.0 - _1858;
                float _2104 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2095));
                float4 _2108 = draw.shadowView * float4(in.input_worldPosition + (_20 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2095))), 1.0);
                float _2110 = _2108.w;
                float3 _2112 = _2108.xyz / float3(_2110);
                if (_2110 <= 0.0)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = any(abs(_2112.xy) > float2(0.99500000476837158203125));
                }
                if (_1843)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = _2112.z < 0.0;
                }
                if (_1843)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = _2112.z > 1.0;
                }
                if (_1843)
                {
                    _1842 = 1.0;
                    break;
                }
                float2 _2659 = (_2112.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _2654 = float2(_2659.x, 1.0 - _2659.y);
                }
                else
                {
                    _2654 = _2659;
                }
                uint2 _2678 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _2140 = float2(1.0) / float2(float(_2678.x), float(_2678.y));
                _1844 = 0;
                _1846 = 0.0;
                _1845 = 0;
                for (;;)
                {
                    if (!(_1844 < 8))
                    {
                        break;
                    }
                    float _2688 = float(_1844);
                    float _2694 = (_2688 * 2.3999631404876708984375) + _1860;
                    float4 _2156 = shadowImage.sample(shadowImageSmplr, fast::clamp(_2654 + (((float2(cos(_2694), sin(_2694)) * sqrt((_2688 + 0.5) * 0.125)) * 6.5) * _2140), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)));
                    float _2701 = dot(_2156.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_2701 < (_2112.z - _2104))
                    {
                        _1846 += _2701;
                        _1845++;
                    }
                    _1844++;
                    continue;
                }
                if (_1845 == 0)
                {
                    _1842 = 1.0;
                    break;
                }
                float _2179 = _2112.z;
                float _2188 = fast::clamp(1.25 + (precise::max(_2179 - (_1846 / float(_1845)), 0.0) * 140.0), 1.25, 8.5);
                _1844 = 0;
                _1847 = 0.0;
                for (;;)
                {
                    if (!(_1844 < 16))
                    {
                        break;
                    }
                    float _2704 = float(_1844);
                    float _2710 = (_2704 * 2.3999631404876708984375) + _1860;
                    if ((_2179 - _2104) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_2654 + (((float2(cos(_2710), sin(_2710)) * sqrt((_2704 + 0.5) * 0.0625)) * _2188) * _2140), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375))).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _1846 = 1.0;
                    }
                    else
                    {
                        _1846 = 0.0;
                    }
                    _1844++;
                    _1847 += _1846;
                    continue;
                }
                _1842 = 1.0 - (draw.shadow.y * (_1847 * 0.0625));
                break;
            } while(false);
            push = _1842;
            shadowed = true;
        }
        else
        {
            push = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (precise::max((dot(_20, L) + 0.3499999940395355224609375) * 0.740740716457366943359375, 0.0) + (powr(fast::clamp(dot(_430, -L), 0.0, 1.0), 2.5) * parameters.translucency))) * push);
        continue;
    }
    float3 _2730 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _2734 = length(_2730);
    float _2742 = (draw.environment.data[1].w * _2734) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _2745 = _2730 / float3(precise::max(_2734, 9.9999999747524270787835121154785e-07));
    _2780 = false;
    float3 _2781;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _2780 = true;
            _2781 = draw.environment.data[1].xyz;
            break;
        }
        int _2782 = 0;
        float3 _2783;
        for (;;)
        {
            bool _2800_ladder_break = false;
            do
            {
                if (!(_2782 < int(draw.environment.data[0].w)))
                {
                    _2800_ladder_break = true;
                    break;
                }
                int _2811 = 2 * _2782;
                int _2812 = 4 + _2811;
                if (draw.environment.data[_2812].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _2783 = draw.environment.data[22].xyz;
                }
                else
                {
                    _2783 = draw.environment.data[_2812].xyz;
                }
                float _2835 = draw.environment.data[3].z * draw.environment.data[3].z;
                _2780 = true;
                _2781 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _2811].xyz * draw.environment.data[3].y) * ((1.0 - _2835) / powr(precise::max((1.0 + _2835) - ((2.0 * draw.environment.data[3].z) * dot(_2745, fast::normalize(_2783))), 9.9999997473787516355514526367188e-05), 1.5)));
                _2800_ladder_break = true;
                break;
            } while(false);
            if (_2800_ladder_break)
            {
                break;
            }
            _2782++;
            continue;
        }
        if (_2780)
        {
            break;
        }
        _2780 = true;
        _2781 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _2771 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_foliageWindFragment = float4(mix(mix(lit, _2781, float3(1.0 - exp((-_2742) * _2742))), draw.environment.data[20].xyz, float3(1.0 - exp((-_2771) * _2771))) * alpha, alpha);
    return out;
}

