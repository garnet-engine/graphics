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
    bool _5643 = false;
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
    float2 _2376 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2411 = floor(_2376);
    float2 _2412 = fract(_2376);
    float2 _2417 = (_2412 * _2412) * (float2(3.0) - (_2412 * 2.0));
    float2 _2433 = fract(_2411 * float2(123.339996337890625, 456.209991455078125));
    float2 _2438 = _2433 + float2(dot(_2433, _2433 + float2(45.31999969482421875)));
    float2 _2446 = fract((_2411 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2451 = _2446 + float2(dot(_2446, _2446 + float2(45.31999969482421875)));
    float2 _2459 = fract((_2411 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2464 = _2459 + float2(dot(_2459, _2459 + float2(45.31999969482421875)));
    float2 _2472 = fract((_2411 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2477 = _2472 + float2(dot(_2472, _2472 + float2(45.31999969482421875)));
    float _2425 = _2417.x;
    float2 _2497 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2532 = floor(_2497);
    float2 _2533 = fract(_2497);
    float2 _2538 = (_2533 * _2533) * (float2(3.0) - (_2533 * 2.0));
    float2 _2554 = fract(_2532 * float2(123.339996337890625, 456.209991455078125));
    float2 _2559 = _2554 + float2(dot(_2554, _2554 + float2(45.31999969482421875)));
    float2 _2567 = fract((_2532 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2572 = _2567 + float2(dot(_2567, _2567 + float2(45.31999969482421875)));
    float2 _2580 = fract((_2532 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2585 = _2580 + float2(dot(_2580, _2580 + float2(45.31999969482421875)));
    float2 _2593 = fract((_2532 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2598 = _2593 + float2(dot(_2593, _2593 + float2(45.31999969482421875)));
    float _2546 = _2538.x;
    float2 _2618 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2653 = floor(_2618);
    float2 _2654 = fract(_2618);
    float2 _2659 = (_2654 * _2654) * (float2(3.0) - (_2654 * 2.0));
    float2 _2675 = fract(_2653 * float2(123.339996337890625, 456.209991455078125));
    float2 _2680 = _2675 + float2(dot(_2675, _2675 + float2(45.31999969482421875)));
    float2 _2688 = fract((_2653 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2693 = _2688 + float2(dot(_2688, _2688 + float2(45.31999969482421875)));
    float2 _2701 = fract((_2653 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2706 = _2701 + float2(dot(_2701, _2701 + float2(45.31999969482421875)));
    float2 _2714 = fract((_2653 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2719 = _2714 + float2(dot(_2714, _2714 + float2(45.31999969482421875)));
    float _2667 = _2659.x;
    float2 _2739 = in.input_worldPosition.xz * 0.0900000035762786865234375;
    float2 _2774 = floor(_2739);
    float2 _2775 = fract(_2739);
    float2 _2780 = (_2775 * _2775) * (float2(3.0) - (_2775 * 2.0));
    float2 _2796 = fract(_2774 * float2(123.339996337890625, 456.209991455078125));
    float2 _2801 = _2796 + float2(dot(_2796, _2796 + float2(45.31999969482421875)));
    float2 _2809 = fract((_2774 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2814 = _2809 + float2(dot(_2809, _2809 + float2(45.31999969482421875)));
    float2 _2822 = fract((_2774 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2827 = _2822 + float2(dot(_2822, _2822 + float2(45.31999969482421875)));
    float2 _2835 = fract((_2774 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _2840 = _2835 + float2(dot(_2835, _2835 + float2(45.31999969482421875)));
    float _2788 = _2780.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((mix(base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, base.sample(baseSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, float3(mix(mix(fract(_2438.x * _2438.y), fract(_2451.x * _2451.y), _2425), mix(fract(_2464.x * _2464.y), fract(_2477.x * _2477.y), _2425), _2417.y) * 0.449999988079071044921875)) * _314) + (mix(base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2559.x * _2559.y), fract(_2572.x * _2572.y), _2546), mix(fract(_2585.x * _2585.y), fract(_2598.x * _2598.y), _2546), _2538.y) * 0.449999988079071044921875)) * _316)) + (mix(base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2680.x * _2680.y), fract(_2693.x * _2693.y), _2667), mix(fract(_2706.x * _2706.y), fract(_2719.x * _2719.y), _2667), _2659.y) * 0.449999988079071044921875)) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (mix(base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))).xyz, base.sample(baseSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))).xyz, float3(mix(mix(fract(_2801.x * _2801.y), fract(_2814.x * _2814.y), _2788), mix(fract(_2827.x * _2827.y), fract(_2840.x * _2840.y), _2788), _2780.y) * 0.449999988079071044921875)) * _322)) * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        float2 _2860 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _2893 = floor(_2860);
        float2 _2894 = fract(_2860);
        float2 _2899 = (_2894 * _2894) * (float2(3.0) - (_2894 * 2.0));
        float2 _2915 = fract(_2893 * float2(123.339996337890625, 456.209991455078125));
        float2 _2920 = _2915 + float2(dot(_2915, _2915 + float2(45.31999969482421875)));
        float2 _2928 = fract((_2893 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2933 = _2928 + float2(dot(_2928, _2928 + float2(45.31999969482421875)));
        float2 _2941 = fract((_2893 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2946 = _2941 + float2(dot(_2941, _2941 + float2(45.31999969482421875)));
        float2 _2954 = fract((_2893 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2959 = _2954 + float2(dot(_2954, _2954 + float2(45.31999969482421875)));
        float _2907 = _2899.x;
        float2 _2979 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _3012 = floor(_2979);
        float2 _3013 = fract(_2979);
        float2 _3018 = (_3013 * _3013) * (float2(3.0) - (_3013 * 2.0));
        float2 _3034 = fract(_3012 * float2(123.339996337890625, 456.209991455078125));
        float2 _3039 = _3034 + float2(dot(_3034, _3034 + float2(45.31999969482421875)));
        float2 _3047 = fract((_3012 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3052 = _3047 + float2(dot(_3047, _3047 + float2(45.31999969482421875)));
        float2 _3060 = fract((_3012 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3065 = _3060 + float2(dot(_3060, _3060 + float2(45.31999969482421875)));
        float2 _3073 = fract((_3012 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3078 = _3073 + float2(dot(_3073, _3073 + float2(45.31999969482421875)));
        float _3026 = _3018.x;
        float2 _3098 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _3131 = floor(_3098);
        float2 _3132 = fract(_3098);
        float2 _3137 = (_3132 * _3132) * (float2(3.0) - (_3132 * 2.0));
        float2 _3153 = fract(_3131 * float2(123.339996337890625, 456.209991455078125));
        float2 _3158 = _3153 + float2(dot(_3153, _3153 + float2(45.31999969482421875)));
        float2 _3166 = fract((_3131 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3171 = _3166 + float2(dot(_3166, _3166 + float2(45.31999969482421875)));
        float2 _3179 = fract((_3131 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3184 = _3179 + float2(dot(_3179, _3179 + float2(45.31999969482421875)));
        float2 _3192 = fract((_3131 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3197 = _3192 + float2(dot(_3192, _3192 + float2(45.31999969482421875)));
        float _3145 = _3137.x;
        float2 _3217 = in.input_worldPosition.xz * 0.0900000035762786865234375;
        float2 _3250 = floor(_3217);
        float2 _3251 = fract(_3217);
        float2 _3256 = (_3251 * _3251) * (float2(3.0) - (_3251 * 2.0));
        float2 _3272 = fract(_3250 * float2(123.339996337890625, 456.209991455078125));
        float2 _3277 = _3272 + float2(dot(_3272, _3272 + float2(45.31999969482421875)));
        float2 _3285 = fract((_3250 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3290 = _3285 + float2(dot(_3285, _3285 + float2(45.31999969482421875)));
        float2 _3298 = fract((_3250 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3303 = _3298 + float2(dot(_3298, _3298 + float2(45.31999969482421875)));
        float2 _3311 = fract((_3250 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3316 = _3311 + float2(dot(_3311, _3311 + float2(45.31999969482421875)));
        float _3264 = _3256.x;
        float4 _380 = ((mix(normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5)), normalMap.sample(normalMapSmplr, ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), float4(mix(mix(fract(_2920.x * _2920.y), fract(_2933.x * _2933.y), _2907), mix(fract(_2946.x * _2946.y), fract(_2959.x * _2959.y), _2907), _2899.y) * 0.449999988079071044921875)) * _314) + (mix(normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5, 0.0) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_3039.x * _3039.y), fract(_3052.x * _3052.y), _3026), mix(fract(_3065.x * _3065.y), fract(_3078.x * _3078.y), _3026), _3018.y) * 0.449999988079071044921875)) * _316)) + (mix(normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.0, 0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_3158.x * _3158.y), fract(_3171.x * _3171.y), _3145), mix(fract(_3184.x * _3184.y), fract(_3197.x * _3197.y), _3145), _3137.y) * 0.449999988079071044921875)) * _319);
        float4 nm = _380 + (mix(normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract(in.input_worldPosition.xz * _196) * 0.9700000286102294921875)) * 0.5))), normalMap.sample(normalMapSmplr, (float2(0.5) + ((float2(0.014999999664723873138427734375) + (fract((float2((in.input_worldPosition.x * 0.7799999713897705078125) - (in.input_worldPosition.z * 0.62000000476837158203125), (in.input_worldPosition.x * 0.62000000476837158203125) + (in.input_worldPosition.z * 0.7799999713897705078125)) + float2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5))), float4(mix(mix(fract(_3277.x * _3277.y), fract(_3290.x * _3290.y), _3264), mix(fract(_3303.x * _3303.y), fract(_3316.x * _3316.y), _3264), _3256.y) * 0.449999988079071044921875)) * _322);
        float3 _386 = (nm.xyz * 2.0) - float3(1.0);
        float2 _395 = _386.xy * (draw.physical.w * 1.4500000476837158203125);
        float3 _5749 = _386;
        _5749.x = _395.x;
        _5749.y = _395.y;
        float3 _408 = fast::normalize(float3(1.0, (-geomN.x) / precise::max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = fast::normalize(((_408 * _5749.x) + (fast::normalize(cross(geomN, _408)) * _5749.y)) + (geomN * precise::max(_5749.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    float2 _3321 = in.input_worldPosition.xz * 0.04500000178813934326171875;
    int _3322 = 0;
    float _3323 = 0.5;
    float _3324 = 0.0;
    for (;;)
    {
        if (!(_3322 < 3))
        {
            break;
        }
        float2 _3335 = _3321;
        float2 _3355 = floor(_3335);
        float2 _3356 = fract(_3335);
        float2 _3361 = (_3356 * _3356) * (float2(3.0) - (_3356 * 2.0));
        float2 _3377 = fract(_3355 * float2(123.339996337890625, 456.209991455078125));
        float2 _3382 = _3377 + float2(dot(_3377, _3377 + float2(45.31999969482421875)));
        float2 _3390 = fract((_3355 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3395 = _3390 + float2(dot(_3390, _3390 + float2(45.31999969482421875)));
        float2 _3403 = fract((_3355 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3408 = _3403 + float2(dot(_3403, _3403 + float2(45.31999969482421875)));
        float2 _3416 = fract((_3355 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3421 = _3416 + float2(dot(_3416, _3416 + float2(45.31999969482421875)));
        float _3369 = _3361.x;
        float _3337 = _3323;
        _3321 = (_3335 * 2.0299999713897705078125) + float2(17.1000003814697265625, 31.700000762939453125);
        _3322++;
        _3323 = _3337 * 0.5;
        _3324 += (_3337 * mix(mix(fract(_3382.x * _3382.y), fract(_3395.x * _3395.y), _3369), mix(fract(_3408.x * _3408.y), fract(_3421.x * _3421.y), _3369), _3361.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _3324));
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
    float3 _5727 = in.input_worldPosition;
    float3 _5728 = in.input_worldNormal;
    float2 _5729 = in.input_texcoord;
    float2 _5731 = in.input_texcoord1;
    float2 _5732 = in.input_texcoord2;
    float2 _5733 = in.input_texcoord3;
    float3 _3434;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3521 = abs(draw.lightmap.x) - 1.0;
            float2 _3523;
            do
            {
                if (_3521 > 2.5)
                {
                    _3523 = _5733;
                    break;
                }
                if (_3521 > 1.5)
                {
                    _3523 = _5732;
                    break;
                }
                if (_3521 > 0.5)
                {
                    _3523 = _5731;
                    break;
                }
                _3523 = _5729;
                break;
            } while(false);
            float2 _3507 = (_3523 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3546;
            if (draw.lightmap.x < 0.0)
            {
                _3546 = float2(_3507.x, 1.0 - _3507.y);
            }
            else
            {
                _3546 = _3507;
            }
            _3434 = lightmapImage.sample(lightmapImageSmplr, _3546).xyz * draw.lightmap.y;
            break;
        }
        float3 _3435;
        if (dot(_5728, _5728) > 0.0)
        {
            _3435 = fast::normalize(_5728);
        }
        else
        {
            _3435 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3582 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3586 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3595 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3597 = _3582 - 1;
            int _3599 = _3586 - 1;
            float3 _3602 = fast::clamp((_5727 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3595), float(_3597), float(_3599));
            int _3606 = clamp(int(floor(_3602.x)), 0, _3595);
            int _3610 = clamp(int(floor(_3602.y)), 0, _3597);
            int _3614 = clamp(int(floor(_3602.z)), 0, _3599);
            int _3616 = min((_3606 + 1), _3595);
            int _3618 = min((_3610 + 1), _3597);
            int _3620 = min((_3614 + 1), _3599);
            float3 _3625 = _3602 - float3(float(_3606), float(_3610), float(_3614));
            int _3651 = (_3614 * _3582) + _3610;
            int _3647;
            if (draw.probeGrid.z > 0.5)
            {
                _3647 = ((_3582 * _3586) - 1) - _3651;
            }
            else
            {
                _3647 = _3651;
            }
            int _3659 = _3606 * 7;
            float4 _3664 = probeVolumeImage.read(uint2(int2(_3659, _3647)), 0);
            float4 _3671 = probeVolumeImage.read(uint2(int2(_3659 + 1, _3647)), 0);
            float4 _3678 = probeVolumeImage.read(uint2(int2(_3659 + 2, _3647)), 0);
            float4 _3685 = probeVolumeImage.read(uint2(int2(_3659 + 3, _3647)), 0);
            float4 _3692 = probeVolumeImage.read(uint2(int2(_3659 + 4, _3647)), 0);
            float4 _3699 = probeVolumeImage.read(uint2(int2(_3659 + 5, _3647)), 0);
            float _3735 = 1.09254801273345947265625 * _3435.x;
            float3 _3765 = precise::max(((((((((_3664.xyz * 0.2820949852466583251953125) + (float3(_3664.w, _3671.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_3671.zw, _3678.x) * (0.48860299587249755859375 * _3435.z))) + (_3678.yzw * (0.48860299587249755859375 * _3435.x))) + (_3685.xyz * (_3735 * _3435.y))) + (float3(_3685.w, _3692.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_3692.zw, _3699.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_3699.yzw * (_3735 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_3659 + 6, _3647)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _3770 = (_3614 * _3582) + _3610;
            int _3766;
            if (draw.probeGrid.z > 0.5)
            {
                _3766 = ((_3582 * _3586) - 1) - _3770;
            }
            else
            {
                _3766 = _3770;
            }
            int _3778 = _3616 * 7;
            float4 _3783 = probeVolumeImage.read(uint2(int2(_3778, _3766)), 0);
            float4 _3790 = probeVolumeImage.read(uint2(int2(_3778 + 1, _3766)), 0);
            float4 _3797 = probeVolumeImage.read(uint2(int2(_3778 + 2, _3766)), 0);
            float4 _3804 = probeVolumeImage.read(uint2(int2(_3778 + 3, _3766)), 0);
            float4 _3811 = probeVolumeImage.read(uint2(int2(_3778 + 4, _3766)), 0);
            float4 _3818 = probeVolumeImage.read(uint2(int2(_3778 + 5, _3766)), 0);
            float _3854 = 1.09254801273345947265625 * _3435.x;
            float3 _3884 = precise::max(((((((((_3783.xyz * 0.2820949852466583251953125) + (float3(_3783.w, _3790.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_3790.zw, _3797.x) * (0.48860299587249755859375 * _3435.z))) + (_3797.yzw * (0.48860299587249755859375 * _3435.x))) + (_3804.xyz * (_3854 * _3435.y))) + (float3(_3804.w, _3811.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_3811.zw, _3818.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_3818.yzw * (_3854 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_3778 + 6, _3766)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _3889 = (_3614 * _3582) + _3618;
            int _3885;
            if (draw.probeGrid.z > 0.5)
            {
                _3885 = ((_3582 * _3586) - 1) - _3889;
            }
            else
            {
                _3885 = _3889;
            }
            int _3897 = _3606 * 7;
            float4 _3902 = probeVolumeImage.read(uint2(int2(_3897, _3885)), 0);
            float4 _3909 = probeVolumeImage.read(uint2(int2(_3897 + 1, _3885)), 0);
            float4 _3916 = probeVolumeImage.read(uint2(int2(_3897 + 2, _3885)), 0);
            float4 _3923 = probeVolumeImage.read(uint2(int2(_3897 + 3, _3885)), 0);
            float4 _3930 = probeVolumeImage.read(uint2(int2(_3897 + 4, _3885)), 0);
            float4 _3937 = probeVolumeImage.read(uint2(int2(_3897 + 5, _3885)), 0);
            float _3973 = 1.09254801273345947265625 * _3435.x;
            float3 _4003 = precise::max(((((((((_3902.xyz * 0.2820949852466583251953125) + (float3(_3902.w, _3909.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_3909.zw, _3916.x) * (0.48860299587249755859375 * _3435.z))) + (_3916.yzw * (0.48860299587249755859375 * _3435.x))) + (_3923.xyz * (_3973 * _3435.y))) + (float3(_3923.w, _3930.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_3930.zw, _3937.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_3937.yzw * (_3973 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_3897 + 6, _3885)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _4008 = (_3614 * _3582) + _3618;
            int _4004;
            if (draw.probeGrid.z > 0.5)
            {
                _4004 = ((_3582 * _3586) - 1) - _4008;
            }
            else
            {
                _4004 = _4008;
            }
            int _4016 = _3616 * 7;
            float4 _4021 = probeVolumeImage.read(uint2(int2(_4016, _4004)), 0);
            float4 _4028 = probeVolumeImage.read(uint2(int2(_4016 + 1, _4004)), 0);
            float4 _4035 = probeVolumeImage.read(uint2(int2(_4016 + 2, _4004)), 0);
            float4 _4042 = probeVolumeImage.read(uint2(int2(_4016 + 3, _4004)), 0);
            float4 _4049 = probeVolumeImage.read(uint2(int2(_4016 + 4, _4004)), 0);
            float4 _4056 = probeVolumeImage.read(uint2(int2(_4016 + 5, _4004)), 0);
            float _4092 = 1.09254801273345947265625 * _3435.x;
            float3 _4122 = precise::max(((((((((_4021.xyz * 0.2820949852466583251953125) + (float3(_4021.w, _4028.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_4028.zw, _4035.x) * (0.48860299587249755859375 * _3435.z))) + (_4035.yzw * (0.48860299587249755859375 * _3435.x))) + (_4042.xyz * (_4092 * _3435.y))) + (float3(_4042.w, _4049.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_4049.zw, _4056.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_4056.yzw * (_4092 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_4016 + 6, _4004)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _4127 = (_3620 * _3582) + _3610;
            int _4123;
            if (draw.probeGrid.z > 0.5)
            {
                _4123 = ((_3582 * _3586) - 1) - _4127;
            }
            else
            {
                _4123 = _4127;
            }
            int _4135 = _3606 * 7;
            float4 _4140 = probeVolumeImage.read(uint2(int2(_4135, _4123)), 0);
            float4 _4147 = probeVolumeImage.read(uint2(int2(_4135 + 1, _4123)), 0);
            float4 _4154 = probeVolumeImage.read(uint2(int2(_4135 + 2, _4123)), 0);
            float4 _4161 = probeVolumeImage.read(uint2(int2(_4135 + 3, _4123)), 0);
            float4 _4168 = probeVolumeImage.read(uint2(int2(_4135 + 4, _4123)), 0);
            float4 _4175 = probeVolumeImage.read(uint2(int2(_4135 + 5, _4123)), 0);
            float _4211 = 1.09254801273345947265625 * _3435.x;
            float3 _4241 = precise::max(((((((((_4140.xyz * 0.2820949852466583251953125) + (float3(_4140.w, _4147.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_4147.zw, _4154.x) * (0.48860299587249755859375 * _3435.z))) + (_4154.yzw * (0.48860299587249755859375 * _3435.x))) + (_4161.xyz * (_4211 * _3435.y))) + (float3(_4161.w, _4168.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_4168.zw, _4175.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_4175.yzw * (_4211 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_4135 + 6, _4123)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _4246 = (_3620 * _3582) + _3610;
            int _4242;
            if (draw.probeGrid.z > 0.5)
            {
                _4242 = ((_3582 * _3586) - 1) - _4246;
            }
            else
            {
                _4242 = _4246;
            }
            int _4254 = _3616 * 7;
            float4 _4259 = probeVolumeImage.read(uint2(int2(_4254, _4242)), 0);
            float4 _4266 = probeVolumeImage.read(uint2(int2(_4254 + 1, _4242)), 0);
            float4 _4273 = probeVolumeImage.read(uint2(int2(_4254 + 2, _4242)), 0);
            float4 _4280 = probeVolumeImage.read(uint2(int2(_4254 + 3, _4242)), 0);
            float4 _4287 = probeVolumeImage.read(uint2(int2(_4254 + 4, _4242)), 0);
            float4 _4294 = probeVolumeImage.read(uint2(int2(_4254 + 5, _4242)), 0);
            float _4330 = 1.09254801273345947265625 * _3435.x;
            float3 _4360 = precise::max(((((((((_4259.xyz * 0.2820949852466583251953125) + (float3(_4259.w, _4266.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_4266.zw, _4273.x) * (0.48860299587249755859375 * _3435.z))) + (_4273.yzw * (0.48860299587249755859375 * _3435.x))) + (_4280.xyz * (_4330 * _3435.y))) + (float3(_4280.w, _4287.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_4287.zw, _4294.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_4294.yzw * (_4330 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_4254 + 6, _4242)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _4365 = (_3620 * _3582) + _3618;
            int _4361;
            if (draw.probeGrid.z > 0.5)
            {
                _4361 = ((_3582 * _3586) - 1) - _4365;
            }
            else
            {
                _4361 = _4365;
            }
            int _4373 = _3606 * 7;
            float4 _4378 = probeVolumeImage.read(uint2(int2(_4373, _4361)), 0);
            float4 _4385 = probeVolumeImage.read(uint2(int2(_4373 + 1, _4361)), 0);
            float4 _4392 = probeVolumeImage.read(uint2(int2(_4373 + 2, _4361)), 0);
            float4 _4399 = probeVolumeImage.read(uint2(int2(_4373 + 3, _4361)), 0);
            float4 _4406 = probeVolumeImage.read(uint2(int2(_4373 + 4, _4361)), 0);
            float4 _4413 = probeVolumeImage.read(uint2(int2(_4373 + 5, _4361)), 0);
            float _4449 = 1.09254801273345947265625 * _3435.x;
            float3 _4479 = precise::max(((((((((_4378.xyz * 0.2820949852466583251953125) + (float3(_4378.w, _4385.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_4385.zw, _4392.x) * (0.48860299587249755859375 * _3435.z))) + (_4392.yzw * (0.48860299587249755859375 * _3435.x))) + (_4399.xyz * (_4449 * _3435.y))) + (float3(_4399.w, _4406.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_4406.zw, _4413.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_4413.yzw * (_4449 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_4373 + 6, _4361)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            int _4484 = (_3620 * _3582) + _3618;
            int _4480;
            if (draw.probeGrid.z > 0.5)
            {
                _4480 = ((_3582 * _3586) - 1) - _4484;
            }
            else
            {
                _4480 = _4484;
            }
            int _4492 = _3616 * 7;
            float4 _4497 = probeVolumeImage.read(uint2(int2(_4492, _4480)), 0);
            float4 _4504 = probeVolumeImage.read(uint2(int2(_4492 + 1, _4480)), 0);
            float4 _4511 = probeVolumeImage.read(uint2(int2(_4492 + 2, _4480)), 0);
            float4 _4518 = probeVolumeImage.read(uint2(int2(_4492 + 3, _4480)), 0);
            float4 _4525 = probeVolumeImage.read(uint2(int2(_4492 + 4, _4480)), 0);
            float4 _4532 = probeVolumeImage.read(uint2(int2(_4492 + 5, _4480)), 0);
            float _4568 = 1.09254801273345947265625 * _3435.x;
            float3 _4598 = precise::max(((((((((_4497.xyz * 0.2820949852466583251953125) + (float3(_4497.w, _4504.xy) * (0.48860299587249755859375 * _3435.y))) + (float3(_4504.zw, _4511.x) * (0.48860299587249755859375 * _3435.z))) + (_4511.yzw * (0.48860299587249755859375 * _3435.x))) + (_4518.xyz * (_4568 * _3435.y))) + (float3(_4518.w, _4525.xy) * ((1.09254801273345947265625 * _3435.y) * _3435.z))) + (float3(_4525.zw, _4532.x) * (0.3153919875621795654296875 * (((3.0 * _3435.z) * _3435.z) - 1.0)))) + (_4532.yzw * (_4568 * _3435.z))) + (probeVolumeImage.read(uint2(int2(_4492 + 6, _4480)), 0).xyz * (0.546274006366729736328125 * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), float3(0.0));
            float3 _3635 = float3(_3625.x);
            float3 _3641 = float3(_3625.y);
            _3434 = mix(mix(mix(_3765, _3884, _3635), mix(_4003, _4122, _3635), _3641), mix(mix(_4241, _4360, _3635), mix(_4479, _4598, _3635), _3641), float3(_3625.z));
            break;
        }
        float3 _4602 = _3435 * _3435;
        float3 _4599;
        if (_3435.x >= 0.0)
        {
            _4599 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4599 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4609 = _4599;
        if (_3435.y >= 0.0)
        {
            _4599 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4599 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4617 = _4599;
        if (_3435.z >= 0.0)
        {
            _4599 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4599 = draw.diffuseProbe.data[5].xyz;
        }
        _3434 = draw.environment.data[0].xyz + (((_4609 * _4602.x) + (_4617 * _4602.y)) + (_4599 * _4602.z));
        break;
    } while(false);
    int _4636 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _33;
    float vis;
    float mainSunMask_1;
    float3 _4637;
    float _4638;
    float _4705;
    bool _4706;
    int _4707;
    int _4708;
    float _4709;
    float _4710;
    float4x4 _4711;
    bool _4712;
    bool _4713;
    bool _4714;
    float _4715;
    float4x4 _4716;
    float _5112;
    bool _5113;
    float _5315;
    bool _5316;
    float2 _5517;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4636)
        {
            break;
        }
        int _4641 = 2 * i;
        int _4642 = 4 + _4641;
        bool _4647 = draw.environment.data[_4642].w > 0.0;
        if (_4647)
        {
            _4637 = draw.environment.data[_4642].xyz - in.input_worldPosition;
        }
        else
        {
            _4637 = draw.environment.data[_4642].xyz;
        }
        float _4656 = precise::max(length(_4637), 9.9999999747524270787835121154785e-07);
        float3 L = _4637 / float3(_4656);
        if (_4647)
        {
            _4638 = precise::max(1.0 - (_4656 / draw.environment.data[_4642].w), 0.0);
        }
        else
        {
            _4638 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4638 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4641].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4641].xyz * _4638) * _4638;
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
                float _4721 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _4723 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = draw.shadow.w == 5.0;
                }
                if (_4706)
                {
                    int _4741 = int(draw.cascadeShadow.data[13].x);
                    if (_4741 < 2)
                    {
                        _4705 = 1.0;
                        break;
                    }
                    float4x4 _5102 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _5106 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _5110 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4772 = 1.0 - _4721;
                    float3 _4776 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4772)));
                    _4707 = 0;
                    for (;;)
                    {
                        if (!(_4707 < 3))
                        {
                            _4708 = -1;
                            _4709 = 0.0;
                            break;
                        }
                        if (_4707 >= _4741)
                        {
                            _4708 = -1;
                            _4709 = 0.0;
                            break;
                        }
                        if (_4707 == 0)
                        {
                            _4711 = _5102;
                        }
                        else
                        {
                            if (_4707 == 1)
                            {
                                _4711 = _5106;
                            }
                            else
                            {
                                _4711 = _5110;
                            }
                        }
                        float4 _4801 = float4(_4776, 1.0) * _4711;
                        float _4803 = _4801.w;
                        float3 _4805 = _4801.xyz / float3(_4803);
                        if (_4803 > 0.0)
                        {
                            _4706 = abs(_4805.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4706 = false;
                        }
                        if (_4706)
                        {
                            _4712 = abs(_4805.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4712 = false;
                        }
                        if (_4712)
                        {
                            _4713 = _4805.z >= 0.0;
                        }
                        else
                        {
                            _4713 = false;
                        }
                        if (_4713)
                        {
                            _4714 = _4805.z <= 1.0;
                        }
                        else
                        {
                            _4714 = false;
                        }
                        if (_4714)
                        {
                            _4708 = _4707;
                            _4709 = precise::max(abs(_4805.x), abs(_4805.y));
                            break;
                        }
                        _4707++;
                        continue;
                    }
                    if (_4708 < 0)
                    {
                        _4705 = 1.0;
                        break;
                    }
                    float _4855 = draw.cascadeShadow.data[14].z / float(_4741);
                    float _4860 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4772));
                    bool _4864 = _4708 == 0;
                    if (_4864)
                    {
                        _4710 = 1.0;
                    }
                    else
                    {
                        if (_4708 == 1)
                        {
                            _4710 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4710 = 3.0;
                        }
                    }
                    float _4874 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4772);
                    if (_4864)
                    {
                        _4711 = _5102;
                    }
                    else
                    {
                        if (_4708 == 1)
                        {
                            _4711 = _5106;
                        }
                        else
                        {
                            _4711 = _5110;
                        }
                    }
                    float4 _4894 = float4(draw.cascadeShadow.data[14].x + (float(_4708) * _4855), draw.cascadeShadow.data[14].y, _4855, draw.cascadeShadow.data[14].w);
                    float _4896 = _4860 * _4710;
                    do
                    {
                        float4 _5124 = float4(in.input_worldPosition + (geomN * (_4874 * _4710)), 1.0) * _4711;
                        float _5126 = _5124.w;
                        float3 _5128 = _5124.xyz / float3(_5126);
                        if (_5126 <= 0.0)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            _5113 = any(abs(_5128.xy) > float2(0.99500000476837158203125));
                        }
                        if (_5113)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            _5113 = _5128.z < 0.0;
                        }
                        if (_5113)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            _5113 = _5128.z > 1.0;
                        }
                        if (_5113)
                        {
                            _5112 = 1.0;
                            break;
                        }
                        uint2 _5274 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _5281 = float2(float(_5274.x), float(_5274.y));
                        float2 _5154 = _4894.zw * _5281;
                        float2 _5159 = ((_5128.xy * float2(0.5, -0.5)) + float2(0.5)) * _5154;
                        int _5114 = 0;
                        float _5116 = 0.0;
                        int _5115 = 0;
                        for (;;)
                        {
                            if (!(_5114 < 8))
                            {
                                break;
                            }
                            float _5284 = float(_5114);
                            float _5290 = (_5284 * 2.3999631404876708984375) + _4723;
                            float2 _5180 = _4894.xy + (fast::clamp(_5159 + ((float2(cos(_5290), sin(_5290)) * sqrt((_5284 + 0.5) * 0.125)) * 5.5), float2(0.5), _5154 - float2(0.5)) / _5281);
                            float _5182 = _5180.y;
                            _5180.y = mix(_5182, 1.0 - _5182, draw.options.z);
                            float _5297 = dot(shadowImage.sample(shadowImageSmplr, _5180, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_5297 < (_5128.z - _4896))
                            {
                                _5116 += _5297;
                                _5115++;
                            }
                            _5114++;
                            continue;
                        }
                        if (_5115 == 0)
                        {
                            _5112 = 1.0;
                            break;
                        }
                        float _5214 = _5128.z;
                        float _5219 = fast::clamp(1.14999997615814208984375 + (precise::max(_5214 - (_5116 / float(_5115)), 0.0) * (130.0 / _4710)), 1.14999997615814208984375, 7.5);
                        _5114 = 0;
                        float _5118 = 0.0;
                        for (;;)
                        {
                            if (!(_5114 < 16))
                            {
                                break;
                            }
                            float _5300 = float(_5114);
                            float _5306 = (_5300 * 2.3999631404876708984375) + _4723;
                            float2 _5237 = _4894.xy + (fast::clamp(_5159 + ((float2(cos(_5306), sin(_5306)) * sqrt((_5300 + 0.5) * 0.0625)) * _5219), float2(0.5), _5154 - float2(0.5)) / _5281);
                            float _5239 = _5237.y;
                            _5237.y = mix(_5239, 1.0 - _5239, draw.options.z);
                            if ((_5214 - _4896) > dot(shadowImage.sample(shadowImageSmplr, _5237, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _5116 = 1.0;
                            }
                            else
                            {
                                _5116 = 0.0;
                            }
                            _5114++;
                            _5118 += _5116;
                            continue;
                        }
                        _5112 = 1.0 - (draw.cascadeShadow.data[13].z * (_5118 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4706 = (_4708 + 1) < _4741;
                    }
                    else
                    {
                        _4706 = false;
                    }
                    if (_4706)
                    {
                        float _4915 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4709);
                        if (_4915 > 0.0)
                        {
                            int _4919 = _4708 + 1;
                            bool _4920 = _4919 == 1;
                            if (_4920)
                            {
                                _4715 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4715 = 3.0;
                            }
                            if (_4920)
                            {
                                _4716 = _5106;
                            }
                            else
                            {
                                _4716 = _5110;
                            }
                            float4 _4934 = float4(draw.cascadeShadow.data[14].x + (float(_4919) * _4855), draw.cascadeShadow.data[14].y, _4855, draw.cascadeShadow.data[14].w);
                            float _4936 = _4860 * _4715;
                            do
                            {
                                float4 _5327 = float4(in.input_worldPosition + (geomN * (_4874 * _4715)), 1.0) * _4716;
                                float _5329 = _5327.w;
                                float3 _5331 = _5327.xyz / float3(_5329);
                                if (_5329 <= 0.0)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    _5316 = any(abs(_5331.xy) > float2(0.99500000476837158203125));
                                }
                                if (_5316)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    _5316 = _5331.z < 0.0;
                                }
                                if (_5316)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    _5316 = _5331.z > 1.0;
                                }
                                if (_5316)
                                {
                                    _5315 = 1.0;
                                    break;
                                }
                                uint2 _5477 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _5484 = float2(float(_5477.x), float(_5477.y));
                                float2 _5357 = _4934.zw * _5484;
                                float2 _5362 = ((_5331.xy * float2(0.5, -0.5)) + float2(0.5)) * _5357;
                                int _5317 = 0;
                                float _5319 = 0.0;
                                int _5318 = 0;
                                for (;;)
                                {
                                    if (!(_5317 < 8))
                                    {
                                        break;
                                    }
                                    float _5487 = float(_5317);
                                    float _5493 = (_5487 * 2.3999631404876708984375) + _4723;
                                    float2 _5383 = _4934.xy + (fast::clamp(_5362 + ((float2(cos(_5493), sin(_5493)) * sqrt((_5487 + 0.5) * 0.125)) * 5.5), float2(0.5), _5357 - float2(0.5)) / _5484);
                                    float _5385 = _5383.y;
                                    _5383.y = mix(_5385, 1.0 - _5385, draw.options.z);
                                    float _5500 = dot(shadowImage.sample(shadowImageSmplr, _5383, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_5500 < (_5331.z - _4936))
                                    {
                                        _5319 += _5500;
                                        _5318++;
                                    }
                                    _5317++;
                                    continue;
                                }
                                if (_5318 == 0)
                                {
                                    _5315 = 1.0;
                                    break;
                                }
                                float _5417 = _5331.z;
                                float _5422 = fast::clamp(1.14999997615814208984375 + (precise::max(_5417 - (_5319 / float(_5318)), 0.0) * (130.0 / _4715)), 1.14999997615814208984375, 7.5);
                                _5317 = 0;
                                float _5321 = 0.0;
                                for (;;)
                                {
                                    if (!(_5317 < 16))
                                    {
                                        break;
                                    }
                                    float _5503 = float(_5317);
                                    float _5509 = (_5503 * 2.3999631404876708984375) + _4723;
                                    float2 _5440 = _4934.xy + (fast::clamp(_5362 + ((float2(cos(_5509), sin(_5509)) * sqrt((_5503 + 0.5) * 0.0625)) * _5422), float2(0.5), _5357 - float2(0.5)) / _5484);
                                    float _5442 = _5440.y;
                                    _5440.y = mix(_5442, 1.0 - _5442, draw.options.z);
                                    if ((_5417 - _4936) > dot(shadowImage.sample(shadowImageSmplr, _5440, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5319 = 1.0;
                                    }
                                    else
                                    {
                                        _5319 = 0.0;
                                    }
                                    _5317++;
                                    _5321 += _5319;
                                    continue;
                                }
                                _5315 = 1.0 - (draw.cascadeShadow.data[13].z * (_5321 * 0.0625));
                                break;
                            } while(false);
                            _4705 = mix(_5112, _5315, _4915);
                            break;
                        }
                    }
                    _4705 = _5112;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = draw.shadow.w == 3.0;
                }
                if (!_4706)
                {
                    _4705 = 1.0;
                    break;
                }
                float _4958 = 1.0 - _4721;
                float _4967 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4958));
                float4 _4971 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4958))), 1.0);
                float _4973 = _4971.w;
                float3 _4975 = _4971.xyz / float3(_4973);
                if (_4973 <= 0.0)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = any(abs(_4975.xy) > float2(0.99500000476837158203125));
                }
                if (_4706)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = _4975.z < 0.0;
                }
                if (_4706)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = _4975.z > 1.0;
                }
                if (_4706)
                {
                    _4705 = 1.0;
                    break;
                }
                float2 _5522 = (_4975.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5517 = float2(_5522.x, 1.0 - _5522.y);
                }
                else
                {
                    _5517 = _5522;
                }
                uint2 _5541 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _5003 = float2(1.0) / float2(float(_5541.x), float(_5541.y));
                _4707 = 0;
                _4709 = 0.0;
                _4708 = 0;
                for (;;)
                {
                    if (!(_4707 < 8))
                    {
                        break;
                    }
                    float _5551 = float(_4707);
                    float _5557 = (_5551 * 2.3999631404876708984375) + _4723;
                    float _5564 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5517 + (((float2(cos(_5557), sin(_5557)) * sqrt((_5551 + 0.5) * 0.125)) * 6.5) * _5003), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5564 < (_4975.z - _4967))
                    {
                        _4709 += _5564;
                        _4708++;
                    }
                    _4707++;
                    continue;
                }
                if (_4708 == 0)
                {
                    _4705 = 1.0;
                    break;
                }
                float _5042 = _4975.z;
                float _5051 = fast::clamp(1.25 + (precise::max(_5042 - (_4709 / float(_4708)), 0.0) * 140.0), 1.25, 8.5);
                _4707 = 0;
                _4710 = 0.0;
                for (;;)
                {
                    if (!(_4707 < 16))
                    {
                        break;
                    }
                    float _5567 = float(_4707);
                    float _5573 = (_5567 * 2.3999631404876708984375) + _4723;
                    if ((_5042 - _4967) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5517 + (((float2(cos(_5573), sin(_5573)) * sqrt((_5567 + 0.5) * 0.0625)) * _5051) * _5003), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4709 = 1.0;
                    }
                    else
                    {
                        _4709 = 0.0;
                    }
                    _4707++;
                    _4710 += _4709;
                    continue;
                }
                _4705 = 1.0 - (draw.shadow.y * (_4710 * 0.0625));
                break;
            } while(false);
            vis = _4705;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _4705) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2092 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2092) * vis) * microShadow);
        specTotal += (((rad * ((powr(precise::max(dot(N, fast::normalize(L + _536)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _2092));
        continue;
    }
    float3 _5593 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5597 = length(_5593);
    float _5605 = (draw.environment.data[1].w * _5597) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5608 = _5593 / float3(precise::max(_5597, 9.9999999747524270787835121154785e-07));
    _5643 = false;
    float3 _5644;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5643 = true;
            _5644 = draw.environment.data[1].xyz;
            break;
        }
        int _5645 = 0;
        float3 _5646;
        for (;;)
        {
            bool _5663_ladder_break = false;
            do
            {
                if (!(_5645 < int(draw.environment.data[0].w)))
                {
                    _5663_ladder_break = true;
                    break;
                }
                int _5674 = 2 * _5645;
                int _5675 = 4 + _5674;
                if (draw.environment.data[_5675].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5646 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5646 = draw.environment.data[_5675].xyz;
                }
                float _5698 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5643 = true;
                _5644 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5674].xyz * draw.environment.data[3].y) * ((1.0 - _5698) / powr(precise::max((1.0 + _5698) - ((2.0 * draw.environment.data[3].z) * dot(_5608, fast::normalize(_5646))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5663_ladder_break = true;
                break;
            } while(false);
            if (_5663_ladder_break)
            {
                break;
            }
            _5645++;
            continue;
        }
        if (_5643)
        {
            break;
        }
        _5643 = true;
        _5644 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5634 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_terrainSplatFragment = float4(mix(mix((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3434 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3434 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _5644, float3(1.0 - exp((-_5605) * _5605))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5634) * _5634))), 1.0);
    return out;
}

