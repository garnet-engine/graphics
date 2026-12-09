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
    bool _4916 = false;
    float3 _2468 = float3(input_texcoord, 1.0f);
    float _2472 = dot(draw_uvU.xyz, _2468);
    float _2476 = dot(draw_uvV.xyz, _2468);
    float2 _2465;
    if (draw_options.y > 0.0f)
    {
        _2465 = float2(_2472, 1.0f - _2476);
    }
    else
    {
        _2465 = float2(_2472, _2476);
    }
    float3 _2490 = ddx(input_worldPosition);
    float3 _2497 = ddy(input_worldPosition);
    float3 _2494 = -_2497;
    float2 _2500 = ddx(_2465);
    float2 _2507 = ddy(_2465);
    float2 _2504 = -_2507;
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
        geomN = normalize(cross(_2490, _2494));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _256 = max(parameters_tileScale, 0.0500000007450580596923828125f);
    float2 _2526 = (0.0199999995529651641845703125f.xx + (frac(_2465 * _256) * 0.959999978542327880859375f)) * 0.5f;
    float2 _2537 = float2(0.5f, 0.0f) + ((0.0199999995529651641845703125f.xx + (frac(_2465 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float2 _2547 = float2(0.0f, 0.5f) + ((0.0199999995529651641845703125f.xx + (frac(_2465 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float2 _2557 = 0.5f.xx + ((0.0199999995529651641845703125f.xx + (frac(_2465 * _256) * 0.959999978542327880859375f)) * 0.5f);
    float _284 = _256 * 0.4799999892711639404296875f;
    float2 qduv1 = _2500 * _284;
    float2 qduv2 = _2504 * _284;
    bool hasNormal = abs(draw_mapFlags.y) > 0.5f;
    float4 n0;
    float4 n1;
    float4 n2;
    float4 n3;
    if (hasNormal)
    {
        float2 _2558;
        if (draw_mapFlags.y < 0.0f)
        {
            _2558 = float2(_2526.x, 1.0f - _2526.y);
        }
        else
        {
            _2558 = _2526;
        }
        float2 _2570;
        if (draw_mapFlags.y < 0.0f)
        {
            _2570 = float2(_2537.x, 1.0f - _2537.y);
        }
        else
        {
            _2570 = _2537;
        }
        float2 _2582;
        if (draw_mapFlags.y < 0.0f)
        {
            _2582 = float2(_2547.x, 1.0f - _2547.y);
        }
        else
        {
            _2582 = _2547;
        }
        float2 _2594;
        if (draw_mapFlags.y < 0.0f)
        {
            _2594 = float2(_2557.x, 1.0f - _2557.y);
        }
        else
        {
            _2594 = _2557;
        }
        n0 = normalMap.SampleGrad(_normalMap_sampler, _2558, qduv1, qduv2);
        n1 = normalMap.SampleGrad(_normalMap_sampler, _2570, qduv1, qduv2);
        n2 = normalMap.SampleGrad(_normalMap_sampler, _2582, qduv1, qduv2);
        n3 = normalMap.SampleGrad(_normalMap_sampler, _2594, qduv1, qduv2);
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
    float3 albedo_1 = ((((base.SampleGrad(_base_sampler, _2526, qduv1, qduv2).xyz * w.x) + (base.SampleGrad(_base_sampler, _2537, qduv1, qduv2).xyz * w.y)) + (base.SampleGrad(_base_sampler, _2547, qduv1, qduv2).xyz * w.z)) + (base.SampleGrad(_base_sampler, _2557, qduv1, qduv2).xyz * w.w)) * draw_tint.xyz;
    float3 albedo;
    if (parameters_worldVariation > 0.0f)
    {
        float2 _477 = (input_worldPosition.xz * 0.10999999940395355224609375f) + float2(input_worldPosition.y * 0.17000000178813934326171875f, 2.2999999523162841796875f);
        float2 _2608 = floor(_477);
        float2 _2609 = frac(_477);
        float2 _2614 = (_2609 * _2609) * (3.0f.xx - (_2609 * 2.0f));
        float2 _2630 = frac(_2608 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2635 = _2630 + dot(_2630, _2630 + 45.31999969482421875f.xx).xx;
        float2 _2643 = frac((_2608 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2648 = _2643 + dot(_2643, _2643 + 45.31999969482421875f.xx).xx;
        float2 _2656 = frac((_2608 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2661 = _2656 + dot(_2656, _2656 + 45.31999969482421875f.xx).xx;
        float2 _2669 = frac((_2608 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2674 = _2669 + dot(_2669, _2669 + 45.31999969482421875f.xx).xx;
        float _2622 = _2614.x;
        float2 _534 = (input_worldPosition.xz * 0.37000000476837158203125f) - float2(input_worldPosition.y * 0.310000002384185791015625f, 6.69999980926513671875f);
        float2 _2681 = floor(_534);
        float2 _2682 = frac(_534);
        float2 _2687 = (_2682 * _2682) * (3.0f.xx - (_2682 * 2.0f));
        float2 _2703 = frac(_2681 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2708 = _2703 + dot(_2703, _2703 + 45.31999969482421875f.xx).xx;
        float2 _2716 = frac((_2681 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2721 = _2716 + dot(_2716, _2716 + 45.31999969482421875f.xx).xx;
        float2 _2729 = frac((_2681 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2734 = _2729 + dot(_2729, _2729 + 45.31999969482421875f.xx).xx;
        float2 _2742 = frac((_2681 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2747 = _2742 + dot(_2742, _2742 + 45.31999969482421875f.xx).xx;
        float _2695 = _2687.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2635.x * _2635.y), frac(_2648.x * _2648.y), _2622), lerp(frac(_2661.x * _2661.y), frac(_2674.x * _2674.y), _2622), _2614.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2708.x * _2708.y), frac(_2721.x * _2721.y), _2695), lerp(frac(_2734.x * _2734.y), frac(_2747.x * _2747.y), _2695), _2687.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.14999997615814208984375f));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 N;
    float nScale;
    if (hasNormal)
    {
        float3 _554 = cross(_2494, geomN);
        float3 _556 = cross(geomN, _2490);
        float3 T = (_554 * _2500.x) + (_556 * _2504.x);
        float3 B = (_554 * _2500.y) + (_556 * _2504.y);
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
        float3 orm = (((metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2526, qduv1, qduv2).xyz * w.x) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2537, qduv1, qduv2).xyz * w.y)) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2547, qduv1, qduv2).xyz * w.z)) + (metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2557, qduv1, qduv2).xyz * w.w);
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
    float3 _5000 = input_worldPosition;
    float3 _5001 = input_worldNormal;
    float2 _5002 = input_texcoord;
    float2 _5004 = input_texcoord1;
    float2 _5005 = input_texcoord2;
    float2 _5006 = input_texcoord3;
    float3 _2760;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2824 = abs(draw_lightmap.x) - 1.0f;
            float2 _2826;
            do
            {
                if (_2824 > 2.5f)
                {
                    _2826 = _5006;
                    break;
                }
                if (_2824 > 1.5f)
                {
                    _2826 = _5005;
                    break;
                }
                if (_2824 > 0.5f)
                {
                    _2826 = _5004;
                    break;
                }
                _2826 = _5002;
                break;
            } while(false);
            float2 _2810 = (_2826 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2849;
            if (draw_lightmap.x < 0.0f)
            {
                _2849 = float2(_2810.x, 1.0f - _2810.y);
            }
            else
            {
                _2849 = _2810;
            }
            _2760 = lightmapImage.Sample(_lightmapImage_sampler, _2849).xyz * draw_lightmap.y;
            break;
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            float3 _2761;
            if (dot(_5001, _5001) > 0.0f)
            {
                _2761 = normalize(_5001);
            }
            else
            {
                _2761 = float3(0.0f, 1.0f, 0.0f);
            }
            int _2885 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2889 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2898 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2900 = _2885 - 1;
            int _2902 = _2889 - 1;
            float3 _2905 = clamp((_5000 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2898), float(_2900), float(_2902));
            int _2909 = clamp(int(floor(_2905.x)), 0, _2898);
            int _2913 = clamp(int(floor(_2905.y)), 0, _2900);
            int _2917 = clamp(int(floor(_2905.z)), 0, _2902);
            int _2919 = min((_2909 + 1), _2898);
            int _2921 = min((_2913 + 1), _2900);
            int _2923 = min((_2917 + 1), _2902);
            float3 _2928 = _2905 - float3(float(_2909), float(_2913), float(_2917));
            int _2954 = (_2917 * _2885) + _2913;
            int _2950;
            if (draw_probeGrid.z > 0.5f)
            {
                _2950 = ((_2885 * _2889) - 1) - _2954;
            }
            else
            {
                _2950 = _2954;
            }
            int _2962 = _2909 * 7;
            float4 _2967 = probeVolumeImage.Load(int3(int2(_2962, _2950), 0));
            float4 _2974 = probeVolumeImage.Load(int3(int2(_2962 + 1, _2950), 0));
            float4 _2981 = probeVolumeImage.Load(int3(int2(_2962 + 2, _2950), 0));
            float4 _2988 = probeVolumeImage.Load(int3(int2(_2962 + 3, _2950), 0));
            float4 _2995 = probeVolumeImage.Load(int3(int2(_2962 + 4, _2950), 0));
            float4 _3002 = probeVolumeImage.Load(int3(int2(_2962 + 5, _2950), 0));
            float _3038 = 1.09254801273345947265625f * _2761.x;
            float3 _3068 = max(((((((((_2967.xyz * 0.2820949852466583251953125f) + (float3(_2967.w, _2974.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_2974.zw, _2981.x) * (0.48860299587249755859375f * _2761.z))) + (_2981.yzw * (0.48860299587249755859375f * _2761.x))) + (_2988.xyz * (_3038 * _2761.y))) + (float3(_2988.w, _2995.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_2995.zw, _3002.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3002.yzw * (_3038 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_2962 + 6, _2950), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3073 = (_2917 * _2885) + _2913;
            int _3069;
            if (draw_probeGrid.z > 0.5f)
            {
                _3069 = ((_2885 * _2889) - 1) - _3073;
            }
            else
            {
                _3069 = _3073;
            }
            int _3081 = _2919 * 7;
            float4 _3086 = probeVolumeImage.Load(int3(int2(_3081, _3069), 0));
            float4 _3093 = probeVolumeImage.Load(int3(int2(_3081 + 1, _3069), 0));
            float4 _3100 = probeVolumeImage.Load(int3(int2(_3081 + 2, _3069), 0));
            float4 _3107 = probeVolumeImage.Load(int3(int2(_3081 + 3, _3069), 0));
            float4 _3114 = probeVolumeImage.Load(int3(int2(_3081 + 4, _3069), 0));
            float4 _3121 = probeVolumeImage.Load(int3(int2(_3081 + 5, _3069), 0));
            float _3157 = 1.09254801273345947265625f * _2761.x;
            float3 _3187 = max(((((((((_3086.xyz * 0.2820949852466583251953125f) + (float3(_3086.w, _3093.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3093.zw, _3100.x) * (0.48860299587249755859375f * _2761.z))) + (_3100.yzw * (0.48860299587249755859375f * _2761.x))) + (_3107.xyz * (_3157 * _2761.y))) + (float3(_3107.w, _3114.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3114.zw, _3121.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3121.yzw * (_3157 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3081 + 6, _3069), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3192 = (_2917 * _2885) + _2921;
            int _3188;
            if (draw_probeGrid.z > 0.5f)
            {
                _3188 = ((_2885 * _2889) - 1) - _3192;
            }
            else
            {
                _3188 = _3192;
            }
            int _3200 = _2909 * 7;
            float4 _3205 = probeVolumeImage.Load(int3(int2(_3200, _3188), 0));
            float4 _3212 = probeVolumeImage.Load(int3(int2(_3200 + 1, _3188), 0));
            float4 _3219 = probeVolumeImage.Load(int3(int2(_3200 + 2, _3188), 0));
            float4 _3226 = probeVolumeImage.Load(int3(int2(_3200 + 3, _3188), 0));
            float4 _3233 = probeVolumeImage.Load(int3(int2(_3200 + 4, _3188), 0));
            float4 _3240 = probeVolumeImage.Load(int3(int2(_3200 + 5, _3188), 0));
            float _3276 = 1.09254801273345947265625f * _2761.x;
            float3 _3306 = max(((((((((_3205.xyz * 0.2820949852466583251953125f) + (float3(_3205.w, _3212.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3212.zw, _3219.x) * (0.48860299587249755859375f * _2761.z))) + (_3219.yzw * (0.48860299587249755859375f * _2761.x))) + (_3226.xyz * (_3276 * _2761.y))) + (float3(_3226.w, _3233.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3233.zw, _3240.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3240.yzw * (_3276 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3200 + 6, _3188), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3311 = (_2917 * _2885) + _2921;
            int _3307;
            if (draw_probeGrid.z > 0.5f)
            {
                _3307 = ((_2885 * _2889) - 1) - _3311;
            }
            else
            {
                _3307 = _3311;
            }
            int _3319 = _2919 * 7;
            float4 _3324 = probeVolumeImage.Load(int3(int2(_3319, _3307), 0));
            float4 _3331 = probeVolumeImage.Load(int3(int2(_3319 + 1, _3307), 0));
            float4 _3338 = probeVolumeImage.Load(int3(int2(_3319 + 2, _3307), 0));
            float4 _3345 = probeVolumeImage.Load(int3(int2(_3319 + 3, _3307), 0));
            float4 _3352 = probeVolumeImage.Load(int3(int2(_3319 + 4, _3307), 0));
            float4 _3359 = probeVolumeImage.Load(int3(int2(_3319 + 5, _3307), 0));
            float _3395 = 1.09254801273345947265625f * _2761.x;
            float3 _3425 = max(((((((((_3324.xyz * 0.2820949852466583251953125f) + (float3(_3324.w, _3331.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3331.zw, _3338.x) * (0.48860299587249755859375f * _2761.z))) + (_3338.yzw * (0.48860299587249755859375f * _2761.x))) + (_3345.xyz * (_3395 * _2761.y))) + (float3(_3345.w, _3352.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3352.zw, _3359.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3359.yzw * (_3395 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3319 + 6, _3307), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3430 = (_2923 * _2885) + _2913;
            int _3426;
            if (draw_probeGrid.z > 0.5f)
            {
                _3426 = ((_2885 * _2889) - 1) - _3430;
            }
            else
            {
                _3426 = _3430;
            }
            int _3438 = _2909 * 7;
            float4 _3443 = probeVolumeImage.Load(int3(int2(_3438, _3426), 0));
            float4 _3450 = probeVolumeImage.Load(int3(int2(_3438 + 1, _3426), 0));
            float4 _3457 = probeVolumeImage.Load(int3(int2(_3438 + 2, _3426), 0));
            float4 _3464 = probeVolumeImage.Load(int3(int2(_3438 + 3, _3426), 0));
            float4 _3471 = probeVolumeImage.Load(int3(int2(_3438 + 4, _3426), 0));
            float4 _3478 = probeVolumeImage.Load(int3(int2(_3438 + 5, _3426), 0));
            float _3514 = 1.09254801273345947265625f * _2761.x;
            float3 _3544 = max(((((((((_3443.xyz * 0.2820949852466583251953125f) + (float3(_3443.w, _3450.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3450.zw, _3457.x) * (0.48860299587249755859375f * _2761.z))) + (_3457.yzw * (0.48860299587249755859375f * _2761.x))) + (_3464.xyz * (_3514 * _2761.y))) + (float3(_3464.w, _3471.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3471.zw, _3478.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3478.yzw * (_3514 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3438 + 6, _3426), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3549 = (_2923 * _2885) + _2913;
            int _3545;
            if (draw_probeGrid.z > 0.5f)
            {
                _3545 = ((_2885 * _2889) - 1) - _3549;
            }
            else
            {
                _3545 = _3549;
            }
            int _3557 = _2919 * 7;
            float4 _3562 = probeVolumeImage.Load(int3(int2(_3557, _3545), 0));
            float4 _3569 = probeVolumeImage.Load(int3(int2(_3557 + 1, _3545), 0));
            float4 _3576 = probeVolumeImage.Load(int3(int2(_3557 + 2, _3545), 0));
            float4 _3583 = probeVolumeImage.Load(int3(int2(_3557 + 3, _3545), 0));
            float4 _3590 = probeVolumeImage.Load(int3(int2(_3557 + 4, _3545), 0));
            float4 _3597 = probeVolumeImage.Load(int3(int2(_3557 + 5, _3545), 0));
            float _3633 = 1.09254801273345947265625f * _2761.x;
            float3 _3663 = max(((((((((_3562.xyz * 0.2820949852466583251953125f) + (float3(_3562.w, _3569.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3569.zw, _3576.x) * (0.48860299587249755859375f * _2761.z))) + (_3576.yzw * (0.48860299587249755859375f * _2761.x))) + (_3583.xyz * (_3633 * _2761.y))) + (float3(_3583.w, _3590.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3590.zw, _3597.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3597.yzw * (_3633 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3557 + 6, _3545), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3668 = (_2923 * _2885) + _2921;
            int _3664;
            if (draw_probeGrid.z > 0.5f)
            {
                _3664 = ((_2885 * _2889) - 1) - _3668;
            }
            else
            {
                _3664 = _3668;
            }
            int _3676 = _2909 * 7;
            float4 _3681 = probeVolumeImage.Load(int3(int2(_3676, _3664), 0));
            float4 _3688 = probeVolumeImage.Load(int3(int2(_3676 + 1, _3664), 0));
            float4 _3695 = probeVolumeImage.Load(int3(int2(_3676 + 2, _3664), 0));
            float4 _3702 = probeVolumeImage.Load(int3(int2(_3676 + 3, _3664), 0));
            float4 _3709 = probeVolumeImage.Load(int3(int2(_3676 + 4, _3664), 0));
            float4 _3716 = probeVolumeImage.Load(int3(int2(_3676 + 5, _3664), 0));
            float _3752 = 1.09254801273345947265625f * _2761.x;
            float3 _3782 = max(((((((((_3681.xyz * 0.2820949852466583251953125f) + (float3(_3681.w, _3688.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3688.zw, _3695.x) * (0.48860299587249755859375f * _2761.z))) + (_3695.yzw * (0.48860299587249755859375f * _2761.x))) + (_3702.xyz * (_3752 * _2761.y))) + (float3(_3702.w, _3709.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3709.zw, _3716.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3716.yzw * (_3752 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3676 + 6, _3664), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            int _3787 = (_2923 * _2885) + _2921;
            int _3783;
            if (draw_probeGrid.z > 0.5f)
            {
                _3783 = ((_2885 * _2889) - 1) - _3787;
            }
            else
            {
                _3783 = _3787;
            }
            int _3795 = _2919 * 7;
            float4 _3800 = probeVolumeImage.Load(int3(int2(_3795, _3783), 0));
            float4 _3807 = probeVolumeImage.Load(int3(int2(_3795 + 1, _3783), 0));
            float4 _3814 = probeVolumeImage.Load(int3(int2(_3795 + 2, _3783), 0));
            float4 _3821 = probeVolumeImage.Load(int3(int2(_3795 + 3, _3783), 0));
            float4 _3828 = probeVolumeImage.Load(int3(int2(_3795 + 4, _3783), 0));
            float4 _3835 = probeVolumeImage.Load(int3(int2(_3795 + 5, _3783), 0));
            float _3871 = 1.09254801273345947265625f * _2761.x;
            float3 _3901 = max(((((((((_3800.xyz * 0.2820949852466583251953125f) + (float3(_3800.w, _3807.xy) * (0.48860299587249755859375f * _2761.y))) + (float3(_3807.zw, _3814.x) * (0.48860299587249755859375f * _2761.z))) + (_3814.yzw * (0.48860299587249755859375f * _2761.x))) + (_3821.xyz * (_3871 * _2761.y))) + (float3(_3821.w, _3828.xy) * ((1.09254801273345947265625f * _2761.y) * _2761.z))) + (float3(_3828.zw, _3835.x) * (0.3153919875621795654296875f * (((3.0f * _2761.z) * _2761.z) - 1.0f)))) + (_3835.yzw * (_3871 * _2761.z))) + (probeVolumeImage.Load(int3(int2(_3795 + 6, _3783), 0)).xyz * (0.546274006366729736328125f * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), 0.0f.xxx);
            float3 _2938 = _2928.x.xxx;
            float3 _2944 = _2928.y.xxx;
            _2760 = lerp(lerp(lerp(_3068, _3187, _2938), lerp(_3306, _3425, _2938), _2944), lerp(lerp(_3544, _3663, _2938), lerp(_3782, _3901, _2938), _2944), _2928.z.xxx);
            break;
        }
        _2760 = draw_environment.data[0].xyz;
        break;
    } while(false);
    int _3909 = int(draw_environment.data[0].w);
    float3 diffuseTint = albedo * (1.0f - (metal * 0.85000002384185791015625f));
    float3 _1171 = lerp(1.0f.xxx, albedo, metal.xxx);
    shadowed = false;
    float mainSunMask = 0.0f;
    int i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
    bool _37;
    float vis;
    float mainSunMask_1;
    float3 _3910;
    float _3911;
    float _3978;
    bool _3979;
    int _3980;
    int _3981;
    float _3982;
    float _3983;
    float4x4 _3984;
    bool _3985;
    bool _3986;
    bool _3987;
    float _3988;
    float4x4 _3989;
    float _4385;
    bool _4386;
    float _4588;
    bool _4589;
    float2 _4790;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3909)
        {
            break;
        }
        int _3914 = 2 * i;
        int _3915 = 4 + _3914;
        bool _3920 = draw_environment.data[_3915].w > 0.0f;
        if (_3920)
        {
            _3910 = draw_environment.data[_3915].xyz - input_worldPosition;
        }
        else
        {
            _3910 = draw_environment.data[_3915].xyz;
        }
        float _3929 = max(length(_3910), 9.9999999747524270787835121154785e-07f);
        float3 L = _3910 / _3929.xxx;
        if (_3920)
        {
            _3911 = max(1.0f - (_3929 / draw_environment.data[_3915].w), 0.0f);
        }
        else
        {
            _3911 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3911 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3914].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3914].xyz * _3911) * _3911;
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
                float _3994 = clamp(dot(geomN, L), 0.0f, 1.0f);
                float _3996 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = draw_shadow.w == 5.0f;
                }
                if (_3979)
                {
                    int _4014 = int(draw_cascadeShadow.data[13].x);
                    if (_4014 < 2)
                    {
                        _3978 = 1.0f;
                        break;
                    }
                    float4x4 _4375 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _4379 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _4383 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4045 = 1.0f - _3994;
                    float3 _4049 = input_worldPosition + (geomN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4045)));
                    _3980 = 0;
                    for (;;)
                    {
                        if (!(_3980 < 3))
                        {
                            _3981 = -1;
                            _3982 = 0.0f;
                            break;
                        }
                        if (_3980 >= _4014)
                        {
                            _3981 = -1;
                            _3982 = 0.0f;
                            break;
                        }
                        if (_3980 == 0)
                        {
                            _3984 = _4375;
                        }
                        else
                        {
                            if (_3980 == 1)
                            {
                                _3984 = _4379;
                            }
                            else
                            {
                                _3984 = _4383;
                            }
                        }
                        float4 _4074 = mul(_3984, float4(_4049, 1.0f));
                        float _4076 = _4074.w;
                        float3 _4078 = _4074.xyz / _4076.xxx;
                        if (_4076 > 0.0f)
                        {
                            _3979 = abs(_4078.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3979 = false;
                        }
                        if (_3979)
                        {
                            _3985 = abs(_4078.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3985 = false;
                        }
                        if (_3985)
                        {
                            _3986 = _4078.z >= 0.0f;
                        }
                        else
                        {
                            _3986 = false;
                        }
                        if (_3986)
                        {
                            _3987 = _4078.z <= 1.0f;
                        }
                        else
                        {
                            _3987 = false;
                        }
                        if (_3987)
                        {
                            _3981 = _3980;
                            _3982 = max(abs(_4078.x), abs(_4078.y));
                            break;
                        }
                        _3980++;
                        continue;
                    }
                    if (_3981 < 0)
                    {
                        _3978 = 1.0f;
                        break;
                    }
                    float _4128 = draw_cascadeShadow.data[14].z / float(_4014);
                    float _4133 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4045));
                    bool _4137 = _3981 == 0;
                    if (_4137)
                    {
                        _3983 = 1.0f;
                    }
                    else
                    {
                        if (_3981 == 1)
                        {
                            _3983 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3983 = 3.0f;
                        }
                    }
                    float _4147 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4045);
                    if (_4137)
                    {
                        _3984 = _4375;
                    }
                    else
                    {
                        if (_3981 == 1)
                        {
                            _3984 = _4379;
                        }
                        else
                        {
                            _3984 = _4383;
                        }
                    }
                    float4 _4167 = float4(draw_cascadeShadow.data[14].x + (float(_3981) * _4128), draw_cascadeShadow.data[14].y, _4128, draw_cascadeShadow.data[14].w);
                    float _4169 = _4133 * _3983;
                    do
                    {
                        float4 _4397 = mul(_3984, float4(input_worldPosition + (geomN * (_4147 * _3983)), 1.0f));
                        float _4399 = _4397.w;
                        float3 _4401 = _4397.xyz / _4399.xxx;
                        if (_4399 <= 0.0f)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            float2 _4405 = abs(_4401.xy);
                            _4386 = any(bool2(_4405.x > 0.99500000476837158203125f.xx.x, _4405.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_4386)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            _4386 = _4401.z < 0.0f;
                        }
                        if (_4386)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            _4386 = _4401.z > 1.0f;
                        }
                        if (_4386)
                        {
                            _4385 = 1.0f;
                            break;
                        }
                        uint _4547_dummy_parameter;
                        uint2 _4547 = spvTextureSize(shadowImage, uint(0), _4547_dummy_parameter);
                        float2 _4554 = float2(float(_4547.x), float(_4547.y));
                        float2 _4427 = _4167.zw * _4554;
                        float2 _4432 = ((_4401.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4427;
                        int _4387 = 0;
                        float _4389 = 0.0f;
                        int _4388 = 0;
                        for (;;)
                        {
                            if (!(_4387 < 8))
                            {
                                break;
                            }
                            float _4557 = float(_4387);
                            float _4563 = (_4557 * 2.3999631404876708984375f) + _3996;
                            float2 _4453 = _4167.xy + (clamp(_4432 + ((float2(cos(_4563), sin(_4563)) * sqrt((_4557 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4427 - 0.5f.xx) / _4554);
                            float _4455 = _4453.y;
                            _4453.y = lerp(_4455, 1.0f - _4455, draw_options.z);
                            float _4570 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4453, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_4570 < (_4401.z - _4169))
                            {
                                _4389 += _4570;
                                _4388++;
                            }
                            _4387++;
                            continue;
                        }
                        if (_4388 == 0)
                        {
                            _4385 = 1.0f;
                            break;
                        }
                        float _4487 = _4401.z;
                        float _4492 = clamp(1.14999997615814208984375f + (max(_4487 - (_4389 / float(_4388)), 0.0f) * (130.0f / _3983)), 1.14999997615814208984375f, 7.5f);
                        _4387 = 0;
                        float _4391 = 0.0f;
                        for (;;)
                        {
                            if (!(_4387 < 16))
                            {
                                break;
                            }
                            float _4573 = float(_4387);
                            float _4579 = (_4573 * 2.3999631404876708984375f) + _3996;
                            float2 _4510 = _4167.xy + (clamp(_4432 + ((float2(cos(_4579), sin(_4579)) * sqrt((_4573 + 0.5f) * 0.0625f)) * _4492), 0.5f.xx, _4427 - 0.5f.xx) / _4554);
                            float _4512 = _4510.y;
                            _4510.y = lerp(_4512, 1.0f - _4512, draw_options.z);
                            if ((_4487 - _4169) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4510, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _4389 = 1.0f;
                            }
                            else
                            {
                                _4389 = 0.0f;
                            }
                            _4387++;
                            _4391 += _4389;
                            continue;
                        }
                        _4385 = 1.0f - (draw_cascadeShadow.data[13].z * (_4391 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3979 = (_3981 + 1) < _4014;
                    }
                    else
                    {
                        _3979 = false;
                    }
                    if (_3979)
                    {
                        float _4188 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3982);
                        if (_4188 > 0.0f)
                        {
                            int _4192 = _3981 + 1;
                            bool _4193 = _4192 == 1;
                            if (_4193)
                            {
                                _3988 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3988 = 3.0f;
                            }
                            if (_4193)
                            {
                                _3989 = _4379;
                            }
                            else
                            {
                                _3989 = _4383;
                            }
                            float4 _4207 = float4(draw_cascadeShadow.data[14].x + (float(_4192) * _4128), draw_cascadeShadow.data[14].y, _4128, draw_cascadeShadow.data[14].w);
                            float _4209 = _4133 * _3988;
                            do
                            {
                                float4 _4600 = mul(_3989, float4(input_worldPosition + (geomN * (_4147 * _3988)), 1.0f));
                                float _4602 = _4600.w;
                                float3 _4604 = _4600.xyz / _4602.xxx;
                                if (_4602 <= 0.0f)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    float2 _4608 = abs(_4604.xy);
                                    _4589 = any(bool2(_4608.x > 0.99500000476837158203125f.xx.x, _4608.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_4589)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    _4589 = _4604.z < 0.0f;
                                }
                                if (_4589)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    _4589 = _4604.z > 1.0f;
                                }
                                if (_4589)
                                {
                                    _4588 = 1.0f;
                                    break;
                                }
                                uint _4750_dummy_parameter;
                                uint2 _4750 = spvTextureSize(shadowImage, uint(0), _4750_dummy_parameter);
                                float2 _4757 = float2(float(_4750.x), float(_4750.y));
                                float2 _4630 = _4207.zw * _4757;
                                float2 _4635 = ((_4604.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4630;
                                int _4590 = 0;
                                float _4592 = 0.0f;
                                int _4591 = 0;
                                for (;;)
                                {
                                    if (!(_4590 < 8))
                                    {
                                        break;
                                    }
                                    float _4760 = float(_4590);
                                    float _4766 = (_4760 * 2.3999631404876708984375f) + _3996;
                                    float2 _4656 = _4207.xy + (clamp(_4635 + ((float2(cos(_4766), sin(_4766)) * sqrt((_4760 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4630 - 0.5f.xx) / _4757);
                                    float _4658 = _4656.y;
                                    _4656.y = lerp(_4658, 1.0f - _4658, draw_options.z);
                                    float _4773 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4656, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4773 < (_4604.z - _4209))
                                    {
                                        _4592 += _4773;
                                        _4591++;
                                    }
                                    _4590++;
                                    continue;
                                }
                                if (_4591 == 0)
                                {
                                    _4588 = 1.0f;
                                    break;
                                }
                                float _4690 = _4604.z;
                                float _4695 = clamp(1.14999997615814208984375f + (max(_4690 - (_4592 / float(_4591)), 0.0f) * (130.0f / _3988)), 1.14999997615814208984375f, 7.5f);
                                _4590 = 0;
                                float _4594 = 0.0f;
                                for (;;)
                                {
                                    if (!(_4590 < 16))
                                    {
                                        break;
                                    }
                                    float _4776 = float(_4590);
                                    float _4782 = (_4776 * 2.3999631404876708984375f) + _3996;
                                    float2 _4713 = _4207.xy + (clamp(_4635 + ((float2(cos(_4782), sin(_4782)) * sqrt((_4776 + 0.5f) * 0.0625f)) * _4695), 0.5f.xx, _4630 - 0.5f.xx) / _4757);
                                    float _4715 = _4713.y;
                                    _4713.y = lerp(_4715, 1.0f - _4715, draw_options.z);
                                    if ((_4690 - _4209) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4713, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4592 = 1.0f;
                                    }
                                    else
                                    {
                                        _4592 = 0.0f;
                                    }
                                    _4590++;
                                    _4594 += _4592;
                                    continue;
                                }
                                _4588 = 1.0f - (draw_cascadeShadow.data[13].z * (_4594 * 0.0625f));
                                break;
                            } while(false);
                            _3978 = lerp(_4385, _4588, _4188);
                            break;
                        }
                    }
                    _3978 = _4385;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = draw_shadow.w == 3.0f;
                }
                if (!_3979)
                {
                    _3978 = 1.0f;
                    break;
                }
                float _4231 = 1.0f - _3994;
                float _4240 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4231));
                float4 _4244 = mul(draw_shadowView, float4(input_worldPosition + (geomN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4231))), 1.0f));
                float _4246 = _4244.w;
                float3 _4248 = _4244.xyz / _4246.xxx;
                if (_4246 <= 0.0f)
                {
                    _3979 = true;
                }
                else
                {
                    float2 _4252 = abs(_4248.xy);
                    _3979 = any(bool2(_4252.x > 0.99500000476837158203125f.xx.x, _4252.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3979)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = _4248.z < 0.0f;
                }
                if (_3979)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = _4248.z > 1.0f;
                }
                if (_3979)
                {
                    _3978 = 1.0f;
                    break;
                }
                float2 _4795 = (_4248.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4790 = float2(_4795.x, 1.0f - _4795.y);
                }
                else
                {
                    _4790 = _4795;
                }
                uint _4814_dummy_parameter;
                uint2 _4814 = spvTextureSize(shadowImage, uint(0), _4814_dummy_parameter);
                float2 _4276 = 1.0f.xx / float2(float(_4814.x), float(_4814.y));
                _3980 = 0;
                _3982 = 0.0f;
                _3981 = 0;
                for (;;)
                {
                    if (!(_3980 < 8))
                    {
                        break;
                    }
                    float _4824 = float(_3980);
                    float _4830 = (_4824 * 2.3999631404876708984375f) + _3996;
                    float _4837 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4790 + (((float2(cos(_4830), sin(_4830)) * sqrt((_4824 + 0.5f) * 0.125f)) * 6.5f) * _4276), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_4837 < (_4248.z - _4240))
                    {
                        _3982 += _4837;
                        _3981++;
                    }
                    _3980++;
                    continue;
                }
                if (_3981 == 0)
                {
                    _3978 = 1.0f;
                    break;
                }
                float _4315 = _4248.z;
                float _4324 = clamp(1.25f + (max(_4315 - (_3982 / float(_3981)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3980 = 0;
                _3983 = 0.0f;
                for (;;)
                {
                    if (!(_3980 < 16))
                    {
                        break;
                    }
                    float _4840 = float(_3980);
                    float _4846 = (_4840 * 2.3999631404876708984375f) + _3996;
                    if ((_4315 - _4240) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4790 + (((float2(cos(_4846), sin(_4846)) * sqrt((_4840 + 0.5f) * 0.0625f)) * _4324) * _4276), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3982 = 1.0f;
                    }
                    else
                    {
                        _3982 = 0.0f;
                    }
                    _3980++;
                    _3983 += _3982;
                    continue;
                }
                _3978 = 1.0f - (draw_shadow.y * (_3983 * 0.0625f));
                break;
            } while(false);
            vis = _3978;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0f) * _3978) * nScale, 0.0f, 1.0f);
        }
        else
        {
            vis = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2205 = max(dot(N, L), 0.0f);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2205) * vis) * nScale);
        specTotal += ((((rad * _1171) * (((pow(max(dot(N, normalize(L + _745)), 0.0f), lerp(72.0f, 12.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * 0.3400000035762786865234375f) * parameters_specularStrength)) * vis) * step(0.001000000047497451305389404296875f, _2205));
        continue;
    }
    float3 _4866 = input_worldPosition - draw_environment.data[2].xyz;
    float _4870 = length(_4866);
    float _4878 = (draw_environment.data[1].w * _4870) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4881 = _4866 / max(_4870, 9.9999999747524270787835121154785e-07f).xxx;
    _4916 = false;
    float3 _4917;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4916 = true;
            _4917 = draw_environment.data[1].xyz;
            break;
        }
        int _4918 = 0;
        float3 _4919;
        for (;;)
        {
            bool _4936_ladder_break = false;
            do
            {
                if (!(_4918 < int(draw_environment.data[0].w)))
                {
                    _4936_ladder_break = true;
                    break;
                }
                int _4947 = 2 * _4918;
                int _4948 = 4 + _4947;
                if (draw_environment.data[_4948].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4919 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4919 = draw_environment.data[_4948].xyz;
                }
                float _4971 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4916 = true;
                _4917 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4947].xyz * draw_environment.data[3].y) * ((1.0f - _4971) / pow(max((1.0f + _4971) - ((2.0f * draw_environment.data[3].z) * dot(_4881, normalize(_4919))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _4936_ladder_break = true;
                break;
            } while(false);
            if (_4936_ladder_break)
            {
                break;
            }
            _4918++;
            continue;
        }
        if (_4916)
        {
            break;
        }
        _4916 = true;
        _4917 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4907 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_buildingSplatFragment = float4(lerp(lerp((lerp(diffuseTint * float3(0.819999992847442626953125f, 0.910000026226043701171875f, 1.10000002384185791015625f), diffuseTint, smoothstep(0.0f, 0.5f, mainSunMask).xxx) * ((lerp((_2760 * float3(1.03999996185302734375f, 0.920000016689300537109375f, 0.7599999904632568359375f)) * 0.7799999713897705078125f, _2760 * float3(0.839999973773956298828125f, 0.959999978542327880859375f, 1.15999996662139892578125f), ((N.y * 0.5f) + 0.5f).xxx) * nScale) + direct)) + specTotal, _4917, (1.0f - exp((-_4878) * _4878)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4907) * _4907)).xxx), 1.0f);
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
