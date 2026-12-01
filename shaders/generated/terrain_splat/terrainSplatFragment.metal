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
};

fragment terrainSplatFragment_out terrainSplatFragment(terrainSplatFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant TerrainSplatParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], float4 gl_FragCoord [[position]])
{
    bool _3966 = false;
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
    float _167 = smoothstep(parameters.cliffSlope, parameters.cliffSlope + 0.180000007152557373046875, 1.0 - fast::clamp(geomN.y, 0.0, 1.0));
    float _178 = precise::max(precise::max(0.0, 1.0 - ((s.x + s.y) + s.z)), _167);
    float _179 = 1.0 - _167;
    float _180 = s.x * _179;
    float _181 = s.y * _179;
    float _182 = s.z * _179;
    float4 w = float4(_180, _181, _182, _178) / float4(precise::max(((_180 + _181) + _182) + _178, 9.9999997473787516355514526367188e-05));
    float _193 = precise::max(parameters.tileScale, 0.0500000007450580596923828125);
    float2 _1888 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _1923 = floor(_1888);
    float2 _1924 = fract(_1888);
    float2 _1929 = (_1924 * _1924) * (float2(3.0) - (_1924 * 2.0));
    float2 _1945 = fract(_1923 * float2(123.339996337890625, 456.209991455078125));
    float2 _1950 = _1945 + float2(dot(_1945, _1945 + float2(45.31999969482421875)));
    float2 _1958 = fract((_1923 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _1963 = _1958 + float2(dot(_1958, _1958 + float2(45.31999969482421875)));
    float2 _1971 = fract((_1923 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _1976 = _1971 + float2(dot(_1971, _1971 + float2(45.31999969482421875)));
    float2 _1984 = fract((_1923 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _1989 = _1984 + float2(dot(_1984, _1984 + float2(45.31999969482421875)));
    float _1937 = _1929.x;
    float2 _2009 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2044 = floor(_2009);
    float2 _2045 = fract(_2009);
    float2 _2050 = (_2045 * _2045) * (float2(3.0) - (_2045 * 2.0));
    float2 _2066 = fract(_2044 * float2(123.339996337890625, 456.209991455078125));
    float2 _2071 = _2066 + float2(dot(_2066, _2066 + float2(45.31999969482421875)));
    float2 _2079 = fract((_2044 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2084 = _2079 + float2(dot(_2079, _2079 + float2(45.31999969482421875)));
    float2 _2092 = fract((_2044 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2097 = _2092 + float2(dot(_2092, _2092 + float2(45.31999969482421875)));
    float2 _2105 = fract((_2044 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2110 = _2105 + float2(dot(_2105, _2105 + float2(45.31999969482421875)));
    float _2058 = _2050.x;
    float2 _2130 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2165 = floor(_2130);
    float2 _2166 = fract(_2130);
    float2 _2171 = (_2166 * _2166) * (float2(3.0) - (_2166 * 2.0));
    float2 _2187 = fract(_2165 * float2(123.339996337890625, 456.209991455078125));
    float2 _2192 = _2187 + float2(dot(_2187, _2187 + float2(45.31999969482421875)));
    float2 _2200 = fract((_2165 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2205 = _2200 + float2(dot(_2200, _2200 + float2(45.31999969482421875)));
    float2 _2213 = fract((_2165 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2218 = _2213 + float2(dot(_2213, _2213 + float2(45.31999969482421875)));
    float2 _2226 = fract((_2165 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2231 = _2226 + float2(dot(_2226, _2226 + float2(45.31999969482421875)));
    float _2179 = _2171.x;
    float2 _2251 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2286 = floor(_2251);
    float2 _2287 = fract(_2251);
    float2 _2292 = (_2287 * _2287) * (float2(3.0) - (_2287 * 2.0));
    float2 _2308 = fract(_2286 * float2(123.339996337890625, 456.209991455078125));
    float2 _2313 = _2308 + float2(dot(_2308, _2308 + float2(45.31999969482421875)));
    float2 _2321 = fract((_2286 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2326 = _2321 + float2(dot(_2321, _2321 + float2(45.31999969482421875)));
    float2 _2334 = fract((_2286 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2339 = _2334 + float2(dot(_2334, _2334 + float2(45.31999969482421875)));
    float2 _2347 = fract((_2286 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2352 = _2347 + float2(dot(_2347, _2347 + float2(45.31999969482421875)));
    float _2300 = _2292.x;
    float _311 = w.x;
    float _313 = w.y;
    float _316 = w.z;
    float3 _318 = ((mix(base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5)).xyz, base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, float3(mix(mix(fract(_1950.x * _1950.y), fract(_1963.x * _1963.y), _1937), mix(fract(_1976.x * _1976.y), fract(_1989.x * _1989.y), _1937), _1929.y) * 0.449999988079071044921875)) * _311) + (mix(base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2071.x * _2071.y), fract(_2084.x * _2084.y), _2058), mix(fract(_2097.x * _2097.y), fract(_2110.x * _2110.y), _2058), _2050.y) * 0.449999988079071044921875)) * _313)) + (mix(base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2192.x * _2192.y), fract(_2205.x * _2205.y), _2179), mix(fract(_2218.x * _2218.y), fract(_2231.x * _2231.y), _2179), _2171.y) * 0.449999988079071044921875)) * _316);
    float _319 = w.w;
    float3 albedo_1 = ((_318 + (mix(base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2313.x * _2313.y), fract(_2326.x * _2326.y), _2300), mix(fract(_2339.x * _2339.y), fract(_2352.x * _2352.y), _2300), _2292.y) * 0.449999988079071044921875)) * _319)) * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        float2 _2372 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2405 = floor(_2372);
        float2 _2406 = fract(_2372);
        float2 _2411 = (_2406 * _2406) * (float2(3.0) - (_2406 * 2.0));
        float2 _2427 = fract(_2405 * float2(123.339996337890625, 456.209991455078125));
        float2 _2432 = _2427 + float2(dot(_2427, _2427 + float2(45.31999969482421875)));
        float2 _2440 = fract((_2405 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2445 = _2440 + float2(dot(_2440, _2440 + float2(45.31999969482421875)));
        float2 _2453 = fract((_2405 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2458 = _2453 + float2(dot(_2453, _2453 + float2(45.31999969482421875)));
        float2 _2466 = fract((_2405 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2471 = _2466 + float2(dot(_2466, _2466 + float2(45.31999969482421875)));
        float _2419 = _2411.x;
        float2 _2491 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2524 = floor(_2491);
        float2 _2525 = fract(_2491);
        float2 _2530 = (_2525 * _2525) * (float2(3.0) - (_2525 * 2.0));
        float2 _2546 = fract(_2524 * float2(123.339996337890625, 456.209991455078125));
        float2 _2551 = _2546 + float2(dot(_2546, _2546 + float2(45.31999969482421875)));
        float2 _2559 = fract((_2524 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2564 = _2559 + float2(dot(_2559, _2559 + float2(45.31999969482421875)));
        float2 _2572 = fract((_2524 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2577 = _2572 + float2(dot(_2572, _2572 + float2(45.31999969482421875)));
        float2 _2585 = fract((_2524 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2590 = _2585 + float2(dot(_2585, _2585 + float2(45.31999969482421875)));
        float _2538 = _2530.x;
        float2 _2610 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2643 = floor(_2610);
        float2 _2644 = fract(_2610);
        float2 _2649 = (_2644 * _2644) * (float2(3.0) - (_2644 * 2.0));
        float2 _2665 = fract(_2643 * float2(123.339996337890625, 456.209991455078125));
        float2 _2670 = _2665 + float2(dot(_2665, _2665 + float2(45.31999969482421875)));
        float2 _2678 = fract((_2643 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2683 = _2678 + float2(dot(_2678, _2678 + float2(45.31999969482421875)));
        float2 _2691 = fract((_2643 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2696 = _2691 + float2(dot(_2691, _2691 + float2(45.31999969482421875)));
        float2 _2704 = fract((_2643 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2709 = _2704 + float2(dot(_2704, _2704 + float2(45.31999969482421875)));
        float _2657 = _2649.x;
        float2 _2729 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2762 = floor(_2729);
        float2 _2763 = fract(_2729);
        float2 _2768 = (_2763 * _2763) * (float2(3.0) - (_2763 * 2.0));
        float2 _2784 = fract(_2762 * float2(123.339996337890625, 456.209991455078125));
        float2 _2789 = _2784 + float2(dot(_2784, _2784 + float2(45.31999969482421875)));
        float2 _2797 = fract((_2762 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2802 = _2797 + float2(dot(_2797, _2797 + float2(45.31999969482421875)));
        float2 _2810 = fract((_2762 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2815 = _2810 + float2(dot(_2810, _2810 + float2(45.31999969482421875)));
        float2 _2823 = fract((_2762 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2828 = _2823 + float2(dot(_2823, _2823 + float2(45.31999969482421875)));
        float _2776 = _2768.x;
        float4 _377 = ((mix(normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5)), normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), float4(mix(mix(fract(_2432.x * _2432.y), fract(_2445.x * _2445.y), _2419), mix(fract(_2458.x * _2458.y), fract(_2471.x * _2471.y), _2419), _2411.y) * 0.449999988079071044921875)) * _311) + (mix(normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2551.x * _2551.y), fract(_2564.x * _2564.y), _2538), mix(fract(_2577.x * _2577.y), fract(_2590.x * _2590.y), _2538), _2530.y) * 0.449999988079071044921875)) * _313)) + (mix(normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2670.x * _2670.y), fract(_2683.x * _2683.y), _2657), mix(fract(_2696.x * _2696.y), fract(_2709.x * _2709.y), _2657), _2649.y) * 0.449999988079071044921875)) * _316);
        float4 nm = _377 + (mix(normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _193) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2789.x * _2789.y), fract(_2802.x * _2802.y), _2776), mix(fract(_2815.x * _2815.y), fract(_2828.x * _2828.y), _2776), _2768.y) * 0.449999988079071044921875)) * _319);
        float3 _383 = (nm.xyz * 2.0) - float3(1.0);
        float2 _392 = _383.xy * (draw.physical.w * 1.4500000476837158203125);
        float3 _4059 = _383;
        _4059.x = _392.x;
        _4059.y = _392.y;
        float3 _405 = fast::normalize(float3(1.0, (-geomN.x) / precise::max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = fast::normalize(((_405 * _4059.x) + (fast::normalize(cross(geomN, _405)) * _4059.y)) + (geomN * precise::max(_4059.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    float2 _2833 = in.input_worldPosition.xz * 0.04500000178813934326171875;
    int _2834 = 0;
    float _2835 = 0.5;
    float _2836 = 0.0;
    for (;;)
    {
        if (!(_2834 < 3))
        {
            break;
        }
        float2 _2847 = _2833;
        float2 _2867 = floor(_2847);
        float2 _2868 = fract(_2847);
        float2 _2873 = (_2868 * _2868) * (float2(3.0) - (_2868 * 2.0));
        float2 _2889 = fract(_2867 * float2(123.339996337890625, 456.209991455078125));
        float2 _2894 = _2889 + float2(dot(_2889, _2889 + float2(45.31999969482421875)));
        float2 _2902 = fract((_2867 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2907 = _2902 + float2(dot(_2902, _2902 + float2(45.31999969482421875)));
        float2 _2915 = fract((_2867 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2920 = _2915 + float2(dot(_2915, _2915 + float2(45.31999969482421875)));
        float2 _2928 = fract((_2867 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2933 = _2928 + float2(dot(_2928, _2928 + float2(45.31999969482421875)));
        float _2881 = _2873.x;
        float _2849 = _2835;
        _2833 = (_2847 * 2.0299999713897705078125) + float2(17.1000003814697265625, 31.700000762939453125);
        _2834++;
        _2835 = _2849 * 0.5;
        _2836 += (_2849 * mix(mix(fract(_2894.x * _2894.y), fract(_2907.x * _2907.y), _2881), mix(fract(_2920.x * _2920.y), fract(_2933.x * _2933.y), _2881), _2873.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _2836));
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
    float3 _533 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    int _2959 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _29;
    float vis;
    float mainSunMask_1;
    float3 _2960;
    float _2961;
    float _3028;
    bool _3029;
    int _3030;
    int _3031;
    float _3032;
    float _3033;
    float4x4 _3034;
    bool _3035;
    bool _3036;
    bool _3037;
    float _3038;
    float4x4 _3039;
    float _3435;
    bool _3436;
    float _3638;
    bool _3639;
    float2 _3840;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2959)
        {
            break;
        }
        int _2964 = 2 * i;
        int _2965 = 4 + _2964;
        bool _2970 = draw.environment.data[_2965].w > 0.0;
        if (_2970)
        {
            _2960 = draw.environment.data[_2965].xyz - in.input_worldPosition;
        }
        else
        {
            _2960 = draw.environment.data[_2965].xyz;
        }
        float _2979 = precise::max(length(_2960), 9.9999999747524270787835121154785e-07);
        float3 L = _2960 / float3(_2979);
        if (_2970)
        {
            _2961 = precise::max(1.0 - (_2979 / draw.environment.data[_2965].w), 0.0);
        }
        else
        {
            _2961 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2961 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2964].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _2964].xyz * _2961) * _2961;
        if (!shadowed)
        {
            _29 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _29 = false;
        }
        if (_29)
        {
            do
            {
                float _3044 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _3046 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw.shadow.w == 5.0;
                }
                if (_3029)
                {
                    int _3064 = int(draw.cascadeShadow.data[13].x);
                    if (_3064 < 2)
                    {
                        _3028 = 1.0;
                        break;
                    }
                    float4x4 _3425 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3429 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3433 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3095 = 1.0 - _3044;
                    float3 _3099 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3095)));
                    _3030 = 0;
                    for (;;)
                    {
                        if (!(_3030 < 3))
                        {
                            _3031 = -1;
                            _3032 = 0.0;
                            break;
                        }
                        if (_3030 >= _3064)
                        {
                            _3031 = -1;
                            _3032 = 0.0;
                            break;
                        }
                        if (_3030 == 0)
                        {
                            _3034 = _3425;
                        }
                        else
                        {
                            if (_3030 == 1)
                            {
                                _3034 = _3429;
                            }
                            else
                            {
                                _3034 = _3433;
                            }
                        }
                        float4 _3124 = float4(_3099, 1.0) * _3034;
                        float _3126 = _3124.w;
                        float3 _3128 = _3124.xyz / float3(_3126);
                        if (_3126 > 0.0)
                        {
                            _3029 = abs(_3128.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3029 = false;
                        }
                        if (_3029)
                        {
                            _3035 = abs(_3128.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3035 = false;
                        }
                        if (_3035)
                        {
                            _3036 = _3128.z >= 0.0;
                        }
                        else
                        {
                            _3036 = false;
                        }
                        if (_3036)
                        {
                            _3037 = _3128.z <= 1.0;
                        }
                        else
                        {
                            _3037 = false;
                        }
                        if (_3037)
                        {
                            _3031 = _3030;
                            _3032 = precise::max(abs(_3128.x), abs(_3128.y));
                            break;
                        }
                        _3030++;
                        continue;
                    }
                    if (_3031 < 0)
                    {
                        _3028 = 1.0;
                        break;
                    }
                    float _3178 = draw.cascadeShadow.data[14].z / float(_3064);
                    float _3183 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3095));
                    bool _3187 = _3031 == 0;
                    if (_3187)
                    {
                        _3033 = 1.0;
                    }
                    else
                    {
                        if (_3031 == 1)
                        {
                            _3033 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3033 = 3.0;
                        }
                    }
                    float _3197 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3095);
                    if (_3187)
                    {
                        _3034 = _3425;
                    }
                    else
                    {
                        if (_3031 == 1)
                        {
                            _3034 = _3429;
                        }
                        else
                        {
                            _3034 = _3433;
                        }
                    }
                    float4 _3217 = float4(draw.cascadeShadow.data[14].x + (float(_3031) * _3178), draw.cascadeShadow.data[14].y, _3178, draw.cascadeShadow.data[14].w);
                    float _3219 = _3183 * _3033;
                    do
                    {
                        float4 _3447 = float4(in.input_worldPosition + (geomN * (_3197 * _3033)), 1.0) * _3034;
                        float _3449 = _3447.w;
                        float3 _3451 = _3447.xyz / float3(_3449);
                        if (_3449 <= 0.0)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = any(abs(_3451.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z < 0.0;
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z > 1.0;
                        }
                        if (_3436)
                        {
                            _3435 = 1.0;
                            break;
                        }
                        uint2 _3597 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3604 = float2(float(_3597.x), float(_3597.y));
                        float2 _3477 = _3217.zw * _3604;
                        float2 _3482 = ((_3451.xy * float2(0.5, -0.5)) + float2(0.5)) * _3477;
                        int _3437 = 0;
                        float _3439 = 0.0;
                        int _3438 = 0;
                        for (;;)
                        {
                            if (!(_3437 < 8))
                            {
                                break;
                            }
                            float _3607 = float(_3437);
                            float _3613 = (_3607 * 2.3999631404876708984375) + _3046;
                            float2 _3503 = _3217.xy + (fast::clamp(_3482 + ((float2(cos(_3613), sin(_3613)) * sqrt((_3607 + 0.5) * 0.125)) * 5.5), float2(0.5), _3477 - float2(0.5)) / _3604);
                            float _3505 = _3503.y;
                            _3503.y = mix(_3505, 1.0 - _3505, draw.options.z);
                            float4 _3510 = shadowImage.sample(shadowImageSmplr, _3503);
                            float _3620 = dot(_3510.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3620 < (_3451.z - _3219))
                            {
                                _3439 += _3620;
                                _3438++;
                            }
                            _3437++;
                            continue;
                        }
                        if (_3438 == 0)
                        {
                            _3435 = 1.0;
                            break;
                        }
                        float _3537 = _3451.z;
                        float _3542 = fast::clamp(1.14999997615814208984375 + (precise::max(_3537 - (_3439 / float(_3438)), 0.0) * (130.0 / _3033)), 1.14999997615814208984375, 7.5);
                        _3437 = 0;
                        float _3441 = 0.0;
                        for (;;)
                        {
                            if (!(_3437 < 16))
                            {
                                break;
                            }
                            float _3623 = float(_3437);
                            float _3629 = (_3623 * 2.3999631404876708984375) + _3046;
                            float2 _3560 = _3217.xy + (fast::clamp(_3482 + ((float2(cos(_3629), sin(_3629)) * sqrt((_3623 + 0.5) * 0.0625)) * _3542), float2(0.5), _3477 - float2(0.5)) / _3604);
                            float _3562 = _3560.y;
                            _3560.y = mix(_3562, 1.0 - _3562, draw.options.z);
                            if ((_3537 - _3219) > dot(shadowImage.sample(shadowImageSmplr, _3560).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3439 = 1.0;
                            }
                            else
                            {
                                _3439 = 0.0;
                            }
                            _3437++;
                            _3441 += _3439;
                            continue;
                        }
                        _3435 = 1.0 - (draw.cascadeShadow.data[13].z * (_3441 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3029 = (_3031 + 1) < _3064;
                    }
                    else
                    {
                        _3029 = false;
                    }
                    if (_3029)
                    {
                        float _3238 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3032);
                        if (_3238 > 0.0)
                        {
                            int _3242 = _3031 + 1;
                            bool _3243 = _3242 == 1;
                            if (_3243)
                            {
                                _3038 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3038 = 3.0;
                            }
                            if (_3243)
                            {
                                _3039 = _3429;
                            }
                            else
                            {
                                _3039 = _3433;
                            }
                            float4 _3257 = float4(draw.cascadeShadow.data[14].x + (float(_3242) * _3178), draw.cascadeShadow.data[14].y, _3178, draw.cascadeShadow.data[14].w);
                            float _3259 = _3183 * _3038;
                            do
                            {
                                float4 _3650 = float4(in.input_worldPosition + (geomN * (_3197 * _3038)), 1.0) * _3039;
                                float _3652 = _3650.w;
                                float3 _3654 = _3650.xyz / float3(_3652);
                                if (_3652 <= 0.0)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = any(abs(_3654.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z < 0.0;
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z > 1.0;
                                }
                                if (_3639)
                                {
                                    _3638 = 1.0;
                                    break;
                                }
                                uint2 _3800 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _3807 = float2(float(_3800.x), float(_3800.y));
                                float2 _3680 = _3257.zw * _3807;
                                float2 _3685 = ((_3654.xy * float2(0.5, -0.5)) + float2(0.5)) * _3680;
                                int _3640 = 0;
                                float _3642 = 0.0;
                                int _3641 = 0;
                                for (;;)
                                {
                                    if (!(_3640 < 8))
                                    {
                                        break;
                                    }
                                    float _3810 = float(_3640);
                                    float _3816 = (_3810 * 2.3999631404876708984375) + _3046;
                                    float2 _3706 = _3257.xy + (fast::clamp(_3685 + ((float2(cos(_3816), sin(_3816)) * sqrt((_3810 + 0.5) * 0.125)) * 5.5), float2(0.5), _3680 - float2(0.5)) / _3807);
                                    float _3708 = _3706.y;
                                    _3706.y = mix(_3708, 1.0 - _3708, draw.options.z);
                                    float4 _3713 = shadowImage.sample(shadowImageSmplr, _3706);
                                    float _3823 = dot(_3713.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3823 < (_3654.z - _3259))
                                    {
                                        _3642 += _3823;
                                        _3641++;
                                    }
                                    _3640++;
                                    continue;
                                }
                                if (_3641 == 0)
                                {
                                    _3638 = 1.0;
                                    break;
                                }
                                float _3740 = _3654.z;
                                float _3745 = fast::clamp(1.14999997615814208984375 + (precise::max(_3740 - (_3642 / float(_3641)), 0.0) * (130.0 / _3038)), 1.14999997615814208984375, 7.5);
                                _3640 = 0;
                                float _3644 = 0.0;
                                for (;;)
                                {
                                    if (!(_3640 < 16))
                                    {
                                        break;
                                    }
                                    float _3826 = float(_3640);
                                    float _3832 = (_3826 * 2.3999631404876708984375) + _3046;
                                    float2 _3763 = _3257.xy + (fast::clamp(_3685 + ((float2(cos(_3832), sin(_3832)) * sqrt((_3826 + 0.5) * 0.0625)) * _3745), float2(0.5), _3680 - float2(0.5)) / _3807);
                                    float _3765 = _3763.y;
                                    _3763.y = mix(_3765, 1.0 - _3765, draw.options.z);
                                    if ((_3740 - _3259) > dot(shadowImage.sample(shadowImageSmplr, _3763).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3642 = 1.0;
                                    }
                                    else
                                    {
                                        _3642 = 0.0;
                                    }
                                    _3640++;
                                    _3644 += _3642;
                                    continue;
                                }
                                _3638 = 1.0 - (draw.cascadeShadow.data[13].z * (_3644 * 0.0625));
                                break;
                            } while(false);
                            _3028 = mix(_3435, _3638, _3238);
                            break;
                        }
                    }
                    _3028 = _3435;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw.shadow.w == 3.0;
                }
                if (!_3029)
                {
                    _3028 = 1.0;
                    break;
                }
                float _3281 = 1.0 - _3044;
                float _3290 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3281));
                float4 _3294 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3281))), 1.0);
                float _3296 = _3294.w;
                float3 _3298 = _3294.xyz / float3(_3296);
                if (_3296 <= 0.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = any(abs(_3298.xy) > float2(0.99500000476837158203125));
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z < 0.0;
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z > 1.0;
                }
                if (_3029)
                {
                    _3028 = 1.0;
                    break;
                }
                float2 _3845 = (_3298.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3840 = float2(_3845.x, 1.0 - _3845.y);
                }
                else
                {
                    _3840 = _3845;
                }
                uint2 _3864 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3326 = float2(1.0) / float2(float(_3864.x), float(_3864.y));
                _3030 = 0;
                _3032 = 0.0;
                _3031 = 0;
                for (;;)
                {
                    if (!(_3030 < 8))
                    {
                        break;
                    }
                    float _3874 = float(_3030);
                    float _3880 = (_3874 * 2.3999631404876708984375) + _3046;
                    float4 _3342 = shadowImage.sample(shadowImageSmplr, fast::clamp(_3840 + (((float2(cos(_3880), sin(_3880)) * sqrt((_3874 + 0.5) * 0.125)) * 6.5) * _3326), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)));
                    float _3887 = dot(_3342.xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3887 < (_3298.z - _3290))
                    {
                        _3032 += _3887;
                        _3031++;
                    }
                    _3030++;
                    continue;
                }
                if (_3031 == 0)
                {
                    _3028 = 1.0;
                    break;
                }
                float _3365 = _3298.z;
                float _3374 = fast::clamp(1.25 + (precise::max(_3365 - (_3032 / float(_3031)), 0.0) * 140.0), 1.25, 8.5);
                _3030 = 0;
                _3033 = 0.0;
                for (;;)
                {
                    if (!(_3030 < 16))
                    {
                        break;
                    }
                    float _3890 = float(_3030);
                    float _3896 = (_3890 * 2.3999631404876708984375) + _3046;
                    if ((_3365 - _3290) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3840 + (((float2(cos(_3896), sin(_3896)) * sqrt((_3890 + 0.5) * 0.0625)) * _3374) * _3326), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375))).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3032 = 1.0;
                    }
                    else
                    {
                        _3032 = 0.0;
                    }
                    _3030++;
                    _3033 += _3032;
                    continue;
                }
                _3028 = 1.0 - (draw.shadow.y * (_3033 * 0.0625));
                break;
            } while(false);
            vis = _3028;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _3028) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1612 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _1612) * vis) * microShadow);
        specTotal += (((rad * ((powr(precise::max(dot(N, fast::normalize(L + _533)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _1612));
        continue;
    }
    float3 _3916 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _3920 = length(_3916);
    float _3928 = (draw.environment.data[1].w * _3920) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _3931 = _3916 / float3(precise::max(_3920, 9.9999999747524270787835121154785e-07));
    _3966 = false;
    float3 _3967;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3966 = true;
            _3967 = draw.environment.data[1].xyz;
            break;
        }
        int _3968 = 0;
        float3 _3969;
        for (;;)
        {
            bool _3986_ladder_break = false;
            do
            {
                if (!(_3968 < int(draw.environment.data[0].w)))
                {
                    _3986_ladder_break = true;
                    break;
                }
                int _3997 = 2 * _3968;
                int _3998 = 4 + _3997;
                if (draw.environment.data[_3998].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3969 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3969 = draw.environment.data[_3998].xyz;
                }
                float _4021 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3966 = true;
                _3967 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3997].xyz * draw.environment.data[3].y) * ((1.0 - _4021) / powr(precise::max((1.0 + _4021) - ((2.0 * draw.environment.data[3].z) * dot(_3931, fast::normalize(_3969))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3986_ladder_break = true;
                break;
            } while(false);
            if (_3986_ladder_break)
            {
                break;
            }
            _3968++;
            continue;
        }
        if (_3966)
        {
            break;
        }
        _3966 = true;
        _3967 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3957 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_terrainSplatFragment = float4(mix(mix((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((draw.environment.data[0].xyz * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, draw.environment.data[0].xyz * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _3967, float3(1.0 - exp((-_3928) * _3928))), draw.environment.data[20].xyz, float3(1.0 - exp((-_3957) * _3957))), 1.0);
    return out;
}

