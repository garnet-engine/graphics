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
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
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

fragment terrainSplatFragment_out terrainSplatFragment(terrainSplatFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant TerrainSplatParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], float4 gl_FragCoord [[position]])
{
    bool _5511 = false;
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
    float2 _2297 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2332 = floor(_2297);
    float2 _2333 = fract(_2297);
    float2 _2338 = (_2333 * _2333) * (float2(3.0) - (_2333 * 2.0));
    float2 _2354 = fract(_2332 * float2(123.339996337890625, 456.209991455078125));
    float2 _2359 = _2354 + float2(dot(_2354, _2354 + float2(45.31999969482421875)));
    float2 _2367 = fract((_2332 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2372 = _2367 + float2(dot(_2367, _2367 + float2(45.31999969482421875)));
    float2 _2380 = fract((_2332 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2385 = _2380 + float2(dot(_2380, _2380 + float2(45.31999969482421875)));
    float2 _2393 = fract((_2332 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2398 = _2393 + float2(dot(_2393, _2393 + float2(45.31999969482421875)));
    float _2346 = _2338.x;
    float2 _2418 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2453 = floor(_2418);
    float2 _2454 = fract(_2418);
    float2 _2459 = (_2454 * _2454) * (float2(3.0) - (_2454 * 2.0));
    float2 _2475 = fract(_2453 * float2(123.339996337890625, 456.209991455078125));
    float2 _2480 = _2475 + float2(dot(_2475, _2475 + float2(45.31999969482421875)));
    float2 _2488 = fract((_2453 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2493 = _2488 + float2(dot(_2488, _2488 + float2(45.31999969482421875)));
    float2 _2501 = fract((_2453 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2506 = _2501 + float2(dot(_2501, _2501 + float2(45.31999969482421875)));
    float2 _2514 = fract((_2453 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2519 = _2514 + float2(dot(_2514, _2514 + float2(45.31999969482421875)));
    float _2467 = _2459.x;
    float2 _2539 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2574 = floor(_2539);
    float2 _2575 = fract(_2539);
    float2 _2580 = (_2575 * _2575) * (float2(3.0) - (_2575 * 2.0));
    float2 _2596 = fract(_2574 * float2(123.339996337890625, 456.209991455078125));
    float2 _2601 = _2596 + float2(dot(_2596, _2596 + float2(45.31999969482421875)));
    float2 _2609 = fract((_2574 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2614 = _2609 + float2(dot(_2609, _2609 + float2(45.31999969482421875)));
    float2 _2622 = fract((_2574 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2627 = _2622 + float2(dot(_2622, _2622 + float2(45.31999969482421875)));
    float2 _2635 = fract((_2574 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2640 = _2635 + float2(dot(_2635, _2635 + float2(45.31999969482421875)));
    float _2588 = _2580.x;
    float2 _2660 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2695 = floor(_2660);
    float2 _2696 = fract(_2660);
    float2 _2701 = (_2696 * _2696) * (float2(3.0) - (_2696 * 2.0));
    float2 _2717 = fract(_2695 * float2(123.339996337890625, 456.209991455078125));
    float2 _2722 = _2717 + float2(dot(_2717, _2717 + float2(45.31999969482421875)));
    float2 _2730 = fract((_2695 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2735 = _2730 + float2(dot(_2730, _2730 + float2(45.31999969482421875)));
    float2 _2743 = fract((_2695 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2748 = _2743 + float2(dot(_2743, _2743 + float2(45.31999969482421875)));
    float2 _2756 = fract((_2695 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2761 = _2756 + float2(dot(_2756, _2756 + float2(45.31999969482421875)));
    float _2709 = _2701.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((mix(base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, float3(mix(mix(fract(_2359.x * _2359.y), fract(_2372.x * _2372.y), _2346), mix(fract(_2385.x * _2385.y), fract(_2398.x * _2398.y), _2346), _2338.y) * 0.449999988079071044921875)) * _314) + (mix(base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2480.x * _2480.y), fract(_2493.x * _2493.y), _2467), mix(fract(_2506.x * _2506.y), fract(_2519.x * _2519.y), _2467), _2459.y) * 0.449999988079071044921875)) * _316)) + (mix(base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2601.x * _2601.y), fract(_2614.x * _2614.y), _2588), mix(fract(_2627.x * _2627.y), fract(_2640.x * _2640.y), _2588), _2580.y) * 0.449999988079071044921875)) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (mix(base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2722.x * _2722.y), fract(_2735.x * _2735.y), _2709), mix(fract(_2748.x * _2748.y), fract(_2761.x * _2761.y), _2709), _2701.y) * 0.449999988079071044921875)) * _322)) * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        float2 _2781 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2814 = floor(_2781);
        float2 _2815 = fract(_2781);
        float2 _2820 = (_2815 * _2815) * (float2(3.0) - (_2815 * 2.0));
        float2 _2836 = fract(_2814 * float2(123.339996337890625, 456.209991455078125));
        float2 _2841 = _2836 + float2(dot(_2836, _2836 + float2(45.31999969482421875)));
        float2 _2849 = fract((_2814 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2854 = _2849 + float2(dot(_2849, _2849 + float2(45.31999969482421875)));
        float2 _2862 = fract((_2814 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2867 = _2862 + float2(dot(_2862, _2862 + float2(45.31999969482421875)));
        float2 _2875 = fract((_2814 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2880 = _2875 + float2(dot(_2875, _2875 + float2(45.31999969482421875)));
        float _2828 = _2820.x;
        float2 _2900 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2933 = floor(_2900);
        float2 _2934 = fract(_2900);
        float2 _2939 = (_2934 * _2934) * (float2(3.0) - (_2934 * 2.0));
        float2 _2955 = fract(_2933 * float2(123.339996337890625, 456.209991455078125));
        float2 _2960 = _2955 + float2(dot(_2955, _2955 + float2(45.31999969482421875)));
        float2 _2968 = fract((_2933 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2973 = _2968 + float2(dot(_2968, _2968 + float2(45.31999969482421875)));
        float2 _2981 = fract((_2933 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2986 = _2981 + float2(dot(_2981, _2981 + float2(45.31999969482421875)));
        float2 _2994 = fract((_2933 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2999 = _2994 + float2(dot(_2994, _2994 + float2(45.31999969482421875)));
        float _2947 = _2939.x;
        float2 _3019 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _3052 = floor(_3019);
        float2 _3053 = fract(_3019);
        float2 _3058 = (_3053 * _3053) * (float2(3.0) - (_3053 * 2.0));
        float2 _3074 = fract(_3052 * float2(123.339996337890625, 456.209991455078125));
        float2 _3079 = _3074 + float2(dot(_3074, _3074 + float2(45.31999969482421875)));
        float2 _3087 = fract((_3052 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3092 = _3087 + float2(dot(_3087, _3087 + float2(45.31999969482421875)));
        float2 _3100 = fract((_3052 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3105 = _3100 + float2(dot(_3100, _3100 + float2(45.31999969482421875)));
        float2 _3113 = fract((_3052 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3118 = _3113 + float2(dot(_3113, _3113 + float2(45.31999969482421875)));
        float _3066 = _3058.x;
        float2 _3138 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _3171 = floor(_3138);
        float2 _3172 = fract(_3138);
        float2 _3177 = (_3172 * _3172) * (float2(3.0) - (_3172 * 2.0));
        float2 _3193 = fract(_3171 * float2(123.339996337890625, 456.209991455078125));
        float2 _3198 = _3193 + float2(dot(_3193, _3193 + float2(45.31999969482421875)));
        float2 _3206 = fract((_3171 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3211 = _3206 + float2(dot(_3206, _3206 + float2(45.31999969482421875)));
        float2 _3219 = fract((_3171 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3224 = _3219 + float2(dot(_3219, _3219 + float2(45.31999969482421875)));
        float2 _3232 = fract((_3171 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3237 = _3232 + float2(dot(_3232, _3232 + float2(45.31999969482421875)));
        float _3185 = _3177.x;
        float4 _380 = ((mix(normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)), normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), float4(mix(mix(fract(_2841.x * _2841.y), fract(_2854.x * _2854.y), _2828), mix(fract(_2867.x * _2867.y), fract(_2880.x * _2880.y), _2828), _2820.y) * 0.449999988079071044921875)) * _314) + (mix(normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_2960.x * _2960.y), fract(_2973.x * _2973.y), _2947), mix(fract(_2986.x * _2986.y), fract(_2999.x * _2999.y), _2947), _2939.y) * 0.449999988079071044921875)) * _316)) + (mix(normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_3079.x * _3079.y), fract(_3092.x * _3092.y), _3066), mix(fract(_3105.x * _3105.y), fract(_3118.x * _3118.y), _3066), _3058.y) * 0.449999988079071044921875)) * _319);
        float4 nm = _380 + (mix(normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_3198.x * _3198.y), fract(_3211.x * _3211.y), _3185), mix(fract(_3224.x * _3224.y), fract(_3237.x * _3237.y), _3185), _3177.y) * 0.449999988079071044921875)) * _322);
        float3 _386 = (nm.xyz * 2.0) - float3(1.0);
        float2 _395 = _386.xy * (draw.physical.w * 1.4500000476837158203125);
        float3 _5617 = _386;
        _5617.x = _395.x;
        _5617.y = _395.y;
        float3 _408 = fast::normalize(float3(1.0, (-geomN.x) / precise::max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = fast::normalize(((_408 * _5617.x) + (fast::normalize(cross(geomN, _408)) * _5617.y)) + (geomN * precise::max(_5617.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    float2 _3242 = in.input_worldPosition.xz * 0.04500000178813934326171875;
    int _3243 = 0;
    float _3244 = 0.5;
    float _3245 = 0.0;
    for (;;)
    {
        if (!(_3243 < 3))
        {
            break;
        }
        float2 _3256 = _3242;
        float2 _3276 = floor(_3256);
        float2 _3277 = fract(_3256);
        float2 _3282 = (_3277 * _3277) * (float2(3.0) - (_3277 * 2.0));
        float2 _3298 = fract(_3276 * float2(123.339996337890625, 456.209991455078125));
        float2 _3303 = _3298 + float2(dot(_3298, _3298 + float2(45.31999969482421875)));
        float2 _3311 = fract((_3276 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3316 = _3311 + float2(dot(_3311, _3311 + float2(45.31999969482421875)));
        float2 _3324 = fract((_3276 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3329 = _3324 + float2(dot(_3324, _3324 + float2(45.31999969482421875)));
        float2 _3337 = fract((_3276 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3342 = _3337 + float2(dot(_3337, _3337 + float2(45.31999969482421875)));
        float _3290 = _3282.x;
        float _3258 = _3244;
        _3242 = (_3256 * 2.0299999713897705078125) + float2(17.1000003814697265625, 31.700000762939453125);
        _3243++;
        _3244 = _3258 * 0.5;
        _3245 += (_3258 * mix(mix(fract(_3303.x * _3303.y), fract(_3316.x * _3316.y), _3290), mix(fract(_3329.x * _3329.y), fract(_3342.x * _3342.y), _3290), _3282.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _3245));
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
    float3 _5595 = in.input_worldPosition;
    float3 _5596 = in.input_worldNormal;
    float2 _5597 = in.input_texcoord;
    float2 _5599 = in.input_texcoord1;
    float2 _5600 = in.input_texcoord2;
    float2 _5601 = in.input_texcoord3;
    float3 _3355;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3419 = abs(draw.lightmap.x) - 1.0;
            float2 _3421;
            do
            {
                if (_3419 > 2.5)
                {
                    _3421 = _5601;
                    break;
                }
                if (_3419 > 1.5)
                {
                    _3421 = _5600;
                    break;
                }
                if (_3419 > 0.5)
                {
                    _3421 = _5599;
                    break;
                }
                _3421 = _5597;
                break;
            } while(false);
            float2 _3405 = (_3421 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3444;
            if (draw.lightmap.x < 0.0)
            {
                _3444 = float2(_3405.x, 1.0 - _3405.y);
            }
            else
            {
                _3444 = _3405;
            }
            _3355 = lightmapImage.sample(lightmapImageSmplr, _3444).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            float3 _3356;
            if (dot(_5596, _5596) > 0.0)
            {
                _3356 = fast::normalize(_5596);
            }
            else
            {
                _3356 = float3(0.0, 1.0, 0.0);
            }
            int _3480 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3484 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3493 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3495 = _3480 - 1;
            int _3497 = _3484 - 1;
            float3 _3500 = fast::clamp((_5595 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3493), float(_3495), float(_3497));
            int _3504 = clamp(int(floor(_3500.x)), 0, _3493);
            int _3508 = clamp(int(floor(_3500.y)), 0, _3495);
            int _3512 = clamp(int(floor(_3500.z)), 0, _3497);
            int _3514 = min((_3504 + 1), _3493);
            int _3516 = min((_3508 + 1), _3495);
            int _3518 = min((_3512 + 1), _3497);
            float3 _3523 = _3500 - float3(float(_3504), float(_3508), float(_3512));
            int _3549 = (_3512 * _3480) + _3508;
            int _3545;
            if (draw.probeGrid.z > 0.5)
            {
                _3545 = ((_3480 * _3484) - 1) - _3549;
            }
            else
            {
                _3545 = _3549;
            }
            int _3557 = _3504 * 7;
            float4 _3562 = probeVolumeImage.read(uint2(int2(_3557, _3545)), 0);
            float4 _3569 = probeVolumeImage.read(uint2(int2(_3557 + 1, _3545)), 0);
            float4 _3576 = probeVolumeImage.read(uint2(int2(_3557 + 2, _3545)), 0);
            float4 _3583 = probeVolumeImage.read(uint2(int2(_3557 + 3, _3545)), 0);
            float4 _3590 = probeVolumeImage.read(uint2(int2(_3557 + 4, _3545)), 0);
            float4 _3597 = probeVolumeImage.read(uint2(int2(_3557 + 5, _3545)), 0);
            float _3633 = 1.09254801273345947265625 * _3356.x;
            float3 _3663 = precise::max(((((((((_3562.xyz * 0.2820949852466583251953125) + (float3(_3562.w, _3569.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_3569.zw, _3576.x) * (0.48860299587249755859375 * _3356.z))) + (_3576.yzw * (0.48860299587249755859375 * _3356.x))) + (_3583.xyz * (_3633 * _3356.y))) + (float3(_3583.w, _3590.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_3590.zw, _3597.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3597.yzw * (_3633 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_3557 + 6, _3545)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _3668 = (_3512 * _3480) + _3508;
            int _3664;
            if (draw.probeGrid.z > 0.5)
            {
                _3664 = ((_3480 * _3484) - 1) - _3668;
            }
            else
            {
                _3664 = _3668;
            }
            int _3676 = _3514 * 7;
            float4 _3681 = probeVolumeImage.read(uint2(int2(_3676, _3664)), 0);
            float4 _3688 = probeVolumeImage.read(uint2(int2(_3676 + 1, _3664)), 0);
            float4 _3695 = probeVolumeImage.read(uint2(int2(_3676 + 2, _3664)), 0);
            float4 _3702 = probeVolumeImage.read(uint2(int2(_3676 + 3, _3664)), 0);
            float4 _3709 = probeVolumeImage.read(uint2(int2(_3676 + 4, _3664)), 0);
            float4 _3716 = probeVolumeImage.read(uint2(int2(_3676 + 5, _3664)), 0);
            float _3752 = 1.09254801273345947265625 * _3356.x;
            float3 _3782 = precise::max(((((((((_3681.xyz * 0.2820949852466583251953125) + (float3(_3681.w, _3688.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_3688.zw, _3695.x) * (0.48860299587249755859375 * _3356.z))) + (_3695.yzw * (0.48860299587249755859375 * _3356.x))) + (_3702.xyz * (_3752 * _3356.y))) + (float3(_3702.w, _3709.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_3709.zw, _3716.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3716.yzw * (_3752 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_3676 + 6, _3664)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _3787 = (_3512 * _3480) + _3516;
            int _3783;
            if (draw.probeGrid.z > 0.5)
            {
                _3783 = ((_3480 * _3484) - 1) - _3787;
            }
            else
            {
                _3783 = _3787;
            }
            int _3795 = _3504 * 7;
            float4 _3800 = probeVolumeImage.read(uint2(int2(_3795, _3783)), 0);
            float4 _3807 = probeVolumeImage.read(uint2(int2(_3795 + 1, _3783)), 0);
            float4 _3814 = probeVolumeImage.read(uint2(int2(_3795 + 2, _3783)), 0);
            float4 _3821 = probeVolumeImage.read(uint2(int2(_3795 + 3, _3783)), 0);
            float4 _3828 = probeVolumeImage.read(uint2(int2(_3795 + 4, _3783)), 0);
            float4 _3835 = probeVolumeImage.read(uint2(int2(_3795 + 5, _3783)), 0);
            float _3871 = 1.09254801273345947265625 * _3356.x;
            float3 _3901 = precise::max(((((((((_3800.xyz * 0.2820949852466583251953125) + (float3(_3800.w, _3807.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_3807.zw, _3814.x) * (0.48860299587249755859375 * _3356.z))) + (_3814.yzw * (0.48860299587249755859375 * _3356.x))) + (_3821.xyz * (_3871 * _3356.y))) + (float3(_3821.w, _3828.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_3828.zw, _3835.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3835.yzw * (_3871 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_3795 + 6, _3783)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _3906 = (_3512 * _3480) + _3516;
            int _3902;
            if (draw.probeGrid.z > 0.5)
            {
                _3902 = ((_3480 * _3484) - 1) - _3906;
            }
            else
            {
                _3902 = _3906;
            }
            int _3914 = _3514 * 7;
            float4 _3919 = probeVolumeImage.read(uint2(int2(_3914, _3902)), 0);
            float4 _3926 = probeVolumeImage.read(uint2(int2(_3914 + 1, _3902)), 0);
            float4 _3933 = probeVolumeImage.read(uint2(int2(_3914 + 2, _3902)), 0);
            float4 _3940 = probeVolumeImage.read(uint2(int2(_3914 + 3, _3902)), 0);
            float4 _3947 = probeVolumeImage.read(uint2(int2(_3914 + 4, _3902)), 0);
            float4 _3954 = probeVolumeImage.read(uint2(int2(_3914 + 5, _3902)), 0);
            float _3990 = 1.09254801273345947265625 * _3356.x;
            float3 _4020 = precise::max(((((((((_3919.xyz * 0.2820949852466583251953125) + (float3(_3919.w, _3926.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_3926.zw, _3933.x) * (0.48860299587249755859375 * _3356.z))) + (_3933.yzw * (0.48860299587249755859375 * _3356.x))) + (_3940.xyz * (_3990 * _3356.y))) + (float3(_3940.w, _3947.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_3947.zw, _3954.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3954.yzw * (_3990 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_3914 + 6, _3902)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _4025 = (_3518 * _3480) + _3508;
            int _4021;
            if (draw.probeGrid.z > 0.5)
            {
                _4021 = ((_3480 * _3484) - 1) - _4025;
            }
            else
            {
                _4021 = _4025;
            }
            int _4033 = _3504 * 7;
            float4 _4038 = probeVolumeImage.read(uint2(int2(_4033, _4021)), 0);
            float4 _4045 = probeVolumeImage.read(uint2(int2(_4033 + 1, _4021)), 0);
            float4 _4052 = probeVolumeImage.read(uint2(int2(_4033 + 2, _4021)), 0);
            float4 _4059 = probeVolumeImage.read(uint2(int2(_4033 + 3, _4021)), 0);
            float4 _4066 = probeVolumeImage.read(uint2(int2(_4033 + 4, _4021)), 0);
            float4 _4073 = probeVolumeImage.read(uint2(int2(_4033 + 5, _4021)), 0);
            float _4109 = 1.09254801273345947265625 * _3356.x;
            float3 _4139 = precise::max(((((((((_4038.xyz * 0.2820949852466583251953125) + (float3(_4038.w, _4045.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_4045.zw, _4052.x) * (0.48860299587249755859375 * _3356.z))) + (_4052.yzw * (0.48860299587249755859375 * _3356.x))) + (_4059.xyz * (_4109 * _3356.y))) + (float3(_4059.w, _4066.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_4066.zw, _4073.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4073.yzw * (_4109 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_4033 + 6, _4021)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _4144 = (_3518 * _3480) + _3508;
            int _4140;
            if (draw.probeGrid.z > 0.5)
            {
                _4140 = ((_3480 * _3484) - 1) - _4144;
            }
            else
            {
                _4140 = _4144;
            }
            int _4152 = _3514 * 7;
            float4 _4157 = probeVolumeImage.read(uint2(int2(_4152, _4140)), 0);
            float4 _4164 = probeVolumeImage.read(uint2(int2(_4152 + 1, _4140)), 0);
            float4 _4171 = probeVolumeImage.read(uint2(int2(_4152 + 2, _4140)), 0);
            float4 _4178 = probeVolumeImage.read(uint2(int2(_4152 + 3, _4140)), 0);
            float4 _4185 = probeVolumeImage.read(uint2(int2(_4152 + 4, _4140)), 0);
            float4 _4192 = probeVolumeImage.read(uint2(int2(_4152 + 5, _4140)), 0);
            float _4228 = 1.09254801273345947265625 * _3356.x;
            float3 _4258 = precise::max(((((((((_4157.xyz * 0.2820949852466583251953125) + (float3(_4157.w, _4164.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_4164.zw, _4171.x) * (0.48860299587249755859375 * _3356.z))) + (_4171.yzw * (0.48860299587249755859375 * _3356.x))) + (_4178.xyz * (_4228 * _3356.y))) + (float3(_4178.w, _4185.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_4185.zw, _4192.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4192.yzw * (_4228 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_4152 + 6, _4140)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _4263 = (_3518 * _3480) + _3516;
            int _4259;
            if (draw.probeGrid.z > 0.5)
            {
                _4259 = ((_3480 * _3484) - 1) - _4263;
            }
            else
            {
                _4259 = _4263;
            }
            int _4271 = _3504 * 7;
            float4 _4276 = probeVolumeImage.read(uint2(int2(_4271, _4259)), 0);
            float4 _4283 = probeVolumeImage.read(uint2(int2(_4271 + 1, _4259)), 0);
            float4 _4290 = probeVolumeImage.read(uint2(int2(_4271 + 2, _4259)), 0);
            float4 _4297 = probeVolumeImage.read(uint2(int2(_4271 + 3, _4259)), 0);
            float4 _4304 = probeVolumeImage.read(uint2(int2(_4271 + 4, _4259)), 0);
            float4 _4311 = probeVolumeImage.read(uint2(int2(_4271 + 5, _4259)), 0);
            float _4347 = 1.09254801273345947265625 * _3356.x;
            float3 _4377 = precise::max(((((((((_4276.xyz * 0.2820949852466583251953125) + (float3(_4276.w, _4283.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_4283.zw, _4290.x) * (0.48860299587249755859375 * _3356.z))) + (_4290.yzw * (0.48860299587249755859375 * _3356.x))) + (_4297.xyz * (_4347 * _3356.y))) + (float3(_4297.w, _4304.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_4304.zw, _4311.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4311.yzw * (_4347 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_4271 + 6, _4259)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            int _4382 = (_3518 * _3480) + _3516;
            int _4378;
            if (draw.probeGrid.z > 0.5)
            {
                _4378 = ((_3480 * _3484) - 1) - _4382;
            }
            else
            {
                _4378 = _4382;
            }
            int _4390 = _3514 * 7;
            float4 _4395 = probeVolumeImage.read(uint2(int2(_4390, _4378)), 0);
            float4 _4402 = probeVolumeImage.read(uint2(int2(_4390 + 1, _4378)), 0);
            float4 _4409 = probeVolumeImage.read(uint2(int2(_4390 + 2, _4378)), 0);
            float4 _4416 = probeVolumeImage.read(uint2(int2(_4390 + 3, _4378)), 0);
            float4 _4423 = probeVolumeImage.read(uint2(int2(_4390 + 4, _4378)), 0);
            float4 _4430 = probeVolumeImage.read(uint2(int2(_4390 + 5, _4378)), 0);
            float _4466 = 1.09254801273345947265625 * _3356.x;
            float3 _4496 = precise::max(((((((((_4395.xyz * 0.2820949852466583251953125) + (float3(_4395.w, _4402.xy) * (0.48860299587249755859375 * _3356.y))) + (float3(_4402.zw, _4409.x) * (0.48860299587249755859375 * _3356.z))) + (_4409.yzw * (0.48860299587249755859375 * _3356.x))) + (_4416.xyz * (_4466 * _3356.y))) + (float3(_4416.w, _4423.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (float3(_4423.zw, _4430.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4430.yzw * (_4466 * _3356.z))) + (probeVolumeImage.read(uint2(int2(_4390 + 6, _4378)), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), float3(0.0));
            float3 _3533 = float3(_3523.x);
            float3 _3539 = float3(_3523.y);
            _3355 = mix(mix(mix(_3663, _3782, _3533), mix(_3901, _4020, _3533), _3539), mix(mix(_4139, _4258, _3533), mix(_4377, _4496, _3533), _3539), float3(_3523.z));
            break;
        }
        _3355 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _4504 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _33;
    float vis;
    float mainSunMask_1;
    float3 _4505;
    float _4506;
    float _4573;
    bool _4574;
    int _4575;
    int _4576;
    float _4577;
    float _4578;
    float4x4 _4579;
    bool _4580;
    bool _4581;
    bool _4582;
    float _4583;
    float4x4 _4584;
    float _4980;
    bool _4981;
    float _5183;
    bool _5184;
    float2 _5385;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4504)
        {
            break;
        }
        int _4509 = 2 * i;
        int _4510 = 4 + _4509;
        bool _4515 = draw.environment.data[_4510].w > 0.0;
        if (_4515)
        {
            _4505 = draw.environment.data[_4510].xyz - in.input_worldPosition;
        }
        else
        {
            _4505 = draw.environment.data[_4510].xyz;
        }
        float _4524 = precise::max(length(_4505), 9.9999999747524270787835121154785e-07);
        float3 L = _4505 / float3(_4524);
        if (_4515)
        {
            _4506 = precise::max(1.0 - (_4524 / draw.environment.data[_4510].w), 0.0);
        }
        else
        {
            _4506 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4506 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4509].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4509].xyz * _4506) * _4506;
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
                float _4589 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _4591 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw.shadow.w == 5.0;
                }
                if (_4574)
                {
                    int _4609 = int(draw.cascadeShadow.data[13].x);
                    if (_4609 < 2)
                    {
                        _4573 = 1.0;
                        break;
                    }
                    float4x4 _4970 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _4974 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _4978 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4640 = 1.0 - _4589;
                    float3 _4644 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4640)));
                    _4575 = 0;
                    for (;;)
                    {
                        if (!(_4575 < 3))
                        {
                            _4576 = -1;
                            _4577 = 0.0;
                            break;
                        }
                        if (_4575 >= _4609)
                        {
                            _4576 = -1;
                            _4577 = 0.0;
                            break;
                        }
                        if (_4575 == 0)
                        {
                            _4579 = _4970;
                        }
                        else
                        {
                            if (_4575 == 1)
                            {
                                _4579 = _4974;
                            }
                            else
                            {
                                _4579 = _4978;
                            }
                        }
                        float4 _4669 = float4(_4644, 1.0) * _4579;
                        float _4671 = _4669.w;
                        float3 _4673 = _4669.xyz / float3(_4671);
                        if (_4671 > 0.0)
                        {
                            _4574 = abs(_4673.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4574 = false;
                        }
                        if (_4574)
                        {
                            _4580 = abs(_4673.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4580 = false;
                        }
                        if (_4580)
                        {
                            _4581 = _4673.z >= 0.0;
                        }
                        else
                        {
                            _4581 = false;
                        }
                        if (_4581)
                        {
                            _4582 = _4673.z <= 1.0;
                        }
                        else
                        {
                            _4582 = false;
                        }
                        if (_4582)
                        {
                            _4576 = _4575;
                            _4577 = precise::max(abs(_4673.x), abs(_4673.y));
                            break;
                        }
                        _4575++;
                        continue;
                    }
                    if (_4576 < 0)
                    {
                        _4573 = 1.0;
                        break;
                    }
                    float _4723 = draw.cascadeShadow.data[14].z / float(_4609);
                    float _4728 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4640));
                    bool _4732 = _4576 == 0;
                    if (_4732)
                    {
                        _4578 = 1.0;
                    }
                    else
                    {
                        if (_4576 == 1)
                        {
                            _4578 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4578 = 3.0;
                        }
                    }
                    float _4742 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4640);
                    if (_4732)
                    {
                        _4579 = _4970;
                    }
                    else
                    {
                        if (_4576 == 1)
                        {
                            _4579 = _4974;
                        }
                        else
                        {
                            _4579 = _4978;
                        }
                    }
                    float4 _4762 = float4(draw.cascadeShadow.data[14].x + (float(_4576) * _4723), draw.cascadeShadow.data[14].y, _4723, draw.cascadeShadow.data[14].w);
                    float _4764 = _4728 * _4578;
                    do
                    {
                        float4 _4992 = float4(in.input_worldPosition + (geomN * (_4742 * _4578)), 1.0) * _4579;
                        float _4994 = _4992.w;
                        float3 _4996 = _4992.xyz / float3(_4994);
                        if (_4994 <= 0.0)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = any(abs(_4996.xy) > float2(0.99500000476837158203125));
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z < 0.0;
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z > 1.0;
                        }
                        if (_4981)
                        {
                            _4980 = 1.0;
                            break;
                        }
                        uint2 _5142 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _5149 = float2(float(_5142.x), float(_5142.y));
                        float2 _5022 = _4762.zw * _5149;
                        float2 _5027 = ((_4996.xy * float2(0.5, -0.5)) + float2(0.5)) * _5022;
                        int _4982 = 0;
                        float _4984 = 0.0;
                        int _4983 = 0;
                        for (;;)
                        {
                            if (!(_4982 < 8))
                            {
                                break;
                            }
                            float _5152 = float(_4982);
                            float _5158 = (_5152 * 2.3999631404876708984375) + _4591;
                            float2 _5048 = _4762.xy + (fast::clamp(_5027 + ((float2(cos(_5158), sin(_5158)) * sqrt((_5152 + 0.5) * 0.125)) * 5.5), float2(0.5), _5022 - float2(0.5)) / _5149);
                            float _5050 = _5048.y;
                            _5048.y = mix(_5050, 1.0 - _5050, draw.options.z);
                            float _5165 = dot(shadowImage.sample(shadowImageSmplr, _5048, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_5165 < (_4996.z - _4764))
                            {
                                _4984 += _5165;
                                _4983++;
                            }
                            _4982++;
                            continue;
                        }
                        if (_4983 == 0)
                        {
                            _4980 = 1.0;
                            break;
                        }
                        float _5082 = _4996.z;
                        float _5087 = fast::clamp(1.14999997615814208984375 + (precise::max(_5082 - (_4984 / float(_4983)), 0.0) * (130.0 / _4578)), 1.14999997615814208984375, 7.5);
                        _4982 = 0;
                        float _4986 = 0.0;
                        for (;;)
                        {
                            if (!(_4982 < 16))
                            {
                                break;
                            }
                            float _5168 = float(_4982);
                            float _5174 = (_5168 * 2.3999631404876708984375) + _4591;
                            float2 _5105 = _4762.xy + (fast::clamp(_5027 + ((float2(cos(_5174), sin(_5174)) * sqrt((_5168 + 0.5) * 0.0625)) * _5087), float2(0.5), _5022 - float2(0.5)) / _5149);
                            float _5107 = _5105.y;
                            _5105.y = mix(_5107, 1.0 - _5107, draw.options.z);
                            if ((_5082 - _4764) > dot(shadowImage.sample(shadowImageSmplr, _5105, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4984 = 1.0;
                            }
                            else
                            {
                                _4984 = 0.0;
                            }
                            _4982++;
                            _4986 += _4984;
                            continue;
                        }
                        _4980 = 1.0 - (draw.cascadeShadow.data[13].z * (_4986 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4574 = (_4576 + 1) < _4609;
                    }
                    else
                    {
                        _4574 = false;
                    }
                    if (_4574)
                    {
                        float _4783 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4577);
                        if (_4783 > 0.0)
                        {
                            int _4787 = _4576 + 1;
                            bool _4788 = _4787 == 1;
                            if (_4788)
                            {
                                _4583 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4583 = 3.0;
                            }
                            if (_4788)
                            {
                                _4584 = _4974;
                            }
                            else
                            {
                                _4584 = _4978;
                            }
                            float4 _4802 = float4(draw.cascadeShadow.data[14].x + (float(_4787) * _4723), draw.cascadeShadow.data[14].y, _4723, draw.cascadeShadow.data[14].w);
                            float _4804 = _4728 * _4583;
                            do
                            {
                                float4 _5195 = float4(in.input_worldPosition + (geomN * (_4742 * _4583)), 1.0) * _4584;
                                float _5197 = _5195.w;
                                float3 _5199 = _5195.xyz / float3(_5197);
                                if (_5197 <= 0.0)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = any(abs(_5199.xy) > float2(0.99500000476837158203125));
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z < 0.0;
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z > 1.0;
                                }
                                if (_5184)
                                {
                                    _5183 = 1.0;
                                    break;
                                }
                                uint2 _5345 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _5352 = float2(float(_5345.x), float(_5345.y));
                                float2 _5225 = _4802.zw * _5352;
                                float2 _5230 = ((_5199.xy * float2(0.5, -0.5)) + float2(0.5)) * _5225;
                                int _5185 = 0;
                                float _5187 = 0.0;
                                int _5186 = 0;
                                for (;;)
                                {
                                    if (!(_5185 < 8))
                                    {
                                        break;
                                    }
                                    float _5355 = float(_5185);
                                    float _5361 = (_5355 * 2.3999631404876708984375) + _4591;
                                    float2 _5251 = _4802.xy + (fast::clamp(_5230 + ((float2(cos(_5361), sin(_5361)) * sqrt((_5355 + 0.5) * 0.125)) * 5.5), float2(0.5), _5225 - float2(0.5)) / _5352);
                                    float _5253 = _5251.y;
                                    _5251.y = mix(_5253, 1.0 - _5253, draw.options.z);
                                    float _5368 = dot(shadowImage.sample(shadowImageSmplr, _5251, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_5368 < (_5199.z - _4804))
                                    {
                                        _5187 += _5368;
                                        _5186++;
                                    }
                                    _5185++;
                                    continue;
                                }
                                if (_5186 == 0)
                                {
                                    _5183 = 1.0;
                                    break;
                                }
                                float _5285 = _5199.z;
                                float _5290 = fast::clamp(1.14999997615814208984375 + (precise::max(_5285 - (_5187 / float(_5186)), 0.0) * (130.0 / _4583)), 1.14999997615814208984375, 7.5);
                                _5185 = 0;
                                float _5189 = 0.0;
                                for (;;)
                                {
                                    if (!(_5185 < 16))
                                    {
                                        break;
                                    }
                                    float _5371 = float(_5185);
                                    float _5377 = (_5371 * 2.3999631404876708984375) + _4591;
                                    float2 _5308 = _4802.xy + (fast::clamp(_5230 + ((float2(cos(_5377), sin(_5377)) * sqrt((_5371 + 0.5) * 0.0625)) * _5290), float2(0.5), _5225 - float2(0.5)) / _5352);
                                    float _5310 = _5308.y;
                                    _5308.y = mix(_5310, 1.0 - _5310, draw.options.z);
                                    if ((_5285 - _4804) > dot(shadowImage.sample(shadowImageSmplr, _5308, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5187 = 1.0;
                                    }
                                    else
                                    {
                                        _5187 = 0.0;
                                    }
                                    _5185++;
                                    _5189 += _5187;
                                    continue;
                                }
                                _5183 = 1.0 - (draw.cascadeShadow.data[13].z * (_5189 * 0.0625));
                                break;
                            } while(false);
                            _4573 = mix(_4980, _5183, _4783);
                            break;
                        }
                    }
                    _4573 = _4980;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw.shadow.w == 3.0;
                }
                if (!_4574)
                {
                    _4573 = 1.0;
                    break;
                }
                float _4826 = 1.0 - _4589;
                float _4835 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4826));
                float4 _4839 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4826))), 1.0);
                float _4841 = _4839.w;
                float3 _4843 = _4839.xyz / float3(_4841);
                if (_4841 <= 0.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = any(abs(_4843.xy) > float2(0.99500000476837158203125));
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z < 0.0;
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z > 1.0;
                }
                if (_4574)
                {
                    _4573 = 1.0;
                    break;
                }
                float2 _5390 = (_4843.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5385 = float2(_5390.x, 1.0 - _5390.y);
                }
                else
                {
                    _5385 = _5390;
                }
                uint2 _5409 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4871 = float2(1.0) / float2(float(_5409.x), float(_5409.y));
                _4575 = 0;
                _4577 = 0.0;
                _4576 = 0;
                for (;;)
                {
                    if (!(_4575 < 8))
                    {
                        break;
                    }
                    float _5419 = float(_4575);
                    float _5425 = (_5419 * 2.3999631404876708984375) + _4591;
                    float _5432 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5385 + (((float2(cos(_5425), sin(_5425)) * sqrt((_5419 + 0.5) * 0.125)) * 6.5) * _4871), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5432 < (_4843.z - _4835))
                    {
                        _4577 += _5432;
                        _4576++;
                    }
                    _4575++;
                    continue;
                }
                if (_4576 == 0)
                {
                    _4573 = 1.0;
                    break;
                }
                float _4910 = _4843.z;
                float _4919 = fast::clamp(1.25 + (precise::max(_4910 - (_4577 / float(_4576)), 0.0) * 140.0), 1.25, 8.5);
                _4575 = 0;
                _4578 = 0.0;
                for (;;)
                {
                    if (!(_4575 < 16))
                    {
                        break;
                    }
                    float _5435 = float(_4575);
                    float _5441 = (_5435 * 2.3999631404876708984375) + _4591;
                    if ((_4910 - _4835) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5385 + (((float2(cos(_5441), sin(_5441)) * sqrt((_5435 + 0.5) * 0.0625)) * _4919) * _4871), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4577 = 1.0;
                    }
                    else
                    {
                        _4577 = 0.0;
                    }
                    _4575++;
                    _4578 += _4577;
                    continue;
                }
                _4573 = 1.0 - (draw.shadow.y * (_4578 * 0.0625));
                break;
            } while(false);
            vis = _4573;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _4573) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2013 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2013) * vis) * microShadow);
        specTotal += (((rad * ((powr(precise::max(dot(N, fast::normalize(L + _536)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _2013));
        continue;
    }
    float3 _5461 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5465 = length(_5461);
    float _5473 = (draw.environment.data[1].w * _5465) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5476 = _5461 / float3(precise::max(_5465, 9.9999999747524270787835121154785e-07));
    _5511 = false;
    float3 _5512;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5511 = true;
            _5512 = draw.environment.data[1].xyz;
            break;
        }
        int _5513 = 0;
        float3 _5514;
        for (;;)
        {
            bool _5531_ladder_break = false;
            do
            {
                if (!(_5513 < int(draw.environment.data[0].w)))
                {
                    _5531_ladder_break = true;
                    break;
                }
                int _5542 = 2 * _5513;
                int _5543 = 4 + _5542;
                if (draw.environment.data[_5543].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5514 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5514 = draw.environment.data[_5543].xyz;
                }
                float _5566 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5511 = true;
                _5512 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5542].xyz * draw.environment.data[3].y) * ((1.0 - _5566) / powr(precise::max((1.0 + _5566) - ((2.0 * draw.environment.data[3].z) * dot(_5476, fast::normalize(_5514))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5531_ladder_break = true;
                break;
            } while(false);
            if (_5531_ladder_break)
            {
                break;
            }
            _5513++;
            continue;
        }
        if (_5511)
        {
            break;
        }
        _5511 = true;
        _5512 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5502 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_terrainSplatFragment = float4(mix(mix((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3355 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3355 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _5512, float3(1.0 - exp((-_5473) * _5473))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5502) * _5502))), 1.0);
    return out;
}

