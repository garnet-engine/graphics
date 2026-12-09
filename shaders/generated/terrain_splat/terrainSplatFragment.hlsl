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
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};

cbuffer TerrainSplatParameters_std140 : register(b9, space0)
{
    float parameters_tileScale : packoffset(c0);
    float parameters_cliffSlope : packoffset(c0.y);
    float parameters_waterY : packoffset(c0.z);
    int parameters_wetLine : packoffset(c0.w);
};

Texture2D<float4> occlusionMap : register(t5, space0);
SamplerState _occlusionMap_sampler : register(s5, space0);
Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float3 input_worldNormal;
static float2 input_texcoord;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_terrainSplatFragment;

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
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_terrainSplatFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _5643 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 geomN;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        geomN = normalize(input_worldNormal);
    }
    else
    {
        geomN = float3(0.0f, 1.0f, 0.0f);
    }
    float4 s;
    if (abs(draw_mapFlags.z) > 0.5f)
    {
        s = occlusionMap.Sample(_occlusionMap_sampler, input_texcoord);
    }
    else
    {
        s = float4(1.0f, 0.0f, 0.0f, 1.0f);
    }
    float _170 = smoothstep(parameters_cliffSlope, parameters_cliffSlope + 0.180000007152557373046875f, 1.0f - clamp(geomN.y, 0.0f, 1.0f));
    float _181 = max(max(0.0f, 1.0f - ((s.x + s.y) + s.z)), _170);
    float _182 = 1.0f - _170;
    float _183 = s.x * _182;
    float _184 = s.y * _182;
    float _185 = s.z * _182;
    float4 w = float4(_183, _184, _185, _181) / max(((_183 + _184) + _185) + _181, 9.9999997473787516355514526367188e-05f).xxxx;
    float _196 = max(parameters_tileScale, 0.0500000007450580596923828125f);
    float2 _2376 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2411 = floor(_2376);
    float2 _2412 = frac(_2376);
    float2 _2417 = (_2412 * _2412) * (3.0f.xx - (_2412 * 2.0f));
    float2 _2433 = frac(_2411 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2438 = _2433 + dot(_2433, _2433 + 45.31999969482421875f.xx).xx;
    float2 _2446 = frac((_2411 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2451 = _2446 + dot(_2446, _2446 + 45.31999969482421875f.xx).xx;
    float2 _2459 = frac((_2411 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2464 = _2459 + dot(_2459, _2459 + 45.31999969482421875f.xx).xx;
    float2 _2472 = frac((_2411 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2477 = _2472 + dot(_2472, _2472 + 45.31999969482421875f.xx).xx;
    float _2425 = _2417.x;
    float2 _2497 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2532 = floor(_2497);
    float2 _2533 = frac(_2497);
    float2 _2538 = (_2533 * _2533) * (3.0f.xx - (_2533 * 2.0f));
    float2 _2554 = frac(_2532 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2559 = _2554 + dot(_2554, _2554 + 45.31999969482421875f.xx).xx;
    float2 _2567 = frac((_2532 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2572 = _2567 + dot(_2567, _2567 + 45.31999969482421875f.xx).xx;
    float2 _2580 = frac((_2532 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2585 = _2580 + dot(_2580, _2580 + 45.31999969482421875f.xx).xx;
    float2 _2593 = frac((_2532 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2598 = _2593 + dot(_2593, _2593 + 45.31999969482421875f.xx).xx;
    float _2546 = _2538.x;
    float2 _2618 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2653 = floor(_2618);
    float2 _2654 = frac(_2618);
    float2 _2659 = (_2654 * _2654) * (3.0f.xx - (_2654 * 2.0f));
    float2 _2675 = frac(_2653 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2680 = _2675 + dot(_2675, _2675 + 45.31999969482421875f.xx).xx;
    float2 _2688 = frac((_2653 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2693 = _2688 + dot(_2688, _2688 + 45.31999969482421875f.xx).xx;
    float2 _2701 = frac((_2653 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2706 = _2701 + dot(_2701, _2701 + 45.31999969482421875f.xx).xx;
    float2 _2714 = frac((_2653 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2719 = _2714 + dot(_2714, _2714 + 45.31999969482421875f.xx).xx;
    float _2667 = _2659.x;
    float2 _2739 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2774 = floor(_2739);
    float2 _2775 = frac(_2739);
    float2 _2780 = (_2775 * _2775) * (3.0f.xx - (_2775 * 2.0f));
    float2 _2796 = frac(_2774 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2801 = _2796 + dot(_2796, _2796 + 45.31999969482421875f.xx).xx;
    float2 _2809 = frac((_2774 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2814 = _2809 + dot(_2809, _2809 + 45.31999969482421875f.xx).xx;
    float2 _2822 = frac((_2774 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2827 = _2822 + dot(_2822, _2822 + 45.31999969482421875f.xx).xx;
    float2 _2835 = frac((_2774 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2840 = _2835 + dot(_2835, _2835 + 45.31999969482421875f.xx).xx;
    float _2788 = _2780.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((lerp(base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f).xyz, base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f).xyz, (lerp(lerp(frac(_2438.x * _2438.y), frac(_2451.x * _2451.y), _2425), lerp(frac(_2464.x * _2464.y), frac(_2477.x * _2477.y), _2425), _2417.y) * 0.449999988079071044921875f).xxx) * _314) + (lerp(base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2559.x * _2559.y), frac(_2572.x * _2572.y), _2546), lerp(frac(_2585.x * _2585.y), frac(_2598.x * _2598.y), _2546), _2538.y) * 0.449999988079071044921875f).xxx) * _316)) + (lerp(base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2680.x * _2680.y), frac(_2693.x * _2693.y), _2667), lerp(frac(_2706.x * _2706.y), frac(_2719.x * _2719.y), _2667), _2659.y) * 0.449999988079071044921875f).xxx) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (lerp(base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2801.x * _2801.y), frac(_2814.x * _2814.y), _2788), lerp(frac(_2827.x * _2827.y), frac(_2840.x * _2840.y), _2788), _2780.y) * 0.449999988079071044921875f).xxx) * _322)) * draw_tint.xyz) * input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw_mapFlags.y) > 0.5f)
    {
        float2 _2860 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2893 = floor(_2860);
        float2 _2894 = frac(_2860);
        float2 _2899 = (_2894 * _2894) * (3.0f.xx - (_2894 * 2.0f));
        float2 _2915 = frac(_2893 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2920 = _2915 + dot(_2915, _2915 + 45.31999969482421875f.xx).xx;
        float2 _2928 = frac((_2893 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2933 = _2928 + dot(_2928, _2928 + 45.31999969482421875f.xx).xx;
        float2 _2941 = frac((_2893 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2946 = _2941 + dot(_2941, _2941 + 45.31999969482421875f.xx).xx;
        float2 _2954 = frac((_2893 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2959 = _2954 + dot(_2954, _2954 + 45.31999969482421875f.xx).xx;
        float _2907 = _2899.x;
        float2 _2979 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _3012 = floor(_2979);
        float2 _3013 = frac(_2979);
        float2 _3018 = (_3013 * _3013) * (3.0f.xx - (_3013 * 2.0f));
        float2 _3034 = frac(_3012 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3039 = _3034 + dot(_3034, _3034 + 45.31999969482421875f.xx).xx;
        float2 _3047 = frac((_3012 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3052 = _3047 + dot(_3047, _3047 + 45.31999969482421875f.xx).xx;
        float2 _3060 = frac((_3012 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3065 = _3060 + dot(_3060, _3060 + 45.31999969482421875f.xx).xx;
        float2 _3073 = frac((_3012 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3078 = _3073 + dot(_3073, _3073 + 45.31999969482421875f.xx).xx;
        float _3026 = _3018.x;
        float2 _3098 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _3131 = floor(_3098);
        float2 _3132 = frac(_3098);
        float2 _3137 = (_3132 * _3132) * (3.0f.xx - (_3132 * 2.0f));
        float2 _3153 = frac(_3131 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3158 = _3153 + dot(_3153, _3153 + 45.31999969482421875f.xx).xx;
        float2 _3166 = frac((_3131 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3171 = _3166 + dot(_3166, _3166 + 45.31999969482421875f.xx).xx;
        float2 _3179 = frac((_3131 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3184 = _3179 + dot(_3179, _3179 + 45.31999969482421875f.xx).xx;
        float2 _3192 = frac((_3131 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3197 = _3192 + dot(_3192, _3192 + 45.31999969482421875f.xx).xx;
        float _3145 = _3137.x;
        float2 _3217 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _3250 = floor(_3217);
        float2 _3251 = frac(_3217);
        float2 _3256 = (_3251 * _3251) * (3.0f.xx - (_3251 * 2.0f));
        float2 _3272 = frac(_3250 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3277 = _3272 + dot(_3272, _3272 + 45.31999969482421875f.xx).xx;
        float2 _3285 = frac((_3250 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3290 = _3285 + dot(_3285, _3285 + 45.31999969482421875f.xx).xx;
        float2 _3298 = frac((_3250 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3303 = _3298 + dot(_3298, _3298 + 45.31999969482421875f.xx).xx;
        float2 _3311 = frac((_3250 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3316 = _3311 + dot(_3311, _3311 + 45.31999969482421875f.xx).xx;
        float _3264 = _3256.x;
        float4 _380 = ((lerp(normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f), normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f), (lerp(lerp(frac(_2920.x * _2920.y), frac(_2933.x * _2933.y), _2907), lerp(frac(_2946.x * _2946.y), frac(_2959.x * _2959.y), _2907), _2899.y) * 0.449999988079071044921875f).xxxx) * _314) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_3039.x * _3039.y), frac(_3052.x * _3052.y), _3026), lerp(frac(_3065.x * _3065.y), frac(_3078.x * _3078.y), _3026), _3018.y) * 0.449999988079071044921875f).xxxx) * _316)) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_3158.x * _3158.y), frac(_3171.x * _3171.y), _3145), lerp(frac(_3184.x * _3184.y), frac(_3197.x * _3197.y), _3145), _3137.y) * 0.449999988079071044921875f).xxxx) * _319);
        float4 nm = _380 + (lerp(normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_3277.x * _3277.y), frac(_3290.x * _3290.y), _3264), lerp(frac(_3303.x * _3303.y), frac(_3316.x * _3316.y), _3264), _3256.y) * 0.449999988079071044921875f).xxxx) * _322);
        float3 _386 = (nm.xyz * 2.0f) - 1.0f.xxx;
        float2 _395 = _386.xy * (draw_physical.w * 1.4500000476837158203125f);
        float3 _5749 = _386;
        _5749.x = _395.x;
        _5749.y = _395.y;
        float3 _408 = normalize(float3(1.0f, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125f), 0.0f));
        N = normalize(((_408 * _5749.x) + (normalize(cross(geomN, _408)) * _5749.y)) + (geomN * max(_5749.z, 0.100000001490116119384765625f)));
        microShadow = lerp(0.7400000095367431640625f, 1.0f, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0f;
    }
    float2 _3321 = input_worldPosition.xz * 0.04500000178813934326171875f;
    int _3322 = 0;
    float _3323 = 0.5f;
    float _3324 = 0.0f;
    for (;;)
    {
        if (!(_3322 < 3))
        {
            break;
        }
        float2 _3335 = _3321;
        float2 _3355 = floor(_3335);
        float2 _3356 = frac(_3335);
        float2 _3361 = (_3356 * _3356) * (3.0f.xx - (_3356 * 2.0f));
        float2 _3377 = frac(_3355 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3382 = _3377 + dot(_3377, _3377 + 45.31999969482421875f.xx).xx;
        float2 _3390 = frac((_3355 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3395 = _3390 + dot(_3390, _3390 + 45.31999969482421875f.xx).xx;
        float2 _3403 = frac((_3355 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3408 = _3403 + dot(_3403, _3403 + 45.31999969482421875f.xx).xx;
        float2 _3416 = frac((_3355 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3421 = _3416 + dot(_3416, _3416 + 45.31999969482421875f.xx).xx;
        float _3369 = _3361.x;
        float _3337 = _3323;
        _3321 = (_3335 * 2.0299999713897705078125f) + float2(17.1000003814697265625f, 31.700000762939453125f);
        _3322++;
        _3323 = _3337 * 0.5f;
        _3324 += (_3337 * lerp(lerp(frac(_3382.x * _3382.y), frac(_3395.x * _3395.y), _3369), lerp(frac(_3408.x * _3408.y), frac(_3421.x * _3421.y), _3369), _3361.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375f + (0.1599999964237213134765625f * _3324));
    float3 albedo;
    float rough;
    if (parameters_wetLine != 0)
    {
        float wet = 1.0f - smoothstep(-0.07999999821186065673828125f, 0.4199999868869781494140625f, input_worldPosition.y - parameters_waterY);
        rough = lerp(0.819999992847442626953125f, 0.1599999964237213134765625f, wet);
        albedo = albedo_2 * lerp(1.0f, 0.63999998569488525390625f, wet);
    }
    else
    {
        rough = 0.819999992847442626953125f;
        albedo = albedo_2;
    }
    float3 _536 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float3 _5727 = input_worldPosition;
    float3 _5728 = input_worldNormal;
    float2 _5729 = input_texcoord;
    float2 _5731 = input_texcoord1;
    float2 _5732 = input_texcoord2;
    float2 _5733 = input_texcoord3;
    float3 _3434;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _3521 = abs(draw_lightmap.x) - 1.0f;
            float2 _3523;
            do
            {
                if (_3521 > 2.5f)
                {
                    _3523 = _5733;
                    break;
                }
                if (_3521 > 1.5f)
                {
                    _3523 = _5732;
                    break;
                }
                if (_3521 > 0.5f)
                {
                    _3523 = _5731;
                    break;
                }
                _3523 = _5729;
                break;
            } while(false);
            float2 _3507 = (_3523 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3546;
            if (draw_lightmap.x < 0.0f)
            {
                _3546 = float2(_3507.x, 1.0f - _3507.y);
            }
            else
            {
                _3546 = _3507;
            }
            _3434 = lightmapImage.Sample(_lightmapImage_sampler, _3546).xyz * draw_lightmap.y;
            break;
        }
        float3 _3435;
        if (dot(_5728, _5728) > 0.0f)
        {
            _3435 = normalize(_5728);
        }
        else
        {
            _3435 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _3582 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _3586 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3595 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3597 = _3582 - 1;
            int _3599 = _3586 - 1;
            float3 _3602 = clamp((_5727 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3595), float(_3597), float(_3599));
            int _3606 = clamp(int(floor(_3602.x)), 0, _3595);
            int _3610 = clamp(int(floor(_3602.y)), 0, _3597);
            int _3614 = clamp(int(floor(_3602.z)), 0, _3599);
            int _3616 = min((_3606 + 1), _3595);
            int _3618 = min((_3610 + 1), _3597);
            int _3620 = min((_3614 + 1), _3599);
            float3 _3625 = _3602 - float3(float(_3606), float(_3610), float(_3614));
            int _3651 = (_3614 * _3582) + _3610;
            int _3647;
            if (draw_probeGrid.z > 0.5f)
            {
                _3647 = ((_3582 * _3586) - 1) - _3651;
            }
            else
            {
                _3647 = _3651;
            }
            int _3659 = _3606 * 7;
            float4 _3664 = probeVolumeImage.Load(int3(int2(_3659, _3647), 0));
            float4 _3671 = probeVolumeImage.Load(int3(int2(_3659 + 1, _3647), 0));
            float4 _3678 = probeVolumeImage.Load(int3(int2(_3659 + 2, _3647), 0));
            float4 _3685 = probeVolumeImage.Load(int3(int2(_3659 + 3, _3647), 0));
            float4 _3692 = probeVolumeImage.Load(int3(int2(_3659 + 4, _3647), 0));
            float4 _3699 = probeVolumeImage.Load(int3(int2(_3659 + 5, _3647), 0));
            float _3735 = 1.09254801273345947265625f * _3435.x;
            float3 _3765 = max(((((((((_3664.xyz * 0.2820949852466583251953125f) + (float3(_3664.w, _3671.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_3671.zw, _3678.x) * (0.48860299587249755859375f * _3435.z))) + (_3678.yzw * (0.48860299587249755859375f * _3435.x))) + (_3685.xyz * (_3735 * _3435.y))) + (float3(_3685.w, _3692.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_3692.zw, _3699.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_3699.yzw * (_3735 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_3659 + 6, _3647), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _3770 = (_3614 * _3582) + _3610;
            int _3766;
            if (draw_probeGrid.z > 0.5f)
            {
                _3766 = ((_3582 * _3586) - 1) - _3770;
            }
            else
            {
                _3766 = _3770;
            }
            int _3778 = _3616 * 7;
            float4 _3783 = probeVolumeImage.Load(int3(int2(_3778, _3766), 0));
            float4 _3790 = probeVolumeImage.Load(int3(int2(_3778 + 1, _3766), 0));
            float4 _3797 = probeVolumeImage.Load(int3(int2(_3778 + 2, _3766), 0));
            float4 _3804 = probeVolumeImage.Load(int3(int2(_3778 + 3, _3766), 0));
            float4 _3811 = probeVolumeImage.Load(int3(int2(_3778 + 4, _3766), 0));
            float4 _3818 = probeVolumeImage.Load(int3(int2(_3778 + 5, _3766), 0));
            float _3854 = 1.09254801273345947265625f * _3435.x;
            float3 _3884 = max(((((((((_3783.xyz * 0.2820949852466583251953125f) + (float3(_3783.w, _3790.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_3790.zw, _3797.x) * (0.48860299587249755859375f * _3435.z))) + (_3797.yzw * (0.48860299587249755859375f * _3435.x))) + (_3804.xyz * (_3854 * _3435.y))) + (float3(_3804.w, _3811.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_3811.zw, _3818.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_3818.yzw * (_3854 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_3778 + 6, _3766), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _3889 = (_3614 * _3582) + _3618;
            int _3885;
            if (draw_probeGrid.z > 0.5f)
            {
                _3885 = ((_3582 * _3586) - 1) - _3889;
            }
            else
            {
                _3885 = _3889;
            }
            int _3897 = _3606 * 7;
            float4 _3902 = probeVolumeImage.Load(int3(int2(_3897, _3885), 0));
            float4 _3909 = probeVolumeImage.Load(int3(int2(_3897 + 1, _3885), 0));
            float4 _3916 = probeVolumeImage.Load(int3(int2(_3897 + 2, _3885), 0));
            float4 _3923 = probeVolumeImage.Load(int3(int2(_3897 + 3, _3885), 0));
            float4 _3930 = probeVolumeImage.Load(int3(int2(_3897 + 4, _3885), 0));
            float4 _3937 = probeVolumeImage.Load(int3(int2(_3897 + 5, _3885), 0));
            float _3973 = 1.09254801273345947265625f * _3435.x;
            float3 _4003 = max(((((((((_3902.xyz * 0.2820949852466583251953125f) + (float3(_3902.w, _3909.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_3909.zw, _3916.x) * (0.48860299587249755859375f * _3435.z))) + (_3916.yzw * (0.48860299587249755859375f * _3435.x))) + (_3923.xyz * (_3973 * _3435.y))) + (float3(_3923.w, _3930.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_3930.zw, _3937.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_3937.yzw * (_3973 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_3897 + 6, _3885), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _4008 = (_3614 * _3582) + _3618;
            int _4004;
            if (draw_probeGrid.z > 0.5f)
            {
                _4004 = ((_3582 * _3586) - 1) - _4008;
            }
            else
            {
                _4004 = _4008;
            }
            int _4016 = _3616 * 7;
            float4 _4021 = probeVolumeImage.Load(int3(int2(_4016, _4004), 0));
            float4 _4028 = probeVolumeImage.Load(int3(int2(_4016 + 1, _4004), 0));
            float4 _4035 = probeVolumeImage.Load(int3(int2(_4016 + 2, _4004), 0));
            float4 _4042 = probeVolumeImage.Load(int3(int2(_4016 + 3, _4004), 0));
            float4 _4049 = probeVolumeImage.Load(int3(int2(_4016 + 4, _4004), 0));
            float4 _4056 = probeVolumeImage.Load(int3(int2(_4016 + 5, _4004), 0));
            float _4092 = 1.09254801273345947265625f * _3435.x;
            float3 _4122 = max(((((((((_4021.xyz * 0.2820949852466583251953125f) + (float3(_4021.w, _4028.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_4028.zw, _4035.x) * (0.48860299587249755859375f * _3435.z))) + (_4035.yzw * (0.48860299587249755859375f * _3435.x))) + (_4042.xyz * (_4092 * _3435.y))) + (float3(_4042.w, _4049.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_4049.zw, _4056.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_4056.yzw * (_4092 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_4016 + 6, _4004), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _4127 = (_3620 * _3582) + _3610;
            int _4123;
            if (draw_probeGrid.z > 0.5f)
            {
                _4123 = ((_3582 * _3586) - 1) - _4127;
            }
            else
            {
                _4123 = _4127;
            }
            int _4135 = _3606 * 7;
            float4 _4140 = probeVolumeImage.Load(int3(int2(_4135, _4123), 0));
            float4 _4147 = probeVolumeImage.Load(int3(int2(_4135 + 1, _4123), 0));
            float4 _4154 = probeVolumeImage.Load(int3(int2(_4135 + 2, _4123), 0));
            float4 _4161 = probeVolumeImage.Load(int3(int2(_4135 + 3, _4123), 0));
            float4 _4168 = probeVolumeImage.Load(int3(int2(_4135 + 4, _4123), 0));
            float4 _4175 = probeVolumeImage.Load(int3(int2(_4135 + 5, _4123), 0));
            float _4211 = 1.09254801273345947265625f * _3435.x;
            float3 _4241 = max(((((((((_4140.xyz * 0.2820949852466583251953125f) + (float3(_4140.w, _4147.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_4147.zw, _4154.x) * (0.48860299587249755859375f * _3435.z))) + (_4154.yzw * (0.48860299587249755859375f * _3435.x))) + (_4161.xyz * (_4211 * _3435.y))) + (float3(_4161.w, _4168.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_4168.zw, _4175.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_4175.yzw * (_4211 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_4135 + 6, _4123), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _4246 = (_3620 * _3582) + _3610;
            int _4242;
            if (draw_probeGrid.z > 0.5f)
            {
                _4242 = ((_3582 * _3586) - 1) - _4246;
            }
            else
            {
                _4242 = _4246;
            }
            int _4254 = _3616 * 7;
            float4 _4259 = probeVolumeImage.Load(int3(int2(_4254, _4242), 0));
            float4 _4266 = probeVolumeImage.Load(int3(int2(_4254 + 1, _4242), 0));
            float4 _4273 = probeVolumeImage.Load(int3(int2(_4254 + 2, _4242), 0));
            float4 _4280 = probeVolumeImage.Load(int3(int2(_4254 + 3, _4242), 0));
            float4 _4287 = probeVolumeImage.Load(int3(int2(_4254 + 4, _4242), 0));
            float4 _4294 = probeVolumeImage.Load(int3(int2(_4254 + 5, _4242), 0));
            float _4330 = 1.09254801273345947265625f * _3435.x;
            float3 _4360 = max(((((((((_4259.xyz * 0.2820949852466583251953125f) + (float3(_4259.w, _4266.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_4266.zw, _4273.x) * (0.48860299587249755859375f * _3435.z))) + (_4273.yzw * (0.48860299587249755859375f * _3435.x))) + (_4280.xyz * (_4330 * _3435.y))) + (float3(_4280.w, _4287.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_4287.zw, _4294.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_4294.yzw * (_4330 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_4254 + 6, _4242), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _4365 = (_3620 * _3582) + _3618;
            int _4361;
            if (draw_probeGrid.z > 0.5f)
            {
                _4361 = ((_3582 * _3586) - 1) - _4365;
            }
            else
            {
                _4361 = _4365;
            }
            int _4373 = _3606 * 7;
            float4 _4378 = probeVolumeImage.Load(int3(int2(_4373, _4361), 0));
            float4 _4385 = probeVolumeImage.Load(int3(int2(_4373 + 1, _4361), 0));
            float4 _4392 = probeVolumeImage.Load(int3(int2(_4373 + 2, _4361), 0));
            float4 _4399 = probeVolumeImage.Load(int3(int2(_4373 + 3, _4361), 0));
            float4 _4406 = probeVolumeImage.Load(int3(int2(_4373 + 4, _4361), 0));
            float4 _4413 = probeVolumeImage.Load(int3(int2(_4373 + 5, _4361), 0));
            float _4449 = 1.09254801273345947265625f * _3435.x;
            float3 _4479 = max(((((((((_4378.xyz * 0.2820949852466583251953125f) + (float3(_4378.w, _4385.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_4385.zw, _4392.x) * (0.48860299587249755859375f * _3435.z))) + (_4392.yzw * (0.48860299587249755859375f * _3435.x))) + (_4399.xyz * (_4449 * _3435.y))) + (float3(_4399.w, _4406.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_4406.zw, _4413.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_4413.yzw * (_4449 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_4373 + 6, _4361), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            int _4484 = (_3620 * _3582) + _3618;
            int _4480;
            if (draw_probeGrid.z > 0.5f)
            {
                _4480 = ((_3582 * _3586) - 1) - _4484;
            }
            else
            {
                _4480 = _4484;
            }
            int _4492 = _3616 * 7;
            float4 _4497 = probeVolumeImage.Load(int3(int2(_4492, _4480), 0));
            float4 _4504 = probeVolumeImage.Load(int3(int2(_4492 + 1, _4480), 0));
            float4 _4511 = probeVolumeImage.Load(int3(int2(_4492 + 2, _4480), 0));
            float4 _4518 = probeVolumeImage.Load(int3(int2(_4492 + 3, _4480), 0));
            float4 _4525 = probeVolumeImage.Load(int3(int2(_4492 + 4, _4480), 0));
            float4 _4532 = probeVolumeImage.Load(int3(int2(_4492 + 5, _4480), 0));
            float _4568 = 1.09254801273345947265625f * _3435.x;
            float3 _4598 = max(((((((((_4497.xyz * 0.2820949852466583251953125f) + (float3(_4497.w, _4504.xy) * (0.48860299587249755859375f * _3435.y))) + (float3(_4504.zw, _4511.x) * (0.48860299587249755859375f * _3435.z))) + (_4511.yzw * (0.48860299587249755859375f * _3435.x))) + (_4518.xyz * (_4568 * _3435.y))) + (float3(_4518.w, _4525.xy) * ((1.09254801273345947265625f * _3435.y) * _3435.z))) + (float3(_4525.zw, _4532.x) * (0.3153919875621795654296875f * (((3.0f * _3435.z) * _3435.z) - 1.0f)))) + (_4532.yzw * (_4568 * _3435.z))) + (probeVolumeImage.Load(int3(int2(_4492 + 6, _4480), 0)).xyz * (0.546274006366729736328125f * ((_3435.x * _3435.x) - (_3435.y * _3435.y)))), 0.0f.xxx);
            float3 _3635 = _3625.x.xxx;
            float3 _3641 = _3625.y.xxx;
            _3434 = lerp(lerp(lerp(_3765, _3884, _3635), lerp(_4003, _4122, _3635), _3641), lerp(lerp(_4241, _4360, _3635), lerp(_4479, _4598, _3635), _3641), _3625.z.xxx);
            break;
        }
        float3 _4602 = _3435 * _3435;
        float3 _4599;
        if (_3435.x >= 0.0f)
        {
            _4599 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4599 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4609 = _4599;
        if (_3435.y >= 0.0f)
        {
            _4599 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4599 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4617 = _4599;
        if (_3435.z >= 0.0f)
        {
            _4599 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4599 = draw_diffuseProbe.data[5].xyz;
        }
        _3434 = draw_environment.data[0].xyz + (((_4609 * _4602.x) + (_4617 * _4602.y)) + (_4599 * _4602.z));
        break;
    } while(false);
    int _4636 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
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
        bool _4647 = draw_environment.data[_4642].w > 0.0f;
        if (_4647)
        {
            _4637 = draw_environment.data[_4642].xyz - input_worldPosition;
        }
        else
        {
            _4637 = draw_environment.data[_4642].xyz;
        }
        float _4656 = max(length(_4637), 9.9999999747524270787835121154785e-07f);
        float3 L = _4637 / _4656.xxx;
        if (_4647)
        {
            _4638 = max(1.0f - (_4656 / draw_environment.data[_4642].w), 0.0f);
        }
        else
        {
            _4638 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4638 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4641].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4641].xyz * _4638) * _4638;
        if (!shadowed)
        {
            _33 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _33 = false;
        }
        if (_33)
        {
            do
            {
                float _4721 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _4723 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = draw_shadow.w == 5.0f;
                }
                if (_4706)
                {
                    int _4741 = int(draw_cascadeShadow.data[13].x);
                    if (_4741 < 2)
                    {
                        _4705 = 1.0f;
                        break;
                    }
                    float4x4 _5102 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _5106 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _5110 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4772 = 1.0f - _4721;
                    float3 _4776 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4772)));
                    _4707 = 0;
                    for (;;)
                    {
                        if (!(_4707 < 3))
                        {
                            _4708 = -1;
                            _4709 = 0.0f;
                            break;
                        }
                        if (_4707 >= _4741)
                        {
                            _4708 = -1;
                            _4709 = 0.0f;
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
                        float4 _4801 = mul(_4711, float4(_4776, 1.0f));
                        float _4803 = _4801.w;
                        float3 _4805 = _4801.xyz / _4803.xxx;
                        if (_4803 > 0.0f)
                        {
                            _4706 = abs(_4805.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4706 = false;
                        }
                        if (_4706)
                        {
                            _4712 = abs(_4805.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4712 = false;
                        }
                        if (_4712)
                        {
                            _4713 = _4805.z >= 0.0f;
                        }
                        else
                        {
                            _4713 = false;
                        }
                        if (_4713)
                        {
                            _4714 = _4805.z <= 1.0f;
                        }
                        else
                        {
                            _4714 = false;
                        }
                        if (_4714)
                        {
                            _4708 = _4707;
                            _4709 = max(abs(_4805.x), abs(_4805.y));
                            break;
                        }
                        _4707++;
                        continue;
                    }
                    if (_4708 < 0)
                    {
                        _4705 = 1.0f;
                        break;
                    }
                    float _4855 = draw_cascadeShadow.data[14].z / float(_4741);
                    float _4860 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4772));
                    bool _4864 = _4708 == 0;
                    if (_4864)
                    {
                        _4710 = 1.0f;
                    }
                    else
                    {
                        if (_4708 == 1)
                        {
                            _4710 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4710 = 3.0f;
                        }
                    }
                    float _4874 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4772);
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
                    float4 _4894 = float4(draw_cascadeShadow.data[14].x + (float(_4708) * _4855), draw_cascadeShadow.data[14].y, _4855, draw_cascadeShadow.data[14].w);
                    float _4896 = _4860 * _4710;
                    do
                    {
                        float4 _5124 = mul(_4711, float4(input_worldPosition + (geomN * (_4874 * _4710)), 1.0f));
                        float _5126 = _5124.w;
                        float3 _5128 = _5124.xyz / _5126.xxx;
                        if (_5126 <= 0.0f)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            float2 _5132 = abs(_5128.xy);
                            _5113 = any(bool2(_5132.x > 0.99500000476837158203125f.xx.x, _5132.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_5113)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            _5113 = _5128.z < 0.0f;
                        }
                        if (_5113)
                        {
                            _5113 = true;
                        }
                        else
                        {
                            _5113 = _5128.z > 1.0f;
                        }
                        if (_5113)
                        {
                            _5112 = 1.0f;
                            break;
                        }
                        uint _5274_dummy_parameter;
                        uint2 _5274 = spvTextureSize(shadowImage, uint(0), _5274_dummy_parameter);
                        float2 _5281 = float2(float(_5274.x), float(_5274.y));
                        float2 _5154 = _4894.zw * _5281;
                        float2 _5159 = ((_5128.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5154;
                        int _5114 = 0;
                        float _5116 = 0.0f;
                        int _5115 = 0;
                        for (;;)
                        {
                            if (!(_5114 < 8))
                            {
                                break;
                            }
                            float _5284 = float(_5114);
                            float _5290 = (_5284 * 2.3999631404876708984375f) + _4723;
                            float2 _5180 = _4894.xy + (clamp(_5159 + ((float2(cos(_5290), sin(_5290)) * sqrt((_5284 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5154 - 0.5f.xx) / _5281);
                            float _5182 = _5180.y;
                            _5180.y = lerp(_5182, 1.0f - _5182, draw_options.z);
                            float _5297 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5180, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _5112 = 1.0f;
                            break;
                        }
                        float _5214 = _5128.z;
                        float _5219 = clamp(1.14999997615814208984375f + (max(_5214 - (_5116 / float(_5115)), 0.0f) * (130.0f / _4710)), 1.14999997615814208984375f, 7.5f);
                        _5114 = 0;
                        float _5118 = 0.0f;
                        for (;;)
                        {
                            if (!(_5114 < 16))
                            {
                                break;
                            }
                            float _5300 = float(_5114);
                            float _5306 = (_5300 * 2.3999631404876708984375f) + _4723;
                            float2 _5237 = _4894.xy + (clamp(_5159 + ((float2(cos(_5306), sin(_5306)) * sqrt((_5300 + 0.5f) * 0.0625f)) * _5219), 0.5f.xx, _5154 - 0.5f.xx) / _5281);
                            float _5239 = _5237.y;
                            _5237.y = lerp(_5239, 1.0f - _5239, draw_options.z);
                            if ((_5214 - _4896) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5237, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _5116 = 1.0f;
                            }
                            else
                            {
                                _5116 = 0.0f;
                            }
                            _5114++;
                            _5118 += _5116;
                            continue;
                        }
                        _5112 = 1.0f - (draw_cascadeShadow.data[13].z * (_5118 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4706 = (_4708 + 1) < _4741;
                    }
                    else
                    {
                        _4706 = false;
                    }
                    if (_4706)
                    {
                        float _4915 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4709);
                        if (_4915 > 0.0f)
                        {
                            int _4919 = _4708 + 1;
                            bool _4920 = _4919 == 1;
                            if (_4920)
                            {
                                _4715 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4715 = 3.0f;
                            }
                            if (_4920)
                            {
                                _4716 = _5106;
                            }
                            else
                            {
                                _4716 = _5110;
                            }
                            float4 _4934 = float4(draw_cascadeShadow.data[14].x + (float(_4919) * _4855), draw_cascadeShadow.data[14].y, _4855, draw_cascadeShadow.data[14].w);
                            float _4936 = _4860 * _4715;
                            do
                            {
                                float4 _5327 = mul(_4716, float4(input_worldPosition + (geomN * (_4874 * _4715)), 1.0f));
                                float _5329 = _5327.w;
                                float3 _5331 = _5327.xyz / _5329.xxx;
                                if (_5329 <= 0.0f)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    float2 _5335 = abs(_5331.xy);
                                    _5316 = any(bool2(_5335.x > 0.99500000476837158203125f.xx.x, _5335.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_5316)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    _5316 = _5331.z < 0.0f;
                                }
                                if (_5316)
                                {
                                    _5316 = true;
                                }
                                else
                                {
                                    _5316 = _5331.z > 1.0f;
                                }
                                if (_5316)
                                {
                                    _5315 = 1.0f;
                                    break;
                                }
                                uint _5477_dummy_parameter;
                                uint2 _5477 = spvTextureSize(shadowImage, uint(0), _5477_dummy_parameter);
                                float2 _5484 = float2(float(_5477.x), float(_5477.y));
                                float2 _5357 = _4934.zw * _5484;
                                float2 _5362 = ((_5331.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5357;
                                int _5317 = 0;
                                float _5319 = 0.0f;
                                int _5318 = 0;
                                for (;;)
                                {
                                    if (!(_5317 < 8))
                                    {
                                        break;
                                    }
                                    float _5487 = float(_5317);
                                    float _5493 = (_5487 * 2.3999631404876708984375f) + _4723;
                                    float2 _5383 = _4934.xy + (clamp(_5362 + ((float2(cos(_5493), sin(_5493)) * sqrt((_5487 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5357 - 0.5f.xx) / _5484);
                                    float _5385 = _5383.y;
                                    _5383.y = lerp(_5385, 1.0f - _5385, draw_options.z);
                                    float _5500 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5383, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _5315 = 1.0f;
                                    break;
                                }
                                float _5417 = _5331.z;
                                float _5422 = clamp(1.14999997615814208984375f + (max(_5417 - (_5319 / float(_5318)), 0.0f) * (130.0f / _4715)), 1.14999997615814208984375f, 7.5f);
                                _5317 = 0;
                                float _5321 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5317 < 16))
                                    {
                                        break;
                                    }
                                    float _5503 = float(_5317);
                                    float _5509 = (_5503 * 2.3999631404876708984375f) + _4723;
                                    float2 _5440 = _4934.xy + (clamp(_5362 + ((float2(cos(_5509), sin(_5509)) * sqrt((_5503 + 0.5f) * 0.0625f)) * _5422), 0.5f.xx, _5357 - 0.5f.xx) / _5484);
                                    float _5442 = _5440.y;
                                    _5440.y = lerp(_5442, 1.0f - _5442, draw_options.z);
                                    if ((_5417 - _4936) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5440, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _5319 = 1.0f;
                                    }
                                    else
                                    {
                                        _5319 = 0.0f;
                                    }
                                    _5317++;
                                    _5321 += _5319;
                                    continue;
                                }
                                _5315 = 1.0f - (draw_cascadeShadow.data[13].z * (_5321 * 0.0625f));
                                break;
                            } while(false);
                            _4705 = lerp(_5112, _5315, _4915);
                            break;
                        }
                    }
                    _4705 = _5112;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = draw_shadow.w == 3.0f;
                }
                if (!_4706)
                {
                    _4705 = 1.0f;
                    break;
                }
                float _4958 = 1.0f - _4721;
                float _4967 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4958));
                float4 _4971 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4958))), 1.0f));
                float _4973 = _4971.w;
                float3 _4975 = _4971.xyz / _4973.xxx;
                if (_4973 <= 0.0f)
                {
                    _4706 = true;
                }
                else
                {
                    float2 _4979 = abs(_4975.xy);
                    _4706 = any(bool2(_4979.x > 0.99500000476837158203125f.xx.x, _4979.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4706)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = _4975.z < 0.0f;
                }
                if (_4706)
                {
                    _4706 = true;
                }
                else
                {
                    _4706 = _4975.z > 1.0f;
                }
                if (_4706)
                {
                    _4705 = 1.0f;
                    break;
                }
                float2 _5522 = (_4975.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _5517 = float2(_5522.x, 1.0f - _5522.y);
                }
                else
                {
                    _5517 = _5522;
                }
                uint _5541_dummy_parameter;
                uint2 _5541 = spvTextureSize(shadowImage, uint(0), _5541_dummy_parameter);
                float2 _5003 = 1.0f.xx / float2(float(_5541.x), float(_5541.y));
                _4707 = 0;
                _4709 = 0.0f;
                _4708 = 0;
                for (;;)
                {
                    if (!(_4707 < 8))
                    {
                        break;
                    }
                    float _5551 = float(_4707);
                    float _5557 = (_5551 * 2.3999631404876708984375f) + _4723;
                    float _5564 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5517 + (((float2(cos(_5557), sin(_5557)) * sqrt((_5551 + 0.5f) * 0.125f)) * 6.5f) * _5003), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _4705 = 1.0f;
                    break;
                }
                float _5042 = _4975.z;
                float _5051 = clamp(1.25f + (max(_5042 - (_4709 / float(_4708)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4707 = 0;
                _4710 = 0.0f;
                for (;;)
                {
                    if (!(_4707 < 16))
                    {
                        break;
                    }
                    float _5567 = float(_4707);
                    float _5573 = (_5567 * 2.3999631404876708984375f) + _4723;
                    if ((_5042 - _4967) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5517 + (((float2(cos(_5573), sin(_5573)) * sqrt((_5567 + 0.5f) * 0.0625f)) * _5051) * _5003), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4709 = 1.0f;
                    }
                    else
                    {
                        _4709 = 0.0f;
                    }
                    _4707++;
                    _4710 += _4709;
                    continue;
                }
                _4705 = 1.0f - (draw_shadow.y * (_4710 * 0.0625f));
                break;
            } while(false);
            vis = _4705;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _4705) * microShadow, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2092 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2092) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _536)), 0.0f), lerp(64.0f, 14.0f, rough)) * (1.0f - (rough * 0.85000002384185791015625f))) * 0.2800000011920928955078125f)) * vis) * step(0.001000000047497451305389404296875f, _2092));
        continue;
    }
    float3 _5593 = input_worldPosition - draw_environment.data[2].xyz;
    float _5597 = length(_5593);
    float _5605 = (draw_environment.data[1].w * _5597) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5608 = _5593 / max(_5597, 9.9999999747524270787835121154785e-07f).xxx;
    _5643 = false;
    float3 _5644;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5643 = true;
            _5644 = draw_environment.data[1].xyz;
            break;
        }
        int _5645 = 0;
        float3 _5646;
        for (;;)
        {
            bool _5663_ladder_break = false;
            do
            {
                if (!(_5645 < int(draw_environment.data[0].w)))
                {
                    _5663_ladder_break = true;
                    break;
                }
                int _5674 = 2 * _5645;
                int _5675 = 4 + _5674;
                if (draw_environment.data[_5675].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5646 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5646 = draw_environment.data[_5675].xyz;
                }
                float _5698 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5643 = true;
                _5644 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5674].xyz * draw_environment.data[3].y) * ((1.0f - _5698) / pow(max((1.0f + _5698) - ((2.0f * draw_environment.data[3].z) * dot(_5608, normalize(_5646))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _5644 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5634 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_terrainSplatFragment = float4(lerp(lerp((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_3434 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _3434 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * microShadow) + direct)) + specTotal, _5644, (1.0f - exp((-_5605) * _5605)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5634) * _5634)).xxx), 1.0f);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_terrainSplatFragment = entryPointParam_terrainSplatFragment;
    return stage_output;
}
