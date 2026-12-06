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

cbuffer StylizedLitParameters_std140 : register(b9, space0)
{
    float parameters_waterY : packoffset(c0);
    int parameters_wetLine : packoffset(c0.y);
    float parameters_specularStrength : packoffset(c0.z);
    float parameters_worldVariation : packoffset(c0.w);
};

Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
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
static float4 entryPointParam_stylizedLitFragment;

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
    float4 entryPointParam_stylizedLitFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _4989 = false;
    float3 _2569 = float3(input_texcoord, 1.0f);
    float _2573 = dot(draw_uvU.xyz, _2569);
    float _2577 = dot(draw_uvV.xyz, _2569);
    float2 _2566;
    if (draw_options.y > 0.0f)
    {
        _2566 = float2(_2573, 1.0f - _2577);
    }
    else
    {
        _2566 = float2(_2573, _2577);
    }
    float3 _2591 = ddx(input_worldPosition);
    float3 _2598 = ddy(input_worldPosition);
    float3 _2595 = -_2598;
    float2 _2601 = ddx(_2566);
    float2 _2608 = ddy(_2566);
    float2 _2605 = -_2608;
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
        geomN = normalize(cross(_2591, _2595));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _304 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    bool hasNormal_1 = abs(draw_mapFlags.y) > 0.5f;
    float nScale;
    if (draw_physical.x > 0.5f)
    {
        nScale = draw_physical.w;
    }
    else
    {
        nScale = 1.0f;
    }
    float pomScale;
    if (draw_physical.x > 0.5f)
    {
        pomScale = clamp(draw_emission.w, 0.0f, 2.0f);
    }
    else
    {
        pomScale = 0.699999988079071044921875f;
    }
    float3 N;
    float3 T;
    float3 B;
    float mapDepth;
    float curLayer;
    int i;
    float2 curUV;
    bool hasNormal;
    if (hasNormal_1)
    {
        float3 _341 = cross(_2595, geomN);
        float3 _343 = cross(geomN, _2591);
        float3 T_1 = (_341 * _2601.x) + (_343 * _2605.x);
        float3 B_1 = (_341 * _2601.y) + (_343 * _2605.y);
        float _356 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_356 > 1.0000000133514319600180897396058e-10f)
        {
            float _360 = rsqrt(_356);
            float3 T_2 = T_1 * _360;
            float3 B_2 = B_1 * _360;
            float pomDepth = pomScale * 0.01400000043213367462158203125f;
            if (pomDepth > 0.0005000000237487256526947021484375f)
            {
                float2 deltaUV = ((float2(dot(T_2, _304), dot(B_2, _304)) / max(abs(dot(geomN, _304)), 0.449999988079071044921875f).xx) * pomDepth) * 0.16666667163372039794921875f.xx;
                float2 _2626;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2626 = float2(_2566.x, 1.0f - _2566.y);
                }
                else
                {
                    _2626 = _2566;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2626, _2601, _2605).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2566;
                float2 _2638;
                for (;;)
                {
                    if (!(i < 6))
                    {
                        break;
                    }
                    if (curLayer >= mapDepth)
                    {
                        break;
                    }
                    float2 curUV_1 = curUV - deltaUV;
                    if (draw_mapFlags.y < 0.0f)
                    {
                        _2638 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _2638 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2638, _2601, _2605).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2650;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2650 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _2650 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _2650, _2601, _2605).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2566;
            }
            float2 _2662;
            if (draw_mapFlags.y < 0.0f)
            {
                _2662 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _2662 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _2662, _2601, _2605);
            float curH = _sampled.w;
            float2 _486 = ((_sampled.xy * 2.0f) - 1.0f.xx) * (nScale * 1.5499999523162841796875f);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _486.x) + (B_2 * _486.y)) + (geomN * max((_sampled.z * 2.0f) - 1.0f, 0.25f)));
            mapDepth = lerp(0.839999973773956298828125f, 1.03999996185302734375f, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2566;
            hasNormal = false;
            N = geomN;
            mapDepth = 1.0f;
            curLayer = 0.5f;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2566;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0f;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2601, _2605);
    bool isFoliageCard;
    if (draw_attributes.z > 0.0f)
    {
        isFoliageCard = texel.w > 0.0f;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        float4 _556 = texel;
        float3 _561 = _556.xyz / _556.w.xxx;
        float4 _5098 = _556;
        _5098.x = _561.x;
        _5098.y = _561.y;
        _5098.z = _561.z;
        texel = _5098;
    }
    float alpha = (draw_tint.w * texel.w) * input_vertexColor.w;
    if (draw_material.x == 1.0f)
    {
        isFoliageCard = alpha < draw_material.y;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        discard;
    }
    float3 albedo_1 = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float3 albedo;
    if (parameters_worldVariation > 0.0f)
    {
        float2 _621 = (input_worldPosition.xz * 0.0900000035762786865234375f) + float2(input_worldPosition.y * 0.14000000059604644775390625f, 3.099999904632568359375f);
        float2 _2676 = floor(_621);
        float2 _2677 = frac(_621);
        float2 _2682 = (_2677 * _2677) * (3.0f.xx - (_2677 * 2.0f));
        float2 _2698 = frac(_2676 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2703 = _2698 + dot(_2698, _2698 + 45.31999969482421875f.xx).xx;
        float2 _2711 = frac((_2676 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2716 = _2711 + dot(_2711, _2711 + 45.31999969482421875f.xx).xx;
        float2 _2724 = frac((_2676 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2729 = _2724 + dot(_2724, _2724 + 45.31999969482421875f.xx).xx;
        float2 _2737 = frac((_2676 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2742 = _2737 + dot(_2737, _2737 + 45.31999969482421875f.xx).xx;
        float _2690 = _2682.x;
        float2 _677 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _2749 = floor(_677);
        float2 _2750 = frac(_677);
        float2 _2755 = (_2750 * _2750) * (3.0f.xx - (_2750 * 2.0f));
        float2 _2771 = frac(_2749 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2776 = _2771 + dot(_2771, _2771 + 45.31999969482421875f.xx).xx;
        float2 _2784 = frac((_2749 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2789 = _2784 + dot(_2784, _2784 + 45.31999969482421875f.xx).xx;
        float2 _2797 = frac((_2749 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2802 = _2797 + dot(_2797, _2797 + 45.31999969482421875f.xx).xx;
        float2 _2810 = frac((_2749 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2815 = _2810 + dot(_2810, _2810 + 45.31999969482421875f.xx).xx;
        float _2763 = _2755.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2703.x * _2703.y), frac(_2716.x * _2716.y), _2690), lerp(frac(_2729.x * _2729.y), frac(_2742.x * _2742.y), _2690), _2682.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2776.x * _2776.y), frac(_2789.x * _2789.y), _2763), lerp(frac(_2802.x * _2802.y), frac(_2815.x * _2815.y), _2763), _2755.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
    }
    else
    {
        albedo = albedo_1;
    }
    float rough;
    if (draw_physical.x > 0.5f)
    {
        rough = draw_physical.z;
    }
    else
    {
        rough = 0.7200000286102294921875f;
    }
    if (parameters_wetLine != 0)
    {
        float wet = 1.0f - smoothstep(-0.07999999821186065673828125f, 0.36000001430511474609375f, input_worldPosition.y - parameters_waterY);
        rough = lerp(rough, 0.14000000059604644775390625f, wet);
        albedo *= lerp(1.0f, 0.62000000476837158203125f, wet);
    }
    if (draw_material.x == 1.0f)
    {
        isFoliageCard = !hasNormal;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        N = normalize(lerp(N, float3(0.0f, 1.0f, 0.0f), 0.64999997615814208984375f.xxx));
    }
    float3 _5073 = input_worldPosition;
    float3 _5074 = input_worldNormal;
    float2 _5075 = input_texcoord;
    float2 _5077 = input_texcoord1;
    float2 _5078 = input_texcoord2;
    float2 _5079 = input_texcoord3;
    float3 _2821;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2885 = abs(draw_lightmap.x) - 1.0f;
            float2 _2887;
            do
            {
                if (_2885 > 2.5f)
                {
                    _2887 = _5079;
                    break;
                }
                if (_2885 > 1.5f)
                {
                    _2887 = _5078;
                    break;
                }
                if (_2885 > 0.5f)
                {
                    _2887 = _5077;
                    break;
                }
                _2887 = _5075;
                break;
            } while(false);
            float2 _2871 = (_2887 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2910;
            if (draw_lightmap.x < 0.0f)
            {
                _2910 = float2(_2871.x, 1.0f - _2871.y);
            }
            else
            {
                _2910 = _2871;
            }
            _2821 = lightmapImage.Sample(_lightmapImage_sampler, _2910).xyz * draw_lightmap.y;
            break;
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            float3 _2822;
            if (dot(_5074, _5074) > 0.0f)
            {
                _2822 = normalize(_5074);
            }
            else
            {
                _2822 = float3(0.0f, 1.0f, 0.0f);
            }
            int _2946 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2950 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2959 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2961 = _2946 - 1;
            int _2963 = _2950 - 1;
            float3 _2966 = clamp((_5073 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2959), float(_2961), float(_2963));
            int _2970 = clamp(int(floor(_2966.x)), 0, _2959);
            int _2974 = clamp(int(floor(_2966.y)), 0, _2961);
            int _2978 = clamp(int(floor(_2966.z)), 0, _2963);
            int _2980 = min((_2970 + 1), _2959);
            int _2982 = min((_2974 + 1), _2961);
            int _2984 = min((_2978 + 1), _2963);
            float3 _2989 = _2966 - float3(float(_2970), float(_2974), float(_2978));
            int _3015 = (_2978 * _2946) + _2974;
            int _3011;
            if (draw_probeGrid.z > 0.5f)
            {
                _3011 = ((_2946 * _2950) - 1) - _3015;
            }
            else
            {
                _3011 = _3015;
            }
            int _3023 = _2970 * 7;
            float4 _3028 = probeVolumeImage.Load(int3(int2(_3023, _3011), 0));
            float4 _3035 = probeVolumeImage.Load(int3(int2(_3023 + 1, _3011), 0));
            float4 _3042 = probeVolumeImage.Load(int3(int2(_3023 + 2, _3011), 0));
            float4 _3049 = probeVolumeImage.Load(int3(int2(_3023 + 3, _3011), 0));
            float4 _3056 = probeVolumeImage.Load(int3(int2(_3023 + 4, _3011), 0));
            float4 _3063 = probeVolumeImage.Load(int3(int2(_3023 + 5, _3011), 0));
            float _3099 = 1.09254801273345947265625f * _2822.x;
            float3 _3129 = max(((((((((_3028.xyz * 0.2820949852466583251953125f) + (float3(_3028.w, _3035.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3035.zw, _3042.x) * (0.48860299587249755859375f * _2822.z))) + (_3042.yzw * (0.48860299587249755859375f * _2822.x))) + (_3049.xyz * (_3099 * _2822.y))) + (float3(_3049.w, _3056.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3056.zw, _3063.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3063.yzw * (_3099 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3023 + 6, _3011), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3134 = (_2978 * _2946) + _2974;
            int _3130;
            if (draw_probeGrid.z > 0.5f)
            {
                _3130 = ((_2946 * _2950) - 1) - _3134;
            }
            else
            {
                _3130 = _3134;
            }
            int _3142 = _2980 * 7;
            float4 _3147 = probeVolumeImage.Load(int3(int2(_3142, _3130), 0));
            float4 _3154 = probeVolumeImage.Load(int3(int2(_3142 + 1, _3130), 0));
            float4 _3161 = probeVolumeImage.Load(int3(int2(_3142 + 2, _3130), 0));
            float4 _3168 = probeVolumeImage.Load(int3(int2(_3142 + 3, _3130), 0));
            float4 _3175 = probeVolumeImage.Load(int3(int2(_3142 + 4, _3130), 0));
            float4 _3182 = probeVolumeImage.Load(int3(int2(_3142 + 5, _3130), 0));
            float _3218 = 1.09254801273345947265625f * _2822.x;
            float3 _3248 = max(((((((((_3147.xyz * 0.2820949852466583251953125f) + (float3(_3147.w, _3154.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3154.zw, _3161.x) * (0.48860299587249755859375f * _2822.z))) + (_3161.yzw * (0.48860299587249755859375f * _2822.x))) + (_3168.xyz * (_3218 * _2822.y))) + (float3(_3168.w, _3175.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3175.zw, _3182.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3182.yzw * (_3218 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3142 + 6, _3130), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3253 = (_2978 * _2946) + _2982;
            int _3249;
            if (draw_probeGrid.z > 0.5f)
            {
                _3249 = ((_2946 * _2950) - 1) - _3253;
            }
            else
            {
                _3249 = _3253;
            }
            int _3261 = _2970 * 7;
            float4 _3266 = probeVolumeImage.Load(int3(int2(_3261, _3249), 0));
            float4 _3273 = probeVolumeImage.Load(int3(int2(_3261 + 1, _3249), 0));
            float4 _3280 = probeVolumeImage.Load(int3(int2(_3261 + 2, _3249), 0));
            float4 _3287 = probeVolumeImage.Load(int3(int2(_3261 + 3, _3249), 0));
            float4 _3294 = probeVolumeImage.Load(int3(int2(_3261 + 4, _3249), 0));
            float4 _3301 = probeVolumeImage.Load(int3(int2(_3261 + 5, _3249), 0));
            float _3337 = 1.09254801273345947265625f * _2822.x;
            float3 _3367 = max(((((((((_3266.xyz * 0.2820949852466583251953125f) + (float3(_3266.w, _3273.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3273.zw, _3280.x) * (0.48860299587249755859375f * _2822.z))) + (_3280.yzw * (0.48860299587249755859375f * _2822.x))) + (_3287.xyz * (_3337 * _2822.y))) + (float3(_3287.w, _3294.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3294.zw, _3301.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3301.yzw * (_3337 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3261 + 6, _3249), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3372 = (_2978 * _2946) + _2982;
            int _3368;
            if (draw_probeGrid.z > 0.5f)
            {
                _3368 = ((_2946 * _2950) - 1) - _3372;
            }
            else
            {
                _3368 = _3372;
            }
            int _3380 = _2980 * 7;
            float4 _3385 = probeVolumeImage.Load(int3(int2(_3380, _3368), 0));
            float4 _3392 = probeVolumeImage.Load(int3(int2(_3380 + 1, _3368), 0));
            float4 _3399 = probeVolumeImage.Load(int3(int2(_3380 + 2, _3368), 0));
            float4 _3406 = probeVolumeImage.Load(int3(int2(_3380 + 3, _3368), 0));
            float4 _3413 = probeVolumeImage.Load(int3(int2(_3380 + 4, _3368), 0));
            float4 _3420 = probeVolumeImage.Load(int3(int2(_3380 + 5, _3368), 0));
            float _3456 = 1.09254801273345947265625f * _2822.x;
            float3 _3486 = max(((((((((_3385.xyz * 0.2820949852466583251953125f) + (float3(_3385.w, _3392.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3392.zw, _3399.x) * (0.48860299587249755859375f * _2822.z))) + (_3399.yzw * (0.48860299587249755859375f * _2822.x))) + (_3406.xyz * (_3456 * _2822.y))) + (float3(_3406.w, _3413.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3413.zw, _3420.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3420.yzw * (_3456 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3380 + 6, _3368), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3491 = (_2984 * _2946) + _2974;
            int _3487;
            if (draw_probeGrid.z > 0.5f)
            {
                _3487 = ((_2946 * _2950) - 1) - _3491;
            }
            else
            {
                _3487 = _3491;
            }
            int _3499 = _2970 * 7;
            float4 _3504 = probeVolumeImage.Load(int3(int2(_3499, _3487), 0));
            float4 _3511 = probeVolumeImage.Load(int3(int2(_3499 + 1, _3487), 0));
            float4 _3518 = probeVolumeImage.Load(int3(int2(_3499 + 2, _3487), 0));
            float4 _3525 = probeVolumeImage.Load(int3(int2(_3499 + 3, _3487), 0));
            float4 _3532 = probeVolumeImage.Load(int3(int2(_3499 + 4, _3487), 0));
            float4 _3539 = probeVolumeImage.Load(int3(int2(_3499 + 5, _3487), 0));
            float _3575 = 1.09254801273345947265625f * _2822.x;
            float3 _3605 = max(((((((((_3504.xyz * 0.2820949852466583251953125f) + (float3(_3504.w, _3511.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3511.zw, _3518.x) * (0.48860299587249755859375f * _2822.z))) + (_3518.yzw * (0.48860299587249755859375f * _2822.x))) + (_3525.xyz * (_3575 * _2822.y))) + (float3(_3525.w, _3532.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3532.zw, _3539.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3539.yzw * (_3575 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3499 + 6, _3487), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3610 = (_2984 * _2946) + _2974;
            int _3606;
            if (draw_probeGrid.z > 0.5f)
            {
                _3606 = ((_2946 * _2950) - 1) - _3610;
            }
            else
            {
                _3606 = _3610;
            }
            int _3618 = _2980 * 7;
            float4 _3623 = probeVolumeImage.Load(int3(int2(_3618, _3606), 0));
            float4 _3630 = probeVolumeImage.Load(int3(int2(_3618 + 1, _3606), 0));
            float4 _3637 = probeVolumeImage.Load(int3(int2(_3618 + 2, _3606), 0));
            float4 _3644 = probeVolumeImage.Load(int3(int2(_3618 + 3, _3606), 0));
            float4 _3651 = probeVolumeImage.Load(int3(int2(_3618 + 4, _3606), 0));
            float4 _3658 = probeVolumeImage.Load(int3(int2(_3618 + 5, _3606), 0));
            float _3694 = 1.09254801273345947265625f * _2822.x;
            float3 _3724 = max(((((((((_3623.xyz * 0.2820949852466583251953125f) + (float3(_3623.w, _3630.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3630.zw, _3637.x) * (0.48860299587249755859375f * _2822.z))) + (_3637.yzw * (0.48860299587249755859375f * _2822.x))) + (_3644.xyz * (_3694 * _2822.y))) + (float3(_3644.w, _3651.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3651.zw, _3658.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3658.yzw * (_3694 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3618 + 6, _3606), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3729 = (_2984 * _2946) + _2982;
            int _3725;
            if (draw_probeGrid.z > 0.5f)
            {
                _3725 = ((_2946 * _2950) - 1) - _3729;
            }
            else
            {
                _3725 = _3729;
            }
            int _3737 = _2970 * 7;
            float4 _3742 = probeVolumeImage.Load(int3(int2(_3737, _3725), 0));
            float4 _3749 = probeVolumeImage.Load(int3(int2(_3737 + 1, _3725), 0));
            float4 _3756 = probeVolumeImage.Load(int3(int2(_3737 + 2, _3725), 0));
            float4 _3763 = probeVolumeImage.Load(int3(int2(_3737 + 3, _3725), 0));
            float4 _3770 = probeVolumeImage.Load(int3(int2(_3737 + 4, _3725), 0));
            float4 _3777 = probeVolumeImage.Load(int3(int2(_3737 + 5, _3725), 0));
            float _3813 = 1.09254801273345947265625f * _2822.x;
            float3 _3843 = max(((((((((_3742.xyz * 0.2820949852466583251953125f) + (float3(_3742.w, _3749.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3749.zw, _3756.x) * (0.48860299587249755859375f * _2822.z))) + (_3756.yzw * (0.48860299587249755859375f * _2822.x))) + (_3763.xyz * (_3813 * _2822.y))) + (float3(_3763.w, _3770.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3770.zw, _3777.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3777.yzw * (_3813 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3737 + 6, _3725), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            int _3848 = (_2984 * _2946) + _2982;
            int _3844;
            if (draw_probeGrid.z > 0.5f)
            {
                _3844 = ((_2946 * _2950) - 1) - _3848;
            }
            else
            {
                _3844 = _3848;
            }
            int _3856 = _2980 * 7;
            float4 _3861 = probeVolumeImage.Load(int3(int2(_3856, _3844), 0));
            float4 _3868 = probeVolumeImage.Load(int3(int2(_3856 + 1, _3844), 0));
            float4 _3875 = probeVolumeImage.Load(int3(int2(_3856 + 2, _3844), 0));
            float4 _3882 = probeVolumeImage.Load(int3(int2(_3856 + 3, _3844), 0));
            float4 _3889 = probeVolumeImage.Load(int3(int2(_3856 + 4, _3844), 0));
            float4 _3896 = probeVolumeImage.Load(int3(int2(_3856 + 5, _3844), 0));
            float _3932 = 1.09254801273345947265625f * _2822.x;
            float3 _3962 = max(((((((((_3861.xyz * 0.2820949852466583251953125f) + (float3(_3861.w, _3868.xy) * (0.48860299587249755859375f * _2822.y))) + (float3(_3868.zw, _3875.x) * (0.48860299587249755859375f * _2822.z))) + (_3875.yzw * (0.48860299587249755859375f * _2822.x))) + (_3882.xyz * (_3932 * _2822.y))) + (float3(_3882.w, _3889.xy) * ((1.09254801273345947265625f * _2822.y) * _2822.z))) + (float3(_3889.zw, _3896.x) * (0.3153919875621795654296875f * (((3.0f * _2822.z) * _2822.z) - 1.0f)))) + (_3896.yzw * (_3932 * _2822.z))) + (probeVolumeImage.Load(int3(int2(_3856 + 6, _3844), 0)).xyz * (0.546274006366729736328125f * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), 0.0f.xxx);
            float3 _2999 = _2989.x.xxx;
            float3 _3005 = _2989.y.xxx;
            _2821 = lerp(lerp(lerp(_3129, _3248, _2999), lerp(_3367, _3486, _2999), _3005), lerp(lerp(_3605, _3724, _2999), lerp(_3843, _3962, _2999), _3005), _2989.z.xxx);
            break;
        }
        _2821 = draw_environment.data[0].xyz;
        break;
    } while(false);
    int _3970 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
    bool _41;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _45;
    bool _46;
    float wrap;
    float3 _3971;
    float _3972;
    float _4039;
    bool _4040;
    int _4041;
    int _4042;
    float _4043;
    float _4044;
    float4x4 _4045;
    bool _4046;
    bool _4047;
    bool _4048;
    float _4049;
    float4x4 _4050;
    float _4446;
    bool _4447;
    float _4649;
    bool _4650;
    float2 _4851;
    float2 _4915;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3970)
        {
            break;
        }
        int _3975 = 2 * i;
        int _3976 = 4 + _3975;
        bool _3981 = draw_environment.data[_3976].w > 0.0f;
        if (_3981)
        {
            _3971 = draw_environment.data[_3976].xyz - input_worldPosition;
        }
        else
        {
            _3971 = draw_environment.data[_3976].xyz;
        }
        float _3990 = max(length(_3971), 9.9999999747524270787835121154785e-07f);
        float3 L = _3971 / _3990.xxx;
        if (_3981)
        {
            _3972 = max(1.0f - (_3990 / draw_environment.data[_3976].w), 0.0f);
        }
        else
        {
            _3972 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3972 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3975].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3975].xyz * _3972) * _3972;
        if (!shadowed)
        {
            _41 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _41 = false;
        }
        if (_41)
        {
            if (isFoliageCard)
            {
                _45 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _45 = geomN;
            }
            do
            {
                float _4055 = clamp(dot(_45, L), 0.0f, 1.0f);
                float _4057 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = draw_shadow.w == 5.0f;
                }
                if (_4040)
                {
                    int _4075 = int(draw_cascadeShadow.data[13].x);
                    if (_4075 < 2)
                    {
                        _4039 = 1.0f;
                        break;
                    }
                    float4x4 _4436 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _4440 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _4444 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4106 = 1.0f - _4055;
                    float3 _4110 = input_worldPosition + (_45 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4106)));
                    _4041 = 0;
                    for (;;)
                    {
                        if (!(_4041 < 3))
                        {
                            _4042 = -1;
                            _4043 = 0.0f;
                            break;
                        }
                        if (_4041 >= _4075)
                        {
                            _4042 = -1;
                            _4043 = 0.0f;
                            break;
                        }
                        if (_4041 == 0)
                        {
                            _4045 = _4436;
                        }
                        else
                        {
                            if (_4041 == 1)
                            {
                                _4045 = _4440;
                            }
                            else
                            {
                                _4045 = _4444;
                            }
                        }
                        float4 _4135 = mul(_4045, float4(_4110, 1.0f));
                        float _4137 = _4135.w;
                        float3 _4139 = _4135.xyz / _4137.xxx;
                        if (_4137 > 0.0f)
                        {
                            _4040 = abs(_4139.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4040 = false;
                        }
                        if (_4040)
                        {
                            _4046 = abs(_4139.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4046 = false;
                        }
                        if (_4046)
                        {
                            _4047 = _4139.z >= 0.0f;
                        }
                        else
                        {
                            _4047 = false;
                        }
                        if (_4047)
                        {
                            _4048 = _4139.z <= 1.0f;
                        }
                        else
                        {
                            _4048 = false;
                        }
                        if (_4048)
                        {
                            _4042 = _4041;
                            _4043 = max(abs(_4139.x), abs(_4139.y));
                            break;
                        }
                        _4041++;
                        continue;
                    }
                    if (_4042 < 0)
                    {
                        _4039 = 1.0f;
                        break;
                    }
                    float _4189 = draw_cascadeShadow.data[14].z / float(_4075);
                    float _4194 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4106));
                    bool _4198 = _4042 == 0;
                    if (_4198)
                    {
                        _4044 = 1.0f;
                    }
                    else
                    {
                        if (_4042 == 1)
                        {
                            _4044 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4044 = 3.0f;
                        }
                    }
                    float _4208 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4106);
                    if (_4198)
                    {
                        _4045 = _4436;
                    }
                    else
                    {
                        if (_4042 == 1)
                        {
                            _4045 = _4440;
                        }
                        else
                        {
                            _4045 = _4444;
                        }
                    }
                    float4 _4228 = float4(draw_cascadeShadow.data[14].x + (float(_4042) * _4189), draw_cascadeShadow.data[14].y, _4189, draw_cascadeShadow.data[14].w);
                    float _4230 = _4194 * _4044;
                    do
                    {
                        float4 _4458 = mul(_4045, float4(input_worldPosition + (_45 * (_4208 * _4044)), 1.0f));
                        float _4460 = _4458.w;
                        float3 _4462 = _4458.xyz / _4460.xxx;
                        if (_4460 <= 0.0f)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            float2 _4466 = abs(_4462.xy);
                            _4447 = any(bool2(_4466.x > 0.99500000476837158203125f.xx.x, _4466.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_4447)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            _4447 = _4462.z < 0.0f;
                        }
                        if (_4447)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            _4447 = _4462.z > 1.0f;
                        }
                        if (_4447)
                        {
                            _4446 = 1.0f;
                            break;
                        }
                        uint _4608_dummy_parameter;
                        uint2 _4608 = spvTextureSize(shadowImage, uint(0), _4608_dummy_parameter);
                        float2 _4615 = float2(float(_4608.x), float(_4608.y));
                        float2 _4488 = _4228.zw * _4615;
                        float2 _4493 = ((_4462.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4488;
                        int _4448 = 0;
                        float _4450 = 0.0f;
                        int _4449 = 0;
                        for (;;)
                        {
                            if (!(_4448 < 8))
                            {
                                break;
                            }
                            float _4618 = float(_4448);
                            float _4624 = (_4618 * 2.3999631404876708984375f) + _4057;
                            float2 _4514 = _4228.xy + (clamp(_4493 + ((float2(cos(_4624), sin(_4624)) * sqrt((_4618 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4488 - 0.5f.xx) / _4615);
                            float _4516 = _4514.y;
                            _4514.y = lerp(_4516, 1.0f - _4516, draw_options.z);
                            float _4631 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4514, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_4631 < (_4462.z - _4230))
                            {
                                _4450 += _4631;
                                _4449++;
                            }
                            _4448++;
                            continue;
                        }
                        if (_4449 == 0)
                        {
                            _4446 = 1.0f;
                            break;
                        }
                        float _4548 = _4462.z;
                        float _4553 = clamp(1.14999997615814208984375f + (max(_4548 - (_4450 / float(_4449)), 0.0f) * (130.0f / _4044)), 1.14999997615814208984375f, 7.5f);
                        _4448 = 0;
                        float _4452 = 0.0f;
                        for (;;)
                        {
                            if (!(_4448 < 16))
                            {
                                break;
                            }
                            float _4634 = float(_4448);
                            float _4640 = (_4634 * 2.3999631404876708984375f) + _4057;
                            float2 _4571 = _4228.xy + (clamp(_4493 + ((float2(cos(_4640), sin(_4640)) * sqrt((_4634 + 0.5f) * 0.0625f)) * _4553), 0.5f.xx, _4488 - 0.5f.xx) / _4615);
                            float _4573 = _4571.y;
                            _4571.y = lerp(_4573, 1.0f - _4573, draw_options.z);
                            if ((_4548 - _4230) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4571, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _4450 = 1.0f;
                            }
                            else
                            {
                                _4450 = 0.0f;
                            }
                            _4448++;
                            _4452 += _4450;
                            continue;
                        }
                        _4446 = 1.0f - (draw_cascadeShadow.data[13].z * (_4452 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4040 = (_4042 + 1) < _4075;
                    }
                    else
                    {
                        _4040 = false;
                    }
                    if (_4040)
                    {
                        float _4249 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4043);
                        if (_4249 > 0.0f)
                        {
                            int _4253 = _4042 + 1;
                            bool _4254 = _4253 == 1;
                            if (_4254)
                            {
                                _4049 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4049 = 3.0f;
                            }
                            if (_4254)
                            {
                                _4050 = _4440;
                            }
                            else
                            {
                                _4050 = _4444;
                            }
                            float4 _4268 = float4(draw_cascadeShadow.data[14].x + (float(_4253) * _4189), draw_cascadeShadow.data[14].y, _4189, draw_cascadeShadow.data[14].w);
                            float _4270 = _4194 * _4049;
                            do
                            {
                                float4 _4661 = mul(_4050, float4(input_worldPosition + (_45 * (_4208 * _4049)), 1.0f));
                                float _4663 = _4661.w;
                                float3 _4665 = _4661.xyz / _4663.xxx;
                                if (_4663 <= 0.0f)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    float2 _4669 = abs(_4665.xy);
                                    _4650 = any(bool2(_4669.x > 0.99500000476837158203125f.xx.x, _4669.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_4650)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    _4650 = _4665.z < 0.0f;
                                }
                                if (_4650)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    _4650 = _4665.z > 1.0f;
                                }
                                if (_4650)
                                {
                                    _4649 = 1.0f;
                                    break;
                                }
                                uint _4811_dummy_parameter;
                                uint2 _4811 = spvTextureSize(shadowImage, uint(0), _4811_dummy_parameter);
                                float2 _4818 = float2(float(_4811.x), float(_4811.y));
                                float2 _4691 = _4268.zw * _4818;
                                float2 _4696 = ((_4665.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4691;
                                int _4651 = 0;
                                float _4653 = 0.0f;
                                int _4652 = 0;
                                for (;;)
                                {
                                    if (!(_4651 < 8))
                                    {
                                        break;
                                    }
                                    float _4821 = float(_4651);
                                    float _4827 = (_4821 * 2.3999631404876708984375f) + _4057;
                                    float2 _4717 = _4268.xy + (clamp(_4696 + ((float2(cos(_4827), sin(_4827)) * sqrt((_4821 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4691 - 0.5f.xx) / _4818);
                                    float _4719 = _4717.y;
                                    _4717.y = lerp(_4719, 1.0f - _4719, draw_options.z);
                                    float _4834 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4717, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4834 < (_4665.z - _4270))
                                    {
                                        _4653 += _4834;
                                        _4652++;
                                    }
                                    _4651++;
                                    continue;
                                }
                                if (_4652 == 0)
                                {
                                    _4649 = 1.0f;
                                    break;
                                }
                                float _4751 = _4665.z;
                                float _4756 = clamp(1.14999997615814208984375f + (max(_4751 - (_4653 / float(_4652)), 0.0f) * (130.0f / _4049)), 1.14999997615814208984375f, 7.5f);
                                _4651 = 0;
                                float _4655 = 0.0f;
                                for (;;)
                                {
                                    if (!(_4651 < 16))
                                    {
                                        break;
                                    }
                                    float _4837 = float(_4651);
                                    float _4843 = (_4837 * 2.3999631404876708984375f) + _4057;
                                    float2 _4774 = _4268.xy + (clamp(_4696 + ((float2(cos(_4843), sin(_4843)) * sqrt((_4837 + 0.5f) * 0.0625f)) * _4756), 0.5f.xx, _4691 - 0.5f.xx) / _4818);
                                    float _4776 = _4774.y;
                                    _4774.y = lerp(_4776, 1.0f - _4776, draw_options.z);
                                    if ((_4751 - _4270) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4774, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4653 = 1.0f;
                                    }
                                    else
                                    {
                                        _4653 = 0.0f;
                                    }
                                    _4651++;
                                    _4655 += _4653;
                                    continue;
                                }
                                _4649 = 1.0f - (draw_cascadeShadow.data[13].z * (_4655 * 0.0625f));
                                break;
                            } while(false);
                            _4039 = lerp(_4446, _4649, _4249);
                            break;
                        }
                    }
                    _4039 = _4446;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = draw_shadow.w == 3.0f;
                }
                if (!_4040)
                {
                    _4039 = 1.0f;
                    break;
                }
                float _4292 = 1.0f - _4055;
                float _4301 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4292));
                float4 _4305 = mul(draw_shadowView, float4(input_worldPosition + (_45 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4292))), 1.0f));
                float _4307 = _4305.w;
                float3 _4309 = _4305.xyz / _4307.xxx;
                if (_4307 <= 0.0f)
                {
                    _4040 = true;
                }
                else
                {
                    float2 _4313 = abs(_4309.xy);
                    _4040 = any(bool2(_4313.x > 0.99500000476837158203125f.xx.x, _4313.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4040)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = _4309.z < 0.0f;
                }
                if (_4040)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = _4309.z > 1.0f;
                }
                if (_4040)
                {
                    _4039 = 1.0f;
                    break;
                }
                float2 _4856 = (_4309.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4851 = float2(_4856.x, 1.0f - _4856.y);
                }
                else
                {
                    _4851 = _4856;
                }
                uint _4875_dummy_parameter;
                uint2 _4875 = spvTextureSize(shadowImage, uint(0), _4875_dummy_parameter);
                float2 _4337 = 1.0f.xx / float2(float(_4875.x), float(_4875.y));
                _4041 = 0;
                _4043 = 0.0f;
                _4042 = 0;
                for (;;)
                {
                    if (!(_4041 < 8))
                    {
                        break;
                    }
                    float _4885 = float(_4041);
                    float _4891 = (_4885 * 2.3999631404876708984375f) + _4057;
                    float _4898 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4851 + (((float2(cos(_4891), sin(_4891)) * sqrt((_4885 + 0.5f) * 0.125f)) * 6.5f) * _4337), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_4898 < (_4309.z - _4301))
                    {
                        _4043 += _4898;
                        _4042++;
                    }
                    _4041++;
                    continue;
                }
                if (_4042 == 0)
                {
                    _4039 = 1.0f;
                    break;
                }
                float _4376 = _4309.z;
                float _4385 = clamp(1.25f + (max(_4376 - (_4043 / float(_4042)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4041 = 0;
                _4044 = 0.0f;
                for (;;)
                {
                    if (!(_4041 < 16))
                    {
                        break;
                    }
                    float _4901 = float(_4041);
                    float _4907 = (_4901 * 2.3999631404876708984375f) + _4057;
                    if ((_4376 - _4301) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4851 + (((float2(cos(_4907), sin(_4907)) * sqrt((_4901 + 0.5f) * 0.0625f)) * _4385) * _4337), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4043 = 1.0f;
                    }
                    else
                    {
                        _4043 = 0.0f;
                    }
                    _4041++;
                    _4044 += _4043;
                    continue;
                }
                _4039 = 1.0f - (draw_shadow.y * (_4044 * 0.0625f));
                break;
            } while(false);
            if (hasNormal)
            {
                _46 = pomScale > 0.001000000047497451305389404296875f;
            }
            else
            {
                _46 = false;
            }
            if (_46)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375f + (pomScale * 0.007000000216066837310791015625f)));
                if (draw_mapFlags.y < 0.0f)
                {
                    _4915 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _4915 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _4915, _2601, _2605).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
            }
            else
            {
                microShadow = 1.0f;
            }
            if (isFoliageCard)
            {
                ndlSun = max((dot(N, L) + 0.449999988079071044921875f) * 0.689655125141143798828125f, 0.0f);
            }
            else
            {
                ndlSun = max(dot(N, L), 0.0f);
            }
            float _2249 = ndlSun;
            float _2251 = microShadow;
            microShadow = _4039;
            ndlSun = _2251;
            shadowed = true;
            mainSunMask_1 = clamp((_2249 * _4039) * _2251, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2268 = max(dot(N, L), 0.0f);
        if (isFoliageCard)
        {
            wrap = max((dot(N, L) + 0.449999988079071044921875f) * 0.689655125141143798828125f, 0.0f);
        }
        else
        {
            wrap = max((dot(N, L) + 0.100000001490116119384765625f) * 0.90909087657928466796875f, 0.0f);
        }
        if (isFoliageCard)
        {
            nScale = wrap;
        }
        else
        {
            nScale = (_2268 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _304)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _2268));
        continue;
    }
    float3 _4939 = input_worldPosition - draw_environment.data[2].xyz;
    float _4943 = length(_4939);
    float _4951 = (draw_environment.data[1].w * _4943) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4954 = _4939 / max(_4943, 9.9999999747524270787835121154785e-07f).xxx;
    _4989 = false;
    float3 _4990;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4989 = true;
            _4990 = draw_environment.data[1].xyz;
            break;
        }
        int _4991 = 0;
        float3 _4992;
        for (;;)
        {
            bool _5009_ladder_break = false;
            do
            {
                if (!(_4991 < int(draw_environment.data[0].w)))
                {
                    _5009_ladder_break = true;
                    break;
                }
                int _5020 = 2 * _4991;
                int _5021 = 4 + _5020;
                if (draw_environment.data[_5021].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4992 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4992 = draw_environment.data[_5021].xyz;
                }
                float _5044 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4989 = true;
                _4990 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5020].xyz * draw_environment.data[3].y) * ((1.0f - _5044) / pow(max((1.0f + _5044) - ((2.0f * draw_environment.data[3].z) * dot(_4954, normalize(_4992))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _5009_ladder_break = true;
                break;
            } while(false);
            if (_5009_ladder_break)
            {
                break;
            }
            _4991++;
            continue;
        }
        if (_4989)
        {
            break;
        }
        _4989 = true;
        _4990 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4980 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_2821 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _2821 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * mapDepth) + direct)) + specTotal) + draw_emission.xyz, _4990, (1.0f - exp((-_4951) * _4951)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4980) * _4980)).xxx) * alpha, alpha);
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
    stage_output.entryPointParam_stylizedLitFragment = entryPointParam_stylizedLitFragment;
    return stage_output;
}
