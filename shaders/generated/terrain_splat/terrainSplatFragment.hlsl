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
    bool _4175 = false;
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
    float2 _2020 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2055 = floor(_2020);
    float2 _2056 = frac(_2020);
    float2 _2061 = (_2056 * _2056) * (3.0f.xx - (_2056 * 2.0f));
    float2 _2077 = frac(_2055 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2082 = _2077 + dot(_2077, _2077 + 45.31999969482421875f.xx).xx;
    float2 _2090 = frac((_2055 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2095 = _2090 + dot(_2090, _2090 + 45.31999969482421875f.xx).xx;
    float2 _2103 = frac((_2055 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2108 = _2103 + dot(_2103, _2103 + 45.31999969482421875f.xx).xx;
    float2 _2116 = frac((_2055 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2121 = _2116 + dot(_2116, _2116 + 45.31999969482421875f.xx).xx;
    float _2069 = _2061.x;
    float2 _2141 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2176 = floor(_2141);
    float2 _2177 = frac(_2141);
    float2 _2182 = (_2177 * _2177) * (3.0f.xx - (_2177 * 2.0f));
    float2 _2198 = frac(_2176 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2203 = _2198 + dot(_2198, _2198 + 45.31999969482421875f.xx).xx;
    float2 _2211 = frac((_2176 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2216 = _2211 + dot(_2211, _2211 + 45.31999969482421875f.xx).xx;
    float2 _2224 = frac((_2176 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2229 = _2224 + dot(_2224, _2224 + 45.31999969482421875f.xx).xx;
    float2 _2237 = frac((_2176 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2242 = _2237 + dot(_2237, _2237 + 45.31999969482421875f.xx).xx;
    float _2190 = _2182.x;
    float2 _2262 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2297 = floor(_2262);
    float2 _2298 = frac(_2262);
    float2 _2303 = (_2298 * _2298) * (3.0f.xx - (_2298 * 2.0f));
    float2 _2319 = frac(_2297 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2324 = _2319 + dot(_2319, _2319 + 45.31999969482421875f.xx).xx;
    float2 _2332 = frac((_2297 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2337 = _2332 + dot(_2332, _2332 + 45.31999969482421875f.xx).xx;
    float2 _2345 = frac((_2297 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2350 = _2345 + dot(_2345, _2345 + 45.31999969482421875f.xx).xx;
    float2 _2358 = frac((_2297 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2363 = _2358 + dot(_2358, _2358 + 45.31999969482421875f.xx).xx;
    float _2311 = _2303.x;
    float2 _2383 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2418 = floor(_2383);
    float2 _2419 = frac(_2383);
    float2 _2424 = (_2419 * _2419) * (3.0f.xx - (_2419 * 2.0f));
    float2 _2440 = frac(_2418 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2445 = _2440 + dot(_2440, _2440 + 45.31999969482421875f.xx).xx;
    float2 _2453 = frac((_2418 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2458 = _2453 + dot(_2453, _2453 + 45.31999969482421875f.xx).xx;
    float2 _2466 = frac((_2418 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2471 = _2466 + dot(_2466, _2466 + 45.31999969482421875f.xx).xx;
    float2 _2479 = frac((_2418 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2484 = _2479 + dot(_2479, _2479 + 45.31999969482421875f.xx).xx;
    float _2432 = _2424.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    float3 _321 = ((lerp(base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f).xyz, base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f).xyz, (lerp(lerp(frac(_2082.x * _2082.y), frac(_2095.x * _2095.y), _2069), lerp(frac(_2108.x * _2108.y), frac(_2121.x * _2121.y), _2069), _2061.y) * 0.449999988079071044921875f).xxx) * _314) + (lerp(base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2203.x * _2203.y), frac(_2216.x * _2216.y), _2190), lerp(frac(_2229.x * _2229.y), frac(_2242.x * _2242.y), _2190), _2182.y) * 0.449999988079071044921875f).xxx) * _316)) + (lerp(base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2324.x * _2324.y), frac(_2337.x * _2337.y), _2311), lerp(frac(_2350.x * _2350.y), frac(_2363.x * _2363.y), _2311), _2303.y) * 0.449999988079071044921875f).xxx) * _319);
    float _322 = w.w;
    float3 albedo_1 = ((_321 + (lerp(base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2445.x * _2445.y), frac(_2458.x * _2458.y), _2432), lerp(frac(_2471.x * _2471.y), frac(_2484.x * _2484.y), _2432), _2424.y) * 0.449999988079071044921875f).xxx) * _322)) * draw_tint.xyz) * input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw_mapFlags.y) > 0.5f)
    {
        float2 _2504 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2537 = floor(_2504);
        float2 _2538 = frac(_2504);
        float2 _2543 = (_2538 * _2538) * (3.0f.xx - (_2538 * 2.0f));
        float2 _2559 = frac(_2537 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2564 = _2559 + dot(_2559, _2559 + 45.31999969482421875f.xx).xx;
        float2 _2572 = frac((_2537 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2577 = _2572 + dot(_2572, _2572 + 45.31999969482421875f.xx).xx;
        float2 _2585 = frac((_2537 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2590 = _2585 + dot(_2585, _2585 + 45.31999969482421875f.xx).xx;
        float2 _2598 = frac((_2537 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2603 = _2598 + dot(_2598, _2598 + 45.31999969482421875f.xx).xx;
        float _2551 = _2543.x;
        float2 _2623 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2656 = floor(_2623);
        float2 _2657 = frac(_2623);
        float2 _2662 = (_2657 * _2657) * (3.0f.xx - (_2657 * 2.0f));
        float2 _2678 = frac(_2656 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2683 = _2678 + dot(_2678, _2678 + 45.31999969482421875f.xx).xx;
        float2 _2691 = frac((_2656 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2696 = _2691 + dot(_2691, _2691 + 45.31999969482421875f.xx).xx;
        float2 _2704 = frac((_2656 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2709 = _2704 + dot(_2704, _2704 + 45.31999969482421875f.xx).xx;
        float2 _2717 = frac((_2656 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2722 = _2717 + dot(_2717, _2717 + 45.31999969482421875f.xx).xx;
        float _2670 = _2662.x;
        float2 _2742 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2775 = floor(_2742);
        float2 _2776 = frac(_2742);
        float2 _2781 = (_2776 * _2776) * (3.0f.xx - (_2776 * 2.0f));
        float2 _2797 = frac(_2775 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2802 = _2797 + dot(_2797, _2797 + 45.31999969482421875f.xx).xx;
        float2 _2810 = frac((_2775 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2815 = _2810 + dot(_2810, _2810 + 45.31999969482421875f.xx).xx;
        float2 _2823 = frac((_2775 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2828 = _2823 + dot(_2823, _2823 + 45.31999969482421875f.xx).xx;
        float2 _2836 = frac((_2775 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2841 = _2836 + dot(_2836, _2836 + 45.31999969482421875f.xx).xx;
        float _2789 = _2781.x;
        float2 _2861 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2894 = floor(_2861);
        float2 _2895 = frac(_2861);
        float2 _2900 = (_2895 * _2895) * (3.0f.xx - (_2895 * 2.0f));
        float2 _2916 = frac(_2894 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2921 = _2916 + dot(_2916, _2916 + 45.31999969482421875f.xx).xx;
        float2 _2929 = frac((_2894 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2934 = _2929 + dot(_2929, _2929 + 45.31999969482421875f.xx).xx;
        float2 _2942 = frac((_2894 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2947 = _2942 + dot(_2942, _2942 + 45.31999969482421875f.xx).xx;
        float2 _2955 = frac((_2894 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2960 = _2955 + dot(_2955, _2955 + 45.31999969482421875f.xx).xx;
        float _2908 = _2900.x;
        float4 _380 = ((lerp(normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f), normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f), (lerp(lerp(frac(_2564.x * _2564.y), frac(_2577.x * _2577.y), _2551), lerp(frac(_2590.x * _2590.y), frac(_2603.x * _2603.y), _2551), _2543.y) * 0.449999988079071044921875f).xxxx) * _314) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2683.x * _2683.y), frac(_2696.x * _2696.y), _2670), lerp(frac(_2709.x * _2709.y), frac(_2722.x * _2722.y), _2670), _2662.y) * 0.449999988079071044921875f).xxxx) * _316)) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2802.x * _2802.y), frac(_2815.x * _2815.y), _2789), lerp(frac(_2828.x * _2828.y), frac(_2841.x * _2841.y), _2789), _2781.y) * 0.449999988079071044921875f).xxxx) * _319);
        float4 nm = _380 + (lerp(normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _196) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_196 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2921.x * _2921.y), frac(_2934.x * _2934.y), _2908), lerp(frac(_2947.x * _2947.y), frac(_2960.x * _2960.y), _2908), _2900.y) * 0.449999988079071044921875f).xxxx) * _322);
        float3 _386 = (nm.xyz * 2.0f) - 1.0f.xxx;
        float2 _395 = _386.xy * (draw_physical.w * 1.4500000476837158203125f);
        float3 _4278 = _386;
        _4278.x = _395.x;
        _4278.y = _395.y;
        float3 _408 = normalize(float3(1.0f, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125f), 0.0f));
        N = normalize(((_408 * _4278.x) + (normalize(cross(geomN, _408)) * _4278.y)) + (geomN * max(_4278.z, 0.100000001490116119384765625f)));
        microShadow = lerp(0.7400000095367431640625f, 1.0f, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0f;
    }
    float2 _2965 = input_worldPosition.xz * 0.04500000178813934326171875f;
    int _2966 = 0;
    float _2967 = 0.5f;
    float _2968 = 0.0f;
    for (;;)
    {
        if (!(_2966 < 3))
        {
            break;
        }
        float2 _2979 = _2965;
        float2 _2999 = floor(_2979);
        float2 _3000 = frac(_2979);
        float2 _3005 = (_3000 * _3000) * (3.0f.xx - (_3000 * 2.0f));
        float2 _3021 = frac(_2999 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3026 = _3021 + dot(_3021, _3021 + 45.31999969482421875f.xx).xx;
        float2 _3034 = frac((_2999 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3039 = _3034 + dot(_3034, _3034 + 45.31999969482421875f.xx).xx;
        float2 _3047 = frac((_2999 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3052 = _3047 + dot(_3047, _3047 + 45.31999969482421875f.xx).xx;
        float2 _3060 = frac((_2999 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3065 = _3060 + dot(_3060, _3060 + 45.31999969482421875f.xx).xx;
        float _3013 = _3005.x;
        float _2981 = _2967;
        _2965 = (_2979 * 2.0299999713897705078125f) + float2(17.1000003814697265625f, 31.700000762939453125f);
        _2966++;
        _2967 = _2981 * 0.5f;
        _2968 += (_2981 * lerp(lerp(frac(_3026.x * _3026.y), frac(_3039.x * _3039.y), _3013), lerp(frac(_3052.x * _3052.y), frac(_3065.x * _3065.y), _3013), _3005.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375f + (0.1599999964237213134765625f * _2968));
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
    float2 _4260 = input_texcoord;
    float2 _4261 = input_texcoord1;
    float2 _4262 = input_texcoord2;
    float2 _4263 = input_texcoord3;
    float3 _3077;
    if (draw_lightmap.x != 0.0f)
    {
        float _3124 = abs(draw_lightmap.x) - 1.0f;
        float2 _3126;
        do
        {
            if (_3124 > 2.5f)
            {
                _3126 = _4263;
                break;
            }
            if (_3124 > 1.5f)
            {
                _3126 = _4262;
                break;
            }
            if (_3124 > 0.5f)
            {
                _3126 = _4261;
                break;
            }
            _3126 = _4260;
            break;
        } while(false);
        float2 _3110 = (_3126 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
        float2 _3149;
        if (draw_lightmap.x < 0.0f)
        {
            _3149 = float2(_3110.x, 1.0f - _3110.y);
        }
        else
        {
            _3149 = _3110;
        }
        _3077 = lightmapImage.Sample(_lightmapImage_sampler, _3149).xyz * draw_lightmap.y;
    }
    else
    {
        _3077 = draw_environment.data[0].xyz;
    }
    int _3168 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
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
        bool _3179 = draw_environment.data[_3174].w > 0.0f;
        if (_3179)
        {
            _3169 = draw_environment.data[_3174].xyz - input_worldPosition;
        }
        else
        {
            _3169 = draw_environment.data[_3174].xyz;
        }
        float _3188 = max(length(_3169), 9.9999999747524270787835121154785e-07f);
        float3 L = _3169 / _3188.xxx;
        if (_3179)
        {
            _3170 = max(1.0f - (_3188 / draw_environment.data[_3174].w), 0.0f);
        }
        else
        {
            _3170 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3170 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3173].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3173].xyz * _3170) * _3170;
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
                float _3253 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _3255 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = draw_shadow.w == 5.0f;
                }
                if (_3238)
                {
                    int _3273 = int(draw_cascadeShadow.data[13].x);
                    if (_3273 < 2)
                    {
                        _3237 = 1.0f;
                        break;
                    }
                    float4x4 _3634 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3638 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3642 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3304 = 1.0f - _3253;
                    float3 _3308 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3304)));
                    _3239 = 0;
                    for (;;)
                    {
                        if (!(_3239 < 3))
                        {
                            _3240 = -1;
                            _3241 = 0.0f;
                            break;
                        }
                        if (_3239 >= _3273)
                        {
                            _3240 = -1;
                            _3241 = 0.0f;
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
                        float4 _3333 = mul(_3243, float4(_3308, 1.0f));
                        float _3335 = _3333.w;
                        float3 _3337 = _3333.xyz / _3335.xxx;
                        if (_3335 > 0.0f)
                        {
                            _3238 = abs(_3337.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3238 = false;
                        }
                        if (_3238)
                        {
                            _3244 = abs(_3337.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3244 = false;
                        }
                        if (_3244)
                        {
                            _3245 = _3337.z >= 0.0f;
                        }
                        else
                        {
                            _3245 = false;
                        }
                        if (_3245)
                        {
                            _3246 = _3337.z <= 1.0f;
                        }
                        else
                        {
                            _3246 = false;
                        }
                        if (_3246)
                        {
                            _3240 = _3239;
                            _3241 = max(abs(_3337.x), abs(_3337.y));
                            break;
                        }
                        _3239++;
                        continue;
                    }
                    if (_3240 < 0)
                    {
                        _3237 = 1.0f;
                        break;
                    }
                    float _3387 = draw_cascadeShadow.data[14].z / float(_3273);
                    float _3392 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3304));
                    bool _3396 = _3240 == 0;
                    if (_3396)
                    {
                        _3242 = 1.0f;
                    }
                    else
                    {
                        if (_3240 == 1)
                        {
                            _3242 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3242 = 3.0f;
                        }
                    }
                    float _3406 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3304);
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
                    float4 _3426 = float4(draw_cascadeShadow.data[14].x + (float(_3240) * _3387), draw_cascadeShadow.data[14].y, _3387, draw_cascadeShadow.data[14].w);
                    float _3428 = _3392 * _3242;
                    do
                    {
                        float4 _3656 = mul(_3243, float4(input_worldPosition + (geomN * (_3406 * _3242)), 1.0f));
                        float _3658 = _3656.w;
                        float3 _3660 = _3656.xyz / _3658.xxx;
                        if (_3658 <= 0.0f)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            float2 _3664 = abs(_3660.xy);
                            _3645 = any(bool2(_3664.x > 0.99500000476837158203125f.xx.x, _3664.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3645)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            _3645 = _3660.z < 0.0f;
                        }
                        if (_3645)
                        {
                            _3645 = true;
                        }
                        else
                        {
                            _3645 = _3660.z > 1.0f;
                        }
                        if (_3645)
                        {
                            _3644 = 1.0f;
                            break;
                        }
                        uint _3806_dummy_parameter;
                        uint2 _3806 = spvTextureSize(shadowImage, uint(0), _3806_dummy_parameter);
                        float2 _3813 = float2(float(_3806.x), float(_3806.y));
                        float2 _3686 = _3426.zw * _3813;
                        float2 _3691 = ((_3660.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3686;
                        int _3646 = 0;
                        float _3648 = 0.0f;
                        int _3647 = 0;
                        for (;;)
                        {
                            if (!(_3646 < 8))
                            {
                                break;
                            }
                            float _3816 = float(_3646);
                            float _3822 = (_3816 * 2.3999631404876708984375f) + _3255;
                            float2 _3712 = _3426.xy + (clamp(_3691 + ((float2(cos(_3822), sin(_3822)) * sqrt((_3816 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3686 - 0.5f.xx) / _3813);
                            float _3714 = _3712.y;
                            _3712.y = lerp(_3714, 1.0f - _3714, draw_options.z);
                            float _3829 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3712, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _3644 = 1.0f;
                            break;
                        }
                        float _3746 = _3660.z;
                        float _3751 = clamp(1.14999997615814208984375f + (max(_3746 - (_3648 / float(_3647)), 0.0f) * (130.0f / _3242)), 1.14999997615814208984375f, 7.5f);
                        _3646 = 0;
                        float _3650 = 0.0f;
                        for (;;)
                        {
                            if (!(_3646 < 16))
                            {
                                break;
                            }
                            float _3832 = float(_3646);
                            float _3838 = (_3832 * 2.3999631404876708984375f) + _3255;
                            float2 _3769 = _3426.xy + (clamp(_3691 + ((float2(cos(_3838), sin(_3838)) * sqrt((_3832 + 0.5f) * 0.0625f)) * _3751), 0.5f.xx, _3686 - 0.5f.xx) / _3813);
                            float _3771 = _3769.y;
                            _3769.y = lerp(_3771, 1.0f - _3771, draw_options.z);
                            if ((_3746 - _3428) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3769, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3648 = 1.0f;
                            }
                            else
                            {
                                _3648 = 0.0f;
                            }
                            _3646++;
                            _3650 += _3648;
                            continue;
                        }
                        _3644 = 1.0f - (draw_cascadeShadow.data[13].z * (_3650 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3238 = (_3240 + 1) < _3273;
                    }
                    else
                    {
                        _3238 = false;
                    }
                    if (_3238)
                    {
                        float _3447 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3241);
                        if (_3447 > 0.0f)
                        {
                            int _3451 = _3240 + 1;
                            bool _3452 = _3451 == 1;
                            if (_3452)
                            {
                                _3247 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3247 = 3.0f;
                            }
                            if (_3452)
                            {
                                _3248 = _3638;
                            }
                            else
                            {
                                _3248 = _3642;
                            }
                            float4 _3466 = float4(draw_cascadeShadow.data[14].x + (float(_3451) * _3387), draw_cascadeShadow.data[14].y, _3387, draw_cascadeShadow.data[14].w);
                            float _3468 = _3392 * _3247;
                            do
                            {
                                float4 _3859 = mul(_3248, float4(input_worldPosition + (geomN * (_3406 * _3247)), 1.0f));
                                float _3861 = _3859.w;
                                float3 _3863 = _3859.xyz / _3861.xxx;
                                if (_3861 <= 0.0f)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    float2 _3867 = abs(_3863.xy);
                                    _3848 = any(bool2(_3867.x > 0.99500000476837158203125f.xx.x, _3867.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3848)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    _3848 = _3863.z < 0.0f;
                                }
                                if (_3848)
                                {
                                    _3848 = true;
                                }
                                else
                                {
                                    _3848 = _3863.z > 1.0f;
                                }
                                if (_3848)
                                {
                                    _3847 = 1.0f;
                                    break;
                                }
                                uint _4009_dummy_parameter;
                                uint2 _4009 = spvTextureSize(shadowImage, uint(0), _4009_dummy_parameter);
                                float2 _4016 = float2(float(_4009.x), float(_4009.y));
                                float2 _3889 = _3466.zw * _4016;
                                float2 _3894 = ((_3863.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3889;
                                int _3849 = 0;
                                float _3851 = 0.0f;
                                int _3850 = 0;
                                for (;;)
                                {
                                    if (!(_3849 < 8))
                                    {
                                        break;
                                    }
                                    float _4019 = float(_3849);
                                    float _4025 = (_4019 * 2.3999631404876708984375f) + _3255;
                                    float2 _3915 = _3466.xy + (clamp(_3894 + ((float2(cos(_4025), sin(_4025)) * sqrt((_4019 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3889 - 0.5f.xx) / _4016);
                                    float _3917 = _3915.y;
                                    _3915.y = lerp(_3917, 1.0f - _3917, draw_options.z);
                                    float _4032 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3915, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _3847 = 1.0f;
                                    break;
                                }
                                float _3949 = _3863.z;
                                float _3954 = clamp(1.14999997615814208984375f + (max(_3949 - (_3851 / float(_3850)), 0.0f) * (130.0f / _3247)), 1.14999997615814208984375f, 7.5f);
                                _3849 = 0;
                                float _3853 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3849 < 16))
                                    {
                                        break;
                                    }
                                    float _4035 = float(_3849);
                                    float _4041 = (_4035 * 2.3999631404876708984375f) + _3255;
                                    float2 _3972 = _3466.xy + (clamp(_3894 + ((float2(cos(_4041), sin(_4041)) * sqrt((_4035 + 0.5f) * 0.0625f)) * _3954), 0.5f.xx, _3889 - 0.5f.xx) / _4016);
                                    float _3974 = _3972.y;
                                    _3972.y = lerp(_3974, 1.0f - _3974, draw_options.z);
                                    if ((_3949 - _3468) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3972, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3851 = 1.0f;
                                    }
                                    else
                                    {
                                        _3851 = 0.0f;
                                    }
                                    _3849++;
                                    _3853 += _3851;
                                    continue;
                                }
                                _3847 = 1.0f - (draw_cascadeShadow.data[13].z * (_3853 * 0.0625f));
                                break;
                            } while(false);
                            _3237 = lerp(_3644, _3847, _3447);
                            break;
                        }
                    }
                    _3237 = _3644;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = draw_shadow.w == 3.0f;
                }
                if (!_3238)
                {
                    _3237 = 1.0f;
                    break;
                }
                float _3490 = 1.0f - _3253;
                float _3499 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3490));
                float4 _3503 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3490))), 1.0f));
                float _3505 = _3503.w;
                float3 _3507 = _3503.xyz / _3505.xxx;
                if (_3505 <= 0.0f)
                {
                    _3238 = true;
                }
                else
                {
                    float2 _3511 = abs(_3507.xy);
                    _3238 = any(bool2(_3511.x > 0.99500000476837158203125f.xx.x, _3511.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3238)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = _3507.z < 0.0f;
                }
                if (_3238)
                {
                    _3238 = true;
                }
                else
                {
                    _3238 = _3507.z > 1.0f;
                }
                if (_3238)
                {
                    _3237 = 1.0f;
                    break;
                }
                float2 _4054 = (_3507.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4049 = float2(_4054.x, 1.0f - _4054.y);
                }
                else
                {
                    _4049 = _4054;
                }
                uint _4073_dummy_parameter;
                uint2 _4073 = spvTextureSize(shadowImage, uint(0), _4073_dummy_parameter);
                float2 _3535 = 1.0f.xx / float2(float(_4073.x), float(_4073.y));
                _3239 = 0;
                _3241 = 0.0f;
                _3240 = 0;
                for (;;)
                {
                    if (!(_3239 < 8))
                    {
                        break;
                    }
                    float _4083 = float(_3239);
                    float _4089 = (_4083 * 2.3999631404876708984375f) + _3255;
                    float _4096 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4049 + (((float2(cos(_4089), sin(_4089)) * sqrt((_4083 + 0.5f) * 0.125f)) * 6.5f) * _3535), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _3237 = 1.0f;
                    break;
                }
                float _3574 = _3507.z;
                float _3583 = clamp(1.25f + (max(_3574 - (_3241 / float(_3240)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3239 = 0;
                _3242 = 0.0f;
                for (;;)
                {
                    if (!(_3239 < 16))
                    {
                        break;
                    }
                    float _4099 = float(_3239);
                    float _4105 = (_4099 * 2.3999631404876708984375f) + _3255;
                    if ((_3574 - _3499) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4049 + (((float2(cos(_4105), sin(_4105)) * sqrt((_4099 + 0.5f) * 0.0625f)) * _3583) * _3535), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3241 = 1.0f;
                    }
                    else
                    {
                        _3241 = 0.0f;
                    }
                    _3239++;
                    _3242 += _3241;
                    continue;
                }
                _3237 = 1.0f - (draw_shadow.y * (_3242 * 0.0625f));
                break;
            } while(false);
            vis = _3237;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _3237) * microShadow, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _1740 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _1740) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _536)), 0.0f), lerp(64.0f, 14.0f, rough)) * (1.0f - (rough * 0.85000002384185791015625f))) * 0.2800000011920928955078125f)) * vis) * step(0.001000000047497451305389404296875f, _1740));
        continue;
    }
    float3 _4125 = input_worldPosition - draw_environment.data[2].xyz;
    float _4129 = length(_4125);
    float _4137 = (draw_environment.data[1].w * _4129) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4140 = _4125 / max(_4129, 9.9999999747524270787835121154785e-07f).xxx;
    _4175 = false;
    float3 _4176;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4175 = true;
            _4176 = draw_environment.data[1].xyz;
            break;
        }
        int _4177 = 0;
        float3 _4178;
        for (;;)
        {
            bool _4195_ladder_break = false;
            do
            {
                if (!(_4177 < int(draw_environment.data[0].w)))
                {
                    _4195_ladder_break = true;
                    break;
                }
                int _4206 = 2 * _4177;
                int _4207 = 4 + _4206;
                if (draw_environment.data[_4207].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4178 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4178 = draw_environment.data[_4207].xyz;
                }
                float _4230 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4175 = true;
                _4176 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4206].xyz * draw_environment.data[3].y) * ((1.0f - _4230) / pow(max((1.0f + _4230) - ((2.0f * draw_environment.data[3].z) * dot(_4140, normalize(_4178))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _4176 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4166 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_terrainSplatFragment = float4(lerp(lerp((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_3077 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _3077 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * microShadow) + direct)) + specTotal, _4176, (1.0f - exp((-_4137) * _4137)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4166) * _4166)).xxx), 1.0f);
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
