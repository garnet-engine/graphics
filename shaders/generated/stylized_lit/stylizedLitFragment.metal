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
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment stylizedLitFragment_out stylizedLitFragment(stylizedLitFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant StylizedLitParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> lightmapImage [[texture(10)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], sampler lightmapImageSmplr [[sampler(10)]], bool gl_FrontFacing [[front_facing]], float4 gl_FragCoord [[position]])
{
    bool _3653 = false;
    stylizedLitFragment_out out = {};
    float3 _2292 = float3(in.input_texcoord, 1.0);
    float _2296 = dot(draw.uvU.xyz, _2292);
    float _2300 = dot(draw.uvV.xyz, _2292);
    float2 _2289;
    if (draw.options.y > 0.0)
    {
        _2289 = float2(_2296, 1.0 - _2300);
    }
    else
    {
        _2289 = float2(_2296, _2300);
    }
    float3 _2314 = dfdx(in.input_worldPosition);
    float3 _2321 = dfdy(in.input_worldPosition);
    float3 _2318 = -_2321;
    float2 _2324 = dfdx(_2289);
    float2 _2331 = dfdy(_2289);
    float2 _2328 = -_2331;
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
        geomN = fast::normalize(cross(_2314, _2318));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _304 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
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
        float3 _341 = cross(_2318, geomN);
        float3 _343 = cross(geomN, _2314);
        float3 T_1 = (_341 * _2324.x) + (_343 * _2328.x);
        float3 B_1 = (_341 * _2324.y) + (_343 * _2328.y);
        float _356 = precise::max(dot(T_1, T_1), dot(B_1, B_1));
        if (_356 > 1.0000000133514319600180897396058e-10)
        {
            float _360 = rsqrt(_356);
            float3 T_2 = T_1 * _360;
            float3 B_2 = B_1 * _360;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                float2 deltaUV = ((float2(dot(T_2, _304), dot(B_2, _304)) / float2(precise::max(abs(dot(geomN, _304)), 0.449999988079071044921875))) * pomDepth) * float2(0.16666667163372039794921875);
                float2 _2349;
                if (draw.mapFlags.y < 0.0)
                {
                    _2349 = float2(_2289.x, 1.0 - _2289.y);
                }
                else
                {
                    _2349 = _2289;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2349, gradient2d(_2324, _2328)).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2289;
                float2 _2361;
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
                        _2361 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2361 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2361, gradient2d(_2324, _2328)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2373;
                if (draw.mapFlags.y < 0.0)
                {
                    _2373 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2373 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _2373, gradient2d(_2324, _2328)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2289;
            }
            float2 _2385;
            if (draw.mapFlags.y < 0.0)
            {
                _2385 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2385 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _2385, gradient2d(_2324, _2328));
            float curH = _sampled.w;
            float2 _486 = ((_sampled.xy * 2.0) - float2(1.0)) * (nScale * 1.5499999523162841796875);
            hasNormal = hasNormal_1;
            N = fast::normalize(((T_2 * _486.x) + (B_2 * _486.y)) + (geomN * precise::max((_sampled.z * 2.0) - 1.0, 0.25)));
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2289;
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
        curUV = _2289;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2324, _2328));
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
        float4 _556 = texel;
        float3 _561 = _556.xyz / float3(_556.w);
        float4 _3758 = _556;
        _3758.x = _561.x;
        _3758.y = _561.y;
        _3758.z = _561.z;
        texel = _3758;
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
        float2 _621 = (in.input_worldPosition.xz * 0.0900000035762786865234375) + float2(in.input_worldPosition.y * 0.14000000059604644775390625, 3.099999904632568359375);
        float2 _2399 = floor(_621);
        float2 _2400 = fract(_621);
        float2 _2405 = (_2400 * _2400) * (float2(3.0) - (_2400 * 2.0));
        float2 _2421 = fract(_2399 * float2(123.339996337890625, 456.209991455078125));
        float2 _2426 = _2421 + float2(dot(_2421, _2421 + float2(45.31999969482421875)));
        float2 _2434 = fract((_2399 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2439 = _2434 + float2(dot(_2434, _2434 + float2(45.31999969482421875)));
        float2 _2447 = fract((_2399 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2452 = _2447 + float2(dot(_2447, _2447 + float2(45.31999969482421875)));
        float2 _2460 = fract((_2399 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2465 = _2460 + float2(dot(_2460, _2460 + float2(45.31999969482421875)));
        float _2413 = _2405.x;
        float2 _677 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _2472 = floor(_677);
        float2 _2473 = fract(_677);
        float2 _2478 = (_2473 * _2473) * (float2(3.0) - (_2473 * 2.0));
        float2 _2494 = fract(_2472 * float2(123.339996337890625, 456.209991455078125));
        float2 _2499 = _2494 + float2(dot(_2494, _2494 + float2(45.31999969482421875)));
        float2 _2507 = fract((_2472 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2512 = _2507 + float2(dot(_2507, _2507 + float2(45.31999969482421875)));
        float2 _2520 = fract((_2472 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2525 = _2520 + float2(dot(_2520, _2520 + float2(45.31999969482421875)));
        float2 _2533 = fract((_2472 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2538 = _2533 + float2(dot(_2533, _2533 + float2(45.31999969482421875)));
        float _2486 = _2478.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2426.x * _2426.y), fract(_2439.x * _2439.y), _2413), mix(fract(_2452.x * _2452.y), fract(_2465.x * _2465.y), _2413), _2405.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2499.x * _2499.y), fract(_2512.x * _2512.y), _2486), mix(fract(_2525.x * _2525.y), fract(_2538.x * _2538.y), _2486), _2478.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
    float2 _3738 = in.input_texcoord;
    float2 _3739 = in.input_texcoord1;
    float2 _3740 = in.input_texcoord2;
    float2 _3741 = in.input_texcoord3;
    float3 _2543;
    if (draw.lightmap.x != 0.0)
    {
        float _2590 = abs(draw.lightmap.x) - 1.0;
        float2 _2592;
        do
        {
            if (_2590 > 2.5)
            {
                _2592 = _3741;
                break;
            }
            if (_2590 > 1.5)
            {
                _2592 = _3740;
                break;
            }
            if (_2590 > 0.5)
            {
                _2592 = _3739;
                break;
            }
            _2592 = _3738;
            break;
        } while(false);
        float2 _2576 = (_2592 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
        float2 _2615;
        if (draw.lightmap.x < 0.0)
        {
            _2615 = float2(_2576.x, 1.0 - _2576.y);
        }
        else
        {
            _2615 = _2576;
        }
        _2543 = lightmapImage.sample(lightmapImageSmplr, _2615).xyz * draw.lightmap.y;
    }
    else
    {
        _2543 = draw.environment.data[0].xyz;
    }
    int _2634 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _41;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _45;
    bool _46;
    float wrap;
    float3 _2635;
    float _2636;
    float _2703;
    bool _2704;
    int _2705;
    int _2706;
    float _2707;
    float _2708;
    float4x4 _2709;
    bool _2710;
    bool _2711;
    bool _2712;
    float _2713;
    float4x4 _2714;
    float _3110;
    bool _3111;
    float _3313;
    bool _3314;
    float2 _3515;
    float2 _3579;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2634)
        {
            break;
        }
        int _2639 = 2 * i;
        int _2640 = 4 + _2639;
        bool _2645 = draw.environment.data[_2640].w > 0.0;
        if (_2645)
        {
            _2635 = draw.environment.data[_2640].xyz - in.input_worldPosition;
        }
        else
        {
            _2635 = draw.environment.data[_2640].xyz;
        }
        float _2654 = precise::max(length(_2635), 9.9999999747524270787835121154785e-07);
        float3 L = _2635 / float3(_2654);
        if (_2645)
        {
            _2636 = precise::max(1.0 - (_2654 / draw.environment.data[_2640].w), 0.0);
        }
        else
        {
            _2636 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2636 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2639].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _2639].xyz * _2636) * _2636;
        if (!shadowed)
        {
            _41 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _41 = false;
        }
        if (_41)
        {
            if (isFoliageCard)
            {
                _45 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _45 = geomN;
            }
            do
            {
                float _2719 = fast::clamp(dot(_45, L), 0.0, 1.0);
                float _2721 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = draw.shadow.w == 5.0;
                }
                if (_2704)
                {
                    int _2739 = int(draw.cascadeShadow.data[13].x);
                    if (_2739 < 2)
                    {
                        _2703 = 1.0;
                        break;
                    }
                    float4x4 _3100 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3104 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3108 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2770 = 1.0 - _2719;
                    float3 _2774 = in.input_worldPosition + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2770)));
                    _2705 = 0;
                    for (;;)
                    {
                        if (!(_2705 < 3))
                        {
                            _2706 = -1;
                            _2707 = 0.0;
                            break;
                        }
                        if (_2705 >= _2739)
                        {
                            _2706 = -1;
                            _2707 = 0.0;
                            break;
                        }
                        if (_2705 == 0)
                        {
                            _2709 = _3100;
                        }
                        else
                        {
                            if (_2705 == 1)
                            {
                                _2709 = _3104;
                            }
                            else
                            {
                                _2709 = _3108;
                            }
                        }
                        float4 _2799 = float4(_2774, 1.0) * _2709;
                        float _2801 = _2799.w;
                        float3 _2803 = _2799.xyz / float3(_2801);
                        if (_2801 > 0.0)
                        {
                            _2704 = abs(_2803.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2704 = false;
                        }
                        if (_2704)
                        {
                            _2710 = abs(_2803.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2710 = false;
                        }
                        if (_2710)
                        {
                            _2711 = _2803.z >= 0.0;
                        }
                        else
                        {
                            _2711 = false;
                        }
                        if (_2711)
                        {
                            _2712 = _2803.z <= 1.0;
                        }
                        else
                        {
                            _2712 = false;
                        }
                        if (_2712)
                        {
                            _2706 = _2705;
                            _2707 = precise::max(abs(_2803.x), abs(_2803.y));
                            break;
                        }
                        _2705++;
                        continue;
                    }
                    if (_2706 < 0)
                    {
                        _2703 = 1.0;
                        break;
                    }
                    float _2853 = draw.cascadeShadow.data[14].z / float(_2739);
                    float _2858 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2770));
                    bool _2862 = _2706 == 0;
                    if (_2862)
                    {
                        _2708 = 1.0;
                    }
                    else
                    {
                        if (_2706 == 1)
                        {
                            _2708 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2708 = 3.0;
                        }
                    }
                    float _2872 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2770);
                    if (_2862)
                    {
                        _2709 = _3100;
                    }
                    else
                    {
                        if (_2706 == 1)
                        {
                            _2709 = _3104;
                        }
                        else
                        {
                            _2709 = _3108;
                        }
                    }
                    float4 _2892 = float4(draw.cascadeShadow.data[14].x + (float(_2706) * _2853), draw.cascadeShadow.data[14].y, _2853, draw.cascadeShadow.data[14].w);
                    float _2894 = _2858 * _2708;
                    do
                    {
                        float4 _3122 = float4(in.input_worldPosition + (_45 * (_2872 * _2708)), 1.0) * _2709;
                        float _3124 = _3122.w;
                        float3 _3126 = _3122.xyz / float3(_3124);
                        if (_3124 <= 0.0)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            _3111 = any(abs(_3126.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3111)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            _3111 = _3126.z < 0.0;
                        }
                        if (_3111)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            _3111 = _3126.z > 1.0;
                        }
                        if (_3111)
                        {
                            _3110 = 1.0;
                            break;
                        }
                        uint2 _3272 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3279 = float2(float(_3272.x), float(_3272.y));
                        float2 _3152 = _2892.zw * _3279;
                        float2 _3157 = ((_3126.xy * float2(0.5, -0.5)) + float2(0.5)) * _3152;
                        int _3112 = 0;
                        float _3114 = 0.0;
                        int _3113 = 0;
                        for (;;)
                        {
                            if (!(_3112 < 8))
                            {
                                break;
                            }
                            float _3282 = float(_3112);
                            float _3288 = (_3282 * 2.3999631404876708984375) + _2721;
                            float2 _3178 = _2892.xy + (fast::clamp(_3157 + ((float2(cos(_3288), sin(_3288)) * sqrt((_3282 + 0.5) * 0.125)) * 5.5), float2(0.5), _3152 - float2(0.5)) / _3279);
                            float _3180 = _3178.y;
                            _3178.y = mix(_3180, 1.0 - _3180, draw.options.z);
                            float _3295 = dot(shadowImage.sample(shadowImageSmplr, _3178, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3295 < (_3126.z - _2894))
                            {
                                _3114 += _3295;
                                _3113++;
                            }
                            _3112++;
                            continue;
                        }
                        if (_3113 == 0)
                        {
                            _3110 = 1.0;
                            break;
                        }
                        float _3212 = _3126.z;
                        float _3217 = fast::clamp(1.14999997615814208984375 + (precise::max(_3212 - (_3114 / float(_3113)), 0.0) * (130.0 / _2708)), 1.14999997615814208984375, 7.5);
                        _3112 = 0;
                        float _3116 = 0.0;
                        for (;;)
                        {
                            if (!(_3112 < 16))
                            {
                                break;
                            }
                            float _3298 = float(_3112);
                            float _3304 = (_3298 * 2.3999631404876708984375) + _2721;
                            float2 _3235 = _2892.xy + (fast::clamp(_3157 + ((float2(cos(_3304), sin(_3304)) * sqrt((_3298 + 0.5) * 0.0625)) * _3217), float2(0.5), _3152 - float2(0.5)) / _3279);
                            float _3237 = _3235.y;
                            _3235.y = mix(_3237, 1.0 - _3237, draw.options.z);
                            if ((_3212 - _2894) > dot(shadowImage.sample(shadowImageSmplr, _3235, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3114 = 1.0;
                            }
                            else
                            {
                                _3114 = 0.0;
                            }
                            _3112++;
                            _3116 += _3114;
                            continue;
                        }
                        _3110 = 1.0 - (draw.cascadeShadow.data[13].z * (_3116 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2704 = (_2706 + 1) < _2739;
                    }
                    else
                    {
                        _2704 = false;
                    }
                    if (_2704)
                    {
                        float _2913 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2707);
                        if (_2913 > 0.0)
                        {
                            int _2917 = _2706 + 1;
                            bool _2918 = _2917 == 1;
                            if (_2918)
                            {
                                _2713 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2713 = 3.0;
                            }
                            if (_2918)
                            {
                                _2714 = _3104;
                            }
                            else
                            {
                                _2714 = _3108;
                            }
                            float4 _2932 = float4(draw.cascadeShadow.data[14].x + (float(_2917) * _2853), draw.cascadeShadow.data[14].y, _2853, draw.cascadeShadow.data[14].w);
                            float _2934 = _2858 * _2713;
                            do
                            {
                                float4 _3325 = float4(in.input_worldPosition + (_45 * (_2872 * _2713)), 1.0) * _2714;
                                float _3327 = _3325.w;
                                float3 _3329 = _3325.xyz / float3(_3327);
                                if (_3327 <= 0.0)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    _3314 = any(abs(_3329.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3314)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    _3314 = _3329.z < 0.0;
                                }
                                if (_3314)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    _3314 = _3329.z > 1.0;
                                }
                                if (_3314)
                                {
                                    _3313 = 1.0;
                                    break;
                                }
                                uint2 _3475 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _3482 = float2(float(_3475.x), float(_3475.y));
                                float2 _3355 = _2932.zw * _3482;
                                float2 _3360 = ((_3329.xy * float2(0.5, -0.5)) + float2(0.5)) * _3355;
                                int _3315 = 0;
                                float _3317 = 0.0;
                                int _3316 = 0;
                                for (;;)
                                {
                                    if (!(_3315 < 8))
                                    {
                                        break;
                                    }
                                    float _3485 = float(_3315);
                                    float _3491 = (_3485 * 2.3999631404876708984375) + _2721;
                                    float2 _3381 = _2932.xy + (fast::clamp(_3360 + ((float2(cos(_3491), sin(_3491)) * sqrt((_3485 + 0.5) * 0.125)) * 5.5), float2(0.5), _3355 - float2(0.5)) / _3482);
                                    float _3383 = _3381.y;
                                    _3381.y = mix(_3383, 1.0 - _3383, draw.options.z);
                                    float _3498 = dot(shadowImage.sample(shadowImageSmplr, _3381, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3498 < (_3329.z - _2934))
                                    {
                                        _3317 += _3498;
                                        _3316++;
                                    }
                                    _3315++;
                                    continue;
                                }
                                if (_3316 == 0)
                                {
                                    _3313 = 1.0;
                                    break;
                                }
                                float _3415 = _3329.z;
                                float _3420 = fast::clamp(1.14999997615814208984375 + (precise::max(_3415 - (_3317 / float(_3316)), 0.0) * (130.0 / _2713)), 1.14999997615814208984375, 7.5);
                                _3315 = 0;
                                float _3319 = 0.0;
                                for (;;)
                                {
                                    if (!(_3315 < 16))
                                    {
                                        break;
                                    }
                                    float _3501 = float(_3315);
                                    float _3507 = (_3501 * 2.3999631404876708984375) + _2721;
                                    float2 _3438 = _2932.xy + (fast::clamp(_3360 + ((float2(cos(_3507), sin(_3507)) * sqrt((_3501 + 0.5) * 0.0625)) * _3420), float2(0.5), _3355 - float2(0.5)) / _3482);
                                    float _3440 = _3438.y;
                                    _3438.y = mix(_3440, 1.0 - _3440, draw.options.z);
                                    if ((_3415 - _2934) > dot(shadowImage.sample(shadowImageSmplr, _3438, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3317 = 1.0;
                                    }
                                    else
                                    {
                                        _3317 = 0.0;
                                    }
                                    _3315++;
                                    _3319 += _3317;
                                    continue;
                                }
                                _3313 = 1.0 - (draw.cascadeShadow.data[13].z * (_3319 * 0.0625));
                                break;
                            } while(false);
                            _2703 = mix(_3110, _3313, _2913);
                            break;
                        }
                    }
                    _2703 = _3110;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = draw.shadow.w == 3.0;
                }
                if (!_2704)
                {
                    _2703 = 1.0;
                    break;
                }
                float _2956 = 1.0 - _2719;
                float _2965 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2956));
                float4 _2969 = draw.shadowView * float4(in.input_worldPosition + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2956))), 1.0);
                float _2971 = _2969.w;
                float3 _2973 = _2969.xyz / float3(_2971);
                if (_2971 <= 0.0)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = any(abs(_2973.xy) > float2(0.99500000476837158203125));
                }
                if (_2704)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = _2973.z < 0.0;
                }
                if (_2704)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = _2973.z > 1.0;
                }
                if (_2704)
                {
                    _2703 = 1.0;
                    break;
                }
                float2 _3520 = (_2973.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3515 = float2(_3520.x, 1.0 - _3520.y);
                }
                else
                {
                    _3515 = _3520;
                }
                uint2 _3539 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3001 = float2(1.0) / float2(float(_3539.x), float(_3539.y));
                _2705 = 0;
                _2707 = 0.0;
                _2706 = 0;
                for (;;)
                {
                    if (!(_2705 < 8))
                    {
                        break;
                    }
                    float _3549 = float(_2705);
                    float _3555 = (_3549 * 2.3999631404876708984375) + _2721;
                    float _3562 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3515 + (((float2(cos(_3555), sin(_3555)) * sqrt((_3549 + 0.5) * 0.125)) * 6.5) * _3001), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3562 < (_2973.z - _2965))
                    {
                        _2707 += _3562;
                        _2706++;
                    }
                    _2705++;
                    continue;
                }
                if (_2706 == 0)
                {
                    _2703 = 1.0;
                    break;
                }
                float _3040 = _2973.z;
                float _3049 = fast::clamp(1.25 + (precise::max(_3040 - (_2707 / float(_2706)), 0.0) * 140.0), 1.25, 8.5);
                _2705 = 0;
                _2708 = 0.0;
                for (;;)
                {
                    if (!(_2705 < 16))
                    {
                        break;
                    }
                    float _3565 = float(_2705);
                    float _3571 = (_3565 * 2.3999631404876708984375) + _2721;
                    if ((_3040 - _2965) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3515 + (((float2(cos(_3571), sin(_3571)) * sqrt((_3565 + 0.5) * 0.0625)) * _3049) * _3001), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2707 = 1.0;
                    }
                    else
                    {
                        _2707 = 0.0;
                    }
                    _2705++;
                    _2708 += _2707;
                    continue;
                }
                _2703 = 1.0 - (draw.shadow.y * (_2708 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _46 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _46 = false;
            }
            if (_46)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _3579 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _3579 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _3579, gradient2d(_2324, _2328)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _1976 = ndlSun;
            float _1978 = microShadow;
            microShadow = _2703;
            ndlSun = _1978;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_1976 * _2703) * _1978, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1995 = precise::max(dot(N, L), 0.0);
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
            nScale = (_1995 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((powr(precise::max(dot(N, fast::normalize(L + _304)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _1995));
        continue;
    }
    float3 _3603 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _3607 = length(_3603);
    float _3615 = (draw.environment.data[1].w * _3607) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _3618 = _3603 / float3(precise::max(_3607, 9.9999999747524270787835121154785e-07));
    _3653 = false;
    float3 _3654;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3653 = true;
            _3654 = draw.environment.data[1].xyz;
            break;
        }
        int _3655 = 0;
        float3 _3656;
        for (;;)
        {
            bool _3673_ladder_break = false;
            do
            {
                if (!(_3655 < int(draw.environment.data[0].w)))
                {
                    _3673_ladder_break = true;
                    break;
                }
                int _3684 = 2 * _3655;
                int _3685 = 4 + _3684;
                if (draw.environment.data[_3685].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3656 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3656 = draw.environment.data[_3685].xyz;
                }
                float _3708 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3653 = true;
                _3654 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3684].xyz * draw.environment.data[3].y) * ((1.0 - _3708) / powr(precise::max((1.0 + _3708) - ((2.0 * draw.environment.data[3].z) * dot(_3618, fast::normalize(_3656))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3673_ladder_break = true;
                break;
            } while(false);
            if (_3673_ladder_break)
            {
                break;
            }
            _3655++;
            continue;
        }
        if (_3653)
        {
            break;
        }
        _3653 = true;
        _3654 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3644 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2543 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2543 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _3654, float3(1.0 - exp((-_3615) * _3615))), draw.environment.data[20].xyz, float3(1.0 - exp((-_3644) * _3644))) * alpha, alpha);
    return out;
}

