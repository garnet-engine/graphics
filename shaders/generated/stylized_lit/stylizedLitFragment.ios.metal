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

struct StylizedLitParameters_std140
{
    float waterY;
    int wetLine;
    float specularStrength;
    float worldVariation;
};

struct stylizedLitFragment_out
{
    float4 entryPointParam_stylizedLitFragment [[color(0)]];
};

struct stylizedLitFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
};

fragment stylizedLitFragment_out stylizedLitFragment(stylizedLitFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant StylizedLitParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], bool gl_FrontFacing [[front_facing]], float4 gl_FragCoord [[position]])
{
    bool _3465 = false;
    stylizedLitFragment_out out = {};
    float3 _2181 = float3(in.input_texcoord, 1.0);
    float _2185 = dot(draw.uvU.xyz, _2181);
    float _2189 = dot(draw.uvV.xyz, _2181);
    float2 _2178;
    if (draw.options.y > 0.0)
    {
        _2178 = float2(_2185, 1.0 - _2189);
    }
    else
    {
        _2178 = float2(_2185, _2189);
    }
    float3 _2203 = dfdx(in.input_worldPosition);
    float3 _2210 = dfdy(in.input_worldPosition);
    float3 _2207 = -_2210;
    float2 _2213 = dfdx(_2178);
    float2 _2220 = dfdy(_2178);
    float2 _2217 = -_2220;
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float3 geomN;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        geomN = fast::normalize(in.input_worldNormal);
    }
    else
    {
        geomN = fast::normalize(cross(_2203, _2207));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _301 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    bool hasNormal_1 = abs(draw.mapFlags.y) > 0.5;
    float nScale;
    if (draw.physical.x > 0.5)
    {
        nScale = draw.physical.w;
    }
    else
    {
        nScale = 1.0;
    }
    float pomScale;
    if (draw.physical.x > 0.5)
    {
        pomScale = fast::clamp(draw.emission.w, 0.0, 2.0);
    }
    else
    {
        pomScale = 0.699999988079071044921875;
    }
    float3 N;
    float3 T;
    float3 B;
    float mapDepth;
    float curLayer;
    int i;
    float2 curUV;
    bool hasNormal;
    if (hasNormal_1)
    {
        float3 _338 = cross(_2207, geomN);
        float3 _340 = cross(geomN, _2203);
        float3 T_1 = (_338 * _2213.x) + (_340 * _2217.x);
        float3 B_1 = (_338 * _2213.y) + (_340 * _2217.y);
        float _353 = precise::max(dot(T_1, T_1), dot(B_1, B_1));
        if (_353 > 1.0000000133514319600180897396058e-10)
        {
            float _357 = rsqrt(_353);
            float3 T_2 = T_1 * _357;
            float3 B_2 = B_1 * _357;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                float2 deltaUV = ((float2(dot(T_2, _301), dot(B_2, _301)) / float2(precise::max(abs(dot(geomN, _301)), 0.449999988079071044921875))) * pomDepth) * float2(0.16666667163372039794921875);
                float2 _2238;
                if (draw.mapFlags.y < 0.0)
                {
                    _2238 = float2(_2178.x, 1.0 - _2178.y);
                }
                else
                {
                    _2238 = _2178;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2238, gradient2d(_2213, _2217)).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2178;
                float2 _2250;
                for (;;)
                {
                    if (!(i < 6))
                    {
                        break;
                    }
                    if (curLayer >= mapDepth)
                    {
                        break;
                    }
                    float2 curUV_1 = curUV - deltaUV;
                    if (draw.mapFlags.y < 0.0)
                    {
                        _2250 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2250 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2250, gradient2d(_2213, _2217)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2262;
                if (draw.mapFlags.y < 0.0)
                {
                    _2262 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2262 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _2262, gradient2d(_2213, _2217)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2178;
            }
            float2 _2274;
            if (draw.mapFlags.y < 0.0)
            {
                _2274 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2274 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _2274, gradient2d(_2213, _2217));
            float curH = _sampled.w;
            float2 _483 = ((_sampled.xy * 2.0) - float2(1.0)) * (nScale * 1.5499999523162841796875);
            hasNormal = hasNormal_1;
            N = fast::normalize(((T_2 * _483.x) + (B_2 * _483.y)) + (geomN * precise::max((_sampled.z * 2.0) - 1.0, 0.25)));
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2178;
            hasNormal = false;
            N = geomN;
            mapDepth = 1.0;
            curLayer = 0.5;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2178;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2213, _2217));
    bool isFoliageCard;
    if (draw.attributes.z > 0.0)
    {
        isFoliageCard = texel.w > 0.0;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        float4 _553 = texel;
        float3 _558 = _553.xyz / float3(_553.w);
        float4 _3560 = _553;
        _3560.x = _558.x;
        _3560.y = _558.y;
        _3560.z = _558.z;
        texel = _3560;
    }
    float alpha = (draw.tint.w * texel.w) * in.input_vertexColor.w;
    if (draw.material.x == 1.0)
    {
        isFoliageCard = alpha < draw.material.y;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        discard_fragment();
    }
    float3 albedo_1 = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        float2 _618 = (in.input_worldPosition.xz * 0.0900000035762786865234375) + float2(in.input_worldPosition.y * 0.14000000059604644775390625, 3.099999904632568359375);
        float2 _2288 = floor(_618);
        float2 _2289 = fract(_618);
        float2 _2294 = (_2289 * _2289) * (float2(3.0) - (_2289 * 2.0));
        float2 _2310 = fract(_2288 * float2(123.339996337890625, 456.209991455078125));
        float2 _2315 = _2310 + float2(dot(_2310, _2310 + float2(45.31999969482421875)));
        float2 _2323 = fract((_2288 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2328 = _2323 + float2(dot(_2323, _2323 + float2(45.31999969482421875)));
        float2 _2336 = fract((_2288 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2341 = _2336 + float2(dot(_2336, _2336 + float2(45.31999969482421875)));
        float2 _2349 = fract((_2288 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2354 = _2349 + float2(dot(_2349, _2349 + float2(45.31999969482421875)));
        float _2302 = _2294.x;
        float2 _674 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _2361 = floor(_674);
        float2 _2362 = fract(_674);
        float2 _2367 = (_2362 * _2362) * (float2(3.0) - (_2362 * 2.0));
        float2 _2383 = fract(_2361 * float2(123.339996337890625, 456.209991455078125));
        float2 _2388 = _2383 + float2(dot(_2383, _2383 + float2(45.31999969482421875)));
        float2 _2396 = fract((_2361 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2401 = _2396 + float2(dot(_2396, _2396 + float2(45.31999969482421875)));
        float2 _2409 = fract((_2361 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2414 = _2409 + float2(dot(_2409, _2409 + float2(45.31999969482421875)));
        float2 _2422 = fract((_2361 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2427 = _2422 + float2(dot(_2422, _2422 + float2(45.31999969482421875)));
        float _2375 = _2367.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2315.x * _2315.y), fract(_2328.x * _2328.y), _2302), mix(fract(_2341.x * _2341.y), fract(_2354.x * _2354.y), _2302), _2294.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2388.x * _2388.y), fract(_2401.x * _2401.y), _2375), mix(fract(_2414.x * _2414.y), fract(_2427.x * _2427.y), _2375), _2367.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float rough;
    if (draw.physical.x > 0.5)
    {
        rough = draw.physical.z;
    }
    else
    {
        rough = 0.7200000286102294921875;
    }
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.36000001430511474609375, in.input_worldPosition.y - parameters.waterY);
        rough = mix(rough, 0.14000000059604644775390625, wet);
        albedo *= mix(1.0, 0.62000000476837158203125, wet);
    }
    if (draw.material.x == 1.0)
    {
        isFoliageCard = !hasNormal;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        N = fast::normalize(mix(N, float3(0.0, 1.0, 0.0), float3(0.64999997615814208984375)));
    }
    int _2446 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _38;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _42;
    bool _43;
    float wrap;
    float3 _2447;
    float _2448;
    float _2515;
    bool _2516;
    int _2517;
    int _2518;
    float _2519;
    float _2520;
    float4x4 _2521;
    bool _2522;
    bool _2523;
    bool _2524;
    float _2525;
    float4x4 _2526;
    float _2922;
    bool _2923;
    float _3125;
    bool _3126;
    float2 _3327;
    float2 _3391;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2446)
        {
            break;
        }
        int _2451 = 2 * i;
        int _2452 = 4 + _2451;
        bool _2457 = draw.environment.data[_2452].w > 0.0;
        if (_2457)
        {
            _2447 = draw.environment.data[_2452].xyz - in.input_worldPosition;
        }
        else
        {
            _2447 = draw.environment.data[_2452].xyz;
        }
        float _2466 = precise::max(length(_2447), 9.9999999747524270787835121154785e-07);
        float3 L = _2447 / float3(_2466);
        if (_2457)
        {
            _2448 = precise::max(1.0 - (_2466 / draw.environment.data[_2452].w), 0.0);
        }
        else
        {
            _2448 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2448 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2451].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _2451].xyz * _2448) * _2448;
        if (!shadowed)
        {
            _38 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _38 = false;
        }
        if (_38)
        {
            if (isFoliageCard)
            {
                _42 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _42 = geomN;
            }
            do
            {
                float _2531 = fast::clamp(dot(_42, L), 0.0, 1.0);
                float _2533 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = draw.shadow.w == 5.0;
                }
                if (_2516)
                {
                    int _2551 = int(draw.cascadeShadow.data[13].x);
                    if (_2551 < 2)
                    {
                        _2515 = 1.0;
                        break;
                    }
                    float4x4 _2912 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _2916 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _2920 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2582 = 1.0 - _2531;
                    float3 _2586 = in.input_worldPosition + (_42 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2582)));
                    _2517 = 0;
                    for (;;)
                    {
                        if (!(_2517 < 3))
                        {
                            _2518 = -1;
                            _2519 = 0.0;
                            break;
                        }
                        if (_2517 >= _2551)
                        {
                            _2518 = -1;
                            _2519 = 0.0;
                            break;
                        }
                        if (_2517 == 0)
                        {
                            _2521 = _2912;
                        }
                        else
                        {
                            if (_2517 == 1)
                            {
                                _2521 = _2916;
                            }
                            else
                            {
                                _2521 = _2920;
                            }
                        }
                        float4 _2611 = float4(_2586, 1.0) * _2521;
                        float _2613 = _2611.w;
                        float3 _2615 = _2611.xyz / float3(_2613);
                        if (_2613 > 0.0)
                        {
                            _2516 = abs(_2615.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2516 = false;
                        }
                        if (_2516)
                        {
                            _2522 = abs(_2615.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2522 = false;
                        }
                        if (_2522)
                        {
                            _2523 = _2615.z >= 0.0;
                        }
                        else
                        {
                            _2523 = false;
                        }
                        if (_2523)
                        {
                            _2524 = _2615.z <= 1.0;
                        }
                        else
                        {
                            _2524 = false;
                        }
                        if (_2524)
                        {
                            _2518 = _2517;
                            _2519 = precise::max(abs(_2615.x), abs(_2615.y));
                            break;
                        }
                        _2517++;
                        continue;
                    }
                    if (_2518 < 0)
                    {
                        _2515 = 1.0;
                        break;
                    }
                    float _2665 = draw.cascadeShadow.data[14].z / float(_2551);
                    float _2670 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2582));
                    bool _2674 = _2518 == 0;
                    if (_2674)
                    {
                        _2520 = 1.0;
                    }
                    else
                    {
                        if (_2518 == 1)
                        {
                            _2520 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2520 = 3.0;
                        }
                    }
                    float _2684 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2582);
                    if (_2674)
                    {
                        _2521 = _2912;
                    }
                    else
                    {
                        if (_2518 == 1)
                        {
                            _2521 = _2916;
                        }
                        else
                        {
                            _2521 = _2920;
                        }
                    }
                    float4 _2704 = float4(draw.cascadeShadow.data[14].x + (float(_2518) * _2665), draw.cascadeShadow.data[14].y, _2665, draw.cascadeShadow.data[14].w);
                    float _2706 = _2670 * _2520;
                    do
                    {
                        float4 _2934 = float4(in.input_worldPosition + (_42 * (_2684 * _2520)), 1.0) * _2521;
                        float _2936 = _2934.w;
                        float3 _2938 = _2934.xyz / float3(_2936);
                        if (_2936 <= 0.0)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            _2923 = any(abs(_2938.xy) > float2(0.99500000476837158203125));
                        }
                        if (_2923)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            _2923 = _2938.z < 0.0;
                        }
                        if (_2923)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            _2923 = _2938.z > 1.0;
                        }
                        if (_2923)
                        {
                            _2922 = 1.0;
                            break;
                        }
                        uint2 _3084 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3091 = float2(float(_3084.x), float(_3084.y));
                        float2 _2964 = _2704.zw * _3091;
                        float2 _2969 = ((_2938.xy * float2(0.5, -0.5)) + float2(0.5)) * _2964;
                        int _2924 = 0;
                        float _2926 = 0.0;
                        int _2925 = 0;
                        for (;;)
                        {
                            if (!(_2924 < 8))
                            {
                                break;
                            }
                            float _3094 = float(_2924);
                            float _3100 = (_3094 * 2.3999631404876708984375) + _2533;
                            float2 _2990 = _2704.xy + (fast::clamp(_2969 + ((float2(cos(_3100), sin(_3100)) * sqrt((_3094 + 0.5) * 0.125)) * 5.5), float2(0.5), _2964 - float2(0.5)) / _3091);
                            float _2992 = _2990.y;
                            _2990.y = mix(_2992, 1.0 - _2992, draw.options.z);
                            float4 _2997 = shadowImage.sample(shadowImageSmplr, _2990);
                            float _3107 = dot(_2997.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3107 < (_2938.z - _2706))
                            {
                                _2926 += _3107;
                                _2925++;
                            }
                            _2924++;
                            continue;
                        }
                        if (_2925 == 0)
                        {
                            _2922 = 1.0;
                            break;
                        }
                        float _3024 = _2938.z;
                        float _3029 = fast::clamp(1.14999997615814208984375 + (precise::max(_3024 - (_2926 / float(_2925)), 0.0) * (130.0 / _2520)), 1.14999997615814208984375, 7.5);
                        _2924 = 0;
                        float _2928 = 0.0;
                        for (;;)
                        {
                            if (!(_2924 < 16))
                            {
                                break;
                            }
                            float _3110 = float(_2924);
                            float _3116 = (_3110 * 2.3999631404876708984375) + _2533;
                            float2 _3047 = _2704.xy + (fast::clamp(_2969 + ((float2(cos(_3116), sin(_3116)) * sqrt((_3110 + 0.5) * 0.0625)) * _3029), float2(0.5), _2964 - float2(0.5)) / _3091);
                            float _3049 = _3047.y;
                            _3047.y = mix(_3049, 1.0 - _3049, draw.options.z);
                            if ((_3024 - _2706) > dot(shadowImage.sample(shadowImageSmplr, _3047).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2926 = 1.0;
                            }
                            else
                            {
                                _2926 = 0.0;
                            }
                            _2924++;
                            _2928 += _2926;
                            continue;
                        }
                        _2922 = 1.0 - (draw.cascadeShadow.data[13].z * (_2928 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2516 = (_2518 + 1) < _2551;
                    }
                    else
                    {
                        _2516 = false;
                    }
                    if (_2516)
                    {
                        float _2725 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2519);
                        if (_2725 > 0.0)
                        {
                            int _2729 = _2518 + 1;
                            bool _2730 = _2729 == 1;
                            if (_2730)
                            {
                                _2525 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2525 = 3.0;
                            }
                            if (_2730)
                            {
                                _2526 = _2916;
                            }
                            else
                            {
                                _2526 = _2920;
                            }
                            float4 _2744 = float4(draw.cascadeShadow.data[14].x + (float(_2729) * _2665), draw.cascadeShadow.data[14].y, _2665, draw.cascadeShadow.data[14].w);
                            float _2746 = _2670 * _2525;
                            do
                            {
                                float4 _3137 = float4(in.input_worldPosition + (_42 * (_2684 * _2525)), 1.0) * _2526;
                                float _3139 = _3137.w;
                                float3 _3141 = _3137.xyz / float3(_3139);
                                if (_3139 <= 0.0)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    _3126 = any(abs(_3141.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3126)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    _3126 = _3141.z < 0.0;
                                }
                                if (_3126)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    _3126 = _3141.z > 1.0;
                                }
                                if (_3126)
                                {
                                    _3125 = 1.0;
                                    break;
                                }
                                uint2 _3287 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _3294 = float2(float(_3287.x), float(_3287.y));
                                float2 _3167 = _2744.zw * _3294;
                                float2 _3172 = ((_3141.xy * float2(0.5, -0.5)) + float2(0.5)) * _3167;
                                int _3127 = 0;
                                float _3129 = 0.0;
                                int _3128 = 0;
                                for (;;)
                                {
                                    if (!(_3127 < 8))
                                    {
                                        break;
                                    }
                                    float _3297 = float(_3127);
                                    float _3303 = (_3297 * 2.3999631404876708984375) + _2533;
                                    float2 _3193 = _2744.xy + (fast::clamp(_3172 + ((float2(cos(_3303), sin(_3303)) * sqrt((_3297 + 0.5) * 0.125)) * 5.5), float2(0.5), _3167 - float2(0.5)) / _3294);
                                    float _3195 = _3193.y;
                                    _3193.y = mix(_3195, 1.0 - _3195, draw.options.z);
                                    float4 _3200 = shadowImage.sample(shadowImageSmplr, _3193);
                                    float _3310 = dot(_3200.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3310 < (_3141.z - _2746))
                                    {
                                        _3129 += _3310;
                                        _3128++;
                                    }
                                    _3127++;
                                    continue;
                                }
                                if (_3128 == 0)
                                {
                                    _3125 = 1.0;
                                    break;
                                }
                                float _3227 = _3141.z;
                                float _3232 = fast::clamp(1.14999997615814208984375 + (precise::max(_3227 - (_3129 / float(_3128)), 0.0) * (130.0 / _2525)), 1.14999997615814208984375, 7.5);
                                _3127 = 0;
                                float _3131 = 0.0;
                                for (;;)
                                {
                                    if (!(_3127 < 16))
                                    {
                                        break;
                                    }
                                    float _3313 = float(_3127);
                                    float _3319 = (_3313 * 2.3999631404876708984375) + _2533;
                                    float2 _3250 = _2744.xy + (fast::clamp(_3172 + ((float2(cos(_3319), sin(_3319)) * sqrt((_3313 + 0.5) * 0.0625)) * _3232), float2(0.5), _3167 - float2(0.5)) / _3294);
                                    float _3252 = _3250.y;
                                    _3250.y = mix(_3252, 1.0 - _3252, draw.options.z);
                                    if ((_3227 - _2746) > dot(shadowImage.sample(shadowImageSmplr, _3250).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3129 = 1.0;
                                    }
                                    else
                                    {
                                        _3129 = 0.0;
                                    }
                                    _3127++;
                                    _3131 += _3129;
                                    continue;
                                }
                                _3125 = 1.0 - (draw.cascadeShadow.data[13].z * (_3131 * 0.0625));
                                break;
                            } while(false);
                            _2515 = mix(_2922, _3125, _2725);
                            break;
                        }
                    }
                    _2515 = _2922;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = draw.shadow.w == 3.0;
                }
                if (!_2516)
                {
                    _2515 = 1.0;
                    break;
                }
                float _2768 = 1.0 - _2531;
                float _2777 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2768));
                float4 _2781 = draw.shadowView * float4(in.input_worldPosition + (_42 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2768))), 1.0);
                float _2783 = _2781.w;
                float3 _2785 = _2781.xyz / float3(_2783);
                if (_2783 <= 0.0)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = any(abs(_2785.xy) > float2(0.99500000476837158203125));
                }
                if (_2516)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = _2785.z < 0.0;
                }
                if (_2516)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = _2785.z > 1.0;
                }
                if (_2516)
                {
                    _2515 = 1.0;
                    break;
                }
                float2 _3332 = (_2785.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3327 = float2(_3332.x, 1.0 - _3332.y);
                }
                else
                {
                    _3327 = _3332;
                }
                uint2 _3351 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _2813 = float2(1.0) / float2(float(_3351.x), float(_3351.y));
                _2517 = 0;
                _2519 = 0.0;
                _2518 = 0;
                for (;;)
                {
                    if (!(_2517 < 8))
                    {
                        break;
                    }
                    float _3361 = float(_2517);
                    float _3367 = (_3361 * 2.3999631404876708984375) + _2533;
                    float4 _2829 = shadowImage.sample(shadowImageSmplr, fast::clamp(_3327 + (((float2(cos(_3367), sin(_3367)) * sqrt((_3361 + 0.5) * 0.125)) * 6.5) * _2813), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)));
                    float _3374 = dot(_2829.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3374 < (_2785.z - _2777))
                    {
                        _2519 += _3374;
                        _2518++;
                    }
                    _2517++;
                    continue;
                }
                if (_2518 == 0)
                {
                    _2515 = 1.0;
                    break;
                }
                float _2852 = _2785.z;
                float _2861 = fast::clamp(1.25 + (precise::max(_2852 - (_2519 / float(_2518)), 0.0) * 140.0), 1.25, 8.5);
                _2517 = 0;
                _2520 = 0.0;
                for (;;)
                {
                    if (!(_2517 < 16))
                    {
                        break;
                    }
                    float _3377 = float(_2517);
                    float _3383 = (_3377 * 2.3999631404876708984375) + _2533;
                    if ((_2852 - _2777) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3327 + (((float2(cos(_3383), sin(_3383)) * sqrt((_3377 + 0.5) * 0.0625)) * _2861) * _2813), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375))).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2519 = 1.0;
                    }
                    else
                    {
                        _2519 = 0.0;
                    }
                    _2517++;
                    _2520 += _2519;
                    continue;
                }
                _2515 = 1.0 - (draw.shadow.y * (_2520 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _43 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _43 = false;
            }
            if (_43)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _3391 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _3391 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _3391, gradient2d(_2213, _2217)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
            }
            else
            {
                microShadow = 1.0;
            }
            if (isFoliageCard)
            {
                ndlSun = precise::max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
            }
            else
            {
                ndlSun = precise::max(dot(N, L), 0.0);
            }
            float _1869 = ndlSun;
            float _1871 = microShadow;
            microShadow = _2515;
            ndlSun = _1871;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_1869 * _2515) * _1871, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1888 = precise::max(dot(N, L), 0.0);
        if (isFoliageCard)
        {
            wrap = precise::max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
        }
        else
        {
            wrap = precise::max((dot(N, L) + 0.100000001490116119384765625) * 0.90909087657928466796875, 0.0);
        }
        if (isFoliageCard)
        {
            nScale = wrap;
        }
        else
        {
            nScale = (_1888 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((powr(precise::max(dot(N, fast::normalize(L + _301)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _1888));
        continue;
    }
    float3 _3415 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _3419 = length(_3415);
    float _3427 = (draw.environment.data[1].w * _3419) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _3430 = _3415 / float3(precise::max(_3419, 9.9999999747524270787835121154785e-07));
    _3465 = false;
    float3 _3466;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3465 = true;
            _3466 = draw.environment.data[1].xyz;
            break;
        }
        int _3467 = 0;
        float3 _3468;
        for (;;)
        {
            bool _3485_ladder_break = false;
            do
            {
                if (!(_3467 < int(draw.environment.data[0].w)))
                {
                    _3485_ladder_break = true;
                    break;
                }
                int _3496 = 2 * _3467;
                int _3497 = 4 + _3496;
                if (draw.environment.data[_3497].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3468 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3468 = draw.environment.data[_3497].xyz;
                }
                float _3520 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3465 = true;
                _3466 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3496].xyz * draw.environment.data[3].y) * ((1.0 - _3520) / powr(precise::max((1.0 + _3520) - ((2.0 * draw.environment.data[3].z) * dot(_3430, fast::normalize(_3468))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3485_ladder_break = true;
                break;
            } while(false);
            if (_3485_ladder_break)
            {
                break;
            }
            _3467++;
            continue;
        }
        if (_3465)
        {
            break;
        }
        _3465 = true;
        _3466 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3456 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((draw.environment.data[0].xyz * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, draw.environment.data[0].xyz * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _3466, float3(1.0 - exp((-_3427) * _3427))), draw.environment.data[20].xyz, float3(1.0 - exp((-_3456) * _3456))) * alpha, alpha);
    return out;
}

