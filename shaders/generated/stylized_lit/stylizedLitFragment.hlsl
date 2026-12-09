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
    bool _5607 = false;
    float3 _2935 = float3(input_texcoord, 1.0f);
    float _2939 = dot(draw_uvU.xyz, _2935);
    float _2943 = dot(draw_uvV.xyz, _2935);
    float2 _2932;
    if (draw_options.y > 0.0f)
    {
        _2932 = float2(_2939, 1.0f - _2943);
    }
    else
    {
        _2932 = float2(_2939, _2943);
    }
    float3 _2957 = ddx(input_worldPosition);
    float3 _2964 = ddy(input_worldPosition);
    float3 _2961 = -_2964;
    float2 _2967 = ddx(_2932);
    float2 _2974 = ddy(_2932);
    float2 _2971 = -_2974;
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
        geomN = normalize(cross(_2957, _2961));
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
        float3 _380 = cross(_2961, geomN);
        float3 _382 = cross(geomN, _2957);
        float3 T_1 = (_380 * _2967.x) + (_382 * _2971.x);
        float3 B_1 = (_380 * _2967.y) + (_382 * _2971.y);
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
                float2 _2992;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2992 = float2(_2932.x, 1.0f - _2932.y);
                }
                else
                {
                    _2992 = _2932;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2992, _2967, _2971).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2932;
                float2 _3004;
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
                        _3004 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _3004 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _3004, _2967, _2971).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _3016;
                if (draw_mapFlags.y < 0.0f)
                {
                    _3016 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _3016 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _3016, _2967, _2971).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2932;
            }
            float2 _3028;
            if (draw_mapFlags.y < 0.0f)
            {
                _3028 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _3028 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _3028, _2967, _2971);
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
            curUV = _2932;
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
        curUV = _2932;
        mapDepth = 1.0f;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2967, _2971);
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
        float4 _5718 = _594;
        _5718.x = _599.x;
        _5718.y = _599.y;
        _5718.z = _599.z;
        texel = _5718;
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
        float2 _3042 = floor(_659);
        float2 _3043 = frac(_659);
        float2 _3048 = (_3043 * _3043) * (3.0f.xx - (_3043 * 2.0f));
        float2 _3064 = frac(_3042 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3069 = _3064 + dot(_3064, _3064 + 45.31999969482421875f.xx).xx;
        float2 _3077 = frac((_3042 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3082 = _3077 + dot(_3077, _3077 + 45.31999969482421875f.xx).xx;
        float2 _3090 = frac((_3042 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3095 = _3090 + dot(_3090, _3090 + 45.31999969482421875f.xx).xx;
        float2 _3103 = frac((_3042 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3108 = _3103 + dot(_3103, _3103 + 45.31999969482421875f.xx).xx;
        float _3056 = _3048.x;
        float2 _715 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _3115 = floor(_715);
        float2 _3116 = frac(_715);
        float2 _3121 = (_3116 * _3116) * (3.0f.xx - (_3116 * 2.0f));
        float2 _3137 = frac(_3115 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3142 = _3137 + dot(_3137, _3137 + 45.31999969482421875f.xx).xx;
        float2 _3150 = frac((_3115 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3155 = _3150 + dot(_3150, _3150 + 45.31999969482421875f.xx).xx;
        float2 _3163 = frac((_3115 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3168 = _3163 + dot(_3163, _3163 + 45.31999969482421875f.xx).xx;
        float2 _3176 = frac((_3115 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _3181 = _3176 + dot(_3176, _3176 + 45.31999969482421875f.xx).xx;
        float _3129 = _3121.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_3069.x * _3069.y), frac(_3082.x * _3082.y), _3056), lerp(frac(_3095.x * _3095.y), frac(_3108.x * _3108.y), _3056), _3048.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_3142.x * _3142.y), frac(_3155.x * _3155.y), _3129), lerp(frac(_3168.x * _3168.y), frac(_3181.x * _3181.y), _3129), _3121.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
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
        float2 _3186;
        if (draw_mapFlags.x < 0.0f)
        {
            _3186 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3186 = curUV;
        }
        float4 _sampled_1 = metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _3186, _2967, _2971);
        rough = clamp(rough * _sampled_1.y, 0.07999999821186065673828125f, 1.0f);
        metallic = clamp(metallic * _sampled_1.z, 0.0f, 1.0f);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        float2 _3198;
        if (draw_mapFlags.z < 0.0f)
        {
            _3198 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3198 = curUV;
        }
        ambientOcclusion = mapDepth * lerp(1.0f, occlusionMap.SampleGrad(_occlusionMap_sampler, _3198, _2967, _2971).x, clamp(draw_emission.w, 0.0f, 1.0f));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    float3 mappedEmission;
    if (abs(draw_mapFlags.w) > 0.5f)
    {
        float2 _3210;
        if (draw_mapFlags.w < 0.0f)
        {
            _3210 = float2(curUV.x, 1.0f - curUV.y);
        }
        else
        {
            _3210 = curUV;
        }
        mappedEmission = draw_emission.xyz * emissiveMap.SampleGrad(_emissiveMap_sampler, _3210, _2967, _2971).xyz;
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
    float3 _5691 = input_worldPosition;
    float3 _5692 = input_worldNormal;
    float2 _5693 = input_texcoord;
    float2 _5695 = input_texcoord1;
    float2 _5696 = input_texcoord2;
    float2 _5697 = input_texcoord3;
    float3 _3223;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _3310 = abs(draw_lightmap.x) - 1.0f;
            float2 _3312;
            do
            {
                if (_3310 > 2.5f)
                {
                    _3312 = _5697;
                    break;
                }
                if (_3310 > 1.5f)
                {
                    _3312 = _5696;
                    break;
                }
                if (_3310 > 0.5f)
                {
                    _3312 = _5695;
                    break;
                }
                _3312 = _5693;
                break;
            } while(false);
            float2 _3296 = (_3312 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3335;
            if (draw_lightmap.x < 0.0f)
            {
                _3335 = float2(_3296.x, 1.0f - _3296.y);
            }
            else
            {
                _3335 = _3296;
            }
            _3223 = lightmapImage.Sample(_lightmapImage_sampler, _3335).xyz * draw_lightmap.y;
            break;
        }
        float3 _3224;
        if (dot(_5692, _5692) > 0.0f)
        {
            _3224 = normalize(_5692);
        }
        else
        {
            _3224 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _3371 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _3375 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3384 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3386 = _3371 - 1;
            int _3388 = _3375 - 1;
            float3 _3391 = clamp((_5691 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3384), float(_3386), float(_3388));
            int _3395 = clamp(int(floor(_3391.x)), 0, _3384);
            int _3399 = clamp(int(floor(_3391.y)), 0, _3386);
            int _3403 = clamp(int(floor(_3391.z)), 0, _3388);
            int _3405 = min((_3395 + 1), _3384);
            int _3407 = min((_3399 + 1), _3386);
            int _3409 = min((_3403 + 1), _3388);
            float3 _3414 = _3391 - float3(float(_3395), float(_3399), float(_3403));
            int _3440 = (_3403 * _3371) + _3399;
            int _3436;
            if (draw_probeGrid.z > 0.5f)
            {
                _3436 = ((_3371 * _3375) - 1) - _3440;
            }
            else
            {
                _3436 = _3440;
            }
            int _3448 = _3395 * 7;
            float4 _3453 = probeVolumeImage.Load(int3(int2(_3448, _3436), 0));
            float4 _3460 = probeVolumeImage.Load(int3(int2(_3448 + 1, _3436), 0));
            float4 _3467 = probeVolumeImage.Load(int3(int2(_3448 + 2, _3436), 0));
            float4 _3474 = probeVolumeImage.Load(int3(int2(_3448 + 3, _3436), 0));
            float4 _3481 = probeVolumeImage.Load(int3(int2(_3448 + 4, _3436), 0));
            float4 _3488 = probeVolumeImage.Load(int3(int2(_3448 + 5, _3436), 0));
            float _3524 = 1.09254801273345947265625f * _3224.x;
            float3 _3554 = max(((((((((_3453.xyz * 0.2820949852466583251953125f) + (float3(_3453.w, _3460.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_3460.zw, _3467.x) * (0.48860299587249755859375f * _3224.z))) + (_3467.yzw * (0.48860299587249755859375f * _3224.x))) + (_3474.xyz * (_3524 * _3224.y))) + (float3(_3474.w, _3481.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_3481.zw, _3488.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_3488.yzw * (_3524 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_3448 + 6, _3436), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _3559 = (_3403 * _3371) + _3399;
            int _3555;
            if (draw_probeGrid.z > 0.5f)
            {
                _3555 = ((_3371 * _3375) - 1) - _3559;
            }
            else
            {
                _3555 = _3559;
            }
            int _3567 = _3405 * 7;
            float4 _3572 = probeVolumeImage.Load(int3(int2(_3567, _3555), 0));
            float4 _3579 = probeVolumeImage.Load(int3(int2(_3567 + 1, _3555), 0));
            float4 _3586 = probeVolumeImage.Load(int3(int2(_3567 + 2, _3555), 0));
            float4 _3593 = probeVolumeImage.Load(int3(int2(_3567 + 3, _3555), 0));
            float4 _3600 = probeVolumeImage.Load(int3(int2(_3567 + 4, _3555), 0));
            float4 _3607 = probeVolumeImage.Load(int3(int2(_3567 + 5, _3555), 0));
            float _3643 = 1.09254801273345947265625f * _3224.x;
            float3 _3673 = max(((((((((_3572.xyz * 0.2820949852466583251953125f) + (float3(_3572.w, _3579.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_3579.zw, _3586.x) * (0.48860299587249755859375f * _3224.z))) + (_3586.yzw * (0.48860299587249755859375f * _3224.x))) + (_3593.xyz * (_3643 * _3224.y))) + (float3(_3593.w, _3600.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_3600.zw, _3607.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_3607.yzw * (_3643 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_3567 + 6, _3555), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _3678 = (_3403 * _3371) + _3407;
            int _3674;
            if (draw_probeGrid.z > 0.5f)
            {
                _3674 = ((_3371 * _3375) - 1) - _3678;
            }
            else
            {
                _3674 = _3678;
            }
            int _3686 = _3395 * 7;
            float4 _3691 = probeVolumeImage.Load(int3(int2(_3686, _3674), 0));
            float4 _3698 = probeVolumeImage.Load(int3(int2(_3686 + 1, _3674), 0));
            float4 _3705 = probeVolumeImage.Load(int3(int2(_3686 + 2, _3674), 0));
            float4 _3712 = probeVolumeImage.Load(int3(int2(_3686 + 3, _3674), 0));
            float4 _3719 = probeVolumeImage.Load(int3(int2(_3686 + 4, _3674), 0));
            float4 _3726 = probeVolumeImage.Load(int3(int2(_3686 + 5, _3674), 0));
            float _3762 = 1.09254801273345947265625f * _3224.x;
            float3 _3792 = max(((((((((_3691.xyz * 0.2820949852466583251953125f) + (float3(_3691.w, _3698.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_3698.zw, _3705.x) * (0.48860299587249755859375f * _3224.z))) + (_3705.yzw * (0.48860299587249755859375f * _3224.x))) + (_3712.xyz * (_3762 * _3224.y))) + (float3(_3712.w, _3719.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_3719.zw, _3726.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_3726.yzw * (_3762 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_3686 + 6, _3674), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _3797 = (_3403 * _3371) + _3407;
            int _3793;
            if (draw_probeGrid.z > 0.5f)
            {
                _3793 = ((_3371 * _3375) - 1) - _3797;
            }
            else
            {
                _3793 = _3797;
            }
            int _3805 = _3405 * 7;
            float4 _3810 = probeVolumeImage.Load(int3(int2(_3805, _3793), 0));
            float4 _3817 = probeVolumeImage.Load(int3(int2(_3805 + 1, _3793), 0));
            float4 _3824 = probeVolumeImage.Load(int3(int2(_3805 + 2, _3793), 0));
            float4 _3831 = probeVolumeImage.Load(int3(int2(_3805 + 3, _3793), 0));
            float4 _3838 = probeVolumeImage.Load(int3(int2(_3805 + 4, _3793), 0));
            float4 _3845 = probeVolumeImage.Load(int3(int2(_3805 + 5, _3793), 0));
            float _3881 = 1.09254801273345947265625f * _3224.x;
            float3 _3911 = max(((((((((_3810.xyz * 0.2820949852466583251953125f) + (float3(_3810.w, _3817.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_3817.zw, _3824.x) * (0.48860299587249755859375f * _3224.z))) + (_3824.yzw * (0.48860299587249755859375f * _3224.x))) + (_3831.xyz * (_3881 * _3224.y))) + (float3(_3831.w, _3838.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_3838.zw, _3845.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_3845.yzw * (_3881 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_3805 + 6, _3793), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _3916 = (_3409 * _3371) + _3399;
            int _3912;
            if (draw_probeGrid.z > 0.5f)
            {
                _3912 = ((_3371 * _3375) - 1) - _3916;
            }
            else
            {
                _3912 = _3916;
            }
            int _3924 = _3395 * 7;
            float4 _3929 = probeVolumeImage.Load(int3(int2(_3924, _3912), 0));
            float4 _3936 = probeVolumeImage.Load(int3(int2(_3924 + 1, _3912), 0));
            float4 _3943 = probeVolumeImage.Load(int3(int2(_3924 + 2, _3912), 0));
            float4 _3950 = probeVolumeImage.Load(int3(int2(_3924 + 3, _3912), 0));
            float4 _3957 = probeVolumeImage.Load(int3(int2(_3924 + 4, _3912), 0));
            float4 _3964 = probeVolumeImage.Load(int3(int2(_3924 + 5, _3912), 0));
            float _4000 = 1.09254801273345947265625f * _3224.x;
            float3 _4030 = max(((((((((_3929.xyz * 0.2820949852466583251953125f) + (float3(_3929.w, _3936.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_3936.zw, _3943.x) * (0.48860299587249755859375f * _3224.z))) + (_3943.yzw * (0.48860299587249755859375f * _3224.x))) + (_3950.xyz * (_4000 * _3224.y))) + (float3(_3950.w, _3957.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_3957.zw, _3964.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_3964.yzw * (_4000 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_3924 + 6, _3912), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _4035 = (_3409 * _3371) + _3399;
            int _4031;
            if (draw_probeGrid.z > 0.5f)
            {
                _4031 = ((_3371 * _3375) - 1) - _4035;
            }
            else
            {
                _4031 = _4035;
            }
            int _4043 = _3405 * 7;
            float4 _4048 = probeVolumeImage.Load(int3(int2(_4043, _4031), 0));
            float4 _4055 = probeVolumeImage.Load(int3(int2(_4043 + 1, _4031), 0));
            float4 _4062 = probeVolumeImage.Load(int3(int2(_4043 + 2, _4031), 0));
            float4 _4069 = probeVolumeImage.Load(int3(int2(_4043 + 3, _4031), 0));
            float4 _4076 = probeVolumeImage.Load(int3(int2(_4043 + 4, _4031), 0));
            float4 _4083 = probeVolumeImage.Load(int3(int2(_4043 + 5, _4031), 0));
            float _4119 = 1.09254801273345947265625f * _3224.x;
            float3 _4149 = max(((((((((_4048.xyz * 0.2820949852466583251953125f) + (float3(_4048.w, _4055.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_4055.zw, _4062.x) * (0.48860299587249755859375f * _3224.z))) + (_4062.yzw * (0.48860299587249755859375f * _3224.x))) + (_4069.xyz * (_4119 * _3224.y))) + (float3(_4069.w, _4076.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_4076.zw, _4083.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_4083.yzw * (_4119 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_4043 + 6, _4031), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _4154 = (_3409 * _3371) + _3407;
            int _4150;
            if (draw_probeGrid.z > 0.5f)
            {
                _4150 = ((_3371 * _3375) - 1) - _4154;
            }
            else
            {
                _4150 = _4154;
            }
            int _4162 = _3395 * 7;
            float4 _4167 = probeVolumeImage.Load(int3(int2(_4162, _4150), 0));
            float4 _4174 = probeVolumeImage.Load(int3(int2(_4162 + 1, _4150), 0));
            float4 _4181 = probeVolumeImage.Load(int3(int2(_4162 + 2, _4150), 0));
            float4 _4188 = probeVolumeImage.Load(int3(int2(_4162 + 3, _4150), 0));
            float4 _4195 = probeVolumeImage.Load(int3(int2(_4162 + 4, _4150), 0));
            float4 _4202 = probeVolumeImage.Load(int3(int2(_4162 + 5, _4150), 0));
            float _4238 = 1.09254801273345947265625f * _3224.x;
            float3 _4268 = max(((((((((_4167.xyz * 0.2820949852466583251953125f) + (float3(_4167.w, _4174.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_4174.zw, _4181.x) * (0.48860299587249755859375f * _3224.z))) + (_4181.yzw * (0.48860299587249755859375f * _3224.x))) + (_4188.xyz * (_4238 * _3224.y))) + (float3(_4188.w, _4195.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_4195.zw, _4202.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_4202.yzw * (_4238 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_4162 + 6, _4150), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            int _4273 = (_3409 * _3371) + _3407;
            int _4269;
            if (draw_probeGrid.z > 0.5f)
            {
                _4269 = ((_3371 * _3375) - 1) - _4273;
            }
            else
            {
                _4269 = _4273;
            }
            int _4281 = _3405 * 7;
            float4 _4286 = probeVolumeImage.Load(int3(int2(_4281, _4269), 0));
            float4 _4293 = probeVolumeImage.Load(int3(int2(_4281 + 1, _4269), 0));
            float4 _4300 = probeVolumeImage.Load(int3(int2(_4281 + 2, _4269), 0));
            float4 _4307 = probeVolumeImage.Load(int3(int2(_4281 + 3, _4269), 0));
            float4 _4314 = probeVolumeImage.Load(int3(int2(_4281 + 4, _4269), 0));
            float4 _4321 = probeVolumeImage.Load(int3(int2(_4281 + 5, _4269), 0));
            float _4357 = 1.09254801273345947265625f * _3224.x;
            float3 _4387 = max(((((((((_4286.xyz * 0.2820949852466583251953125f) + (float3(_4286.w, _4293.xy) * (0.48860299587249755859375f * _3224.y))) + (float3(_4293.zw, _4300.x) * (0.48860299587249755859375f * _3224.z))) + (_4300.yzw * (0.48860299587249755859375f * _3224.x))) + (_4307.xyz * (_4357 * _3224.y))) + (float3(_4307.w, _4314.xy) * ((1.09254801273345947265625f * _3224.y) * _3224.z))) + (float3(_4314.zw, _4321.x) * (0.3153919875621795654296875f * (((3.0f * _3224.z) * _3224.z) - 1.0f)))) + (_4321.yzw * (_4357 * _3224.z))) + (probeVolumeImage.Load(int3(int2(_4281 + 6, _4269), 0)).xyz * (0.546274006366729736328125f * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), 0.0f.xxx);
            float3 _3424 = _3414.x.xxx;
            float3 _3430 = _3414.y.xxx;
            _3223 = lerp(lerp(lerp(_3554, _3673, _3424), lerp(_3792, _3911, _3424), _3430), lerp(lerp(_4030, _4149, _3424), lerp(_4268, _4387, _3424), _3430), _3414.z.xxx);
            break;
        }
        float3 _4391 = _3224 * _3224;
        float3 _4388;
        if (_3224.x >= 0.0f)
        {
            _4388 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4388 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4398 = _4388;
        if (_3224.y >= 0.0f)
        {
            _4388 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4388 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4406 = _4388;
        if (_3224.z >= 0.0f)
        {
            _4388 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4388 = draw_diffuseProbe.data[5].xyz;
        }
        _3223 = draw_environment.data[0].xyz + (((_4398 * _4391.x) + (_4406 * _4391.y)) + (_4388 * _4391.z));
        break;
    } while(false);
    float3 _1354 = lerp(1.0f.xxx, albedo, metallic.xxx);
    float3 specTotal;
    if (draw_environment.data[21].z > 0.0f)
    {
        float3 _4418;
        if (dot(_327, _327) > 0.0f)
        {
            _4418 = normalize(reflect(-_327, N));
        }
        else
        {
            _4418 = N;
        }
        float3 _4419;
        if (abs(_4418.y) < 0.89999997615814208984375f)
        {
            _4419 = float3(0.0f, 1.0f, 0.0f);
        }
        else
        {
            _4419 = float3(1.0f, 0.0f, 0.0f);
        }
        float3 _4440 = normalize(cross(_4419, _4418));
        float _4443 = rough * rough;
        float _4444 = _4443 * 5.0f;
        float _4521 = acos(clamp(_4418.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        float3 _4451 = _4440 * _4443;
        float3 _4454 = normalize(_4418 + _4451);
        float _4535 = acos(clamp(_4454.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        float3 _4462 = normalize(_4418 - _4451);
        float _4549 = acos(clamp(_4462.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        float3 _4469 = cross(_4418, _4440) * _4443;
        float3 _4472 = normalize(_4418 + _4469);
        float _4563 = acos(clamp(_4472.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        float3 _4481 = normalize(_4418 - _4469);
        float _4577 = acos(clamp(_4481.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
        float3 _4491 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
        float3 _4508 = lerp(specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4418.z, _4418.x) * 0.15915493667125701904296875f), lerp(_4521, 1.0f - _4521, draw_environment.data[21].w)), _4444).xyz, (((specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4454.z, _4454.x) * 0.15915493667125701904296875f), lerp(_4535, 1.0f - _4535, draw_environment.data[21].w)), _4444).xyz + specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4462.z, _4462.x) * 0.15915493667125701904296875f), lerp(_4549, 1.0f - _4549, draw_environment.data[21].w)), _4444).xyz) + specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4472.z, _4472.x) * 0.15915493667125701904296875f), lerp(_4563, 1.0f - _4563, draw_environment.data[21].w)), _4444).xyz) + specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_4481.z, _4481.x) * 0.15915493667125701904296875f), lerp(_4577, 1.0f - _4577, draw_environment.data[21].w)), _4444).xyz) * 0.25f, (_4443 * 0.800000011920928955078125f).xxx) * (_4491 + ((max((1.0f - rough).xxx, _4491) - _4491) * pow(1.0f - clamp(dot(N, _327), 0.0f, 1.0f), 5.0f)));
        specTotal = ((_4508 * (1.0f.xxx + (_4491 * ((_4443 * 0.449999988079071044921875f) * metallic)))) * draw_environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = 0.0f.xxx;
    }
    int _4588 = int(draw_environment.data[0].w);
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
    float3 _4589;
    float _4590;
    float _4657;
    bool _4658;
    int _4659;
    int _4660;
    float _4661;
    float _4662;
    float4x4 _4663;
    bool _4664;
    bool _4665;
    bool _4666;
    float _4667;
    float4x4 _4668;
    float _5064;
    bool _5065;
    float _5267;
    bool _5268;
    float2 _5469;
    float2 _5533;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4588)
        {
            break;
        }
        int _4593 = 2 * i;
        int _4594 = 4 + _4593;
        bool _4599 = draw_environment.data[_4594].w > 0.0f;
        if (_4599)
        {
            _4589 = draw_environment.data[_4594].xyz - input_worldPosition;
        }
        else
        {
            _4589 = draw_environment.data[_4594].xyz;
        }
        float _4608 = max(length(_4589), 9.9999999747524270787835121154785e-07f);
        float3 L = _4589 / _4608.xxx;
        if (_4599)
        {
            _4590 = max(1.0f - (_4608 / draw_environment.data[_4594].w), 0.0f);
        }
        else
        {
            _4590 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4590 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4593].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4593].xyz * _4590) * _4590;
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
                float _4673 = clamp(dot(_48, L), 0.0f, 1.0f);
                float _4675 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = draw_shadow.w == 5.0f;
                }
                if (_4658)
                {
                    int _4693 = int(draw_cascadeShadow.data[13].x);
                    if (_4693 < 2)
                    {
                        _4657 = 1.0f;
                        break;
                    }
                    float4x4 _5054 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _5058 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _5062 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4724 = 1.0f - _4673;
                    float3 _4728 = input_worldPosition + (_48 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4724)));
                    _4659 = 0;
                    for (;;)
                    {
                        if (!(_4659 < 3))
                        {
                            _4660 = -1;
                            _4661 = 0.0f;
                            break;
                        }
                        if (_4659 >= _4693)
                        {
                            _4660 = -1;
                            _4661 = 0.0f;
                            break;
                        }
                        if (_4659 == 0)
                        {
                            _4663 = _5054;
                        }
                        else
                        {
                            if (_4659 == 1)
                            {
                                _4663 = _5058;
                            }
                            else
                            {
                                _4663 = _5062;
                            }
                        }
                        float4 _4753 = mul(_4663, float4(_4728, 1.0f));
                        float _4755 = _4753.w;
                        float3 _4757 = _4753.xyz / _4755.xxx;
                        if (_4755 > 0.0f)
                        {
                            _4658 = abs(_4757.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4658 = false;
                        }
                        if (_4658)
                        {
                            _4664 = abs(_4757.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4664 = false;
                        }
                        if (_4664)
                        {
                            _4665 = _4757.z >= 0.0f;
                        }
                        else
                        {
                            _4665 = false;
                        }
                        if (_4665)
                        {
                            _4666 = _4757.z <= 1.0f;
                        }
                        else
                        {
                            _4666 = false;
                        }
                        if (_4666)
                        {
                            _4660 = _4659;
                            _4661 = max(abs(_4757.x), abs(_4757.y));
                            break;
                        }
                        _4659++;
                        continue;
                    }
                    if (_4660 < 0)
                    {
                        _4657 = 1.0f;
                        break;
                    }
                    float _4807 = draw_cascadeShadow.data[14].z / float(_4693);
                    float _4812 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4724));
                    bool _4816 = _4660 == 0;
                    if (_4816)
                    {
                        _4662 = 1.0f;
                    }
                    else
                    {
                        if (_4660 == 1)
                        {
                            _4662 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4662 = 3.0f;
                        }
                    }
                    float _4826 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4724);
                    if (_4816)
                    {
                        _4663 = _5054;
                    }
                    else
                    {
                        if (_4660 == 1)
                        {
                            _4663 = _5058;
                        }
                        else
                        {
                            _4663 = _5062;
                        }
                    }
                    float4 _4846 = float4(draw_cascadeShadow.data[14].x + (float(_4660) * _4807), draw_cascadeShadow.data[14].y, _4807, draw_cascadeShadow.data[14].w);
                    float _4848 = _4812 * _4662;
                    do
                    {
                        float4 _5076 = mul(_4663, float4(input_worldPosition + (_48 * (_4826 * _4662)), 1.0f));
                        float _5078 = _5076.w;
                        float3 _5080 = _5076.xyz / _5078.xxx;
                        if (_5078 <= 0.0f)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            float2 _5084 = abs(_5080.xy);
                            _5065 = any(bool2(_5084.x > 0.99500000476837158203125f.xx.x, _5084.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_5065)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            _5065 = _5080.z < 0.0f;
                        }
                        if (_5065)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            _5065 = _5080.z > 1.0f;
                        }
                        if (_5065)
                        {
                            _5064 = 1.0f;
                            break;
                        }
                        uint _5226_dummy_parameter;
                        uint2 _5226 = spvTextureSize(shadowImage, uint(0), _5226_dummy_parameter);
                        float2 _5233 = float2(float(_5226.x), float(_5226.y));
                        float2 _5106 = _4846.zw * _5233;
                        float2 _5111 = ((_5080.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5106;
                        int _5066 = 0;
                        float _5068 = 0.0f;
                        int _5067 = 0;
                        for (;;)
                        {
                            if (!(_5066 < 8))
                            {
                                break;
                            }
                            float _5236 = float(_5066);
                            float _5242 = (_5236 * 2.3999631404876708984375f) + _4675;
                            float2 _5132 = _4846.xy + (clamp(_5111 + ((float2(cos(_5242), sin(_5242)) * sqrt((_5236 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5106 - 0.5f.xx) / _5233);
                            float _5134 = _5132.y;
                            _5132.y = lerp(_5134, 1.0f - _5134, draw_options.z);
                            float _5249 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5132, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_5249 < (_5080.z - _4848))
                            {
                                _5068 += _5249;
                                _5067++;
                            }
                            _5066++;
                            continue;
                        }
                        if (_5067 == 0)
                        {
                            _5064 = 1.0f;
                            break;
                        }
                        float _5166 = _5080.z;
                        float _5171 = clamp(1.14999997615814208984375f + (max(_5166 - (_5068 / float(_5067)), 0.0f) * (130.0f / _4662)), 1.14999997615814208984375f, 7.5f);
                        _5066 = 0;
                        float _5070 = 0.0f;
                        for (;;)
                        {
                            if (!(_5066 < 16))
                            {
                                break;
                            }
                            float _5252 = float(_5066);
                            float _5258 = (_5252 * 2.3999631404876708984375f) + _4675;
                            float2 _5189 = _4846.xy + (clamp(_5111 + ((float2(cos(_5258), sin(_5258)) * sqrt((_5252 + 0.5f) * 0.0625f)) * _5171), 0.5f.xx, _5106 - 0.5f.xx) / _5233);
                            float _5191 = _5189.y;
                            _5189.y = lerp(_5191, 1.0f - _5191, draw_options.z);
                            if ((_5166 - _4848) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5189, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _5068 = 1.0f;
                            }
                            else
                            {
                                _5068 = 0.0f;
                            }
                            _5066++;
                            _5070 += _5068;
                            continue;
                        }
                        _5064 = 1.0f - (draw_cascadeShadow.data[13].z * (_5070 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4658 = (_4660 + 1) < _4693;
                    }
                    else
                    {
                        _4658 = false;
                    }
                    if (_4658)
                    {
                        float _4867 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4661);
                        if (_4867 > 0.0f)
                        {
                            int _4871 = _4660 + 1;
                            bool _4872 = _4871 == 1;
                            if (_4872)
                            {
                                _4667 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4667 = 3.0f;
                            }
                            if (_4872)
                            {
                                _4668 = _5058;
                            }
                            else
                            {
                                _4668 = _5062;
                            }
                            float4 _4886 = float4(draw_cascadeShadow.data[14].x + (float(_4871) * _4807), draw_cascadeShadow.data[14].y, _4807, draw_cascadeShadow.data[14].w);
                            float _4888 = _4812 * _4667;
                            do
                            {
                                float4 _5279 = mul(_4668, float4(input_worldPosition + (_48 * (_4826 * _4667)), 1.0f));
                                float _5281 = _5279.w;
                                float3 _5283 = _5279.xyz / _5281.xxx;
                                if (_5281 <= 0.0f)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    float2 _5287 = abs(_5283.xy);
                                    _5268 = any(bool2(_5287.x > 0.99500000476837158203125f.xx.x, _5287.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_5268)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    _5268 = _5283.z < 0.0f;
                                }
                                if (_5268)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    _5268 = _5283.z > 1.0f;
                                }
                                if (_5268)
                                {
                                    _5267 = 1.0f;
                                    break;
                                }
                                uint _5429_dummy_parameter;
                                uint2 _5429 = spvTextureSize(shadowImage, uint(0), _5429_dummy_parameter);
                                float2 _5436 = float2(float(_5429.x), float(_5429.y));
                                float2 _5309 = _4886.zw * _5436;
                                float2 _5314 = ((_5283.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _5309;
                                int _5269 = 0;
                                float _5271 = 0.0f;
                                int _5270 = 0;
                                for (;;)
                                {
                                    if (!(_5269 < 8))
                                    {
                                        break;
                                    }
                                    float _5439 = float(_5269);
                                    float _5445 = (_5439 * 2.3999631404876708984375f) + _4675;
                                    float2 _5335 = _4886.xy + (clamp(_5314 + ((float2(cos(_5445), sin(_5445)) * sqrt((_5439 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _5309 - 0.5f.xx) / _5436);
                                    float _5337 = _5335.y;
                                    _5335.y = lerp(_5337, 1.0f - _5337, draw_options.z);
                                    float _5452 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _5335, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_5452 < (_5283.z - _4888))
                                    {
                                        _5271 += _5452;
                                        _5270++;
                                    }
                                    _5269++;
                                    continue;
                                }
                                if (_5270 == 0)
                                {
                                    _5267 = 1.0f;
                                    break;
                                }
                                float _5369 = _5283.z;
                                float _5374 = clamp(1.14999997615814208984375f + (max(_5369 - (_5271 / float(_5270)), 0.0f) * (130.0f / _4667)), 1.14999997615814208984375f, 7.5f);
                                _5269 = 0;
                                float _5273 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5269 < 16))
                                    {
                                        break;
                                    }
                                    float _5455 = float(_5269);
                                    float _5461 = (_5455 * 2.3999631404876708984375f) + _4675;
                                    float2 _5392 = _4886.xy + (clamp(_5314 + ((float2(cos(_5461), sin(_5461)) * sqrt((_5455 + 0.5f) * 0.0625f)) * _5374), 0.5f.xx, _5309 - 0.5f.xx) / _5436);
                                    float _5394 = _5392.y;
                                    _5392.y = lerp(_5394, 1.0f - _5394, draw_options.z);
                                    if ((_5369 - _4888) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5392, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _5271 = 1.0f;
                                    }
                                    else
                                    {
                                        _5271 = 0.0f;
                                    }
                                    _5269++;
                                    _5273 += _5271;
                                    continue;
                                }
                                _5267 = 1.0f - (draw_cascadeShadow.data[13].z * (_5273 * 0.0625f));
                                break;
                            } while(false);
                            _4657 = lerp(_5064, _5267, _4867);
                            break;
                        }
                    }
                    _4657 = _5064;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = draw_shadow.w == 3.0f;
                }
                if (!_4658)
                {
                    _4657 = 1.0f;
                    break;
                }
                float _4910 = 1.0f - _4673;
                float _4919 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4910));
                float4 _4923 = mul(draw_shadowView, float4(input_worldPosition + (_48 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4910))), 1.0f));
                float _4925 = _4923.w;
                float3 _4927 = _4923.xyz / _4925.xxx;
                if (_4925 <= 0.0f)
                {
                    _4658 = true;
                }
                else
                {
                    float2 _4931 = abs(_4927.xy);
                    _4658 = any(bool2(_4931.x > 0.99500000476837158203125f.xx.x, _4931.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4658)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = _4927.z < 0.0f;
                }
                if (_4658)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = _4927.z > 1.0f;
                }
                if (_4658)
                {
                    _4657 = 1.0f;
                    break;
                }
                float2 _5474 = (_4927.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _5469 = float2(_5474.x, 1.0f - _5474.y);
                }
                else
                {
                    _5469 = _5474;
                }
                uint _5493_dummy_parameter;
                uint2 _5493 = spvTextureSize(shadowImage, uint(0), _5493_dummy_parameter);
                float2 _4955 = 1.0f.xx / float2(float(_5493.x), float(_5493.y));
                _4659 = 0;
                _4661 = 0.0f;
                _4660 = 0;
                for (;;)
                {
                    if (!(_4659 < 8))
                    {
                        break;
                    }
                    float _5503 = float(_4659);
                    float _5509 = (_5503 * 2.3999631404876708984375f) + _4675;
                    float _5516 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5469 + (((float2(cos(_5509), sin(_5509)) * sqrt((_5503 + 0.5f) * 0.125f)) * 6.5f) * _4955), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_5516 < (_4927.z - _4919))
                    {
                        _4661 += _5516;
                        _4660++;
                    }
                    _4659++;
                    continue;
                }
                if (_4660 == 0)
                {
                    _4657 = 1.0f;
                    break;
                }
                float _4994 = _4927.z;
                float _5003 = clamp(1.25f + (max(_4994 - (_4661 / float(_4660)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4659 = 0;
                _4662 = 0.0f;
                for (;;)
                {
                    if (!(_4659 < 16))
                    {
                        break;
                    }
                    float _5519 = float(_4659);
                    float _5525 = (_5519 * 2.3999631404876708984375f) + _4675;
                    if ((_4994 - _4919) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_5469 + (((float2(cos(_5525), sin(_5525)) * sqrt((_5519 + 0.5f) * 0.0625f)) * _5003) * _4955), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4661 = 1.0f;
                    }
                    else
                    {
                        _4661 = 0.0f;
                    }
                    _4659++;
                    _4662 += _4661;
                    continue;
                }
                _4657 = 1.0f - (draw_shadow.y * (_4662 * 0.0625f));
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
                    _5533 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _5533 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _5533, _2967, _2971).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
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
            float _2612 = ndlSun;
            float _2614 = microShadow;
            microShadow = _4657;
            ndlSun = _2614;
            shadowed = true;
            mainSunMask_1 = clamp((_2612 * _4657) * _2614, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2631 = max(dot(N, L), 0.0f);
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
            nScale = (_2631 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * lerp(1.0f, ambientOcclusion, 0.449999988079071044921875f));
        specTotal += (((((rad * _1354) * ((pow(max(dot(N, normalize(L + _327)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _2631));
        continue;
    }
    float3 diffuseBase = albedo * (1.0f - metallic);
    float3 _5557 = input_worldPosition - draw_environment.data[2].xyz;
    float _5561 = length(_5557);
    float _5569 = (draw_environment.data[1].w * _5561) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5572 = _5557 / max(_5561, 9.9999999747524270787835121154785e-07f).xxx;
    _5607 = false;
    float3 _5608;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5607 = true;
            _5608 = draw_environment.data[1].xyz;
            break;
        }
        int _5609 = 0;
        float3 _5610;
        for (;;)
        {
            bool _5627_ladder_break = false;
            do
            {
                if (!(_5609 < int(draw_environment.data[0].w)))
                {
                    _5627_ladder_break = true;
                    break;
                }
                int _5638 = 2 * _5609;
                int _5639 = 4 + _5638;
                if (draw_environment.data[_5639].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5610 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5610 = draw_environment.data[_5639].xyz;
                }
                float _5662 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5607 = true;
                _5608 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5638].xyz * draw_environment.data[3].y) * ((1.0f - _5662) / pow(max((1.0f + _5662) - ((2.0f * draw_environment.data[3].z) * dot(_5572, normalize(_5610))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _5627_ladder_break = true;
                break;
            } while(false);
            if (_5627_ladder_break)
            {
                break;
            }
            _5609++;
            continue;
        }
        if (_5607)
        {
            break;
        }
        _5607 = true;
        _5608 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5598 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(diffuseBase * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), diffuseBase, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_3223 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _3223 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5608, (1.0f - exp((-_5569) * _5569)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5598) * _5598)).xxx) * alpha, alpha);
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
