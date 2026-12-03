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
    float4 draw_uvSets : packoffset(c767);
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
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float3 input_worldNormal;
static float2 input_texcoord;
static float4 input_vertexColor;
static float4 entryPointParam_terrainSplatFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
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
    bool _3966 = false;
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
    float _167 = smoothstep(parameters_cliffSlope, parameters_cliffSlope + 0.180000007152557373046875f, 1.0f - clamp(geomN.y, 0.0f, 1.0f));
    float _178 = max(max(0.0f, 1.0f - ((s.x + s.y) + s.z)), _167);
    float _179 = 1.0f - _167;
    float _180 = s.x * _179;
    float _181 = s.y * _179;
    float _182 = s.z * _179;
    float4 w = float4(_180, _181, _182, _178) / max(((_180 + _181) + _182) + _178, 9.9999997473787516355514526367188e-05f).xxxx;
    float _193 = max(parameters_tileScale, 0.0500000007450580596923828125f);
    float2 _1888 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _1923 = floor(_1888);
    float2 _1924 = frac(_1888);
    float2 _1929 = (_1924 * _1924) * (3.0f.xx - (_1924 * 2.0f));
    float2 _1945 = frac(_1923 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1950 = _1945 + dot(_1945, _1945 + 45.31999969482421875f.xx).xx;
    float2 _1958 = frac((_1923 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1963 = _1958 + dot(_1958, _1958 + 45.31999969482421875f.xx).xx;
    float2 _1971 = frac((_1923 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1976 = _1971 + dot(_1971, _1971 + 45.31999969482421875f.xx).xx;
    float2 _1984 = frac((_1923 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1989 = _1984 + dot(_1984, _1984 + 45.31999969482421875f.xx).xx;
    float _1937 = _1929.x;
    float2 _2009 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2044 = floor(_2009);
    float2 _2045 = frac(_2009);
    float2 _2050 = (_2045 * _2045) * (3.0f.xx - (_2045 * 2.0f));
    float2 _2066 = frac(_2044 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2071 = _2066 + dot(_2066, _2066 + 45.31999969482421875f.xx).xx;
    float2 _2079 = frac((_2044 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2084 = _2079 + dot(_2079, _2079 + 45.31999969482421875f.xx).xx;
    float2 _2092 = frac((_2044 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2097 = _2092 + dot(_2092, _2092 + 45.31999969482421875f.xx).xx;
    float2 _2105 = frac((_2044 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2110 = _2105 + dot(_2105, _2105 + 45.31999969482421875f.xx).xx;
    float _2058 = _2050.x;
    float2 _2130 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2165 = floor(_2130);
    float2 _2166 = frac(_2130);
    float2 _2171 = (_2166 * _2166) * (3.0f.xx - (_2166 * 2.0f));
    float2 _2187 = frac(_2165 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2192 = _2187 + dot(_2187, _2187 + 45.31999969482421875f.xx).xx;
    float2 _2200 = frac((_2165 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2205 = _2200 + dot(_2200, _2200 + 45.31999969482421875f.xx).xx;
    float2 _2213 = frac((_2165 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2218 = _2213 + dot(_2213, _2213 + 45.31999969482421875f.xx).xx;
    float2 _2226 = frac((_2165 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2231 = _2226 + dot(_2226, _2226 + 45.31999969482421875f.xx).xx;
    float _2179 = _2171.x;
    float2 _2251 = input_worldPosition.xz * 0.0900000035762786865234375f;
    float2 _2286 = floor(_2251);
    float2 _2287 = frac(_2251);
    float2 _2292 = (_2287 * _2287) * (3.0f.xx - (_2287 * 2.0f));
    float2 _2308 = frac(_2286 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2313 = _2308 + dot(_2308, _2308 + 45.31999969482421875f.xx).xx;
    float2 _2321 = frac((_2286 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2326 = _2321 + dot(_2321, _2321 + 45.31999969482421875f.xx).xx;
    float2 _2334 = frac((_2286 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2339 = _2334 + dot(_2334, _2334 + 45.31999969482421875f.xx).xx;
    float2 _2347 = frac((_2286 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2352 = _2347 + dot(_2347, _2347 + 45.31999969482421875f.xx).xx;
    float _2300 = _2292.x;
    float _311 = w.x;
    float _313 = w.y;
    float _316 = w.z;
    float3 _318 = ((lerp(base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f).xyz, base.Sample(_base_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f).xyz, (lerp(lerp(frac(_1950.x * _1950.y), frac(_1963.x * _1963.y), _1937), lerp(frac(_1976.x * _1976.y), frac(_1989.x * _1989.y), _1937), _1929.y) * 0.449999988079071044921875f).xxx) * _311) + (lerp(base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2071.x * _2071.y), frac(_2084.x * _2084.y), _2058), lerp(frac(_2097.x * _2097.y), frac(_2110.x * _2110.y), _2058), _2050.y) * 0.449999988079071044921875f).xxx) * _313)) + (lerp(base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2192.x * _2192.y), frac(_2205.x * _2205.y), _2179), lerp(frac(_2218.x * _2218.y), frac(_2231.x * _2231.y), _2179), _2171.y) * 0.449999988079071044921875f).xxx) * _316);
    float _319 = w.w;
    float3 albedo_1 = ((_318 + (lerp(base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)).xyz, base.Sample(_base_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)).xyz, (lerp(lerp(frac(_2313.x * _2313.y), frac(_2326.x * _2326.y), _2300), lerp(frac(_2339.x * _2339.y), frac(_2352.x * _2352.y), _2300), _2292.y) * 0.449999988079071044921875f).xxx) * _319)) * draw_tint.xyz) * input_vertexColor.xyz;
    float3 N;
    float microShadow;
    if (abs(draw_mapFlags.y) > 0.5f)
    {
        float2 _2372 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2405 = floor(_2372);
        float2 _2406 = frac(_2372);
        float2 _2411 = (_2406 * _2406) * (3.0f.xx - (_2406 * 2.0f));
        float2 _2427 = frac(_2405 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2432 = _2427 + dot(_2427, _2427 + 45.31999969482421875f.xx).xx;
        float2 _2440 = frac((_2405 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2445 = _2440 + dot(_2440, _2440 + 45.31999969482421875f.xx).xx;
        float2 _2453 = frac((_2405 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2458 = _2453 + dot(_2453, _2453 + 45.31999969482421875f.xx).xx;
        float2 _2466 = frac((_2405 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2471 = _2466 + dot(_2466, _2466 + 45.31999969482421875f.xx).xx;
        float _2419 = _2411.x;
        float2 _2491 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2524 = floor(_2491);
        float2 _2525 = frac(_2491);
        float2 _2530 = (_2525 * _2525) * (3.0f.xx - (_2525 * 2.0f));
        float2 _2546 = frac(_2524 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2551 = _2546 + dot(_2546, _2546 + 45.31999969482421875f.xx).xx;
        float2 _2559 = frac((_2524 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2564 = _2559 + dot(_2559, _2559 + 45.31999969482421875f.xx).xx;
        float2 _2572 = frac((_2524 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2577 = _2572 + dot(_2572, _2572 + 45.31999969482421875f.xx).xx;
        float2 _2585 = frac((_2524 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2590 = _2585 + dot(_2585, _2585 + 45.31999969482421875f.xx).xx;
        float _2538 = _2530.x;
        float2 _2610 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2643 = floor(_2610);
        float2 _2644 = frac(_2610);
        float2 _2649 = (_2644 * _2644) * (3.0f.xx - (_2644 * 2.0f));
        float2 _2665 = frac(_2643 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2670 = _2665 + dot(_2665, _2665 + 45.31999969482421875f.xx).xx;
        float2 _2678 = frac((_2643 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2683 = _2678 + dot(_2678, _2678 + 45.31999969482421875f.xx).xx;
        float2 _2691 = frac((_2643 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2696 = _2691 + dot(_2691, _2691 + 45.31999969482421875f.xx).xx;
        float2 _2704 = frac((_2643 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2709 = _2704 + dot(_2704, _2704 + 45.31999969482421875f.xx).xx;
        float _2657 = _2649.x;
        float2 _2729 = input_worldPosition.xz * 0.0900000035762786865234375f;
        float2 _2762 = floor(_2729);
        float2 _2763 = frac(_2729);
        float2 _2768 = (_2763 * _2763) * (3.0f.xx - (_2763 * 2.0f));
        float2 _2784 = frac(_2762 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2789 = _2784 + dot(_2784, _2784 + 45.31999969482421875f.xx).xx;
        float2 _2797 = frac((_2762 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2802 = _2797 + dot(_2797, _2797 + 45.31999969482421875f.xx).xx;
        float2 _2810 = frac((_2762 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2815 = _2810 + dot(_2810, _2810 + 45.31999969482421875f.xx).xx;
        float2 _2823 = frac((_2762 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2828 = _2823 + dot(_2823, _2823 + 45.31999969482421875f.xx).xx;
        float _2776 = _2768.x;
        float4 _377 = ((lerp(normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f), normalMap.Sample(_normalMap_sampler, (0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f), (lerp(lerp(frac(_2432.x * _2432.y), frac(_2445.x * _2445.y), _2419), lerp(frac(_2458.x * _2458.y), frac(_2471.x * _2471.y), _2419), _2411.y) * 0.449999988079071044921875f).xxxx) * _311) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.5f, 0.0f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2551.x * _2551.y), frac(_2564.x * _2564.y), _2538), lerp(frac(_2577.x * _2577.y), frac(_2590.x * _2590.y), _2538), _2530.y) * 0.449999988079071044921875f).xxxx) * _313)) + (lerp(normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, float2(0.0f, 0.5f) + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2670.x * _2670.y), frac(_2683.x * _2683.y), _2657), lerp(frac(_2696.x * _2696.y), frac(_2709.x * _2709.y), _2657), _2649.y) * 0.449999988079071044921875f).xxxx) * _316);
        float4 nm = _377 + (lerp(normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac(input_worldPosition.xz * _193) * 0.9700000286102294921875f)) * 0.5f)), normalMap.Sample(_normalMap_sampler, 0.5f.xx + ((0.014999999664723873138427734375f.xx + (frac((float2((input_worldPosition.x * 0.7799999713897705078125f) - (input_worldPosition.z * 0.62000000476837158203125f), (input_worldPosition.x * 0.62000000476837158203125f) + (input_worldPosition.z * 0.7799999713897705078125f)) + float2(3.7000000476837158203125f, 9.1000003814697265625f)) * (_193 * 0.730000019073486328125f)) * 0.9700000286102294921875f)) * 0.5f)), (lerp(lerp(frac(_2789.x * _2789.y), frac(_2802.x * _2802.y), _2776), lerp(frac(_2815.x * _2815.y), frac(_2828.x * _2828.y), _2776), _2768.y) * 0.449999988079071044921875f).xxxx) * _319);
        float3 _383 = (nm.xyz * 2.0f) - 1.0f.xxx;
        float2 _392 = _383.xy * (draw_physical.w * 1.4500000476837158203125f);
        float3 _4059 = _383;
        _4059.x = _392.x;
        _4059.y = _392.y;
        float3 _405 = normalize(float3(1.0f, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125f), 0.0f));
        N = normalize(((_405 * _4059.x) + (normalize(cross(geomN, _405)) * _4059.y)) + (geomN * max(_4059.z, 0.100000001490116119384765625f)));
        microShadow = lerp(0.7400000095367431640625f, 1.0f, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0f;
    }
    float2 _2833 = input_worldPosition.xz * 0.04500000178813934326171875f;
    int _2834 = 0;
    float _2835 = 0.5f;
    float _2836 = 0.0f;
    for (;;)
    {
        if (!(_2834 < 3))
        {
            break;
        }
        float2 _2847 = _2833;
        float2 _2867 = floor(_2847);
        float2 _2868 = frac(_2847);
        float2 _2873 = (_2868 * _2868) * (3.0f.xx - (_2868 * 2.0f));
        float2 _2889 = frac(_2867 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2894 = _2889 + dot(_2889, _2889 + 45.31999969482421875f.xx).xx;
        float2 _2902 = frac((_2867 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2907 = _2902 + dot(_2902, _2902 + 45.31999969482421875f.xx).xx;
        float2 _2915 = frac((_2867 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2920 = _2915 + dot(_2915, _2915 + 45.31999969482421875f.xx).xx;
        float2 _2928 = frac((_2867 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2933 = _2928 + dot(_2928, _2928 + 45.31999969482421875f.xx).xx;
        float _2881 = _2873.x;
        float _2849 = _2835;
        _2833 = (_2847 * 2.0299999713897705078125f) + float2(17.1000003814697265625f, 31.700000762939453125f);
        _2834++;
        _2835 = _2849 * 0.5f;
        _2836 += (_2849 * lerp(lerp(frac(_2894.x * _2894.y), frac(_2907.x * _2907.y), _2881), lerp(frac(_2920.x * _2920.y), frac(_2933.x * _2933.y), _2881), _2873.y));
        continue;
    }
    float3 albedo_2 = albedo_1 * (0.920000016689300537109375f + (0.1599999964237213134765625f * _2836));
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
    float3 _533 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    int _2959 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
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
        bool _2970 = draw_environment.data[_2965].w > 0.0f;
        if (_2970)
        {
            _2960 = draw_environment.data[_2965].xyz - input_worldPosition;
        }
        else
        {
            _2960 = draw_environment.data[_2965].xyz;
        }
        float _2979 = max(length(_2960), 9.9999999747524270787835121154785e-07f);
        float3 L = _2960 / _2979.xxx;
        if (_2970)
        {
            _2961 = max(1.0f - (_2979 / draw_environment.data[_2965].w), 0.0f);
        }
        else
        {
            _2961 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _2961 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _2964].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _2964].xyz * _2961) * _2961;
        if (!shadowed)
        {
            _29 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _29 = false;
        }
        if (_29)
        {
            do
            {
                float _3044 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _3046 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw_shadow.w == 5.0f;
                }
                if (_3029)
                {
                    int _3064 = int(draw_cascadeShadow.data[13].x);
                    if (_3064 < 2)
                    {
                        _3028 = 1.0f;
                        break;
                    }
                    float4x4 _3425 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3429 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3433 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3095 = 1.0f - _3044;
                    float3 _3099 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3095)));
                    _3030 = 0;
                    for (;;)
                    {
                        if (!(_3030 < 3))
                        {
                            _3031 = -1;
                            _3032 = 0.0f;
                            break;
                        }
                        if (_3030 >= _3064)
                        {
                            _3031 = -1;
                            _3032 = 0.0f;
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
                        float4 _3124 = mul(_3034, float4(_3099, 1.0f));
                        float _3126 = _3124.w;
                        float3 _3128 = _3124.xyz / _3126.xxx;
                        if (_3126 > 0.0f)
                        {
                            _3029 = abs(_3128.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3029 = false;
                        }
                        if (_3029)
                        {
                            _3035 = abs(_3128.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3035 = false;
                        }
                        if (_3035)
                        {
                            _3036 = _3128.z >= 0.0f;
                        }
                        else
                        {
                            _3036 = false;
                        }
                        if (_3036)
                        {
                            _3037 = _3128.z <= 1.0f;
                        }
                        else
                        {
                            _3037 = false;
                        }
                        if (_3037)
                        {
                            _3031 = _3030;
                            _3032 = max(abs(_3128.x), abs(_3128.y));
                            break;
                        }
                        _3030++;
                        continue;
                    }
                    if (_3031 < 0)
                    {
                        _3028 = 1.0f;
                        break;
                    }
                    float _3178 = draw_cascadeShadow.data[14].z / float(_3064);
                    float _3183 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3095));
                    bool _3187 = _3031 == 0;
                    if (_3187)
                    {
                        _3033 = 1.0f;
                    }
                    else
                    {
                        if (_3031 == 1)
                        {
                            _3033 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3033 = 3.0f;
                        }
                    }
                    float _3197 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3095);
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
                    float4 _3217 = float4(draw_cascadeShadow.data[14].x + (float(_3031) * _3178), draw_cascadeShadow.data[14].y, _3178, draw_cascadeShadow.data[14].w);
                    float _3219 = _3183 * _3033;
                    do
                    {
                        float4 _3447 = mul(_3034, float4(input_worldPosition + (geomN * (_3197 * _3033)), 1.0f));
                        float _3449 = _3447.w;
                        float3 _3451 = _3447.xyz / _3449.xxx;
                        if (_3449 <= 0.0f)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            float2 _3455 = abs(_3451.xy);
                            _3436 = any(bool2(_3455.x > 0.99500000476837158203125f.xx.x, _3455.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z < 0.0f;
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z > 1.0f;
                        }
                        if (_3436)
                        {
                            _3435 = 1.0f;
                            break;
                        }
                        uint _3597_dummy_parameter;
                        uint2 _3597 = spvTextureSize(shadowImage, uint(0), _3597_dummy_parameter);
                        float2 _3604 = float2(float(_3597.x), float(_3597.y));
                        float2 _3477 = _3217.zw * _3604;
                        float2 _3482 = ((_3451.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3477;
                        int _3437 = 0;
                        float _3439 = 0.0f;
                        int _3438 = 0;
                        for (;;)
                        {
                            if (!(_3437 < 8))
                            {
                                break;
                            }
                            float _3607 = float(_3437);
                            float _3613 = (_3607 * 2.3999631404876708984375f) + _3046;
                            float2 _3503 = _3217.xy + (clamp(_3482 + ((float2(cos(_3613), sin(_3613)) * sqrt((_3607 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3477 - 0.5f.xx) / _3604);
                            float _3505 = _3503.y;
                            _3503.y = lerp(_3505, 1.0f - _3505, draw_options.z);
                            float _3620 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3503, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _3435 = 1.0f;
                            break;
                        }
                        float _3537 = _3451.z;
                        float _3542 = clamp(1.14999997615814208984375f + (max(_3537 - (_3439 / float(_3438)), 0.0f) * (130.0f / _3033)), 1.14999997615814208984375f, 7.5f);
                        _3437 = 0;
                        float _3441 = 0.0f;
                        for (;;)
                        {
                            if (!(_3437 < 16))
                            {
                                break;
                            }
                            float _3623 = float(_3437);
                            float _3629 = (_3623 * 2.3999631404876708984375f) + _3046;
                            float2 _3560 = _3217.xy + (clamp(_3482 + ((float2(cos(_3629), sin(_3629)) * sqrt((_3623 + 0.5f) * 0.0625f)) * _3542), 0.5f.xx, _3477 - 0.5f.xx) / _3604);
                            float _3562 = _3560.y;
                            _3560.y = lerp(_3562, 1.0f - _3562, draw_options.z);
                            if ((_3537 - _3219) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3560, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3439 = 1.0f;
                            }
                            else
                            {
                                _3439 = 0.0f;
                            }
                            _3437++;
                            _3441 += _3439;
                            continue;
                        }
                        _3435 = 1.0f - (draw_cascadeShadow.data[13].z * (_3441 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3029 = (_3031 + 1) < _3064;
                    }
                    else
                    {
                        _3029 = false;
                    }
                    if (_3029)
                    {
                        float _3238 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3032);
                        if (_3238 > 0.0f)
                        {
                            int _3242 = _3031 + 1;
                            bool _3243 = _3242 == 1;
                            if (_3243)
                            {
                                _3038 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3038 = 3.0f;
                            }
                            if (_3243)
                            {
                                _3039 = _3429;
                            }
                            else
                            {
                                _3039 = _3433;
                            }
                            float4 _3257 = float4(draw_cascadeShadow.data[14].x + (float(_3242) * _3178), draw_cascadeShadow.data[14].y, _3178, draw_cascadeShadow.data[14].w);
                            float _3259 = _3183 * _3038;
                            do
                            {
                                float4 _3650 = mul(_3039, float4(input_worldPosition + (geomN * (_3197 * _3038)), 1.0f));
                                float _3652 = _3650.w;
                                float3 _3654 = _3650.xyz / _3652.xxx;
                                if (_3652 <= 0.0f)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    float2 _3658 = abs(_3654.xy);
                                    _3639 = any(bool2(_3658.x > 0.99500000476837158203125f.xx.x, _3658.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z < 0.0f;
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z > 1.0f;
                                }
                                if (_3639)
                                {
                                    _3638 = 1.0f;
                                    break;
                                }
                                uint _3800_dummy_parameter;
                                uint2 _3800 = spvTextureSize(shadowImage, uint(0), _3800_dummy_parameter);
                                float2 _3807 = float2(float(_3800.x), float(_3800.y));
                                float2 _3680 = _3257.zw * _3807;
                                float2 _3685 = ((_3654.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3680;
                                int _3640 = 0;
                                float _3642 = 0.0f;
                                int _3641 = 0;
                                for (;;)
                                {
                                    if (!(_3640 < 8))
                                    {
                                        break;
                                    }
                                    float _3810 = float(_3640);
                                    float _3816 = (_3810 * 2.3999631404876708984375f) + _3046;
                                    float2 _3706 = _3257.xy + (clamp(_3685 + ((float2(cos(_3816), sin(_3816)) * sqrt((_3810 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3680 - 0.5f.xx) / _3807);
                                    float _3708 = _3706.y;
                                    _3706.y = lerp(_3708, 1.0f - _3708, draw_options.z);
                                    float _3823 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3706, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _3638 = 1.0f;
                                    break;
                                }
                                float _3740 = _3654.z;
                                float _3745 = clamp(1.14999997615814208984375f + (max(_3740 - (_3642 / float(_3641)), 0.0f) * (130.0f / _3038)), 1.14999997615814208984375f, 7.5f);
                                _3640 = 0;
                                float _3644 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3640 < 16))
                                    {
                                        break;
                                    }
                                    float _3826 = float(_3640);
                                    float _3832 = (_3826 * 2.3999631404876708984375f) + _3046;
                                    float2 _3763 = _3257.xy + (clamp(_3685 + ((float2(cos(_3832), sin(_3832)) * sqrt((_3826 + 0.5f) * 0.0625f)) * _3745), 0.5f.xx, _3680 - 0.5f.xx) / _3807);
                                    float _3765 = _3763.y;
                                    _3763.y = lerp(_3765, 1.0f - _3765, draw_options.z);
                                    if ((_3740 - _3259) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3763, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3642 = 1.0f;
                                    }
                                    else
                                    {
                                        _3642 = 0.0f;
                                    }
                                    _3640++;
                                    _3644 += _3642;
                                    continue;
                                }
                                _3638 = 1.0f - (draw_cascadeShadow.data[13].z * (_3644 * 0.0625f));
                                break;
                            } while(false);
                            _3028 = lerp(_3435, _3638, _3238);
                            break;
                        }
                    }
                    _3028 = _3435;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw_shadow.w == 3.0f;
                }
                if (!_3029)
                {
                    _3028 = 1.0f;
                    break;
                }
                float _3281 = 1.0f - _3044;
                float _3290 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3281));
                float4 _3294 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3281))), 1.0f));
                float _3296 = _3294.w;
                float3 _3298 = _3294.xyz / _3296.xxx;
                if (_3296 <= 0.0f)
                {
                    _3029 = true;
                }
                else
                {
                    float2 _3302 = abs(_3298.xy);
                    _3029 = any(bool2(_3302.x > 0.99500000476837158203125f.xx.x, _3302.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z < 0.0f;
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z > 1.0f;
                }
                if (_3029)
                {
                    _3028 = 1.0f;
                    break;
                }
                float2 _3845 = (_3298.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _3840 = float2(_3845.x, 1.0f - _3845.y);
                }
                else
                {
                    _3840 = _3845;
                }
                uint _3864_dummy_parameter;
                uint2 _3864 = spvTextureSize(shadowImage, uint(0), _3864_dummy_parameter);
                float2 _3326 = 1.0f.xx / float2(float(_3864.x), float(_3864.y));
                _3030 = 0;
                _3032 = 0.0f;
                _3031 = 0;
                for (;;)
                {
                    if (!(_3030 < 8))
                    {
                        break;
                    }
                    float _3874 = float(_3030);
                    float _3880 = (_3874 * 2.3999631404876708984375f) + _3046;
                    float _3887 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3840 + (((float2(cos(_3880), sin(_3880)) * sqrt((_3874 + 0.5f) * 0.125f)) * 6.5f) * _3326), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _3028 = 1.0f;
                    break;
                }
                float _3365 = _3298.z;
                float _3374 = clamp(1.25f + (max(_3365 - (_3032 / float(_3031)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3030 = 0;
                _3033 = 0.0f;
                for (;;)
                {
                    if (!(_3030 < 16))
                    {
                        break;
                    }
                    float _3890 = float(_3030);
                    float _3896 = (_3890 * 2.3999631404876708984375f) + _3046;
                    if ((_3365 - _3290) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3840 + (((float2(cos(_3896), sin(_3896)) * sqrt((_3890 + 0.5f) * 0.0625f)) * _3374) * _3326), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3032 = 1.0f;
                    }
                    else
                    {
                        _3032 = 0.0f;
                    }
                    _3030++;
                    _3033 += _3032;
                    continue;
                }
                _3028 = 1.0f - (draw_shadow.y * (_3033 * 0.0625f));
                break;
            } while(false);
            vis = _3028;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _3028) * microShadow, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _1612 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _1612) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _533)), 0.0f), lerp(64.0f, 14.0f, rough)) * (1.0f - (rough * 0.85000002384185791015625f))) * 0.2800000011920928955078125f)) * vis) * step(0.001000000047497451305389404296875f, _1612));
        continue;
    }
    float3 _3916 = input_worldPosition - draw_environment.data[2].xyz;
    float _3920 = length(_3916);
    float _3928 = (draw_environment.data[1].w * _3920) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _3931 = _3916 / max(_3920, 9.9999999747524270787835121154785e-07f).xxx;
    _3966 = false;
    float3 _3967;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _3966 = true;
            _3967 = draw_environment.data[1].xyz;
            break;
        }
        int _3968 = 0;
        float3 _3969;
        for (;;)
        {
            bool _3986_ladder_break = false;
            do
            {
                if (!(_3968 < int(draw_environment.data[0].w)))
                {
                    _3986_ladder_break = true;
                    break;
                }
                int _3997 = 2 * _3968;
                int _3998 = 4 + _3997;
                if (draw_environment.data[_3998].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _3969 = draw_environment.data[22].xyz;
                }
                else
                {
                    _3969 = draw_environment.data[_3998].xyz;
                }
                float _4021 = draw_environment.data[3].z * draw_environment.data[3].z;
                _3966 = true;
                _3967 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3997].xyz * draw_environment.data[3].y) * ((1.0f - _4021) / pow(max((1.0f + _4021) - ((2.0f * draw_environment.data[3].z) * dot(_3931, normalize(_3969))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _3967 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _3957 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_terrainSplatFragment = float4(lerp(lerp((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((draw_environment.data[0].xyz * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, draw_environment.data[0].xyz * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * microShadow) + direct)) + specTotal, _3967, (1.0f - exp((-_3928) * _3928)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_3957) * _3957)).xxx), 1.0f);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_terrainSplatFragment = entryPointParam_terrainSplatFragment;
    return stage_output;
}
