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
Texture2D<float4> metallicRoughnessMap : register(t3, space0);
SamplerState _metallicRoughnessMap_sampler : register(s3, space0);
Texture2D<float4> occlusionMap : register(t5, space0);
SamplerState _occlusionMap_sampler : register(s5, space0);
Texture2D<float4> emissiveMap : register(t6, space0);
SamplerState _emissiveMap_sampler : register(s6, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> specularImage : register(t7, space0);
SamplerState _specularImage_sampler : register(s7, space0);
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
    bool _5599 = false;
    float3 _2962 = float3(input_texcoord, 1.0f);
    float _2966 = dot(draw_uvU.xyz, _2962);
    float _2970 = dot(draw_uvV.xyz, _2962);
    float2 _2959;
    if (draw_options.y > 0.0f)
    {
        _2959 = float2(_2966, 1.0f - _2970);
    }
    else
    {
        _2959 = float2(_2966, _2970);
    }
    float3 _2984 = ddx(input_worldPosition);
    float3 _2991 = ddy(input_worldPosition);
    float3 _2988 = -_2991;
    float2 _2994 = ddx(_2959);
    float2 _3001 = ddy(_2959);
    float2 _2998 = -_3001;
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
        geomN = normalize(cross(_2984, _2988));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _327 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    bool hasNormal_1 = abs(draw_mapFlags.y) > 0.5f;
    bool hasOcclusion = abs(draw_mapFlags.z) > 0.5f;
    float nScale;
    if (draw_physical.x > 0.5f)
    {
        nScale = draw_physical.w;
    }
    else
    {
        nScale = 1.0f;
    }
    bool hasNormal;
    if (!hasOcclusion)
    {
        hasNormal = draw_physical.x > 0.5f;
    }
    else
    {
        hasNormal = false;
    }
    float pomScale;
    if (hasNormal)
    {
        pomScale = clamp(draw_emission.w, 0.0f, 2.0f);
    }
    else
    {
        if (hasOcclusion)
        {
            pomScale = 0.0f;
        }
        else
        {
            pomScale = 0.699999988079071044921875f;
        }
    }
    float3 N;
    float3 T;
    float3 B;
    float mapDepth;
    float curLayer;
    int i;
    float2 curUV;
    if (hasNormal_1)
    {
        float3 _380 = cross(_2988, geomN);
        float3 _382 = cross(geomN, _2984);
        float3 T_1 = (_380 * _2994.x) + (_382 * _2998.x);
        float3 B_1 = (_380 * _2994.y) + (_382 * _2998.y);
        float _395 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_395 > 1.0000000133514319600180897396058e-10f)
        {
            float _399 = rsqrt(_395);
            float3 T_2 = T_1 * _399;
            float3 B_2 = B_1 * _399;
            float pomDepth = pomScale * 0.01400000043213367462158203125f;
            if (pomDepth > 0.0005000000237487256526947021484375f)
            {
                float2 deltaUV = ((float2(dot(T_2, _327), dot(B_2, _327)) / max(abs(dot(geomN, _327)), 0.449999988079071044921875f).xx) * pomDepth) * 0.16666667163372039794921875f.xx;
                float2 _3019;
                if (draw_mapFlags.y < 0.0f)
                {
                    _3019 = float2(_2959.x, 1.0f - _2959.y);
                }
                else
                {
                    _3019 = _2959;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _3019, _2994, _2998).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2959;
                float2 _3031;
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
                        _3031 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _3031 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _3031, _2994, _2998).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _3043;
                if (draw_mapFlags.y < 0.0f)
                {
                    _3043 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _3043 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _3043, _2994, _2998).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2959;
            }
            float2 _3055;
            if (draw_mapFlags.y < 0.0f)
            {
                _3055 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _3055 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _3055, _2994, _2998);
            float curH = _sampled.w;
            float2 _525 = ((_sampled.xy * 2.0f) - 1.0f.xx) * (nScale * 1.5499999523162841796875f);
            mapDepth = lerp(0.839999973773956298828125f, 1.03999996185302734375f, curH);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _525.x) + (B_2 * _525.y)) + (geomN * max((_sampled.z * 2.0f) - 1.0f, 0.25f)));
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2959;
            mapDepth = 1.0f;
            hasNormal = false;
            N = geomN;
            curLayer = 0.5f;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2959;
        mapDepth = 1.0f;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2994, _2998);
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
        float4 _594 = texel;
        float3 _599 = _594.xyz / _594.w.xxx;
        float4 _5710 = _594;
        _5710.x = _599.x;
        _5710.y = _599.y;
        _5710.z = _599.z;
        texel = _5710;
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
        float2 _659 = (input_worldPosition.xz * 0.0900000035762786865234375f) + float2(input_worldPosition.y * 0.14000000059604644775390625f, 3.099999904632568359375f);
        float2 _3069 = floor(_659);
        float2 _3070 = frac(_659);
        float2 _3075 = (_3070 * _3070) * (3.0f.xx - (_3070 * 2.0f));
        float2 _3091 = frac(_3069 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3096 = _3091 + dot(_3091, _3091 + 45.31999969482421875f.xx).xx;
        float2 _3104 = frac((_3069 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3109 = _3104 + dot(_3104, _3104 + 45.31999969482421875f.xx).xx;
        float2 _3117 = frac((_3069 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3122 = _3117 + dot(_3117, _3117 + 45.31999969482421875f.xx).xx;
        float2 _3130 = frac((_3069 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3135 = _3130 + dot(_3130, _3130 + 45.31999969482421875f.xx).xx;
        float _3083 = _3075.x;
        float2 _715 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _3142 = floor(_715);
        float2 _3143 = frac(_715);
        float2 _3148 = (_3143 * _3143) * (3.0f.xx - (_3143 * 2.0f));
        float2 _3164 = frac(_3142 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3169 = _3164 + dot(_3164, _3164 + 45.31999969482421875f.xx).xx;
        float2 _3177 = frac((_3142 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3182 = _3177 + dot(_3177, _3177 + 45.31999969482421875f.xx).xx;
        float2 _3190 = frac((_3142 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3195 = _3190 + dot(_3190, _3190 + 45.31999969482421875f.xx).xx;
        float2 _3203 = frac((_3142 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3208 = _3203 + dot(_3203, _3203 + 45.31999969482421875f.xx).xx;
        float _3156 = _3148.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_3096.x * _3096.y), frac(_3109.x * _3109.y), _3083), lerp(frac(_3122.x * _3122.y), frac(_3135.x * _3135.y), _3083), _3075.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_3169.x * _3169.y), frac(_3182.x * _3182.y), _3156), lerp(frac(_3195.x * _3195.y), frac(_3208.x * _3208.y), _3156), _3148.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
    }
    else
    {
        albedo = albedo_1;
    }
    float metallic;
    if (draw_physical.x > 0.5f)
    {
        metallic = draw_physical.y;
    }
    else
    {
        metallic = 0.0f;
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
    if (abs(draw_mapFlags.x) > 0.5f)
    {
        float2 _3213;
        if (draw_mapFlags.x < 0.0f)
        {
            _3213 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3213 = curUV;
        }
        float4 _sampled_1 = metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _3213, _2994, _2998);
        rough = clamp(rough * _sampled_1.y, 0.07999999821186065673828125f, 1.0f);
        metallic = clamp(metallic * _sampled_1.z, 0.0f, 1.0f);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        float2 _3225;
        if (draw_mapFlags.z < 0.0f)
        {
            _3225 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3225 = curUV;
        }
        ambientOcclusion = mapDepth * lerp(1.0f, occlusionMap.SampleGrad(_occlusionMap_sampler, _3225, _2994, _2998).x, clamp(draw_emission.w, 0.0f, 1.0f));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    float3 mappedEmission;
    if (abs(draw_mapFlags.w) > 0.5f)
    {
        float2 _3237;
        if (draw_mapFlags.w < 0.0f)
        {
            _3237 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3237 = curUV;
        }
        mappedEmission = draw_emission.xyz * emissiveMap.SampleGrad(_emissiveMap_sampler, _3237, _2994, _2998).xyz;
    }
    else
    {
        mappedEmission = draw_emission.xyz;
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
    float3 _5683 = input_worldPosition;
    float3 _5684 = input_worldNormal;
    float2 _5685 = input_texcoord;
    float2 _5687 = input_texcoord1;
    float2 _5688 = input_texcoord2;
    float2 _5689 = input_texcoord3;
    float3 _3250;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _3337 = abs(draw_lightmap.x) - 1.0f;
            float2 _3339;
            do
            {
                if (_3337 > 2.5f)
                {
                    _3339 = _5689;
                    break;
                }
                if (_3337 > 1.5f)
                {
                    _3339 = _5688;
                    break;
                }
                if (_3337 > 0.5f)
                {
                    _3339 = _5687;
                    break;
                }
                _3339 = _5685;
                break;
            } while(false);
            float2 _3323 = (_3339 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3362;
            if (draw_lightmap.x < 0.0f)
            {
                _3362 = float2(_3323.x, 1.0f - _3323.y);
            }
            else
            {
                _3362 = _3323;
            }
            _3250 = lightmapImage.Sample(_lightmapImage_sampler, _3362).xyz * draw_lightmap.y;
            break;
        }
        float3 _3251;
        if (dot(_5684, _5684) > 0.0f)
        {
            _3251 = normalize(_5684);
        }
        else
        {
            _3251 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _3398 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _3402 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3411 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3413 = _3398 - 1;
            int _3415 = _3402 - 1;
            float3 _3418 = clamp((_5683 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3411), float(_3413), float(_3415));
            int _3422 = clamp(int(floor(_3418.x)), 0, _3411);
            int _3426 = clamp(int(floor(_3418.y)), 0, _3413);
            int _3430 = clamp(int(floor(_3418.z)), 0, _3415);
            int _3432 = min((_3422 + 1), _3411);
            int _3434 = min((_3426 + 1), _3413);
            int _3436 = min((_3430 + 1), _3415);
            float3 _3441 = _3418 - float3(float(_3422), float(_3426), float(_3430));
            int _3467 = (_3430 * _3398) + _3426;
            int _3463;
            if (draw_probeGrid.z > 0.5f)
            {
                _3463 = ((_3398 * _3402) - 1) - _3467;
            }
            else
            {
                _3463 = _3467;
            }
            int _3475 = _3422 * 7;
            float4 _3480 = probeVolumeImage.Load(int3(int2(_3475, _3463), 0));
            float4 _3487 = probeVolumeImage.Load(int3(int2(_3475 + 1, _3463), 0));
            float4 _3494 = probeVolumeImage.Load(int3(int2(_3475 + 2, _3463), 0));
            float4 _3501 = probeVolumeImage.Load(int3(int2(_3475 + 3, _3463), 0));
            float4 _3508 = probeVolumeImage.Load(int3(int2(_3475 + 4, _3463), 0));
            float4 _3515 = probeVolumeImage.Load(int3(int2(_3475 + 5, _3463), 0));
            float _3551 = 1.09254801273345947265625f * _3251.x;
            float3 _3581 = max(((((((((_3480.xyz * 0.2820949852466583251953125f) + (float3(_3480.w, _3487.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_3487.zw, _3494.x) * (0.48860299587249755859375f * _3251.z))) + (_3494.yzw * (0.48860299587249755859375f * _3251.x))) + (_3501.xyz * (_3551 * _3251.y))) + (float3(_3501.w, _3508.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_3508.zw, _3515.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_3515.yzw * (_3551 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_3475 + 6, _3463), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _3586 = (_3430 * _3398) + _3426;
            int _3582;
            if (draw_probeGrid.z > 0.5f)
            {
                _3582 = ((_3398 * _3402) - 1) - _3586;
            }
            else
            {
                _3582 = _3586;
            }
            int _3594 = _3432 * 7;
            float4 _3599 = probeVolumeImage.Load(int3(int2(_3594, _3582), 0));
            float4 _3606 = probeVolumeImage.Load(int3(int2(_3594 + 1, _3582), 0));
            float4 _3613 = probeVolumeImage.Load(int3(int2(_3594 + 2, _3582), 0));
            float4 _3620 = probeVolumeImage.Load(int3(int2(_3594 + 3, _3582), 0));
            float4 _3627 = probeVolumeImage.Load(int3(int2(_3594 + 4, _3582), 0));
            float4 _3634 = probeVolumeImage.Load(int3(int2(_3594 + 5, _3582), 0));
            float _3670 = 1.09254801273345947265625f * _3251.x;
            float3 _3700 = max(((((((((_3599.xyz * 0.2820949852466583251953125f) + (float3(_3599.w, _3606.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_3606.zw, _3613.x) * (0.48860299587249755859375f * _3251.z))) + (_3613.yzw * (0.48860299587249755859375f * _3251.x))) + (_3620.xyz * (_3670 * _3251.y))) + (float3(_3620.w, _3627.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_3627.zw, _3634.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_3634.yzw * (_3670 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_3594 + 6, _3582), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _3705 = (_3430 * _3398) + _3434;
            int _3701;
            if (draw_probeGrid.z > 0.5f)
            {
                _3701 = ((_3398 * _3402) - 1) - _3705;
            }
            else
            {
                _3701 = _3705;
            }
            int _3713 = _3422 * 7;
            float4 _3718 = probeVolumeImage.Load(int3(int2(_3713, _3701), 0));
            float4 _3725 = probeVolumeImage.Load(int3(int2(_3713 + 1, _3701), 0));
            float4 _3732 = probeVolumeImage.Load(int3(int2(_3713 + 2, _3701), 0));
            float4 _3739 = probeVolumeImage.Load(int3(int2(_3713 + 3, _3701), 0));
            float4 _3746 = probeVolumeImage.Load(int3(int2(_3713 + 4, _3701), 0));
            float4 _3753 = probeVolumeImage.Load(int3(int2(_3713 + 5, _3701), 0));
            float _3789 = 1.09254801273345947265625f * _3251.x;
            float3 _3819 = max(((((((((_3718.xyz * 0.2820949852466583251953125f) + (float3(_3718.w, _3725.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_3725.zw, _3732.x) * (0.48860299587249755859375f * _3251.z))) + (_3732.yzw * (0.48860299587249755859375f * _3251.x))) + (_3739.xyz * (_3789 * _3251.y))) + (float3(_3739.w, _3746.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_3746.zw, _3753.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_3753.yzw * (_3789 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_3713 + 6, _3701), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _3824 = (_3430 * _3398) + _3434;
            int _3820;
            if (draw_probeGrid.z > 0.5f)
            {
                _3820 = ((_3398 * _3402) - 1) - _3824;
            }
            else
            {
                _3820 = _3824;
            }
            int _3832 = _3432 * 7;
            float4 _3837 = probeVolumeImage.Load(int3(int2(_3832, _3820), 0));
            float4 _3844 = probeVolumeImage.Load(int3(int2(_3832 + 1, _3820), 0));
            float4 _3851 = probeVolumeImage.Load(int3(int2(_3832 + 2, _3820), 0));
            float4 _3858 = probeVolumeImage.Load(int3(int2(_3832 + 3, _3820), 0));
            float4 _3865 = probeVolumeImage.Load(int3(int2(_3832 + 4, _3820), 0));
            float4 _3872 = probeVolumeImage.Load(int3(int2(_3832 + 5, _3820), 0));
            float _3908 = 1.09254801273345947265625f * _3251.x;
            float3 _3938 = max(((((((((_3837.xyz * 0.2820949852466583251953125f) + (float3(_3837.w, _3844.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_3844.zw, _3851.x) * (0.48860299587249755859375f * _3251.z))) + (_3851.yzw * (0.48860299587249755859375f * _3251.x))) + (_3858.xyz * (_3908 * _3251.y))) + (float3(_3858.w, _3865.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_3865.zw, _3872.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_3872.yzw * (_3908 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_3832 + 6, _3820), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _3943 = (_3436 * _3398) + _3426;
            int _3939;
            if (draw_probeGrid.z > 0.5f)
            {
                _3939 = ((_3398 * _3402) - 1) - _3943;
            }
            else
            {
                _3939 = _3943;
            }
            int _3951 = _3422 * 7;
            float4 _3956 = probeVolumeImage.Load(int3(int2(_3951, _3939), 0));
            float4 _3963 = probeVolumeImage.Load(int3(int2(_3951 + 1, _3939), 0));
            float4 _3970 = probeVolumeImage.Load(int3(int2(_3951 + 2, _3939), 0));
            float4 _3977 = probeVolumeImage.Load(int3(int2(_3951 + 3, _3939), 0));
            float4 _3984 = probeVolumeImage.Load(int3(int2(_3951 + 4, _3939), 0));
            float4 _3991 = probeVolumeImage.Load(int3(int2(_3951 + 5, _3939), 0));
            float _4027 = 1.09254801273345947265625f * _3251.x;
            float3 _4057 = max(((((((((_3956.xyz * 0.2820949852466583251953125f) + (float3(_3956.w, _3963.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_3963.zw, _3970.x) * (0.48860299587249755859375f * _3251.z))) + (_3970.yzw * (0.48860299587249755859375f * _3251.x))) + (_3977.xyz * (_4027 * _3251.y))) + (float3(_3977.w, _3984.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_3984.zw, _3991.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_3991.yzw * (_4027 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_3951 + 6, _3939), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _4062 = (_3436 * _3398) + _3426;
            int _4058;
            if (draw_probeGrid.z > 0.5f)
            {
                _4058 = ((_3398 * _3402) - 1) - _4062;
            }
            else
            {
                _4058 = _4062;
            }
            int _4070 = _3432 * 7;
            float4 _4075 = probeVolumeImage.Load(int3(int2(_4070, _4058), 0));
            float4 _4082 = probeVolumeImage.Load(int3(int2(_4070 + 1, _4058), 0));
            float4 _4089 = probeVolumeImage.Load(int3(int2(_4070 + 2, _4058), 0));
            float4 _4096 = probeVolumeImage.Load(int3(int2(_4070 + 3, _4058), 0));
            float4 _4103 = probeVolumeImage.Load(int3(int2(_4070 + 4, _4058), 0));
            float4 _4110 = probeVolumeImage.Load(int3(int2(_4070 + 5, _4058), 0));
            float _4146 = 1.09254801273345947265625f * _3251.x;
            float3 _4176 = max(((((((((_4075.xyz * 0.2820949852466583251953125f) + (float3(_4075.w, _4082.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_4082.zw, _4089.x) * (0.48860299587249755859375f * _3251.z))) + (_4089.yzw * (0.48860299587249755859375f * _3251.x))) + (_4096.xyz * (_4146 * _3251.y))) + (float3(_4096.w, _4103.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_4103.zw, _4110.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_4110.yzw * (_4146 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_4070 + 6, _4058), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _4181 = (_3436 * _3398) + _3434;
            int _4177;
            if (draw_probeGrid.z > 0.5f)
            {
                _4177 = ((_3398 * _3402) - 1) - _4181;
            }
            else
            {
                _4177 = _4181;
            }
            int _4189 = _3422 * 7;
            float4 _4194 = probeVolumeImage.Load(int3(int2(_4189, _4177), 0));
            float4 _4201 = probeVolumeImage.Load(int3(int2(_4189 + 1, _4177), 0));
            float4 _4208 = probeVolumeImage.Load(int3(int2(_4189 + 2, _4177), 0));
            float4 _4215 = probeVolumeImage.Load(int3(int2(_4189 + 3, _4177), 0));
            float4 _4222 = probeVolumeImage.Load(int3(int2(_4189 + 4, _4177), 0));
            float4 _4229 = probeVolumeImage.Load(int3(int2(_4189 + 5, _4177), 0));
            float _4265 = 1.09254801273345947265625f * _3251.x;
            float3 _4295 = max(((((((((_4194.xyz * 0.2820949852466583251953125f) + (float3(_4194.w, _4201.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_4201.zw, _4208.x) * (0.48860299587249755859375f * _3251.z))) + (_4208.yzw * (0.48860299587249755859375f * _3251.x))) + (_4215.xyz * (_4265 * _3251.y))) + (float3(_4215.w, _4222.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_4222.zw, _4229.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_4229.yzw * (_4265 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_4189 + 6, _4177), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            int _4300 = (_3436 * _3398) + _3434;
            int _4296;
            if (draw_probeGrid.z > 0.5f)
            {
                _4296 = ((_3398 * _3402) - 1) - _4300;
            }
            else
            {
                _4296 = _4300;
            }
            int _4308 = _3432 * 7;
            float4 _4313 = probeVolumeImage.Load(int3(int2(_4308, _4296), 0));
            float4 _4320 = probeVolumeImage.Load(int3(int2(_4308 + 1, _4296), 0));
            float4 _4327 = probeVolumeImage.Load(int3(int2(_4308 + 2, _4296), 0));
            float4 _4334 = probeVolumeImage.Load(int3(int2(_4308 + 3, _4296), 0));
            float4 _4341 = probeVolumeImage.Load(int3(int2(_4308 + 4, _4296), 0));
            float4 _4348 = probeVolumeImage.Load(int3(int2(_4308 + 5, _4296), 0));
            float _4384 = 1.09254801273345947265625f * _3251.x;
            float3 _4414 = max(((((((((_4313.xyz * 0.2820949852466583251953125f) + (float3(_4313.w, _4320.xy) * (0.48860299587249755859375f * _3251.y))) + (float3(_4320.zw, _4327.x) * (0.48860299587249755859375f * _3251.z))) + (_4327.yzw * (0.48860299587249755859375f * _3251.x))) + (_4334.xyz * (_4384 * _3251.y))) + (float3(_4334.w, _4341.xy) * ((1.09254801273345947265625f * _3251.y) * _3251.z))) + (float3(_4341.zw, _4348.x) * (0.3153919875621795654296875f * (((3.0f * _3251.z) * _3251.z) - 1.0f)))) + (_4348.yzw * (_4384 * _3251.z))) + (probeVolumeImage.Load(int3(int2(_4308 + 6, _4296), 0)).xyz * (0.546274006366729736328125f * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), 0.0f.xxx);
            float3 _3451 = _3441.x.xxx;
            float3 _3457 = _3441.y.xxx;
            _3250 = lerp(lerp(lerp(_3581, _3700, _3451), lerp(_3819, _3938, _3451), _3457), lerp(lerp(_4057, _4176, _3451), lerp(_4295, _4414, _3451), _3457), _3441.z.xxx);
            break;
        }
        float3 _4418 = _3251 * _3251;
        float3 _4415;
        if (_3251.x >= 0.0f)
        {
            _4415 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4415 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4425 = _4415;
        if (_3251.y >= 0.0f)
        {
            _4415 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4415 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4433 = _4415;
        if (_3251.z >= 0.0f)
        {
            _4415 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4415 = draw_diffuseProbe.data[5].xyz;
        }
        _3250 = draw_environment.data[0].xyz + (((_4425 * _4418.x) + (_4433 * _4418.y)) + (_4415 * _4418.z));
        break;
    } while(false);
    float3 _1354 = lerp(1.0f.xxx, albedo, metallic.xxx);
    float3 specTotal;
    if (draw_environment.data[21].z > 0.0f)
    {
        float3 _4445;
        if (dot(_327, _327) > 0.0f)
        {
            _4445 = normalize(reflect(-_327, N));
        }
        else
        {
            _4445 = N;
        }
        float3 _4446;
        if (abs(_4445.y) < 0.89999997615814208984375f)
        {
            _4446 = float3(0.0f, 1.0f, 0.0f);
        }
        else
        {
            _4446 = float3(1.0f, 0.0f, 0.0f);
        }
        float3 _4471 = normalize(cross(_4446, _4445));
        float3 _4473 = cross(_4445, _4471);
        float _4474 = rough * rough;
        float _4475 = _4474 * 5.0f;
        float _4555 = acos(clamp(_4445.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        int _4448 = 0;
        float3 _4447 = 0.0f.xxx;
        float3 _4449;
        float _4450;
        [loop]
        for (;;)
        {
            if (!(_4448 < 4))
            {
                break;
            }
            if (_4448 < 2)
            {
                _4449 = _4471;
            }
            else
            {
                _4449 = _4473;
            }
            if ((_4448 & 1) == 0)
            {
                _4450 = _4474;
            }
            else
            {
                _4450 = -_4474;
            }
            float3 _4507 = normalize(_4445 + (_4449 * _4450));
            float _4569 = acos(clamp(_4507.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            _4448++;
            _4447 += specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4507.z, _4507.x) * 0.15915493667125701904296875f), lerp(_4569, 1.0f - _4569, draw_environment.data[21].w)), _4475).xyz;
            continue;
        }
        float3 _4524 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
        specTotal = (((lerp(specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4445.z, _4445.x) * 0.15915493667125701904296875f), lerp(_4555, 1.0f - _4555, draw_environment.data[21].w)), _4475).xyz, _4447 * 0.25f, (_4474 * 0.800000011920928955078125f).xxx) * (_4524 + ((max((1.0f - rough).xxx, _4524) - _4524) * pow(1.0f - clamp(dot(N, _327), 0.0f, 1.0f), 5.0f)))) * (1.0f.xxx + (_4524 * ((_4474 * 0.449999988079071044921875f) * metallic)))) * draw_environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = 0.0f.xxx;
    }
    int _4580 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    i = 0;
    float3 direct = 0.0f.xxx;
    bool _44;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _48;
    bool _49;
    float wrap;
    float3 _4581;
    float _4582;
    float _4649;
    bool _4650;
    int _4651;
    int _4652;
    float _4653;
    float _4654;
    float4x4 _4655;
    bool _4656;
    bool _4657;
    bool _4658;
    float _4659;
    float4x4 _4660;
    float _5056;
    bool _5057;
    float _5259;
    bool _5260;
    float2 _5461;
    float2 _5525;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4580)
        {
            break;
        }
        int _4585 = 2 * i;
        int _4586 = 4 + _4585;
        bool _4591 = draw_environment.data[_4586].w > 0.0f;
        if (_4591)
        {
            _4581 = draw_environment.data[_4586].xyz - input_worldPosition;
        }
        else
        {
            _4581 = draw_environment.data[_4586].xyz;
        }
        float _4600 = max(length(_4581), 9.9999999747524270787835121154785e-07f);
        float3 L = _4581 / _4600.xxx;
        if (_4591)
        {
            _4582 = max(1.0f - (_4600 / draw_environment.data[_4586].w), 0.0f);
        }
        else
        {
            _4582 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4582 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4585].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4585].xyz * _4582) * _4582;
        if (!shadowed)
        {
            _44 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _44 = false;
        }
        if (_44)
        {
            if (isFoliageCard)
            {
                _48 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _48 = geomN;
            }
            do
            {
                float _4665 = clamp(dot(_48, L), 0.0f, 1.0f);
                float _4667 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = draw_shadow.w == 5.0f;
                }
                if (_4650)
                {
                    int _4685 = int(draw_cascadeShadow.data[13].x);
                    if (_4685 < 2)
                    {
                        _4649 = 1.0f;
                        break;
                    }
                    float4x4 _5046 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _5050 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _5054 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4716 = 1.0f - _4665;
                    float3 _4720 = input_worldPosition + (_48 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4716)));
                    _4651 = 0;
                    for (;;)
                    {
                        if (!(_4651 < 3))
                        {
                            _4652 = -1;
                            _4653 = 0.0f;
                            break;
                        }
                        if (_4651 >= _4685)
                        {
                            _4652 = -1;
                            _4653 = 0.0f;
                            break;
                        }
                        if (_4651 == 0)
                        {
                            _4655 = _5046;
                        }
                        else
                        {
                            if (_4651 == 1)
                            {
                                _4655 = _5050;
                            }
                            else
                            {
                                _4655 = _5054;
                            }
                        }
                        float4 _4745 = mul(_4655, float4(_4720, 1.0f));
                        float _4747 = _4745.w;
                        float3 _4749 = _4745.xyz / _4747.xxx;
                        if (_4747 > 0.0f)
                        {
                            _4650 = abs(_4749.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4650 = false;
                        }
                        if (_4650)
                        {
                            _4656 = abs(_4749.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4656 = false;
                        }
                        if (_4656)
                        {
                            _4657 = _4749.z >= 0.0f;
                        }
                        else
                        {
                            _4657 = false;
                        }
                        if (_4657)
                        {
                            _4658 = _4749.z <= 1.0f;
                        }
                        else
                        {
                            _4658 = false;
                        }
                        if (_4658)
                        {
                            _4652 = _4651;
                            _4653 = max(abs(_4749.x), abs(_4749.y));
                            break;
                        }
                        _4651++;
                        continue;
                    }
                    if (_4652 < 0)
                    {
                        _4649 = 1.0f;
                        break;
                    }
                    float _4799 = draw_cascadeShadow.data[14].z / float(_4685);
                    float _4804 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4716));
                    bool _4808 = _4652 == 0;
                    if (_4808)
                    {
                        _4654 = 1.0f;
                    }
                    else
                    {
                        if (_4652 == 1)
                        {
                            _4654 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4654 = 3.0f;
                        }
                    }
                    float _4818 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4716);
                    if (_4808)
                    {
                        _4655 = _5046;
                    }
                    else
                    {
                        if (_4652 == 1)
                        {
                            _4655 = _5050;
                        }
                        else
                        {
                            _4655 = _5054;
                        }
                    }
                    float4 _4838 = float4(draw_cascadeShadow.data[14].x + (float(_4652) * _4799), draw_cascadeShadow.data[14].y, _4799, draw_cascadeShadow.data[14].w);
                    float _4840 = _4804 * _4654;
                    do
                    {
                        float4 _5068 = mul(_4655, float4(input_worldPosition + (_48 * (_4818 * _4654)), 1.0f));
                        float _5070 = _5068.w;
                        float3 _5072 = _5068.xyz / _5070.xxx;
                        if (_5070 <= 0.0f)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            float2 _5076 = abs(_5072.xy);
                            _5057 = any(bool2(_5076.x > 0.99500000476837158203125f.xx.x, _5076.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_5057)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            _5057 = _5072.z < 0.0f;
                        }
                        if (_5057)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            _5057 = _5072.z > 1.0f;
                        }
                        if (_5057)
                        {
                            _5056 = 1.0f;
                            break;
                        }
                        uint _5218_dummy_parameter;
                        uint2 _5218 = spvTextureSize(shadowImage, uint(0), _5218_dummy_parameter);
                        float2 _5225 = float2(float(_5218.x), float(_5218.y));
                        float2 _5098 = _4838.zw * _5225;
                        float2 _5103 = ((_5072.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5098;
                        int _5058 = 0;
                        float _5060 = 0.0f;
                        int _5059 = 0;
                        for (;;)
                        {
                            if (!(_5058 < 8))
                            {
                                break;
                            }
                            float _5228 = float(_5058);
                            float _5234 = (_5228 * 2.3999631404876708984375f) + _4667;
                            float2 _5124 = _4838.xy + (clamp(_5103 + ((float2(cos(_5234), sin(_5234)) * sqrt((_5228 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5098 - 0.5f.xx) / _5225);
                            float _5126 = _5124.y;
                            _5124.y = lerp(_5126, 1.0f - _5126, draw_options.z);
                            float _5241 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5124, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_5241 < (_5072.z - _4840))
                            {
                                _5060 += _5241;
                                _5059++;
                            }
                            _5058++;
                            continue;
                        }
                        if (_5059 == 0)
                        {
                            _5056 = 1.0f;
                            break;
                        }
                        float _5158 = _5072.z;
                        float _5163 = clamp(1.14999997615814208984375f + (max(_5158 - (_5060 / float(_5059)), 0.0f) * (130.0f / _4654)), 1.14999997615814208984375f, 7.5f);
                        _5058 = 0;
                        float _5062 = 0.0f;
                        for (;;)
                        {
                            if (!(_5058 < 16))
                            {
                                break;
                            }
                            float _5244 = float(_5058);
                            float _5250 = (_5244 * 2.3999631404876708984375f) + _4667;
                            float2 _5181 = _4838.xy + (clamp(_5103 + ((float2(cos(_5250), sin(_5250)) * sqrt((_5244 + 0.5f) * 0.0625f)) * _5163), 0.5f.xx, _5098 - 0.5f.xx) / _5225);
                            float _5183 = _5181.y;
                            _5181.y = lerp(_5183, 1.0f - _5183, draw_options.z);
                            if ((_5158 - _4840) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5181, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _5060 = 1.0f;
                            }
                            else
                            {
                                _5060 = 0.0f;
                            }
                            _5058++;
                            _5062 += _5060;
                            continue;
                        }
                        _5056 = 1.0f - (draw_cascadeShadow.data[13].z * (_5062 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4650 = (_4652 + 1) < _4685;
                    }
                    else
                    {
                        _4650 = false;
                    }
                    if (_4650)
                    {
                        float _4859 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4653);
                        if (_4859 > 0.0f)
                        {
                            int _4863 = _4652 + 1;
                            bool _4864 = _4863 == 1;
                            if (_4864)
                            {
                                _4659 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4659 = 3.0f;
                            }
                            if (_4864)
                            {
                                _4660 = _5050;
                            }
                            else
                            {
                                _4660 = _5054;
                            }
                            float4 _4878 = float4(draw_cascadeShadow.data[14].x + (float(_4863) * _4799), draw_cascadeShadow.data[14].y, _4799, draw_cascadeShadow.data[14].w);
                            float _4880 = _4804 * _4659;
                            do
                            {
                                float4 _5271 = mul(_4660, float4(input_worldPosition + (_48 * (_4818 * _4659)), 1.0f));
                                float _5273 = _5271.w;
                                float3 _5275 = _5271.xyz / _5273.xxx;
                                if (_5273 <= 0.0f)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    float2 _5279 = abs(_5275.xy);
                                    _5260 = any(bool2(_5279.x > 0.99500000476837158203125f.xx.x, _5279.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_5260)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    _5260 = _5275.z < 0.0f;
                                }
                                if (_5260)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    _5260 = _5275.z > 1.0f;
                                }
                                if (_5260)
                                {
                                    _5259 = 1.0f;
                                    break;
                                }
                                uint _5421_dummy_parameter;
                                uint2 _5421 = spvTextureSize(shadowImage, uint(0), _5421_dummy_parameter);
                                float2 _5428 = float2(float(_5421.x), float(_5421.y));
                                float2 _5301 = _4878.zw * _5428;
                                float2 _5306 = ((_5275.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5301;
                                int _5261 = 0;
                                float _5263 = 0.0f;
                                int _5262 = 0;
                                for (;;)
                                {
                                    if (!(_5261 < 8))
                                    {
                                        break;
                                    }
                                    float _5431 = float(_5261);
                                    float _5437 = (_5431 * 2.3999631404876708984375f) + _4667;
                                    float2 _5327 = _4878.xy + (clamp(_5306 + ((float2(cos(_5437), sin(_5437)) * sqrt((_5431 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5301 - 0.5f.xx) / _5428);
                                    float _5329 = _5327.y;
                                    _5327.y = lerp(_5329, 1.0f - _5329, draw_options.z);
                                    float _5444 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5327, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_5444 < (_5275.z - _4880))
                                    {
                                        _5263 += _5444;
                                        _5262++;
                                    }
                                    _5261++;
                                    continue;
                                }
                                if (_5262 == 0)
                                {
                                    _5259 = 1.0f;
                                    break;
                                }
                                float _5361 = _5275.z;
                                float _5366 = clamp(1.14999997615814208984375f + (max(_5361 - (_5263 / float(_5262)), 0.0f) * (130.0f / _4659)), 1.14999997615814208984375f, 7.5f);
                                _5261 = 0;
                                float _5265 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5261 < 16))
                                    {
                                        break;
                                    }
                                    float _5447 = float(_5261);
                                    float _5453 = (_5447 * 2.3999631404876708984375f) + _4667;
                                    float2 _5384 = _4878.xy + (clamp(_5306 + ((float2(cos(_5453), sin(_5453)) * sqrt((_5447 + 0.5f) * 0.0625f)) * _5366), 0.5f.xx, _5301 - 0.5f.xx) / _5428);
                                    float _5386 = _5384.y;
                                    _5384.y = lerp(_5386, 1.0f - _5386, draw_options.z);
                                    if ((_5361 - _4880) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5384, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _5263 = 1.0f;
                                    }
                                    else
                                    {
                                        _5263 = 0.0f;
                                    }
                                    _5261++;
                                    _5265 += _5263;
                                    continue;
                                }
                                _5259 = 1.0f - (draw_cascadeShadow.data[13].z * (_5265 * 0.0625f));
                                break;
                            } while(false);
                            _4649 = lerp(_5056, _5259, _4859);
                            break;
                        }
                    }
                    _4649 = _5056;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = draw_shadow.w == 3.0f;
                }
                if (!_4650)
                {
                    _4649 = 1.0f;
                    break;
                }
                float _4902 = 1.0f - _4665;
                float _4911 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4902));
                float4 _4915 = mul(draw_shadowView, float4(input_worldPosition + (_48 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4902))), 1.0f));
                float _4917 = _4915.w;
                float3 _4919 = _4915.xyz / _4917.xxx;
                if (_4917 <= 0.0f)
                {
                    _4650 = true;
                }
                else
                {
                    float2 _4923 = abs(_4919.xy);
                    _4650 = any(bool2(_4923.x > 0.99500000476837158203125f.xx.x, _4923.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4650)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = _4919.z < 0.0f;
                }
                if (_4650)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = _4919.z > 1.0f;
                }
                if (_4650)
                {
                    _4649 = 1.0f;
                    break;
                }
                float2 _5466 = (_4919.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _5461 = float2(_5466.x, 1.0f - _5466.y);
                }
                else
                {
                    _5461 = _5466;
                }
                uint _5485_dummy_parameter;
                uint2 _5485 = spvTextureSize(shadowImage, uint(0), _5485_dummy_parameter);
                float2 _4947 = 1.0f.xx / float2(float(_5485.x), float(_5485.y));
                _4651 = 0;
                _4653 = 0.0f;
                _4652 = 0;
                for (;;)
                {
                    if (!(_4651 < 8))
                    {
                        break;
                    }
                    float _5495 = float(_4651);
                    float _5501 = (_5495 * 2.3999631404876708984375f) + _4667;
                    float _5508 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5461 + (((float2(cos(_5501), sin(_5501)) * sqrt((_5495 + 0.5f) * 0.125f)) * 6.5f) * _4947), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_5508 < (_4919.z - _4911))
                    {
                        _4653 += _5508;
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
                float _4986 = _4919.z;
                float _4995 = clamp(1.25f + (max(_4986 - (_4653 / float(_4652)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4651 = 0;
                _4654 = 0.0f;
                for (;;)
                {
                    if (!(_4651 < 16))
                    {
                        break;
                    }
                    float _5511 = float(_4651);
                    float _5517 = (_5511 * 2.3999631404876708984375f) + _4667;
                    if ((_4986 - _4911) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5461 + (((float2(cos(_5517), sin(_5517)) * sqrt((_5511 + 0.5f) * 0.0625f)) * _4995) * _4947), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4653 = 1.0f;
                    }
                    else
                    {
                        _4653 = 0.0f;
                    }
                    _4651++;
                    _4654 += _4653;
                    continue;
                }
                _4649 = 1.0f - (draw_shadow.y * (_4654 * 0.0625f));
                break;
            } while(false);
            if (hasNormal)
            {
                _49 = pomScale > 0.001000000047497451305389404296875f;
            }
            else
            {
                _49 = false;
            }
            if (_49)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375f + (pomScale * 0.007000000216066837310791015625f)));
                if (draw_mapFlags.y < 0.0f)
                {
                    _5525 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _5525 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _5525, _2994, _2998).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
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
            float _2639 = ndlSun;
            float _2641 = microShadow;
            microShadow = _4649;
            ndlSun = _2641;
            shadowed = true;
            mainSunMask_1 = clamp((_2639 * _4649) * _2641, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2658 = max(dot(N, L), 0.0f);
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
            nScale = (_2658 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * lerp(1.0f, ambientOcclusion, 0.449999988079071044921875f));
        specTotal += (((((rad * _1354) * ((pow(max(dot(N, normalize(L + _327)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _2658));
        continue;
    }
    float3 diffuseBase = albedo * (1.0f - metallic);
    float3 _5549 = input_worldPosition - draw_environment.data[2].xyz;
    float _5553 = length(_5549);
    float _5561 = (draw_environment.data[1].w * _5553) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5564 = _5549 / max(_5553, 9.9999999747524270787835121154785e-07f).xxx;
    _5599 = false;
    float3 _5600;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5599 = true;
            _5600 = draw_environment.data[1].xyz;
            break;
        }
        int _5601 = 0;
        float3 _5602;
        for (;;)
        {
            bool _5619_ladder_break = false;
            do
            {
                if (!(_5601 < int(draw_environment.data[0].w)))
                {
                    _5619_ladder_break = true;
                    break;
                }
                int _5630 = 2 * _5601;
                int _5631 = 4 + _5630;
                if (draw_environment.data[_5631].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5602 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5602 = draw_environment.data[_5631].xyz;
                }
                float _5654 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5599 = true;
                _5600 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5630].xyz * draw_environment.data[3].y) * ((1.0f - _5654) / pow(max((1.0f + _5654) - ((2.0f * draw_environment.data[3].z) * dot(_5564, normalize(_5602))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _5619_ladder_break = true;
                break;
            } while(false);
            if (_5619_ladder_break)
            {
                break;
            }
            _5601++;
            continue;
        }
        if (_5599)
        {
            break;
        }
        _5599 = true;
        _5600 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5590 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(diffuseBase * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), diffuseBase, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_3250 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _3250 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5600, (1.0f - exp((-_5561) * _5561)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5590) * _5590)).xxx) * alpha, alpha);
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
