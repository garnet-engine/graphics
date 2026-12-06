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
    bool _5511 = false;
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
    float2 _2297 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2332 = floor(_2297);
    float2 _2333 = frac(_2297);
    float2 _2338 = (_2333 * _2333) * (3.0f.xx - (_2333 * 2.0f));
    float2 _2354 = frac(_2332 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2359 = _2354 + dot(_2354, _2354 + 45.31999969482421875f.xx).xx;
    float2 _2367 = frac((_2332 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2372 = _2367 + dot(_2367, _2367 + 45.31999969482421875f.xx).xx;
    float2 _2380 = frac((_2332 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2385 = _2380 + dot(_2380, _2380 + 45.31999969482421875f.xx).xx;
    float2 _2393 = frac((_2332 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2398 = _2393 + dot(_2393, _2393 + 45.31999969482421875f.xx).xx;
    float _2346 = _2338.x;
    float2 _2418 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2453 = floor(_2418);
    float2 _2454 = frac(_2418);
    float2 _2459 = (_2454 * _2454) * (3.0f.xx - (_2454 * 2.0f));
    float2 _2475 = frac(_2453 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2480 = _2475 + dot(_2475, _2475 + 45.31999969482421875f.xx).xx;
    float2 _2488 = frac((_2453 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2493 = _2488 + dot(_2488, _2488 + 45.31999969482421875f.xx).xx;
    float2 _2501 = frac((_2453 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2506 = _2501 + dot(_2501, _2501 + 45.31999969482421875f.xx).xx;
    float2 _2514 = frac((_2453 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2519 = _2514 + dot(_2514, _2514 + 45.31999969482421875f.xx).xx;
    float _2467 = _2459.x;
    float2 _2539 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2574 = floor(_2539);
    float2 _2575 = frac(_2539);
    float2 _2580 = (_2575 * _2575) * (3.0f.xx - (_2575 * 2.0f));
    float2 _2596 = frac(_2574 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2601 = _2596 + dot(_2596, _2596 + 45.31999969482421875f.xx).xx;
    float2 _2609 = frac((_2574 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2614 = _2609 + dot(_2609, _2609 + 45.31999969482421875f.xx).xx;
    float2 _2622 = frac((_2574 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2627 = _2622 + dot(_2622, _2622 + 45.31999969482421875f.xx).xx;
    float2 _2635 = frac((_2574 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2640 = _2635 + dot(_2635, _2635 + 45.31999969482421875f.xx).xx;
    float _2588 = _2580.x;
    float2 _2660 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2695 = floor(_2660);
    float2 _2696 = frac(_2660);
    float2 _2701 = (_2696 * _2696) * (3.0f.xx - (_2696 * 2.0f));
    float2 _2717 = frac(_2695 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2722 = _2717 + dot(_2717, _2717 + 45.31999969482421875f.xx).xx;
    float2 _2730 = frac((_2695 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2735 = _2730 + dot(_2730, _2730 + 45.31999969482421875f.xx).xx;
    float2 _2743 = frac((_2695 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2748 = _2743 + dot(_2743, _2743 + 45.31999969482421875f.xx).xx;
    float2 _2756 = frac((_2695 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2761 = _2756 + dot(_2756, _2756 + 45.31999969482421875f.xx).xx;
    float _2709 = _2701.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((lerp(base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f).xyz, base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f).xyz, (lerp(lerp(frac(_2359.x * _2359.y), frac(_2372.x * _2372.y), _2346), lerp(frac(_2385.x * _2385.y), frac(_2398.x * _2398.y), _2346), _2338.y) * 0.449999988079071044921875f).xxx) * _314) + (lerp(base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2480.x * _2480.y), frac(_2493.x * _2493.y), _2467), lerp(frac(_2506.x * _2506.y), frac(_2519.x * _2519.y), _2467), _2459.y) * 0.449999988079071044921875f).xxx) * _316)) + (lerp(base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2601.x * _2601.y), frac(_2614.x * _2614.y), _2588), lerp(frac(_2627.x * _2627.y), frac(_2640.x * _2640.y), _2588), _2580.y) * 0.449999988079071044921875f).xxx) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (lerp(base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2722.x * _2722.y), frac(_2735.x * _2735.y), _2709), lerp(frac(_2748.x * _2748.y), frac(_2761.x * _2761.y), _2709), _2701.y) * 0.449999988079071044921875f).xxx) * _322)) * draw_tint.xyz) * input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw_mapFlags.y) > 0.5f)
    {
        float2 _2781 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2814 = floor(_2781);
        float2 _2815 = frac(_2781);
        float2 _2820 = (_2815 * _2815) * (3.0f.xx - (_2815 * 2.0f));
        float2 _2836 = frac(_2814 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2841 = _2836 + dot(_2836, _2836 + 45.31999969482421875f.xx).xx;
        float2 _2849 = frac((_2814 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2854 = _2849 + dot(_2849, _2849 + 45.31999969482421875f.xx).xx;
        float2 _2862 = frac((_2814 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2867 = _2862 + dot(_2862, _2862 + 45.31999969482421875f.xx).xx;
        float2 _2875 = frac((_2814 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2880 = _2875 + dot(_2875, _2875 + 45.31999969482421875f.xx).xx;
        float _2828 = _2820.x;
        float2 _2900 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2933 = floor(_2900);
        float2 _2934 = frac(_2900);
        float2 _2939 = (_2934 * _2934) * (3.0f.xx - (_2934 * 2.0f));
        float2 _2955 = frac(_2933 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2960 = _2955 + dot(_2955, _2955 + 45.31999969482421875f.xx).xx;
        float2 _2968 = frac((_2933 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2973 = _2968 + dot(_2968, _2968 + 45.31999969482421875f.xx).xx;
        float2 _2981 = frac((_2933 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2986 = _2981 + dot(_2981, _2981 + 45.31999969482421875f.xx).xx;
        float2 _2994 = frac((_2933 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2999 = _2994 + dot(_2994, _2994 + 45.31999969482421875f.xx).xx;
        float _2947 = _2939.x;
        float2 _3019 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _3052 = floor(_3019);
        float2 _3053 = frac(_3019);
        float2 _3058 = (_3053 * _3053) * (3.0f.xx - (_3053 * 2.0f));
        float2 _3074 = frac(_3052 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3079 = _3074 + dot(_3074, _3074 + 45.31999969482421875f.xx).xx;
        float2 _3087 = frac((_3052 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3092 = _3087 + dot(_3087, _3087 + 45.31999969482421875f.xx).xx;
        float2 _3100 = frac((_3052 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3105 = _3100 + dot(_3100, _3100 + 45.31999969482421875f.xx).xx;
        float2 _3113 = frac((_3052 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3118 = _3113 + dot(_3113, _3113 + 45.31999969482421875f.xx).xx;
        float _3066 = _3058.x;
        float2 _3138 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _3171 = floor(_3138);
        float2 _3172 = frac(_3138);
        float2 _3177 = (_3172 * _3172) * (3.0f.xx - (_3172 * 2.0f));
        float2 _3193 = frac(_3171 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3198 = _3193 + dot(_3193, _3193 + 45.31999969482421875f.xx).xx;
        float2 _3206 = frac((_3171 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3211 = _3206 + dot(_3206, _3206 + 45.31999969482421875f.xx).xx;
        float2 _3219 = frac((_3171 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3224 = _3219 + dot(_3219, _3219 + 45.31999969482421875f.xx).xx;
        float2 _3232 = frac((_3171 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3237 = _3232 + dot(_3232, _3232 + 45.31999969482421875f.xx).xx;
        float _3185 = _3177.x;
        float4 _380 = ((lerp(normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f), normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f), (lerp(lerp(frac(_2841.x * _2841.y), frac(_2854.x * _2854.y), _2828), lerp(frac(_2867.x * _2867.y), frac(_2880.x * _2880.y), _2828), _2820.y) * 0.449999988079071044921875f).xxxx) * _314) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2960.x * _2960.y), frac(_2973.x * _2973.y), _2947), lerp(frac(_2986.x * _2986.y), frac(_2999.x * _2999.y), _2947), _2939.y) * 0.449999988079071044921875f).xxxx) * _316)) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_3079.x * _3079.y), frac(_3092.x * _3092.y), _3066), lerp(frac(_3105.x * _3105.y), frac(_3118.x * _3118.y), _3066), _3058.y) * 0.449999988079071044921875f).xxxx) * _319);
        float4 nm = _380 + (lerp(normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_3198.x * _3198.y), frac(_3211.x * _3211.y), _3185), lerp(frac(_3224.x * _3224.y), frac(_3237.x * _3237.y), _3185), _3177.y) * 0.449999988079071044921875f).xxxx) * _322);
        float3 _386 = (nm.xyz * 2.0f) - 1.0f.xxx;
        float2 _395 = _386.xy * (draw_physical.w * 1.4500000476837158203125f);
        float3 _5617 = _386;
        _5617.x = _395.x;
        _5617.y = _395.y;
        float3 _408 = normalize(float3(1.0f, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125f), 0.0f));
        N = normalize(((_408 * _5617.x) + (normalize(cross(geomN, _408)) * _5617.y)) + (geomN * max(_5617.z, 0.100000001490116119384765625f)));
        microShadow = lerp(0.7400000095367431640625f, 1.0f, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0f;
    }
    float2 _3242 = input_worldPosition.xz * 0.04500000178813934326171875f;
    int _3243 = 0;
    float _3244 = 0.5f;
    float _3245 = 0.0f;
    for (;;)
    {
        if (!(_3243 < 3))
        {
            break;
        }
        float2 _3256 = _3242;
        float2 _3276 = floor(_3256);
        float2 _3277 = frac(_3256);
        float2 _3282 = (_3277 * _3277) * (3.0f.xx - (_3277 * 2.0f));
        float2 _3298 = frac(_3276 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3303 = _3298 + dot(_3298, _3298 + 45.31999969482421875f.xx).xx;
        float2 _3311 = frac((_3276 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3316 = _3311 + dot(_3311, _3311 + 45.31999969482421875f.xx).xx;
        float2 _3324 = frac((_3276 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3329 = _3324 + dot(_3324, _3324 + 45.31999969482421875f.xx).xx;
        float2 _3337 = frac((_3276 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3342 = _3337 + dot(_3337, _3337 + 45.31999969482421875f.xx).xx;
        float _3290 = _3282.x;
        float _3258 = _3244;
        _3242 = (_3256 * 2.0299999713897705078125f) + float2(17.1000003814697265625f, 31.700000762939453125f);
        _3243++;
        _3244 = _3258 * 0.5f;
        _3245 += (_3258 * lerp(lerp(frac(_3303.x * _3303.y), frac(_3316.x * _3316.y), _3290), lerp(frac(_3329.x * _3329.y), frac(_3342.x * _3342.y), _3290), _3282.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375f + (0.1599999964237213134765625f * _3245));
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
    float3 _5595 = input_worldPosition;
    float3 _5596 = input_worldNormal;
    float2 _5597 = input_texcoord;
    float2 _5599 = input_texcoord1;
    float2 _5600 = input_texcoord2;
    float2 _5601 = input_texcoord3;
    float3 _3355;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _3419 = abs(draw_lightmap.x) - 1.0f;
            float2 _3421;
            do
            {
                if (_3419 > 2.5f)
                {
                    _3421 = _5601;
                    break;
                }
                if (_3419 > 1.5f)
                {
                    _3421 = _5600;
                    break;
                }
                if (_3419 > 0.5f)
                {
                    _3421 = _5599;
                    break;
                }
                _3421 = _5597;
                break;
            } while(false);
            float2 _3405 = (_3421 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3444;
            if (draw_lightmap.x < 0.0f)
            {
                _3444 = float2(_3405.x, 1.0f - _3405.y);
            }
            else
            {
                _3444 = _3405;
            }
            _3355 = lightmapImage.Sample(_lightmapImage_sampler, _3444).xyz * draw_lightmap.y;
            break;
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            float3 _3356;
            if (dot(_5596, _5596) > 0.0f)
            {
                _3356 = normalize(_5596);
            }
            else
            {
                _3356 = float3(0.0f, 1.0f, 0.0f);
            }
            int _3480 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _3484 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3493 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3495 = _3480 - 1;
            int _3497 = _3484 - 1;
            float3 _3500 = clamp((_5595 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3493), float(_3495), float(_3497));
            int _3504 = clamp(int(floor(_3500.x)), 0, _3493);
            int _3508 = clamp(int(floor(_3500.y)), 0, _3495);
            int _3512 = clamp(int(floor(_3500.z)), 0, _3497);
            int _3514 = min((_3504 + 1), _3493);
            int _3516 = min((_3508 + 1), _3495);
            int _3518 = min((_3512 + 1), _3497);
            float3 _3523 = _3500 - float3(float(_3504), float(_3508), float(_3512));
            int _3549 = (_3512 * _3480) + _3508;
            int _3545;
            if (draw_probeGrid.z > 0.5f)
            {
                _3545 = ((_3480 * _3484) - 1) - _3549;
            }
            else
            {
                _3545 = _3549;
            }
            int _3557 = _3504 * 7;
            float4 _3562 = probeVolumeImage.Load(int3(int2(_3557, _3545), 0));
            float4 _3569 = probeVolumeImage.Load(int3(int2(_3557 + 1, _3545), 0));
            float4 _3576 = probeVolumeImage.Load(int3(int2(_3557 + 2, _3545), 0));
            float4 _3583 = probeVolumeImage.Load(int3(int2(_3557 + 3, _3545), 0));
            float4 _3590 = probeVolumeImage.Load(int3(int2(_3557 + 4, _3545), 0));
            float4 _3597 = probeVolumeImage.Load(int3(int2(_3557 + 5, _3545), 0));
            float _3633 = 1.09254801273345947265625f * _3356.x;
            float3 _3663 = max(((((((((_3562.xyz * 0.2820949852466583251953125f) + (float3(_3562.w, _3569.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_3569.zw, _3576.x) * (0.48860299587249755859375f * _3356.z))) + (_3576.yzw * (0.48860299587249755859375f * _3356.x))) + (_3583.xyz * (_3633 * _3356.y))) + (float3(_3583.w, _3590.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_3590.zw, _3597.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_3597.yzw * (_3633 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_3557 + 6, _3545), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _3668 = (_3512 * _3480) + _3508;
            int _3664;
            if (draw_probeGrid.z > 0.5f)
            {
                _3664 = ((_3480 * _3484) - 1) - _3668;
            }
            else
            {
                _3664 = _3668;
            }
            int _3676 = _3514 * 7;
            float4 _3681 = probeVolumeImage.Load(int3(int2(_3676, _3664), 0));
            float4 _3688 = probeVolumeImage.Load(int3(int2(_3676 + 1, _3664), 0));
            float4 _3695 = probeVolumeImage.Load(int3(int2(_3676 + 2, _3664), 0));
            float4 _3702 = probeVolumeImage.Load(int3(int2(_3676 + 3, _3664), 0));
            float4 _3709 = probeVolumeImage.Load(int3(int2(_3676 + 4, _3664), 0));
            float4 _3716 = probeVolumeImage.Load(int3(int2(_3676 + 5, _3664), 0));
            float _3752 = 1.09254801273345947265625f * _3356.x;
            float3 _3782 = max(((((((((_3681.xyz * 0.2820949852466583251953125f) + (float3(_3681.w, _3688.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_3688.zw, _3695.x) * (0.48860299587249755859375f * _3356.z))) + (_3695.yzw * (0.48860299587249755859375f * _3356.x))) + (_3702.xyz * (_3752 * _3356.y))) + (float3(_3702.w, _3709.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_3709.zw, _3716.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_3716.yzw * (_3752 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_3676 + 6, _3664), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _3787 = (_3512 * _3480) + _3516;
            int _3783;
            if (draw_probeGrid.z > 0.5f)
            {
                _3783 = ((_3480 * _3484) - 1) - _3787;
            }
            else
            {
                _3783 = _3787;
            }
            int _3795 = _3504 * 7;
            float4 _3800 = probeVolumeImage.Load(int3(int2(_3795, _3783), 0));
            float4 _3807 = probeVolumeImage.Load(int3(int2(_3795 + 1, _3783), 0));
            float4 _3814 = probeVolumeImage.Load(int3(int2(_3795 + 2, _3783), 0));
            float4 _3821 = probeVolumeImage.Load(int3(int2(_3795 + 3, _3783), 0));
            float4 _3828 = probeVolumeImage.Load(int3(int2(_3795 + 4, _3783), 0));
            float4 _3835 = probeVolumeImage.Load(int3(int2(_3795 + 5, _3783), 0));
            float _3871 = 1.09254801273345947265625f * _3356.x;
            float3 _3901 = max(((((((((_3800.xyz * 0.2820949852466583251953125f) + (float3(_3800.w, _3807.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_3807.zw, _3814.x) * (0.48860299587249755859375f * _3356.z))) + (_3814.yzw * (0.48860299587249755859375f * _3356.x))) + (_3821.xyz * (_3871 * _3356.y))) + (float3(_3821.w, _3828.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_3828.zw, _3835.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_3835.yzw * (_3871 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_3795 + 6, _3783), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _3906 = (_3512 * _3480) + _3516;
            int _3902;
            if (draw_probeGrid.z > 0.5f)
            {
                _3902 = ((_3480 * _3484) - 1) - _3906;
            }
            else
            {
                _3902 = _3906;
            }
            int _3914 = _3514 * 7;
            float4 _3919 = probeVolumeImage.Load(int3(int2(_3914, _3902), 0));
            float4 _3926 = probeVolumeImage.Load(int3(int2(_3914 + 1, _3902), 0));
            float4 _3933 = probeVolumeImage.Load(int3(int2(_3914 + 2, _3902), 0));
            float4 _3940 = probeVolumeImage.Load(int3(int2(_3914 + 3, _3902), 0));
            float4 _3947 = probeVolumeImage.Load(int3(int2(_3914 + 4, _3902), 0));
            float4 _3954 = probeVolumeImage.Load(int3(int2(_3914 + 5, _3902), 0));
            float _3990 = 1.09254801273345947265625f * _3356.x;
            float3 _4020 = max(((((((((_3919.xyz * 0.2820949852466583251953125f) + (float3(_3919.w, _3926.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_3926.zw, _3933.x) * (0.48860299587249755859375f * _3356.z))) + (_3933.yzw * (0.48860299587249755859375f * _3356.x))) + (_3940.xyz * (_3990 * _3356.y))) + (float3(_3940.w, _3947.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_3947.zw, _3954.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_3954.yzw * (_3990 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_3914 + 6, _3902), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _4025 = (_3518 * _3480) + _3508;
            int _4021;
            if (draw_probeGrid.z > 0.5f)
            {
                _4021 = ((_3480 * _3484) - 1) - _4025;
            }
            else
            {
                _4021 = _4025;
            }
            int _4033 = _3504 * 7;
            float4 _4038 = probeVolumeImage.Load(int3(int2(_4033, _4021), 0));
            float4 _4045 = probeVolumeImage.Load(int3(int2(_4033 + 1, _4021), 0));
            float4 _4052 = probeVolumeImage.Load(int3(int2(_4033 + 2, _4021), 0));
            float4 _4059 = probeVolumeImage.Load(int3(int2(_4033 + 3, _4021), 0));
            float4 _4066 = probeVolumeImage.Load(int3(int2(_4033 + 4, _4021), 0));
            float4 _4073 = probeVolumeImage.Load(int3(int2(_4033 + 5, _4021), 0));
            float _4109 = 1.09254801273345947265625f * _3356.x;
            float3 _4139 = max(((((((((_4038.xyz * 0.2820949852466583251953125f) + (float3(_4038.w, _4045.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_4045.zw, _4052.x) * (0.48860299587249755859375f * _3356.z))) + (_4052.yzw * (0.48860299587249755859375f * _3356.x))) + (_4059.xyz * (_4109 * _3356.y))) + (float3(_4059.w, _4066.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_4066.zw, _4073.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_4073.yzw * (_4109 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_4033 + 6, _4021), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _4144 = (_3518 * _3480) + _3508;
            int _4140;
            if (draw_probeGrid.z > 0.5f)
            {
                _4140 = ((_3480 * _3484) - 1) - _4144;
            }
            else
            {
                _4140 = _4144;
            }
            int _4152 = _3514 * 7;
            float4 _4157 = probeVolumeImage.Load(int3(int2(_4152, _4140), 0));
            float4 _4164 = probeVolumeImage.Load(int3(int2(_4152 + 1, _4140), 0));
            float4 _4171 = probeVolumeImage.Load(int3(int2(_4152 + 2, _4140), 0));
            float4 _4178 = probeVolumeImage.Load(int3(int2(_4152 + 3, _4140), 0));
            float4 _4185 = probeVolumeImage.Load(int3(int2(_4152 + 4, _4140), 0));
            float4 _4192 = probeVolumeImage.Load(int3(int2(_4152 + 5, _4140), 0));
            float _4228 = 1.09254801273345947265625f * _3356.x;
            float3 _4258 = max(((((((((_4157.xyz * 0.2820949852466583251953125f) + (float3(_4157.w, _4164.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_4164.zw, _4171.x) * (0.48860299587249755859375f * _3356.z))) + (_4171.yzw * (0.48860299587249755859375f * _3356.x))) + (_4178.xyz * (_4228 * _3356.y))) + (float3(_4178.w, _4185.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_4185.zw, _4192.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_4192.yzw * (_4228 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_4152 + 6, _4140), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _4263 = (_3518 * _3480) + _3516;
            int _4259;
            if (draw_probeGrid.z > 0.5f)
            {
                _4259 = ((_3480 * _3484) - 1) - _4263;
            }
            else
            {
                _4259 = _4263;
            }
            int _4271 = _3504 * 7;
            float4 _4276 = probeVolumeImage.Load(int3(int2(_4271, _4259), 0));
            float4 _4283 = probeVolumeImage.Load(int3(int2(_4271 + 1, _4259), 0));
            float4 _4290 = probeVolumeImage.Load(int3(int2(_4271 + 2, _4259), 0));
            float4 _4297 = probeVolumeImage.Load(int3(int2(_4271 + 3, _4259), 0));
            float4 _4304 = probeVolumeImage.Load(int3(int2(_4271 + 4, _4259), 0));
            float4 _4311 = probeVolumeImage.Load(int3(int2(_4271 + 5, _4259), 0));
            float _4347 = 1.09254801273345947265625f * _3356.x;
            float3 _4377 = max(((((((((_4276.xyz * 0.2820949852466583251953125f) + (float3(_4276.w, _4283.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_4283.zw, _4290.x) * (0.48860299587249755859375f * _3356.z))) + (_4290.yzw * (0.48860299587249755859375f * _3356.x))) + (_4297.xyz * (_4347 * _3356.y))) + (float3(_4297.w, _4304.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_4304.zw, _4311.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_4311.yzw * (_4347 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_4271 + 6, _4259), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            int _4382 = (_3518 * _3480) + _3516;
            int _4378;
            if (draw_probeGrid.z > 0.5f)
            {
                _4378 = ((_3480 * _3484) - 1) - _4382;
            }
            else
            {
                _4378 = _4382;
            }
            int _4390 = _3514 * 7;
            float4 _4395 = probeVolumeImage.Load(int3(int2(_4390, _4378), 0));
            float4 _4402 = probeVolumeImage.Load(int3(int2(_4390 + 1, _4378), 0));
            float4 _4409 = probeVolumeImage.Load(int3(int2(_4390 + 2, _4378), 0));
            float4 _4416 = probeVolumeImage.Load(int3(int2(_4390 + 3, _4378), 0));
            float4 _4423 = probeVolumeImage.Load(int3(int2(_4390 + 4, _4378), 0));
            float4 _4430 = probeVolumeImage.Load(int3(int2(_4390 + 5, _4378), 0));
            float _4466 = 1.09254801273345947265625f * _3356.x;
            float3 _4496 = max(((((((((_4395.xyz * 0.2820949852466583251953125f) + (float3(_4395.w, _4402.xy) * (0.48860299587249755859375f * _3356.y))) + (float3(_4402.zw, _4409.x) * (0.48860299587249755859375f * _3356.z))) + (_4409.yzw * (0.48860299587249755859375f * _3356.x))) + (_4416.xyz * (_4466 * _3356.y))) + (float3(_4416.w, _4423.xy) * ((1.09254801273345947265625f * _3356.y) * _3356.z))) + (float3(_4423.zw, _4430.x) * (0.3153919875621795654296875f * (((3.0f * _3356.z) * _3356.z) - 1.0f)))) + (_4430.yzw * (_4466 * _3356.z))) + (probeVolumeImage.Load(int3(int2(_4390 + 6, _4378), 0)).xyz * (0.546274006366729736328125f * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), 0.0f.xxx);
            float3 _3533 = _3523.x.xxx;
            float3 _3539 = _3523.y.xxx;
            _3355 = lerp(lerp(lerp(_3663, _3782, _3533), lerp(_3901, _4020, _3533), _3539), lerp(lerp(_4139, _4258, _3533), lerp(_4377, _4496, _3533), _3539), _3523.z.xxx);
            break;
        }
        _3355 = draw_environment.data[0].xyz;
        break;
    } while(false);
    int _4504 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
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
        bool _4515 = draw_environment.data[_4510].w > 0.0f;
        if (_4515)
        {
            _4505 = draw_environment.data[_4510].xyz - input_worldPosition;
        }
        else
        {
            _4505 = draw_environment.data[_4510].xyz;
        }
        float _4524 = max(length(_4505), 9.9999999747524270787835121154785e-07f);
        float3 L = _4505 / _4524.xxx;
        if (_4515)
        {
            _4506 = max(1.0f - (_4524 / draw_environment.data[_4510].w), 0.0f);
        }
        else
        {
            _4506 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4506 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4509].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4509].xyz * _4506) * _4506;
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
                float _4589 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _4591 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw_shadow.w == 5.0f;
                }
                if (_4574)
                {
                    int _4609 = int(draw_cascadeShadow.data[13].x);
                    if (_4609 < 2)
                    {
                        _4573 = 1.0f;
                        break;
                    }
                    float4x4 _4970 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _4974 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _4978 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4640 = 1.0f - _4589;
                    float3 _4644 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4640)));
                    _4575 = 0;
                    for (;;)
                    {
                        if (!(_4575 < 3))
                        {
                            _4576 = -1;
                            _4577 = 0.0f;
                            break;
                        }
                        if (_4575 >= _4609)
                        {
                            _4576 = -1;
                            _4577 = 0.0f;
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
                        float4 _4669 = mul(_4579, float4(_4644, 1.0f));
                        float _4671 = _4669.w;
                        float3 _4673 = _4669.xyz / _4671.xxx;
                        if (_4671 > 0.0f)
                        {
                            _4574 = abs(_4673.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4574 = false;
                        }
                        if (_4574)
                        {
                            _4580 = abs(_4673.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4580 = false;
                        }
                        if (_4580)
                        {
                            _4581 = _4673.z >= 0.0f;
                        }
                        else
                        {
                            _4581 = false;
                        }
                        if (_4581)
                        {
                            _4582 = _4673.z <= 1.0f;
                        }
                        else
                        {
                            _4582 = false;
                        }
                        if (_4582)
                        {
                            _4576 = _4575;
                            _4577 = max(abs(_4673.x), abs(_4673.y));
                            break;
                        }
                        _4575++;
                        continue;
                    }
                    if (_4576 < 0)
                    {
                        _4573 = 1.0f;
                        break;
                    }
                    float _4723 = draw_cascadeShadow.data[14].z / float(_4609);
                    float _4728 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4640));
                    bool _4732 = _4576 == 0;
                    if (_4732)
                    {
                        _4578 = 1.0f;
                    }
                    else
                    {
                        if (_4576 == 1)
                        {
                            _4578 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4578 = 3.0f;
                        }
                    }
                    float _4742 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4640);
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
                    float4 _4762 = float4(draw_cascadeShadow.data[14].x + (float(_4576) * _4723), draw_cascadeShadow.data[14].y, _4723, draw_cascadeShadow.data[14].w);
                    float _4764 = _4728 * _4578;
                    do
                    {
                        float4 _4992 = mul(_4579, float4(input_worldPosition + (geomN * (_4742 * _4578)), 1.0f));
                        float _4994 = _4992.w;
                        float3 _4996 = _4992.xyz / _4994.xxx;
                        if (_4994 <= 0.0f)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            float2 _5000 = abs(_4996.xy);
                            _4981 = any(bool2(_5000.x > 0.99500000476837158203125f.xx.x, _5000.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z < 0.0f;
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z > 1.0f;
                        }
                        if (_4981)
                        {
                            _4980 = 1.0f;
                            break;
                        }
                        uint _5142_dummy_parameter;
                        uint2 _5142 = spvTextureSize(shadowImage, uint(0), _5142_dummy_parameter);
                        float2 _5149 = float2(float(_5142.x), float(_5142.y));
                        float2 _5022 = _4762.zw * _5149;
                        float2 _5027 = ((_4996.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5022;
                        int _4982 = 0;
                        float _4984 = 0.0f;
                        int _4983 = 0;
                        for (;;)
                        {
                            if (!(_4982 < 8))
                            {
                                break;
                            }
                            float _5152 = float(_4982);
                            float _5158 = (_5152 * 2.3999631404876708984375f) + _4591;
                            float2 _5048 = _4762.xy + (clamp(_5027 + ((float2(cos(_5158), sin(_5158)) * sqrt((_5152 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5022 - 0.5f.xx) / _5149);
                            float _5050 = _5048.y;
                            _5048.y = lerp(_5050, 1.0f - _5050, draw_options.z);
                            float _5165 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5048, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _4980 = 1.0f;
                            break;
                        }
                        float _5082 = _4996.z;
                        float _5087 = clamp(1.14999997615814208984375f + (max(_5082 - (_4984 / float(_4983)), 0.0f) * (130.0f / _4578)), 1.14999997615814208984375f, 7.5f);
                        _4982 = 0;
                        float _4986 = 0.0f;
                        for (;;)
                        {
                            if (!(_4982 < 16))
                            {
                                break;
                            }
                            float _5168 = float(_4982);
                            float _5174 = (_5168 * 2.3999631404876708984375f) + _4591;
                            float2 _5105 = _4762.xy + (clamp(_5027 + ((float2(cos(_5174), sin(_5174)) * sqrt((_5168 + 0.5f) * 0.0625f)) * _5087), 0.5f.xx, _5022 - 0.5f.xx) / _5149);
                            float _5107 = _5105.y;
                            _5105.y = lerp(_5107, 1.0f - _5107, draw_options.z);
                            if ((_5082 - _4764) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5105, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _4984 = 1.0f;
                            }
                            else
                            {
                                _4984 = 0.0f;
                            }
                            _4982++;
                            _4986 += _4984;
                            continue;
                        }
                        _4980 = 1.0f - (draw_cascadeShadow.data[13].z * (_4986 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4574 = (_4576 + 1) < _4609;
                    }
                    else
                    {
                        _4574 = false;
                    }
                    if (_4574)
                    {
                        float _4783 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4577);
                        if (_4783 > 0.0f)
                        {
                            int _4787 = _4576 + 1;
                            bool _4788 = _4787 == 1;
                            if (_4788)
                            {
                                _4583 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4583 = 3.0f;
                            }
                            if (_4788)
                            {
                                _4584 = _4974;
                            }
                            else
                            {
                                _4584 = _4978;
                            }
                            float4 _4802 = float4(draw_cascadeShadow.data[14].x + (float(_4787) * _4723), draw_cascadeShadow.data[14].y, _4723, draw_cascadeShadow.data[14].w);
                            float _4804 = _4728 * _4583;
                            do
                            {
                                float4 _5195 = mul(_4584, float4(input_worldPosition + (geomN * (_4742 * _4583)), 1.0f));
                                float _5197 = _5195.w;
                                float3 _5199 = _5195.xyz / _5197.xxx;
                                if (_5197 <= 0.0f)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    float2 _5203 = abs(_5199.xy);
                                    _5184 = any(bool2(_5203.x > 0.99500000476837158203125f.xx.x, _5203.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z < 0.0f;
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z > 1.0f;
                                }
                                if (_5184)
                                {
                                    _5183 = 1.0f;
                                    break;
                                }
                                uint _5345_dummy_parameter;
                                uint2 _5345 = spvTextureSize(shadowImage, uint(0), _5345_dummy_parameter);
                                float2 _5352 = float2(float(_5345.x), float(_5345.y));
                                float2 _5225 = _4802.zw * _5352;
                                float2 _5230 = ((_5199.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5225;
                                int _5185 = 0;
                                float _5187 = 0.0f;
                                int _5186 = 0;
                                for (;;)
                                {
                                    if (!(_5185 < 8))
                                    {
                                        break;
                                    }
                                    float _5355 = float(_5185);
                                    float _5361 = (_5355 * 2.3999631404876708984375f) + _4591;
                                    float2 _5251 = _4802.xy + (clamp(_5230 + ((float2(cos(_5361), sin(_5361)) * sqrt((_5355 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5225 - 0.5f.xx) / _5352);
                                    float _5253 = _5251.y;
                                    _5251.y = lerp(_5253, 1.0f - _5253, draw_options.z);
                                    float _5368 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5251, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _5183 = 1.0f;
                                    break;
                                }
                                float _5285 = _5199.z;
                                float _5290 = clamp(1.14999997615814208984375f + (max(_5285 - (_5187 / float(_5186)), 0.0f) * (130.0f / _4583)), 1.14999997615814208984375f, 7.5f);
                                _5185 = 0;
                                float _5189 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5185 < 16))
                                    {
                                        break;
                                    }
                                    float _5371 = float(_5185);
                                    float _5377 = (_5371 * 2.3999631404876708984375f) + _4591;
                                    float2 _5308 = _4802.xy + (clamp(_5230 + ((float2(cos(_5377), sin(_5377)) * sqrt((_5371 + 0.5f) * 0.0625f)) * _5290), 0.5f.xx, _5225 - 0.5f.xx) / _5352);
                                    float _5310 = _5308.y;
                                    _5308.y = lerp(_5310, 1.0f - _5310, draw_options.z);
                                    if ((_5285 - _4804) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5308, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _5187 = 1.0f;
                                    }
                                    else
                                    {
                                        _5187 = 0.0f;
                                    }
                                    _5185++;
                                    _5189 += _5187;
                                    continue;
                                }
                                _5183 = 1.0f - (draw_cascadeShadow.data[13].z * (_5189 * 0.0625f));
                                break;
                            } while(false);
                            _4573 = lerp(_4980, _5183, _4783);
                            break;
                        }
                    }
                    _4573 = _4980;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw_shadow.w == 3.0f;
                }
                if (!_4574)
                {
                    _4573 = 1.0f;
                    break;
                }
                float _4826 = 1.0f - _4589;
                float _4835 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4826));
                float4 _4839 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4826))), 1.0f));
                float _4841 = _4839.w;
                float3 _4843 = _4839.xyz / _4841.xxx;
                if (_4841 <= 0.0f)
                {
                    _4574 = true;
                }
                else
                {
                    float2 _4847 = abs(_4843.xy);
                    _4574 = any(bool2(_4847.x > 0.99500000476837158203125f.xx.x, _4847.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z < 0.0f;
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z > 1.0f;
                }
                if (_4574)
                {
                    _4573 = 1.0f;
                    break;
                }
                float2 _5390 = (_4843.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _5385 = float2(_5390.x, 1.0f - _5390.y);
                }
                else
                {
                    _5385 = _5390;
                }
                uint _5409_dummy_parameter;
                uint2 _5409 = spvTextureSize(shadowImage, uint(0), _5409_dummy_parameter);
                float2 _4871 = 1.0f.xx / float2(float(_5409.x), float(_5409.y));
                _4575 = 0;
                _4577 = 0.0f;
                _4576 = 0;
                for (;;)
                {
                    if (!(_4575 < 8))
                    {
                        break;
                    }
                    float _5419 = float(_4575);
                    float _5425 = (_5419 * 2.3999631404876708984375f) + _4591;
                    float _5432 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5385 + (((float2(cos(_5425), sin(_5425)) * sqrt((_5419 + 0.5f) * 0.125f)) * 6.5f) * _4871), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _4573 = 1.0f;
                    break;
                }
                float _4910 = _4843.z;
                float _4919 = clamp(1.25f + (max(_4910 - (_4577 / float(_4576)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4575 = 0;
                _4578 = 0.0f;
                for (;;)
                {
                    if (!(_4575 < 16))
                    {
                        break;
                    }
                    float _5435 = float(_4575);
                    float _5441 = (_5435 * 2.3999631404876708984375f) + _4591;
                    if ((_4910 - _4835) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5385 + (((float2(cos(_5441), sin(_5441)) * sqrt((_5435 + 0.5f) * 0.0625f)) * _4919) * _4871), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4577 = 1.0f;
                    }
                    else
                    {
                        _4577 = 0.0f;
                    }
                    _4575++;
                    _4578 += _4577;
                    continue;
                }
                _4573 = 1.0f - (draw_shadow.y * (_4578 * 0.0625f));
                break;
            } while(false);
            vis = _4573;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _4573) * microShadow, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2013 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2013) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _536)), 0.0f), lerp(64.0f, 14.0f, rough)) * (1.0f - (rough * 0.85000002384185791015625f))) * 0.2800000011920928955078125f)) * vis) * step(0.001000000047497451305389404296875f, _2013));
        continue;
    }
    float3 _5461 = input_worldPosition - draw_environment.data[2].xyz;
    float _5465 = length(_5461);
    float _5473 = (draw_environment.data[1].w * _5465) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5476 = _5461 / max(_5465, 9.9999999747524270787835121154785e-07f).xxx;
    _5511 = false;
    float3 _5512;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5511 = true;
            _5512 = draw_environment.data[1].xyz;
            break;
        }
        int _5513 = 0;
        float3 _5514;
        for (;;)
        {
            bool _5531_ladder_break = false;
            do
            {
                if (!(_5513 < int(draw_environment.data[0].w)))
                {
                    _5531_ladder_break = true;
                    break;
                }
                int _5542 = 2 * _5513;
                int _5543 = 4 + _5542;
                if (draw_environment.data[_5543].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5514 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5514 = draw_environment.data[_5543].xyz;
                }
                float _5566 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5511 = true;
                _5512 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5542].xyz * draw_environment.data[3].y) * ((1.0f - _5566) / pow(max((1.0f + _5566) - ((2.0f * draw_environment.data[3].z) * dot(_5476, normalize(_5514))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _5512 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5502 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_terrainSplatFragment = float4(lerp(lerp((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_3355 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _3355 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * microShadow) + direct)) + specTotal, _5512, (1.0f - exp((-_5473) * _5473)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5502) * _5502)).xxx), 1.0f);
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
