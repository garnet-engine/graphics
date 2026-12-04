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

struct TerrainSplatParameters_std140
{
    float tileScale;
    float cliffSlope;
    float waterY;
    int wetLine;
};

struct terrainSplatFragment_out
{
    float4 entryPointParam_terrainSplatFragment [[color(0)]];
};

struct terrainSplatFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment terrainSplatFragment_out terrainSplatFragment(terrainSplatFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant TerrainSplatParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> lightmapImage [[texture(10)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler lightmapImageSmplr [[sampler(10)]], float4 gl_FragCoord [[position]])
{
    bool _4175 = false;
    terrainSplatFragment_out out = {};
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
        geomN = float3(0.0, 1.0, 0.0);
    }
    float4 s;
    if (abs(draw.mapFlags.z) > 0.5)
    {
        s = occlusionMap.sample(occlusionMapSmplr, in.input_texcoord);
    }
    else
    {
        s = float4(1.0, 0.0, 0.0, 1.0);
    }
    float _170 = smoothstep(parameters.cliffSlope, parameters.cliffSlope + 0.180000007152557373046875, 1.0 - fast::clamp(geomN.y, 0.0, 1.0));
    float _181 = precise::max(precise::max(0.0, 1.0 - ((s.x + s.y) + s.z)), _170);
    float _182 = 1.0 - _170;
    float _183 = s.x * _182;
    float _184 = s.y * _182;
    float _185 = s.z * _182;
    float4 w = float4(_183, _184, _185, _181) / float4(precise::max(((_183 + _184) + _185) + _181, 9.9999997473787516355514526367188e-05));
    float _196 = precise::max(parameters.tileScale, 0.0500000007450580596923828125);
    float2 _2020 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2055 = floor(_2020);
    float2 _2056 = fract(_2020);
    float2 _2061 = (_2056 * _2056) * (float2(3.0) - (_2056 * 2.0));
    float2 _2077 = fract(_2055 * float2(123.339996337890625, 456.209991455078125));
    float2 _2082 = _2077 + float2(dot(_2077, _2077 + float2(45.31999969482421875)));
    float2 _2090 = fract((_2055 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2095 = _2090 + float2(dot(_2090, _2090 + float2(45.31999969482421875)));
    float2 _2103 = fract((_2055 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2108 = _2103 + float2(dot(_2103, _2103 + float2(45.31999969482421875)));
    float2 _2116 = fract((_2055 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2121 = _2116 + float2(dot(_2116, _2116 + float2(45.31999969482421875)));
    float _2069 = _2061.x;
    float2 _2141 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2176 = floor(_2141);
    float2 _2177 = fract(_2141);
    float2 _2182 = (_2177 * _2177) * (float2(3.0) - (_2177 * 2.0));
    float2 _2198 = fract(_2176 * float2(123.339996337890625, 456.209991455078125));
    float2 _2203 = _2198 + float2(dot(_2198, _2198 + float2(45.31999969482421875)));
    float2 _2211 = fract((_2176 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2216 = _2211 + float2(dot(_2211, _2211 + float2(45.31999969482421875)));
    float2 _2224 = fract((_2176 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2229 = _2224 + float2(dot(_2224, _2224 + float2(45.31999969482421875)));
    float2 _2237 = fract((_2176 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2242 = _2237 + float2(dot(_2237, _2237 + float2(45.31999969482421875)));
    float _2190 = _2182.x;
    float2 _2262 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2297 = floor(_2262);
    float2 _2298 = fract(_2262);
    float2 _2303 = (_2298 * _2298) * (float2(3.0) - (_2298 * 2.0));
    float2 _2319 = fract(_2297 * float2(123.339996337890625, 456.209991455078125));
    float2 _2324 = _2319 + float2(dot(_2319, _2319 + float2(45.31999969482421875)));
    float2 _2332 = fract((_2297 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2337 = _2332 + float2(dot(_2332, _2332 + float2(45.31999969482421875)));
    float2 _2345 = fract((_2297 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2350 = _2345 + float2(dot(_2345, _2345 + float2(45.31999969482421875)));
    float2 _2358 = fract((_2297 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2363 = _2358 + float2(dot(_2358, _2358 + float2(45.31999969482421875)));
    float _2311 = _2303.x;
    float2 _2383 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2418 = floor(_2383);
    float2 _2419 = fract(_2383);
    float2 _2424 = (_2419 * _2419) * (float2(3.0) - (_2419 * 2.0));
    float2 _2440 = fract(_2418 * float2(123.339996337890625, 456.209991455078125));
    float2 _2445 = _2440 + float2(dot(_2440, _2440 + float2(45.31999969482421875)));
    float2 _2453 = fract((_2418 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2458 = _2453 + float2(dot(_2453, _2453 + float2(45.31999969482421875)));
    float2 _2466 = fract((_2418 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2471 = _2466 + float2(dot(_2466, _2466 + float2(45.31999969482421875)));
    float2 _2479 = fract((_2418 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2484 = _2479 + float2(dot(_2479, _2479 + float2(45.31999969482421875)));
    float _2432 = _2424.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((mix(base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, float3(mix(mix(fract(_2082.x * _2082.y), fract(_2095.x * _2095.y), _2069), mix(fract(_2108.x * _2108.y), fract(_2121.x * _2121.y), _2069), _2061.y) * 0.449999988079071044921875)) * _314) + (mix(base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2203.x * _2203.y), fract(_2216.x * _2216.y), _2190), mix(fract(_2229.x * _2229.y), fract(_2242.x * _2242.y), _2190), _2182.y) * 0.449999988079071044921875)) * _316)) + (mix(base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2324.x * _2324.y), fract(_2337.x * _2337.y), _2311), mix(fract(_2350.x * _2350.y), fract(_2363.x * _2363.y), _2311), _2303.y) * 0.449999988079071044921875)) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (mix(base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2445.x * _2445.y), fract(_2458.x * _2458.y), _2432), mix(fract(_2471.x * _2471.y), fract(_2484.x * _2484.y), _2432), _2424.y) * 0.449999988079071044921875)) * _322)) * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        float2 _2504 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2537 = floor(_2504);
        float2 _2538 = fract(_2504);
        float2 _2543 = (_2538 * _2538) * (float2(3.0) - (_2538 * 2.0));
        float2 _2559 = fract(_2537 * float2(123.339996337890625, 456.209991455078125));
        float2 _2564 = _2559 + float2(dot(_2559, _2559 + float2(45.31999969482421875)));
        float2 _2572 = fract((_2537 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2577 = _2572 + float2(dot(_2572, _2572 + float2(45.31999969482421875)));
        float2 _2585 = fract((_2537 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2590 = _2585 + float2(dot(_2585, _2585 + float2(45.31999969482421875)));
        float2 _2598 = fract((_2537 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2603 = _2598 + float2(dot(_2598, _2598 + float2(45.31999969482421875)));
        float _2551 = _2543.x;
        float2 _2623 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2656 = floor(_2623);
        float2 _2657 = fract(_2623);
        float2 _2662 = (_2657 * _2657) * (float2(3.0) - (_2657 * 2.0));
        float2 _2678 = fract(_2656 * float2(123.339996337890625, 456.209991455078125));
        float2 _2683 = _2678 + float2(dot(_2678, _2678 + float2(45.31999969482421875)));
        float2 _2691 = fract((_2656 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2696 = _2691 + float2(dot(_2691, _2691 + float2(45.31999969482421875)));
        float2 _2704 = fract((_2656 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2709 = _2704 + float2(dot(_2704, _2704 + float2(45.31999969482421875)));
        float2 _2717 = fract((_2656 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2722 = _2717 + float2(dot(_2717, _2717 + float2(45.31999969482421875)));
        float _2670 = _2662.x;
        float2 _2742 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2775 = floor(_2742);
        float2 _2776 = fract(_2742);
        float2 _2781 = (_2776 * _2776) * (float2(3.0) - (_2776 * 2.0));
        float2 _2797 = fract(_2775 * float2(123.339996337890625, 456.209991455078125));
        float2 _2802 = _2797 + float2(dot(_2797, _2797 + float2(45.31999969482421875)));
        float2 _2810 = fract((_2775 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2815 = _2810 + float2(dot(_2810, _2810 + float2(45.31999969482421875)));
        float2 _2823 = fract((_2775 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2828 = _2823 + float2(dot(_2823, _2823 + float2(45.31999969482421875)));
        float2 _2836 = fract((_2775 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2841 = _2836 + float2(dot(_2836, _2836 + float2(45.31999969482421875)));
        float _2789 = _2781.x;
        float2 _2861 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2894 = floor(_2861);
        float2 _2895 = fract(_2861);
        float2 _2900 = (_2895 * _2895) * (float2(3.0) - (_2895 * 2.0));
        float2 _2916 = fract(_2894 * float2(123.339996337890625, 456.209991455078125));
        float2 _2921 = _2916 + float2(dot(_2916, _2916 + float2(45.31999969482421875)));
        float2 _2929 = fract((_2894 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2934 = _2929 + float2(dot(_2929, _2929 + float2(45.31999969482421875)));
        float2 _2942 = fract((_2894 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2947 = _2942 + float2(dot(_2942, _2942 + float2(45.31999969482421875)));
        float2 _2955 = fract((_2894 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2960 = _2955 + float2(dot(_2955, _2955 + float2(45.31999969482421875)));
        float _2908 = _2900.x;
        float4 _380 = ((mix(normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)), normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), float4(mix(mix(fract(_2564.x * _2564.y), fract(_2577.x * _2577.y), _2551), mix(fract(_2590.x * _2590.y), fract(_2603.x * _2603.y), _2551), _2543.y) * 0.449999988079071044921875)) * _314) + (mix(normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2683.x * _2683.y), fract(_2696.x * _2696.y), _2670), mix(fract(_2709.x * _2709.y), fract(_2722.x * _2722.y), _2670), _2662.y) * 0.449999988079071044921875)) * _316)) + (mix(normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2802.x * _2802.y), fract(_2815.x * _2815.y), _2789), mix(fract(_2828.x * _2828.y), fract(_2841.x * _2841.y), _2789), _2781.y) * 0.449999988079071044921875)) * _319);
        float4 nm = _380 + (mix(normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2921.x * _2921.y), fract(_2934.x * _2934.y), _2908), mix(fract(_2947.x * _2947.y), fract(_2960.x * _2960.y), _2908), _2900.y) * 0.449999988079071044921875)) * _322);
        float3 _386 = (nm.xyz * 2.0) - float3(1.0);
        float2 _395 = _386.xy * (draw.physical.w * 1.4500000476837158203125);
        float3 _4278 = _386;
        _4278.x = _395.x;
        _4278.y = _395.y;
        float3 _408 = fast::normalize(float3(1.0, (-geomN.x) / precise::max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = fast::normalize(((_408 * _4278.x) + (fast::normalize(cross(geomN, _408)) * _4278.y)) + (geomN * precise::max(_4278.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    float2 _2965 = in.input_worldPosition.xz * 0.04500000178813934326171875;
    int _2966 = 0;
    float _2967 = 0.5;
    float _2968 = 0.0;
    for (;;)
    {
        if (!(_2966 < 3))
        {
            break;
        }
        float2 _2979 = _2965;
        float2 _2999 = floor(_2979);
        float2 _3000 = fract(_2979);
        float2 _3005 = (_3000 * _3000) * (float2(3.0) - (_3000 * 2.0));
        float2 _3021 = fract(_2999 * float2(123.339996337890625, 456.209991455078125));
        float2 _3026 = _3021 + float2(dot(_3021, _3021 + float2(45.31999969482421875)));
        float2 _3034 = fract((_2999 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3039 = _3034 + float2(dot(_3034, _3034 + float2(45.31999969482421875)));
        float2 _3047 = fract((_2999 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3052 = _3047 + float2(dot(_3047, _3047 + float2(45.31999969482421875)));
        float2 _3060 = fract((_2999 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3065 = _3060 + float2(dot(_3060, _3060 + float2(45.31999969482421875)));
        float _3013 = _3005.x;
        float _2981 = _2967;
        _2965 = (_2979 * 2.0299999713897705078125) + float2(17.1000003814697265625, 31.700000762939453125);
        _2966++;
        _2967 = _2981 * 0.5;
        _2968 += (_2981 * mix(mix(fract(_3026.x * _3026.y), fract(_3039.x * _3039.y), _3013), mix(fract(_3052.x * _3052.y), fract(_3065.x * _3065.y), _3013), _3005.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _2968));
    float3 albedo;
    float rough;
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.4199999868869781494140625, in.input_worldPosition.y - parameters.waterY);
        rough = mix(0.819999992847442626953125, 0.1599999964237213134765625, wet);
        albedo = albedo_2 * mix(1.0, 0.63999998569488525390625, wet);
    }
    else
    {
        rough = 0.819999992847442626953125;
        albedo = albedo_2;
    }
    float3 _536 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    float2 _4260 = in.input_texcoord;
    float2 _4261 = in.input_texcoord1;
    float2 _4262 = in.input_texcoord2;
    float2 _4263 = in.input_texcoord3;
    float3 _3077;
    if (draw.lightmap.x != 0.0)
    {
        float _3124 = abs(draw.lightmap.x) - 1.0;
        float2 _3126;
        do
        {
            if (_3124 > 2.5)
            {
                _3126 = _4263;
                break;
            }
            if (_3124 > 1.5)
            {
                _3126 = _4262;
                break;
            }
            if (_3124 > 0.5)
            {
                _3126 = _4261;
                break;
            }
            _3126 = _4260;
            break;
        } while(false);
        float2 _3110 = (_3126 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
        float2 _3149;
        if (draw.lightmap.x < 0.0)
        {
            _3149 = float2(_3110.x, 1.0 - _3110.y);
        }
        else
        {
            _3149 = _3110;
        }
        _3077 = lightmapImage.sample(lightmapImageSmplr, _3149).xyz * draw.lightmap.y;
    }
    else
    {
        _3077 = draw.environment.data[0].xyz;
    }
    int _3168 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _33;
    float vis;
    float mainSunMask_1;
    float3 _3169;
    float _3170;
    float _3237;
    bool _3238;
    int _3239;
    int _3240;
    float _3241;
    float _3242;
    float4x4 _3243;
    bool _3244;
    bool _3245;
    bool _3246;
    float _3247;
    float4x4 _3248;
    float _3644;
    bool _3645;
    float _3847;
    bool _3848;
    float2 _4049;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3168)
        {
            break;
        }
        int _3173 = 2 * i;
        int _3174 = 4 + _3173;
        bool _3179 = draw.environment.data[_3174].w > 0.0;
        if (_3179)
        {
            _3169 = draw.environment.data[_3174].xyz - in.input_worldPosition;
        }
        else
        {
            _3169 = draw.environment.data[_3174].xyz;
        }
        float _3188 = precise::max(length(_3169), 9.9999999747524270787835121154785e-07);
        float3 L = _3169 / float3(_3188);
        if (_3179)
        {
            _3170 = precise::max(1.0 - (_3188 / draw.environment.data[_3174].w), 0.0);
        }
        else
        {
            _3170 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3170 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3173].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3173].xyz * _3170) * _3170;
        if (!shadowed)
        {
            _33 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _33 = false;
        }
        if (_33)
        {
            do
            {
                float _3253 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _3255 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = draw.shadow.w == 5.0;
                }
                if (_3238)
                {
                    int _3273 = int(draw.cascadeShadow.data[13].x);
                    if (_3273 < 2)
                    {
                        _3237 = 1.0;
                        break;
                    }
                    float4x4 _3634 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3638 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3642 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3304 = 1.0 - _3253;
                    float3 _3308 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3304)));
                    _3239 = 0;
                    for (;;)
                    {
                        if (!(_3239 < 3))
                        {
                            _3240 = -1;
                            _3241 = 0.0;
                            break;
                        }
                        if (_3239 >= _3273)
                        {
                            _3240 = -1;
                            _3241 = 0.0;
                            break;
                        }
                        if (_3239 == 0)
                        {
                            _3243 = _3634;
                        }
                        else
                        {
                            if (_3239 == 1)
                            {
                                _3243 = _3638;
                            }
                            else
                            {
                                _3243 = _3642;
                            }
                        }
                        float4 _3333 = float4(_3308, 1.0) * _3243;
                        float _3335 = _3333.w;
                        float3 _3337 = _3333.xyz / float3(_3335);
                        if (_3335 > 0.0)
                        {
                            _3238 = abs(_3337.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3238 = false;
                        }
                        if (_3238)
                        {
                            _3244 = abs(_3337.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3244 = false;
                        }
                        if (_3244)
                        {
                            _3245 = _3337.z >= 0.0;
                        }
                        else
                        {
                            _3245 = false;
                        }
                        if (_3245)
                        {
                            _3246 = _3337.z <= 1.0;
                        }
                        else
                        {
                            _3246 = false;
                        }
                        if (_3246)
                        {
                            _3240 = _3239;
                            _3241 = precise::max(abs(_3337.x), abs(_3337.y));
                            break;
                        }
                        _3239++;
                        continue;
                    }
                    if (_3240 < 0)
                    {
                        _3237 = 1.0;
                        break;
                    }
                    float _3387 = draw.cascadeShadow.data[14].z / float(_3273);
                    float _3392 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3304));
                    bool _3396 = _3240 == 0;
                    if (_3396)
                    {
                        _3242 = 1.0;
                    }
                    else
                    {
                        if (_3240 == 1)
                        {
                            _3242 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3242 = 3.0;
                        }
                    }
                    float _3406 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3304);
                    if (_3396)
                    {
                        _3243 = _3634;
                    }
                    else
                    {
                        if (_3240 == 1)
                        {
                            _3243 = _3638;
                        }
                        else
                        {
                            _3243 = _3642;
                        }
                    }
                    float4 _3426 = float4(draw.cascadeShadow.data[14].x + (float(_3240) * _3387), draw.cascadeShadow.data[14].y, _3387, draw.cascadeShadow.data[14].w);
                    float _3428 = _3392 * _3242;
                    do
                    {
                        float4 _3656 = float4(in.input_worldPosition + (geomN * (_3406 * _3242)), 1.0) * _3243;
                        float _3658 = _3656.w;
                        float3 _3660 = _3656.xyz / float3(_3658);
                        if (_3658 <= 0.0)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            _3645 = any(abs(_3660.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3645)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            _3645 = _3660.z < 0.0;
                        }
                        if (_3645)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            _3645 = _3660.z > 1.0;
                        }
                        if (_3645)
                        {
                            _3644 = 1.0;
                            break;
                        }
                        uint2 _3806 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3813 = float2(float(_3806.x), float(_3806.y));
                        float2 _3686 = _3426.zw * _3813;
                        float2 _3691 = ((_3660.xy * float2(0.5, -0.5)) + float2(0.5)) * _3686;
                        int _3646 = 0;
                        float _3648 = 0.0;
                        int _3647 = 0;
                        for (;;)
                        {
                            if (!(_3646 < 8))
                            {
                                break;
                            }
                            float _3816 = float(_3646);
                            float _3822 = (_3816 * 2.3999631404876708984375) + _3255;
                            float2 _3712 = _3426.xy + (fast::clamp(_3691 + ((float2(cos(_3822), sin(_3822)) * sqrt((_3816 + 0.5) * 0.125)) * 5.5), float2(0.5), _3686 - float2(0.5)) / _3813);
                            float _3714 = _3712.y;
                            _3712.y = mix(_3714, 1.0 - _3714, draw.options.z);
                            float _3829 = dot(shadowImage.sample(shadowImageSmplr, _3712, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3829 < (_3660.z - _3428))
                            {
                                _3648 += _3829;
                                _3647++;
                            }
                            _3646++;
                            continue;
                        }
                        if (_3647 == 0)
                        {
                            _3644 = 1.0;
                            break;
                        }
                        float _3746 = _3660.z;
                        float _3751 = fast::clamp(1.14999997615814208984375 + (precise::max(_3746 - (_3648 / float(_3647)), 0.0) * (130.0 / _3242)), 1.14999997615814208984375, 7.5);
                        _3646 = 0;
                        float _3650 = 0.0;
                        for (;;)
                        {
                            if (!(_3646 < 16))
                            {
                                break;
                            }
                            float _3832 = float(_3646);
                            float _3838 = (_3832 * 2.3999631404876708984375) + _3255;
                            float2 _3769 = _3426.xy + (fast::clamp(_3691 + ((float2(cos(_3838), sin(_3838)) * sqrt((_3832 + 0.5) * 0.0625)) * _3751), float2(0.5), _3686 - float2(0.5)) / _3813);
                            float _3771 = _3769.y;
                            _3769.y = mix(_3771, 1.0 - _3771, draw.options.z);
                            if ((_3746 - _3428) > dot(shadowImage.sample(shadowImageSmplr, _3769, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3648 = 1.0;
                            }
                            else
                            {
                                _3648 = 0.0;
                            }
                            _3646++;
                            _3650 += _3648;
                            continue;
                        }
                        _3644 = 1.0 - (draw.cascadeShadow.data[13].z * (_3650 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3238 = (_3240 + 1) < _3273;
                    }
                    else
                    {
                        _3238 = false;
                    }
                    if (_3238)
                    {
                        float _3447 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3241);
                        if (_3447 > 0.0)
                        {
                            int _3451 = _3240 + 1;
                            bool _3452 = _3451 == 1;
                            if (_3452)
                            {
                                _3247 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3247 = 3.0;
                            }
                            if (_3452)
                            {
                                _3248 = _3638;
                            }
                            else
                            {
                                _3248 = _3642;
                            }
                            float4 _3466 = float4(draw.cascadeShadow.data[14].x + (float(_3451) * _3387), draw.cascadeShadow.data[14].y, _3387, draw.cascadeShadow.data[14].w);
                            float _3468 = _3392 * _3247;
                            do
                            {
                                float4 _3859 = float4(in.input_worldPosition + (geomN * (_3406 * _3247)), 1.0) * _3248;
                                float _3861 = _3859.w;
                                float3 _3863 = _3859.xyz / float3(_3861);
                                if (_3861 <= 0.0)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    _3848 = any(abs(_3863.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3848)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    _3848 = _3863.z < 0.0;
                                }
                                if (_3848)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    _3848 = _3863.z > 1.0;
                                }
                                if (_3848)
                                {
                                    _3847 = 1.0;
                                    break;
                                }
                                uint2 _4009 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4016 = float2(float(_4009.x), float(_4009.y));
                                float2 _3889 = _3466.zw * _4016;
                                float2 _3894 = ((_3863.xy * float2(0.5, -0.5)) + float2(0.5)) * _3889;
                                int _3849 = 0;
                                float _3851 = 0.0;
                                int _3850 = 0;
                                for (;;)
                                {
                                    if (!(_3849 < 8))
                                    {
                                        break;
                                    }
                                    float _4019 = float(_3849);
                                    float _4025 = (_4019 * 2.3999631404876708984375) + _3255;
                                    float2 _3915 = _3466.xy + (fast::clamp(_3894 + ((float2(cos(_4025), sin(_4025)) * sqrt((_4019 + 0.5) * 0.125)) * 5.5), float2(0.5), _3889 - float2(0.5)) / _4016);
                                    float _3917 = _3915.y;
                                    _3915.y = mix(_3917, 1.0 - _3917, draw.options.z);
                                    float _4032 = dot(shadowImage.sample(shadowImageSmplr, _3915, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4032 < (_3863.z - _3468))
                                    {
                                        _3851 += _4032;
                                        _3850++;
                                    }
                                    _3849++;
                                    continue;
                                }
                                if (_3850 == 0)
                                {
                                    _3847 = 1.0;
                                    break;
                                }
                                float _3949 = _3863.z;
                                float _3954 = fast::clamp(1.14999997615814208984375 + (precise::max(_3949 - (_3851 / float(_3850)), 0.0) * (130.0 / _3247)), 1.14999997615814208984375, 7.5);
                                _3849 = 0;
                                float _3853 = 0.0;
                                for (;;)
                                {
                                    if (!(_3849 < 16))
                                    {
                                        break;
                                    }
                                    float _4035 = float(_3849);
                                    float _4041 = (_4035 * 2.3999631404876708984375) + _3255;
                                    float2 _3972 = _3466.xy + (fast::clamp(_3894 + ((float2(cos(_4041), sin(_4041)) * sqrt((_4035 + 0.5) * 0.0625)) * _3954), float2(0.5), _3889 - float2(0.5)) / _4016);
                                    float _3974 = _3972.y;
                                    _3972.y = mix(_3974, 1.0 - _3974, draw.options.z);
                                    if ((_3949 - _3468) > dot(shadowImage.sample(shadowImageSmplr, _3972, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3851 = 1.0;
                                    }
                                    else
                                    {
                                        _3851 = 0.0;
                                    }
                                    _3849++;
                                    _3853 += _3851;
                                    continue;
                                }
                                _3847 = 1.0 - (draw.cascadeShadow.data[13].z * (_3853 * 0.0625));
                                break;
                            } while(false);
                            _3237 = mix(_3644, _3847, _3447);
                            break;
                        }
                    }
                    _3237 = _3644;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = draw.shadow.w == 3.0;
                }
                if (!_3238)
                {
                    _3237 = 1.0;
                    break;
                }
                float _3490 = 1.0 - _3253;
                float _3499 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3490));
                float4 _3503 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3490))), 1.0);
                float _3505 = _3503.w;
                float3 _3507 = _3503.xyz / float3(_3505);
                if (_3505 <= 0.0)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = any(abs(_3507.xy) > float2(0.99500000476837158203125));
                }
                if (_3238)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = _3507.z < 0.0;
                }
                if (_3238)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = _3507.z > 1.0;
                }
                if (_3238)
                {
                    _3237 = 1.0;
                    break;
                }
                float2 _4054 = (_3507.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4049 = float2(_4054.x, 1.0 - _4054.y);
                }
                else
                {
                    _4049 = _4054;
                }
                uint2 _4073 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3535 = float2(1.0) / float2(float(_4073.x), float(_4073.y));
                _3239 = 0;
                _3241 = 0.0;
                _3240 = 0;
                for (;;)
                {
                    if (!(_3239 < 8))
                    {
                        break;
                    }
                    float _4083 = float(_3239);
                    float _4089 = (_4083 * 2.3999631404876708984375) + _3255;
                    float _4096 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4049 + (((float2(cos(_4089), sin(_4089)) * sqrt((_4083 + 0.5) * 0.125)) * 6.5) * _3535), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4096 < (_3507.z - _3499))
                    {
                        _3241 += _4096;
                        _3240++;
                    }
                    _3239++;
                    continue;
                }
                if (_3240 == 0)
                {
                    _3237 = 1.0;
                    break;
                }
                float _3574 = _3507.z;
                float _3583 = fast::clamp(1.25 + (precise::max(_3574 - (_3241 / float(_3240)), 0.0) * 140.0), 1.25, 8.5);
                _3239 = 0;
                _3242 = 0.0;
                for (;;)
                {
                    if (!(_3239 < 16))
                    {
                        break;
                    }
                    float _4099 = float(_3239);
                    float _4105 = (_4099 * 2.3999631404876708984375) + _3255;
                    if ((_3574 - _3499) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4049 + (((float2(cos(_4105), sin(_4105)) * sqrt((_4099 + 0.5) * 0.0625)) * _3583) * _3535), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3241 = 1.0;
                    }
                    else
                    {
                        _3241 = 0.0;
                    }
                    _3239++;
                    _3242 += _3241;
                    continue;
                }
                _3237 = 1.0 - (draw.shadow.y * (_3242 * 0.0625));
                break;
            } while(false);
            vis = _3237;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _3237) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1740 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _1740) * vis) * microShadow);
        specTotal += (((rad * ((powr(precise::max(dot(N, fast::normalize(L + _536)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _1740));
        continue;
    }
    float3 _4125 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4129 = length(_4125);
    float _4137 = (draw.environment.data[1].w * _4129) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4140 = _4125 / float3(precise::max(_4129, 9.9999999747524270787835121154785e-07));
    _4175 = false;
    float3 _4176;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4175 = true;
            _4176 = draw.environment.data[1].xyz;
            break;
        }
        int _4177 = 0;
        float3 _4178;
        for (;;)
        {
            bool _4195_ladder_break = false;
            do
            {
                if (!(_4177 < int(draw.environment.data[0].w)))
                {
                    _4195_ladder_break = true;
                    break;
                }
                int _4206 = 2 * _4177;
                int _4207 = 4 + _4206;
                if (draw.environment.data[_4207].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4178 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4178 = draw.environment.data[_4207].xyz;
                }
                float _4230 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4175 = true;
                _4176 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4206].xyz * draw.environment.data[3].y) * ((1.0 - _4230) / powr(precise::max((1.0 + _4230) - ((2.0 * draw.environment.data[3].z) * dot(_4140, fast::normalize(_4178))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4195_ladder_break = true;
                break;
            } while(false);
            if (_4195_ladder_break)
            {
                break;
            }
            _4177++;
            continue;
        }
        if (_4175)
        {
            break;
        }
        _4175 = true;
        _4176 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4166 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_terrainSplatFragment = float4(mix(mix((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3077 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3077 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _4176, float3(1.0 - exp((-_4137) * _4137))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4166) * _4166))), 1.0);
    return out;
}

