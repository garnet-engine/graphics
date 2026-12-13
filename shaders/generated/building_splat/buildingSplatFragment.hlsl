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

cbuffer BuildingSplatParameters_std140 : register(b9, space0)
{
    float parameters_tileScale : packoffset(c0);
    float parameters_heightBlend : packoffset(c0.y);
    float parameters_worldVariation : packoffset(c0.z);
    float parameters_specularStrength : packoffset(c0.w);
    float parameters_waterY : packoffset(c1);
    int parameters_wetLine : packoffset(c1.y);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> metallicRoughnessMap : register(t3, space0);
SamplerState _metallicRoughnessMap_sampler : register(s3, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float3 input_worldPosition;
static float2 input_texcoord;
static float3 input_worldNormal;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_buildingSplatFragment;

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
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_buildingSplatFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _5048 = false;
    float3 _2547 = float3(input_texcoord, 1.0f);
    float _2551 = dot(draw_uvU.xyz, _2547);
    float _2555 = dot(draw_uvV.xyz, _2547);
    float2 _2544;
    if (draw_options.y > 0.0f)
    {
        _2544 = float2(_2551, 1.0f - _2555);
    }
    else
    {
        _2544 = float2(_2551, _2555);
    }
    float3 _2569 = ddx(input_worldPosition);
    float3 _2576 = ddy(input_worldPosition);
    float3 _2573 = -_2576;
    float2 _2579 = ddx(_2544);
    float2 _2586 = ddy(_2544);
    float2 _2583 = -_2586;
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
        geomN = normalize(cross(_2569, _2573));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _256 = max(parameters_tileScale, 0.0500000007450580596923828125f);
    float2 _2605 = (0.0199999995529651641845703125f.xx + (frac(_2544 * _256) * 0.959999978542327880859375f)) * 0.5f;
    float2 _2616 = float2(0.5f, 0.0f) + ((0.0199999995529651641845703125f.xx + (frac(_2544 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float2 _2626 = float2(0.0f, 0.5f) + ((0.0199999995529651641845703125f.xx + (frac(_2544 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float2 _2636 = 0.5f.xx + ((0.0199999995529651641845703125f.xx + (frac(_2544 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float _284 = _256 * 0.4799999892711639404296875f;
    float2 qduv1 = _2579 * _284;
    float2 qduv2 = _2583 * _284;
    bool hasNormal = abs(draw_mapFlags.y) > 0.5f;
    float4 n0;
    float4 n1;
    float4 n2;
    float4 n3;
    if (hasNormal)
    {
        float2 _2637;
        if (draw_mapFlags.y < 0.0f)
        {
            _2637 = float2(_2605.x, 1.0f - _2605.y);
        }
        else
        {
            _2637 = _2605;
        }
        float2 _2649;
        if (draw_mapFlags.y < 0.0f)
        {
            _2649 = float2(_2616.x, 1.0f - _2616.y);
        }
        else
        {
            _2649 = _2616;
        }
        float2 _2661;
        if (draw_mapFlags.y < 0.0f)
        {
            _2661 = float2(_2626.x, 1.0f - _2626.y);
        }
        else
        {
            _2661 = _2626;
        }
        float2 _2673;
        if (draw_mapFlags.y < 0.0f)
        {
            _2673 = float2(_2636.x, 1.0f - _2636.y);
        }
        else
        {
            _2673 = _2636;
        }
        n0 = normalMap.SampleGrad(_normalMap_sampler, _2637, qduv1, qduv2);
        n1 = normalMap.SampleGrad(_normalMap_sampler, _2649, qduv1, qduv2);
        n2 = normalMap.SampleGrad(_normalMap_sampler, _2661, qduv1, qduv2);
        n3 = normalMap.SampleGrad(_normalMap_sampler, _2673, qduv1, qduv2);
    }
    else
    {
        n0 = float4(0.5f, 0.5f, 1.0f, 0.5f);
        n1 = float4(0.5f, 0.5f, 1.0f, 0.5f);
        n2 = float4(0.5f, 0.5f, 1.0f, 0.5f);
        n3 = float4(0.5f, 0.5f, 1.0f, 0.5f);
    }
    float4 _367 = max(input_vertexColor, 0.0f.xxxx);
    float rawSum = ((_367.x + _367.y) + _367.z) + _367.w;
    float4 w;
    if (rawSum > 9.9999997473787516355514526367188e-05f)
    {
        w = _367 / rawSum.xxxx;
    }
    else
    {
        w = float4(1.0f, 0.0f, 0.0f, 0.0f);
    }
    float _388 = clamp(parameters_heightBlend, 0.0f, 1.0f);
    bool shadowed;
    if (_388 > 0.001000000047497451305389404296875f)
    {
        shadowed = hasNormal;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _409 = step(0.001000000047497451305389404296875f.xxxx, w);
        float4 score = (w + (float4(n0.w, n1.w, n2.w, n3.w) * (0.449999988079071044921875f * _388))) * _409;
        float4 bw = max(score - (max(max(score.x, score.y), max(score.z, score.w)) - lerp(0.550000011920928955078125f, 0.07999999821186065673828125f, _388)).xxxx, 0.0f.xxxx) * _409;
        float bsum = ((bw.x + bw.y) + bw.z) + bw.w;
        if (bsum > 9.9999997473787516355514526367188e-05f)
        {
            w = bw / bsum.xxxx;
        }
    }
    float3 albedo_1 = ((((base.SampleGrad(_base_sampler, _2605, qduv1, qduv2).xyz * w.x) + (base.SampleGrad(_base_sampler, _2616, qduv1, qduv2).xyz * w.y)) + (base.SampleGrad(_base_sampler, _2626, qduv1, qduv2).xyz * w.z)) + (base.SampleGrad(_base_sampler, _2636, qduv1, qduv2).xyz * w.w)) * draw_tint.xyz;
    float3 albedo;
    if (parameters_worldVariation > 0.0f)
    {
        float2 _477 = (input_worldPosition.xz * 0.10999999940395355224609375f) + float2(input_worldPosition.y * 0.17000000178813934326171875f, 2.2999999523162841796875f);
        float2 _2687 = floor(_477);
        float2 _2688 = frac(_477);
        float2 _2693 = (_2688 * _2688) * (3.0f.xx - (_2688 * 2.0f));
        float2 _2709 = frac(_2687 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2714 = _2709 + dot(_2709, _2709 + 45.31999969482421875f.xx).xx;
        float2 _2722 = frac((_2687 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2727 = _2722 + dot(_2722, _2722 + 45.31999969482421875f.xx).xx;
        float2 _2735 = frac((_2687 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2740 = _2735 + dot(_2735, _2735 + 45.31999969482421875f.xx).xx;
        float2 _2748 = frac((_2687 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2753 = _2748 + dot(_2748, _2748 + 45.31999969482421875f.xx).xx;
        float _2701 = _2693.x;
        float2 _534 = (input_worldPosition.xz * 0.37000000476837158203125f) - float2(input_worldPosition.y * 0.310000002384185791015625f, 6.69999980926513671875f);
        float2 _2760 = floor(_534);
        float2 _2761 = frac(_534);
        float2 _2766 = (_2761 * _2761) * (3.0f.xx - (_2761 * 2.0f));
        float2 _2782 = frac(_2760 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2787 = _2782 + dot(_2782, _2782 + 45.31999969482421875f.xx).xx;
        float2 _2795 = frac((_2760 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2800 = _2795 + dot(_2795, _2795 + 45.31999969482421875f.xx).xx;
        float2 _2808 = frac((_2760 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2813 = _2808 + dot(_2808, _2808 + 45.31999969482421875f.xx).xx;
        float2 _2821 = frac((_2760 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2826 = _2821 + dot(_2821, _2821 + 45.31999969482421875f.xx).xx;
        float _2774 = _2766.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2714.x * _2714.y), frac(_2727.x * _2727.y), _2701), lerp(frac(_2740.x * _2740.y), frac(_2753.x * _2753.y), _2701), _2693.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2787.x * _2787.y), frac(_2800.x * _2800.y), _2774), lerp(frac(_2813.x * _2813.y), frac(_2826.x * _2826.y), _2774), _2766.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.14999997615814208984375f));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 N;
    float nScale;
    if (hasNormal)
    {
        float3 _554 = cross(_2573, geomN);
        float3 _556 = cross(geomN, _2569);
        float3 T = (_554 * _2579.x) + (_556 * _2583.x);
        float3 B = (_554 * _2579.y) + (_556 * _2583.y);
        float _569 = max(dot(T, T), dot(B, B));
        if (_569 > 1.0000000133514319600180897396058e-10f)
        {
            float _573 = rsqrt(_569);
            float4 nm = (((n0 * w.x) + (n1 * w.y)) + (n2 * w.z)) + (n3 * w.w);
            if (draw_physical.x > 0.5f)
            {
                nScale = draw_physical.w;
            }
            else
            {
                nScale = 1.0f;
            }
            float2 _606 = ((nm.xy * 2.0f) - 1.0f.xx) * (nScale * 1.4500000476837158203125f);
            N = normalize((((T * _573) * _606.x) + ((B * _573) * _606.y)) + (geomN * max((nm.z * 2.0f) - 1.0f, 0.25f)));
            nScale = lerp(0.839999973773956298828125f, 1.0299999713897705078125f, nm.w);
        }
        else
        {
            N = geomN;
            nScale = 1.0f;
        }
    }
    else
    {
        N = geomN;
        nScale = 1.0f;
    }
    float rough;
    if (draw_physical.x > 0.5f)
    {
        rough = draw_physical.z;
    }
    else
    {
        rough = 0.7799999713897705078125f;
    }
    float metal;
    if (draw_physical.x > 0.5f)
    {
        metal = draw_physical.y;
    }
    else
    {
        metal = 0.0f;
    }
    if (abs(draw_mapFlags.x) > 0.5f)
    {
        float3 orm = (((metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2605, qduv1, qduv2).xyz * w.x) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2616, qduv1, qduv2).xyz * w.y)) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2626, qduv1, qduv2).xyz * w.z)) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2636, qduv1, qduv2).xyz * w.w);
        rough = clamp(orm.y * rough, 0.119999997317790985107421875f, 0.980000019073486328125f);
        metal = clamp(orm.z, 0.0f, 1.0f);
        nScale *= lerp(0.699999988079071044921875f, 1.0f, orm.x);
    }
    if (parameters_wetLine != 0)
    {
        float wet = 1.0f - smoothstep(-0.07999999821186065673828125f, 0.4199999868869781494140625f, input_worldPosition.y - parameters_waterY);
        rough = lerp(rough, 0.1599999964237213134765625f, wet);
        albedo *= lerp(1.0f, 0.62000000476837158203125f, wet);
    }
    float3 _745 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float3 _5132 = input_worldPosition;
    float3 _5133 = input_worldNormal;
    float2 _5134 = input_texcoord;
    float2 _5136 = input_texcoord1;
    float2 _5137 = input_texcoord2;
    float2 _5138 = input_texcoord3;
    float3 _2839;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2926 = abs(draw_lightmap.x) - 1.0f;
            float2 _2928;
            do
            {
                if (_2926 > 2.5f)
                {
                    _2928 = _5138;
                    break;
                }
                if (_2926 > 1.5f)
                {
                    _2928 = _5137;
                    break;
                }
                if (_2926 > 0.5f)
                {
                    _2928 = _5136;
                    break;
                }
                _2928 = _5134;
                break;
            } while(false);
            float2 _2912 = (_2928 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2951;
            if (draw_lightmap.x < 0.0f)
            {
                _2951 = float2(_2912.x, 1.0f - _2912.y);
            }
            else
            {
                _2951 = _2912;
            }
            _2839 = lightmapImage.Sample(_lightmapImage_sampler, _2951).xyz * draw_lightmap.y;
            break;
        }
        float3 _2840;
        if (dot(_5133, _5133) > 0.0f)
        {
            _2840 = normalize(_5133);
        }
        else
        {
            _2840 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _2987 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2991 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3000 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3002 = _2987 - 1;
            int _3004 = _2991 - 1;
            float3 _3007 = clamp((_5132 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3000), float(_3002), float(_3004));
            int _3011 = clamp(int(floor(_3007.x)), 0, _3000);
            int _3015 = clamp(int(floor(_3007.y)), 0, _3002);
            int _3019 = clamp(int(floor(_3007.z)), 0, _3004);
            int _3021 = min((_3011 + 1), _3000);
            int _3023 = min((_3015 + 1), _3002);
            int _3025 = min((_3019 + 1), _3004);
            float3 _3030 = _3007 - float3(float(_3011), float(_3015), float(_3019));
            int _3056 = (_3019 * _2987) + _3015;
            int _3052;
            if (draw_probeGrid.z > 0.5f)
            {
                _3052 = ((_2987 * _2991) - 1) - _3056;
            }
            else
            {
                _3052 = _3056;
            }
            int _3064 = _3011 * 7;
            float4 _3069 = probeVolumeImage.Load(int3(int2(_3064, _3052), 0));
            float4 _3076 = probeVolumeImage.Load(int3(int2(_3064 + 1, _3052), 0));
            float4 _3083 = probeVolumeImage.Load(int3(int2(_3064 + 2, _3052), 0));
            float4 _3090 = probeVolumeImage.Load(int3(int2(_3064 + 3, _3052), 0));
            float4 _3097 = probeVolumeImage.Load(int3(int2(_3064 + 4, _3052), 0));
            float4 _3104 = probeVolumeImage.Load(int3(int2(_3064 + 5, _3052), 0));
            float _3140 = 1.09254801273345947265625f * _2840.x;
            float3 _3170 = max(((((((((_3069.xyz * 0.2820949852466583251953125f) + (float3(_3069.w, _3076.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3076.zw, _3083.x) * (0.48860299587249755859375f * _2840.z))) + (_3083.yzw * (0.48860299587249755859375f * _2840.x))) + (_3090.xyz * (_3140 * _2840.y))) + (float3(_3090.w, _3097.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3097.zw, _3104.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3104.yzw * (_3140 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3064 + 6, _3052), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3175 = (_3019 * _2987) + _3015;
            int _3171;
            if (draw_probeGrid.z > 0.5f)
            {
                _3171 = ((_2987 * _2991) - 1) - _3175;
            }
            else
            {
                _3171 = _3175;
            }
            int _3183 = _3021 * 7;
            float4 _3188 = probeVolumeImage.Load(int3(int2(_3183, _3171), 0));
            float4 _3195 = probeVolumeImage.Load(int3(int2(_3183 + 1, _3171), 0));
            float4 _3202 = probeVolumeImage.Load(int3(int2(_3183 + 2, _3171), 0));
            float4 _3209 = probeVolumeImage.Load(int3(int2(_3183 + 3, _3171), 0));
            float4 _3216 = probeVolumeImage.Load(int3(int2(_3183 + 4, _3171), 0));
            float4 _3223 = probeVolumeImage.Load(int3(int2(_3183 + 5, _3171), 0));
            float _3259 = 1.09254801273345947265625f * _2840.x;
            float3 _3289 = max(((((((((_3188.xyz * 0.2820949852466583251953125f) + (float3(_3188.w, _3195.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3195.zw, _3202.x) * (0.48860299587249755859375f * _2840.z))) + (_3202.yzw * (0.48860299587249755859375f * _2840.x))) + (_3209.xyz * (_3259 * _2840.y))) + (float3(_3209.w, _3216.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3216.zw, _3223.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3223.yzw * (_3259 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3183 + 6, _3171), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3294 = (_3019 * _2987) + _3023;
            int _3290;
            if (draw_probeGrid.z > 0.5f)
            {
                _3290 = ((_2987 * _2991) - 1) - _3294;
            }
            else
            {
                _3290 = _3294;
            }
            int _3302 = _3011 * 7;
            float4 _3307 = probeVolumeImage.Load(int3(int2(_3302, _3290), 0));
            float4 _3314 = probeVolumeImage.Load(int3(int2(_3302 + 1, _3290), 0));
            float4 _3321 = probeVolumeImage.Load(int3(int2(_3302 + 2, _3290), 0));
            float4 _3328 = probeVolumeImage.Load(int3(int2(_3302 + 3, _3290), 0));
            float4 _3335 = probeVolumeImage.Load(int3(int2(_3302 + 4, _3290), 0));
            float4 _3342 = probeVolumeImage.Load(int3(int2(_3302 + 5, _3290), 0));
            float _3378 = 1.09254801273345947265625f * _2840.x;
            float3 _3408 = max(((((((((_3307.xyz * 0.2820949852466583251953125f) + (float3(_3307.w, _3314.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3314.zw, _3321.x) * (0.48860299587249755859375f * _2840.z))) + (_3321.yzw * (0.48860299587249755859375f * _2840.x))) + (_3328.xyz * (_3378 * _2840.y))) + (float3(_3328.w, _3335.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3335.zw, _3342.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3342.yzw * (_3378 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3302 + 6, _3290), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3413 = (_3019 * _2987) + _3023;
            int _3409;
            if (draw_probeGrid.z > 0.5f)
            {
                _3409 = ((_2987 * _2991) - 1) - _3413;
            }
            else
            {
                _3409 = _3413;
            }
            int _3421 = _3021 * 7;
            float4 _3426 = probeVolumeImage.Load(int3(int2(_3421, _3409), 0));
            float4 _3433 = probeVolumeImage.Load(int3(int2(_3421 + 1, _3409), 0));
            float4 _3440 = probeVolumeImage.Load(int3(int2(_3421 + 2, _3409), 0));
            float4 _3447 = probeVolumeImage.Load(int3(int2(_3421 + 3, _3409), 0));
            float4 _3454 = probeVolumeImage.Load(int3(int2(_3421 + 4, _3409), 0));
            float4 _3461 = probeVolumeImage.Load(int3(int2(_3421 + 5, _3409), 0));
            float _3497 = 1.09254801273345947265625f * _2840.x;
            float3 _3527 = max(((((((((_3426.xyz * 0.2820949852466583251953125f) + (float3(_3426.w, _3433.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3433.zw, _3440.x) * (0.48860299587249755859375f * _2840.z))) + (_3440.yzw * (0.48860299587249755859375f * _2840.x))) + (_3447.xyz * (_3497 * _2840.y))) + (float3(_3447.w, _3454.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3454.zw, _3461.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3461.yzw * (_3497 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3421 + 6, _3409), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3532 = (_3025 * _2987) + _3015;
            int _3528;
            if (draw_probeGrid.z > 0.5f)
            {
                _3528 = ((_2987 * _2991) - 1) - _3532;
            }
            else
            {
                _3528 = _3532;
            }
            int _3540 = _3011 * 7;
            float4 _3545 = probeVolumeImage.Load(int3(int2(_3540, _3528), 0));
            float4 _3552 = probeVolumeImage.Load(int3(int2(_3540 + 1, _3528), 0));
            float4 _3559 = probeVolumeImage.Load(int3(int2(_3540 + 2, _3528), 0));
            float4 _3566 = probeVolumeImage.Load(int3(int2(_3540 + 3, _3528), 0));
            float4 _3573 = probeVolumeImage.Load(int3(int2(_3540 + 4, _3528), 0));
            float4 _3580 = probeVolumeImage.Load(int3(int2(_3540 + 5, _3528), 0));
            float _3616 = 1.09254801273345947265625f * _2840.x;
            float3 _3646 = max(((((((((_3545.xyz * 0.2820949852466583251953125f) + (float3(_3545.w, _3552.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3552.zw, _3559.x) * (0.48860299587249755859375f * _2840.z))) + (_3559.yzw * (0.48860299587249755859375f * _2840.x))) + (_3566.xyz * (_3616 * _2840.y))) + (float3(_3566.w, _3573.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3573.zw, _3580.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3580.yzw * (_3616 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3540 + 6, _3528), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3651 = (_3025 * _2987) + _3015;
            int _3647;
            if (draw_probeGrid.z > 0.5f)
            {
                _3647 = ((_2987 * _2991) - 1) - _3651;
            }
            else
            {
                _3647 = _3651;
            }
            int _3659 = _3021 * 7;
            float4 _3664 = probeVolumeImage.Load(int3(int2(_3659, _3647), 0));
            float4 _3671 = probeVolumeImage.Load(int3(int2(_3659 + 1, _3647), 0));
            float4 _3678 = probeVolumeImage.Load(int3(int2(_3659 + 2, _3647), 0));
            float4 _3685 = probeVolumeImage.Load(int3(int2(_3659 + 3, _3647), 0));
            float4 _3692 = probeVolumeImage.Load(int3(int2(_3659 + 4, _3647), 0));
            float4 _3699 = probeVolumeImage.Load(int3(int2(_3659 + 5, _3647), 0));
            float _3735 = 1.09254801273345947265625f * _2840.x;
            float3 _3765 = max(((((((((_3664.xyz * 0.2820949852466583251953125f) + (float3(_3664.w, _3671.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3671.zw, _3678.x) * (0.48860299587249755859375f * _2840.z))) + (_3678.yzw * (0.48860299587249755859375f * _2840.x))) + (_3685.xyz * (_3735 * _2840.y))) + (float3(_3685.w, _3692.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3692.zw, _3699.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3699.yzw * (_3735 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3659 + 6, _3647), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3770 = (_3025 * _2987) + _3023;
            int _3766;
            if (draw_probeGrid.z > 0.5f)
            {
                _3766 = ((_2987 * _2991) - 1) - _3770;
            }
            else
            {
                _3766 = _3770;
            }
            int _3778 = _3011 * 7;
            float4 _3783 = probeVolumeImage.Load(int3(int2(_3778, _3766), 0));
            float4 _3790 = probeVolumeImage.Load(int3(int2(_3778 + 1, _3766), 0));
            float4 _3797 = probeVolumeImage.Load(int3(int2(_3778 + 2, _3766), 0));
            float4 _3804 = probeVolumeImage.Load(int3(int2(_3778 + 3, _3766), 0));
            float4 _3811 = probeVolumeImage.Load(int3(int2(_3778 + 4, _3766), 0));
            float4 _3818 = probeVolumeImage.Load(int3(int2(_3778 + 5, _3766), 0));
            float _3854 = 1.09254801273345947265625f * _2840.x;
            float3 _3884 = max(((((((((_3783.xyz * 0.2820949852466583251953125f) + (float3(_3783.w, _3790.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3790.zw, _3797.x) * (0.48860299587249755859375f * _2840.z))) + (_3797.yzw * (0.48860299587249755859375f * _2840.x))) + (_3804.xyz * (_3854 * _2840.y))) + (float3(_3804.w, _3811.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3811.zw, _3818.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3818.yzw * (_3854 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3778 + 6, _3766), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            int _3889 = (_3025 * _2987) + _3023;
            int _3885;
            if (draw_probeGrid.z > 0.5f)
            {
                _3885 = ((_2987 * _2991) - 1) - _3889;
            }
            else
            {
                _3885 = _3889;
            }
            int _3897 = _3021 * 7;
            float4 _3902 = probeVolumeImage.Load(int3(int2(_3897, _3885), 0));
            float4 _3909 = probeVolumeImage.Load(int3(int2(_3897 + 1, _3885), 0));
            float4 _3916 = probeVolumeImage.Load(int3(int2(_3897 + 2, _3885), 0));
            float4 _3923 = probeVolumeImage.Load(int3(int2(_3897 + 3, _3885), 0));
            float4 _3930 = probeVolumeImage.Load(int3(int2(_3897 + 4, _3885), 0));
            float4 _3937 = probeVolumeImage.Load(int3(int2(_3897 + 5, _3885), 0));
            float _3973 = 1.09254801273345947265625f * _2840.x;
            float3 _4003 = max(((((((((_3902.xyz * 0.2820949852466583251953125f) + (float3(_3902.w, _3909.xy) * (0.48860299587249755859375f * _2840.y))) + (float3(_3909.zw, _3916.x) * (0.48860299587249755859375f * _2840.z))) + (_3916.yzw * (0.48860299587249755859375f * _2840.x))) + (_3923.xyz * (_3973 * _2840.y))) + (float3(_3923.w, _3930.xy) * ((1.09254801273345947265625f * _2840.y) * _2840.z))) + (float3(_3930.zw, _3937.x) * (0.3153919875621795654296875f * (((3.0f * _2840.z) * _2840.z) - 1.0f)))) + (_3937.yzw * (_3973 * _2840.z))) + (probeVolumeImage.Load(int3(int2(_3897 + 6, _3885), 0)).xyz * (0.546274006366729736328125f * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), 0.0f.xxx);
            float3 _3040 = _3030.x.xxx;
            float3 _3046 = _3030.y.xxx;
            _2839 = lerp(lerp(lerp(_3170, _3289, _3040), lerp(_3408, _3527, _3040), _3046), lerp(lerp(_3646, _3765, _3040), lerp(_3884, _4003, _3040), _3046), _3030.z.xxx);
            break;
        }
        float3 _4007 = _2840 * _2840;
        float3 _4004;
        if (_2840.x >= 0.0f)
        {
            _4004 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4004 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4014 = _4004;
        if (_2840.y >= 0.0f)
        {
            _4004 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4004 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4022 = _4004;
        if (_2840.z >= 0.0f)
        {
            _4004 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4004 = draw_diffuseProbe.data[5].xyz;
        }
        _2839 = draw_environment.data[0].xyz + (((_4014 * _4007.x) + (_4022 * _4007.y)) + (_4004 * _4007.z));
        break;
    } while(false);
    int _4041 = int(draw_environment.data[0].w);
    float3 diffuseTint = albedo * (1.0f - (metal * 0.85000002384185791015625f));
    float3 _1250 = lerp(1.0f.xxx, albedo, metal.xxx);
    shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
    bool _37;
    float vis;
    float mainSunMask_1;
    float3 _4042;
    float _4043;
    float _4110;
    bool _4111;
    int _4112;
    int _4113;
    float _4114;
    float _4115;
    float4x4 _4116;
    bool _4117;
    bool _4118;
    bool _4119;
    float _4120;
    float4x4 _4121;
    float _4517;
    bool _4518;
    float _4720;
    bool _4721;
    float2 _4922;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4041)
        {
            break;
        }
        int _4046 = 2 * i;
        int _4047 = 4 + _4046;
        bool _4052 = draw_environment.data[_4047].w > 0.0f;
        if (_4052)
        {
            _4042 = draw_environment.data[_4047].xyz - input_worldPosition;
        }
        else
        {
            _4042 = draw_environment.data[_4047].xyz;
        }
        float _4061 = max(length(_4042), 9.9999999747524270787835121154785e-07f);
        float3 L = _4042 / _4061.xxx;
        if (_4052)
        {
            _4043 = max(1.0f - (_4061 / draw_environment.data[_4047].w), 0.0f);
        }
        else
        {
            _4043 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4043 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4046].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4046].xyz * _4043) * _4043;
        if (!shadowed)
        {
            _37 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _37 = false;
        }
        if (_37)
        {
            do
            {
                float _4126 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _4128 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = draw_shadow.w == 5.0f;
                }
                if (_4111)
                {
                    int _4146 = int(draw_cascadeShadow.data[13].x);
                    if (_4146 < 2)
                    {
                        _4110 = 1.0f;
                        break;
                    }
                    float4x4 _4507 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _4511 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _4515 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4177 = 1.0f - _4126;
                    float3 _4181 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4177)));
                    _4112 = 0;
                    for (;;)
                    {
                        if (!(_4112 < 3))
                        {
                            _4113 = -1;
                            _4114 = 0.0f;
                            break;
                        }
                        if (_4112 >= _4146)
                        {
                            _4113 = -1;
                            _4114 = 0.0f;
                            break;
                        }
                        if (_4112 == 0)
                        {
                            _4116 = _4507;
                        }
                        else
                        {
                            if (_4112 == 1)
                            {
                                _4116 = _4511;
                            }
                            else
                            {
                                _4116 = _4515;
                            }
                        }
                        float4 _4206 = mul(_4116, float4(_4181, 1.0f));
                        float _4208 = _4206.w;
                        float3 _4210 = _4206.xyz / _4208.xxx;
                        if (_4208 > 0.0f)
                        {
                            _4111 = abs(_4210.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4111 = false;
                        }
                        if (_4111)
                        {
                            _4117 = abs(_4210.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4117 = false;
                        }
                        if (_4117)
                        {
                            _4118 = _4210.z >= 0.0f;
                        }
                        else
                        {
                            _4118 = false;
                        }
                        if (_4118)
                        {
                            _4119 = _4210.z <= 1.0f;
                        }
                        else
                        {
                            _4119 = false;
                        }
                        if (_4119)
                        {
                            _4113 = _4112;
                            _4114 = max(abs(_4210.x), abs(_4210.y));
                            break;
                        }
                        _4112++;
                        continue;
                    }
                    if (_4113 < 0)
                    {
                        _4110 = 1.0f;
                        break;
                    }
                    float _4260 = draw_cascadeShadow.data[14].z / float(_4146);
                    float _4265 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4177));
                    bool _4269 = _4113 == 0;
                    if (_4269)
                    {
                        _4115 = 1.0f;
                    }
                    else
                    {
                        if (_4113 == 1)
                        {
                            _4115 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4115 = 3.0f;
                        }
                    }
                    float _4279 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4177);
                    if (_4269)
                    {
                        _4116 = _4507;
                    }
                    else
                    {
                        if (_4113 == 1)
                        {
                            _4116 = _4511;
                        }
                        else
                        {
                            _4116 = _4515;
                        }
                    }
                    float4 _4299 = float4(draw_cascadeShadow.data[14].x + (float(_4113) * _4260), draw_cascadeShadow.data[14].y, _4260, draw_cascadeShadow.data[14].w);
                    float _4301 = _4265 * _4115;
                    do
                    {
                        float4 _4529 = mul(_4116, float4(input_worldPosition + (geomN * (_4279 * _4115)), 1.0f));
                        float _4531 = _4529.w;
                        float3 _4533 = _4529.xyz / _4531.xxx;
                        if (_4531 <= 0.0f)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            float2 _4537 = abs(_4533.xy);
                            _4518 = any(bool2(_4537.x > 0.99500000476837158203125f.xx.x, _4537.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_4518)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            _4518 = _4533.z < 0.0f;
                        }
                        if (_4518)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            _4518 = _4533.z > 1.0f;
                        }
                        if (_4518)
                        {
                            _4517 = 1.0f;
                            break;
                        }
                        uint _4679_dummy_parameter;
                        uint2 _4679 = spvTextureSize(shadowImage, uint(0), _4679_dummy_parameter);
                        float2 _4686 = float2(float(_4679.x), float(_4679.y));
                        float2 _4559 = _4299.zw * _4686;
                        float2 _4564 = ((_4533.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4559;
                        int _4519 = 0;
                        float _4521 = 0.0f;
                        int _4520 = 0;
                        for (;;)
                        {
                            if (!(_4519 < 8))
                            {
                                break;
                            }
                            float _4689 = float(_4519);
                            float _4695 = (_4689 * 2.3999631404876708984375f) + _4128;
                            float2 _4585 = _4299.xy + (clamp(_4564 + ((float2(cos(_4695), sin(_4695)) * sqrt((_4689 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4559 - 0.5f.xx) / _4686);
                            float _4587 = _4585.y;
                            _4585.y = lerp(_4587, 1.0f - _4587, draw_options.z);
                            float _4702 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4585, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_4702 < (_4533.z - _4301))
                            {
                                _4521 += _4702;
                                _4520++;
                            }
                            _4519++;
                            continue;
                        }
                        if (_4520 == 0)
                        {
                            _4517 = 1.0f;
                            break;
                        }
                        float _4619 = _4533.z;
                        float _4624 = clamp(1.14999997615814208984375f + (max(_4619 - (_4521 / float(_4520)), 0.0f) * (130.0f / _4115)), 1.14999997615814208984375f, 7.5f);
                        _4519 = 0;
                        float _4523 = 0.0f;
                        for (;;)
                        {
                            if (!(_4519 < 16))
                            {
                                break;
                            }
                            float _4705 = float(_4519);
                            float _4711 = (_4705 * 2.3999631404876708984375f) + _4128;
                            float2 _4642 = _4299.xy + (clamp(_4564 + ((float2(cos(_4711), sin(_4711)) * sqrt((_4705 + 0.5f) * 0.0625f)) * _4624), 0.5f.xx, _4559 - 0.5f.xx) / _4686);
                            float _4644 = _4642.y;
                            _4642.y = lerp(_4644, 1.0f - _4644, draw_options.z);
                            if ((_4619 - _4301) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4642, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _4521 = 1.0f;
                            }
                            else
                            {
                                _4521 = 0.0f;
                            }
                            _4519++;
                            _4523 += _4521;
                            continue;
                        }
                        _4517 = 1.0f - (draw_cascadeShadow.data[13].z * (_4523 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4111 = (_4113 + 1) < _4146;
                    }
                    else
                    {
                        _4111 = false;
                    }
                    if (_4111)
                    {
                        float _4320 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4114);
                        if (_4320 > 0.0f)
                        {
                            int _4324 = _4113 + 1;
                            bool _4325 = _4324 == 1;
                            if (_4325)
                            {
                                _4120 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4120 = 3.0f;
                            }
                            if (_4325)
                            {
                                _4121 = _4511;
                            }
                            else
                            {
                                _4121 = _4515;
                            }
                            float4 _4339 = float4(draw_cascadeShadow.data[14].x + (float(_4324) * _4260), draw_cascadeShadow.data[14].y, _4260, draw_cascadeShadow.data[14].w);
                            float _4341 = _4265 * _4120;
                            do
                            {
                                float4 _4732 = mul(_4121, float4(input_worldPosition + (geomN * (_4279 * _4120)), 1.0f));
                                float _4734 = _4732.w;
                                float3 _4736 = _4732.xyz / _4734.xxx;
                                if (_4734 <= 0.0f)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    float2 _4740 = abs(_4736.xy);
                                    _4721 = any(bool2(_4740.x > 0.99500000476837158203125f.xx.x, _4740.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_4721)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    _4721 = _4736.z < 0.0f;
                                }
                                if (_4721)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    _4721 = _4736.z > 1.0f;
                                }
                                if (_4721)
                                {
                                    _4720 = 1.0f;
                                    break;
                                }
                                uint _4882_dummy_parameter;
                                uint2 _4882 = spvTextureSize(shadowImage, uint(0), _4882_dummy_parameter);
                                float2 _4889 = float2(float(_4882.x), float(_4882.y));
                                float2 _4762 = _4339.zw * _4889;
                                float2 _4767 = ((_4736.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4762;
                                int _4722 = 0;
                                float _4724 = 0.0f;
                                int _4723 = 0;
                                for (;;)
                                {
                                    if (!(_4722 < 8))
                                    {
                                        break;
                                    }
                                    float _4892 = float(_4722);
                                    float _4898 = (_4892 * 2.3999631404876708984375f) + _4128;
                                    float2 _4788 = _4339.xy + (clamp(_4767 + ((float2(cos(_4898), sin(_4898)) * sqrt((_4892 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4762 - 0.5f.xx) / _4889);
                                    float _4790 = _4788.y;
                                    _4788.y = lerp(_4790, 1.0f - _4790, draw_options.z);
                                    float _4905 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4788, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4905 < (_4736.z - _4341))
                                    {
                                        _4724 += _4905;
                                        _4723++;
                                    }
                                    _4722++;
                                    continue;
                                }
                                if (_4723 == 0)
                                {
                                    _4720 = 1.0f;
                                    break;
                                }
                                float _4822 = _4736.z;
                                float _4827 = clamp(1.14999997615814208984375f + (max(_4822 - (_4724 / float(_4723)), 0.0f) * (130.0f / _4120)), 1.14999997615814208984375f, 7.5f);
                                _4722 = 0;
                                float _4726 = 0.0f;
                                for (;;)
                                {
                                    if (!(_4722 < 16))
                                    {
                                        break;
                                    }
                                    float _4908 = float(_4722);
                                    float _4914 = (_4908 * 2.3999631404876708984375f) + _4128;
                                    float2 _4845 = _4339.xy + (clamp(_4767 + ((float2(cos(_4914), sin(_4914)) * sqrt((_4908 + 0.5f) * 0.0625f)) * _4827), 0.5f.xx, _4762 - 0.5f.xx) / _4889);
                                    float _4847 = _4845.y;
                                    _4845.y = lerp(_4847, 1.0f - _4847, draw_options.z);
                                    if ((_4822 - _4341) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4845, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4724 = 1.0f;
                                    }
                                    else
                                    {
                                        _4724 = 0.0f;
                                    }
                                    _4722++;
                                    _4726 += _4724;
                                    continue;
                                }
                                _4720 = 1.0f - (draw_cascadeShadow.data[13].z * (_4726 * 0.0625f));
                                break;
                            } while(false);
                            _4110 = lerp(_4517, _4720, _4320);
                            break;
                        }
                    }
                    _4110 = _4517;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = draw_shadow.w == 3.0f;
                }
                if (!_4111)
                {
                    _4110 = 1.0f;
                    break;
                }
                float _4363 = 1.0f - _4126;
                float _4372 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4363));
                float4 _4376 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4363))), 1.0f));
                float _4378 = _4376.w;
                float3 _4380 = _4376.xyz / _4378.xxx;
                if (_4378 <= 0.0f)
                {
                    _4111 = true;
                }
                else
                {
                    float2 _4384 = abs(_4380.xy);
                    _4111 = any(bool2(_4384.x > 0.99500000476837158203125f.xx.x, _4384.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4111)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = _4380.z < 0.0f;
                }
                if (_4111)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = _4380.z > 1.0f;
                }
                if (_4111)
                {
                    _4110 = 1.0f;
                    break;
                }
                float2 _4927 = (_4380.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4922 = float2(_4927.x, 1.0f - _4927.y);
                }
                else
                {
                    _4922 = _4927;
                }
                uint _4946_dummy_parameter;
                uint2 _4946 = spvTextureSize(shadowImage, uint(0), _4946_dummy_parameter);
                float2 _4408 = 1.0f.xx / float2(float(_4946.x), float(_4946.y));
                _4112 = 0;
                _4114 = 0.0f;
                _4113 = 0;
                for (;;)
                {
                    if (!(_4112 < 8))
                    {
                        break;
                    }
                    float _4956 = float(_4112);
                    float _4962 = (_4956 * 2.3999631404876708984375f) + _4128;
                    float _4969 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4922 + (((float2(cos(_4962), sin(_4962)) * sqrt((_4956 + 0.5f) * 0.125f)) * 6.5f) * _4408), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_4969 < (_4380.z - _4372))
                    {
                        _4114 += _4969;
                        _4113++;
                    }
                    _4112++;
                    continue;
                }
                if (_4113 == 0)
                {
                    _4110 = 1.0f;
                    break;
                }
                float _4447 = _4380.z;
                float _4456 = clamp(1.25f + (max(_4447 - (_4114 / float(_4113)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4112 = 0;
                _4115 = 0.0f;
                for (;;)
                {
                    if (!(_4112 < 16))
                    {
                        break;
                    }
                    float _4972 = float(_4112);
                    float _4978 = (_4972 * 2.3999631404876708984375f) + _4128;
                    if ((_4447 - _4372) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4922 + (((float2(cos(_4978), sin(_4978)) * sqrt((_4972 + 0.5f) * 0.0625f)) * _4456) * _4408), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4114 = 1.0f;
                    }
                    else
                    {
                        _4114 = 0.0f;
                    }
                    _4112++;
                    _4115 += _4114;
                    continue;
                }
                _4110 = 1.0f - (draw_shadow.y * (_4115 * 0.0625f));
                break;
            } while(false);
            vis = _4110;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _4110) * nScale, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2284 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2284) * vis) * nScale);
        specTotal += ((((rad * _1250) * (((pow(max(dot(N, normalize(L + _745)), 0.0f), lerp(72.0f, 12.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * 0.3400000035762786865234375f) * parameters_specularStrength)) * vis) * step(0.001000000047497451305389404296875f, _2284));
        continue;
    }
    float3 _4998 = input_worldPosition - draw_environment.data[2].xyz;
    float _5002 = length(_4998);
    float _5010 = (draw_environment.data[1].w * _5002) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5013 = _4998 / max(_5002, 9.9999999747524270787835121154785e-07f).xxx;
    _5048 = false;
    float3 _5049;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5048 = true;
            _5049 = draw_environment.data[1].xyz;
            break;
        }
        int _5050 = 0;
        float3 _5051;
        for (;;)
        {
            bool _5068_ladder_break = false;
            do
            {
                if (!(_5050 < int(draw_environment.data[0].w)))
                {
                    _5068_ladder_break = true;
                    break;
                }
                int _5079 = 2 * _5050;
                int _5080 = 4 + _5079;
                if (draw_environment.data[_5080].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5051 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5051 = draw_environment.data[_5080].xyz;
                }
                float _5103 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5048 = true;
                _5049 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5079].xyz * draw_environment.data[3].y) * ((1.0f - _5103) / pow(max((1.0f + _5103) - ((2.0f * draw_environment.data[3].z) * dot(_5013, normalize(_5051))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _5068_ladder_break = true;
                break;
            } while(false);
            if (_5068_ladder_break)
            {
                break;
            }
            _5050++;
            continue;
        }
        if (_5048)
        {
            break;
        }
        _5048 = true;
        _5049 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5039 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_buildingSplatFragment = float4(lerp(lerp((lerp(diffuseTint * float3(0.819999992847442626953125f, 0.910000026226043701171875f, 1.10000002384185791015625f), diffuseTint, smoothstep(0.0f, 0.5f, mainSunMask).xxx) * ((lerp((_2839 * float3(1.03999996185302734375f, 0.920000016689300537109375f, 0.7599999904632568359375f)) * 0.7799999713897705078125f, _2839 * float3(0.839999973773956298828125f, 0.959999978542327880859375f, 1.15999996662139892578125f), ((N.y * 0.5f) + 0.5f).xxx) * nScale) + direct)) + specTotal, _5049, (1.0f - exp((-_5010) * _5010)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5039) * _5039)).xxx), 1.0f);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    gl_FrontFacing = stage_input.gl_FrontFacing;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_worldNormal = stage_input.input_worldNormal;
    input_vertexColor = stage_input.input_vertexColor;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_buildingSplatFragment = entryPointParam_buildingSplatFragment;
    return stage_output;
}
