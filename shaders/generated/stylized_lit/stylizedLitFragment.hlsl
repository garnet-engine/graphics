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
    bool _5121 = false;
    float3 _2648 = float3(input_texcoord, 1.0f);
    float _2652 = dot(draw_uvU.xyz, _2648);
    float _2656 = dot(draw_uvV.xyz, _2648);
    float2 _2645;
    if (draw_options.y > 0.0f)
    {
        _2645 = float2(_2652, 1.0f - _2656);
    }
    else
    {
        _2645 = float2(_2652, _2656);
    }
    float3 _2670 = ddx(input_worldPosition);
    float3 _2677 = ddy(input_worldPosition);
    float3 _2674 = -_2677;
    float2 _2680 = ddx(_2645);
    float2 _2687 = ddy(_2645);
    float2 _2684 = -_2687;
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
        geomN = normalize(cross(_2670, _2674));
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
        float3 _341 = cross(_2674, geomN);
        float3 _343 = cross(geomN, _2670);
        float3 T_1 = (_341 * _2680.x) + (_343 * _2684.x);
        float3 B_1 = (_341 * _2680.y) + (_343 * _2684.y);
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
                float2 _2705;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2705 = float2(_2645.x, 1.0f - _2645.y);
                }
                else
                {
                    _2705 = _2645;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2705, _2680, _2684).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2645;
                float2 _2717;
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
                        _2717 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _2717 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2717, _2680, _2684).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2729;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2729 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _2729 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _2729, _2680, _2684).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2645;
            }
            float2 _2741;
            if (draw_mapFlags.y < 0.0f)
            {
                _2741 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _2741 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _2741, _2680, _2684);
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
            curUV = _2645;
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
        curUV = _2645;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0f;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2680, _2684);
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
        float4 _5230 = _556;
        _5230.x = _561.x;
        _5230.y = _561.y;
        _5230.z = _561.z;
        texel = _5230;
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
        float2 _2755 = floor(_621);
        float2 _2756 = frac(_621);
        float2 _2761 = (_2756 * _2756) * (3.0f.xx - (_2756 * 2.0f));
        float2 _2777 = frac(_2755 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2782 = _2777 + dot(_2777, _2777 + 45.31999969482421875f.xx).xx;
        float2 _2790 = frac((_2755 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2795 = _2790 + dot(_2790, _2790 + 45.31999969482421875f.xx).xx;
        float2 _2803 = frac((_2755 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2808 = _2803 + dot(_2803, _2803 + 45.31999969482421875f.xx).xx;
        float2 _2816 = frac((_2755 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2821 = _2816 + dot(_2816, _2816 + 45.31999969482421875f.xx).xx;
        float _2769 = _2761.x;
        float2 _677 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _2828 = floor(_677);
        float2 _2829 = frac(_677);
        float2 _2834 = (_2829 * _2829) * (3.0f.xx - (_2829 * 2.0f));
        float2 _2850 = frac(_2828 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2855 = _2850 + dot(_2850, _2850 + 45.31999969482421875f.xx).xx;
        float2 _2863 = frac((_2828 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2868 = _2863 + dot(_2863, _2863 + 45.31999969482421875f.xx).xx;
        float2 _2876 = frac((_2828 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2881 = _2876 + dot(_2876, _2876 + 45.31999969482421875f.xx).xx;
        float2 _2889 = frac((_2828 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2894 = _2889 + dot(_2889, _2889 + 45.31999969482421875f.xx).xx;
        float _2842 = _2834.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2782.x * _2782.y), frac(_2795.x * _2795.y), _2769), lerp(frac(_2808.x * _2808.y), frac(_2821.x * _2821.y), _2769), _2761.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2855.x * _2855.y), frac(_2868.x * _2868.y), _2842), lerp(frac(_2881.x * _2881.y), frac(_2894.x * _2894.y), _2842), _2834.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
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
    float3 _5205 = input_worldPosition;
    float3 _5206 = input_worldNormal;
    float2 _5207 = input_texcoord;
    float2 _5209 = input_texcoord1;
    float2 _5210 = input_texcoord2;
    float2 _5211 = input_texcoord3;
    float3 _2900;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2987 = abs(draw_lightmap.x) - 1.0f;
            float2 _2989;
            do
            {
                if (_2987 > 2.5f)
                {
                    _2989 = _5211;
                    break;
                }
                if (_2987 > 1.5f)
                {
                    _2989 = _5210;
                    break;
                }
                if (_2987 > 0.5f)
                {
                    _2989 = _5209;
                    break;
                }
                _2989 = _5207;
                break;
            } while(false);
            float2 _2973 = (_2989 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3012;
            if (draw_lightmap.x < 0.0f)
            {
                _3012 = float2(_2973.x, 1.0f - _2973.y);
            }
            else
            {
                _3012 = _2973;
            }
            _2900 = lightmapImage.Sample(_lightmapImage_sampler, _3012).xyz * draw_lightmap.y;
            break;
        }
        float3 _2901;
        if (dot(_5206, _5206) > 0.0f)
        {
            _2901 = normalize(_5206);
        }
        else
        {
            _2901 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _3048 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _3052 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _3061 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _3063 = _3048 - 1;
            int _3065 = _3052 - 1;
            float3 _3068 = clamp((_5205 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_3061), float(_3063), float(_3065));
            int _3072 = clamp(int(floor(_3068.x)), 0, _3061);
            int _3076 = clamp(int(floor(_3068.y)), 0, _3063);
            int _3080 = clamp(int(floor(_3068.z)), 0, _3065);
            int _3082 = min((_3072 + 1), _3061);
            int _3084 = min((_3076 + 1), _3063);
            int _3086 = min((_3080 + 1), _3065);
            float3 _3091 = _3068 - float3(float(_3072), float(_3076), float(_3080));
            int _3117 = (_3080 * _3048) + _3076;
            int _3113;
            if (draw_probeGrid.z > 0.5f)
            {
                _3113 = ((_3048 * _3052) - 1) - _3117;
            }
            else
            {
                _3113 = _3117;
            }
            int _3125 = _3072 * 7;
            float4 _3130 = probeVolumeImage.Load(int3(int2(_3125, _3113), 0));
            float4 _3137 = probeVolumeImage.Load(int3(int2(_3125 + 1, _3113), 0));
            float4 _3144 = probeVolumeImage.Load(int3(int2(_3125 + 2, _3113), 0));
            float4 _3151 = probeVolumeImage.Load(int3(int2(_3125 + 3, _3113), 0));
            float4 _3158 = probeVolumeImage.Load(int3(int2(_3125 + 4, _3113), 0));
            float4 _3165 = probeVolumeImage.Load(int3(int2(_3125 + 5, _3113), 0));
            float _3201 = 1.09254801273345947265625f * _2901.x;
            float3 _3231 = max(((((((((_3130.xyz * 0.2820949852466583251953125f) + (float3(_3130.w, _3137.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3137.zw, _3144.x) * (0.48860299587249755859375f * _2901.z))) + (_3144.yzw * (0.48860299587249755859375f * _2901.x))) + (_3151.xyz * (_3201 * _2901.y))) + (float3(_3151.w, _3158.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3158.zw, _3165.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3165.yzw * (_3201 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3125 + 6, _3113), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3236 = (_3080 * _3048) + _3076;
            int _3232;
            if (draw_probeGrid.z > 0.5f)
            {
                _3232 = ((_3048 * _3052) - 1) - _3236;
            }
            else
            {
                _3232 = _3236;
            }
            int _3244 = _3082 * 7;
            float4 _3249 = probeVolumeImage.Load(int3(int2(_3244, _3232), 0));
            float4 _3256 = probeVolumeImage.Load(int3(int2(_3244 + 1, _3232), 0));
            float4 _3263 = probeVolumeImage.Load(int3(int2(_3244 + 2, _3232), 0));
            float4 _3270 = probeVolumeImage.Load(int3(int2(_3244 + 3, _3232), 0));
            float4 _3277 = probeVolumeImage.Load(int3(int2(_3244 + 4, _3232), 0));
            float4 _3284 = probeVolumeImage.Load(int3(int2(_3244 + 5, _3232), 0));
            float _3320 = 1.09254801273345947265625f * _2901.x;
            float3 _3350 = max(((((((((_3249.xyz * 0.2820949852466583251953125f) + (float3(_3249.w, _3256.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3256.zw, _3263.x) * (0.48860299587249755859375f * _2901.z))) + (_3263.yzw * (0.48860299587249755859375f * _2901.x))) + (_3270.xyz * (_3320 * _2901.y))) + (float3(_3270.w, _3277.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3277.zw, _3284.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3284.yzw * (_3320 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3244 + 6, _3232), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3355 = (_3080 * _3048) + _3084;
            int _3351;
            if (draw_probeGrid.z > 0.5f)
            {
                _3351 = ((_3048 * _3052) - 1) - _3355;
            }
            else
            {
                _3351 = _3355;
            }
            int _3363 = _3072 * 7;
            float4 _3368 = probeVolumeImage.Load(int3(int2(_3363, _3351), 0));
            float4 _3375 = probeVolumeImage.Load(int3(int2(_3363 + 1, _3351), 0));
            float4 _3382 = probeVolumeImage.Load(int3(int2(_3363 + 2, _3351), 0));
            float4 _3389 = probeVolumeImage.Load(int3(int2(_3363 + 3, _3351), 0));
            float4 _3396 = probeVolumeImage.Load(int3(int2(_3363 + 4, _3351), 0));
            float4 _3403 = probeVolumeImage.Load(int3(int2(_3363 + 5, _3351), 0));
            float _3439 = 1.09254801273345947265625f * _2901.x;
            float3 _3469 = max(((((((((_3368.xyz * 0.2820949852466583251953125f) + (float3(_3368.w, _3375.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3375.zw, _3382.x) * (0.48860299587249755859375f * _2901.z))) + (_3382.yzw * (0.48860299587249755859375f * _2901.x))) + (_3389.xyz * (_3439 * _2901.y))) + (float3(_3389.w, _3396.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3396.zw, _3403.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3403.yzw * (_3439 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3363 + 6, _3351), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3474 = (_3080 * _3048) + _3084;
            int _3470;
            if (draw_probeGrid.z > 0.5f)
            {
                _3470 = ((_3048 * _3052) - 1) - _3474;
            }
            else
            {
                _3470 = _3474;
            }
            int _3482 = _3082 * 7;
            float4 _3487 = probeVolumeImage.Load(int3(int2(_3482, _3470), 0));
            float4 _3494 = probeVolumeImage.Load(int3(int2(_3482 + 1, _3470), 0));
            float4 _3501 = probeVolumeImage.Load(int3(int2(_3482 + 2, _3470), 0));
            float4 _3508 = probeVolumeImage.Load(int3(int2(_3482 + 3, _3470), 0));
            float4 _3515 = probeVolumeImage.Load(int3(int2(_3482 + 4, _3470), 0));
            float4 _3522 = probeVolumeImage.Load(int3(int2(_3482 + 5, _3470), 0));
            float _3558 = 1.09254801273345947265625f * _2901.x;
            float3 _3588 = max(((((((((_3487.xyz * 0.2820949852466583251953125f) + (float3(_3487.w, _3494.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3494.zw, _3501.x) * (0.48860299587249755859375f * _2901.z))) + (_3501.yzw * (0.48860299587249755859375f * _2901.x))) + (_3508.xyz * (_3558 * _2901.y))) + (float3(_3508.w, _3515.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3515.zw, _3522.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3522.yzw * (_3558 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3482 + 6, _3470), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3593 = (_3086 * _3048) + _3076;
            int _3589;
            if (draw_probeGrid.z > 0.5f)
            {
                _3589 = ((_3048 * _3052) - 1) - _3593;
            }
            else
            {
                _3589 = _3593;
            }
            int _3601 = _3072 * 7;
            float4 _3606 = probeVolumeImage.Load(int3(int2(_3601, _3589), 0));
            float4 _3613 = probeVolumeImage.Load(int3(int2(_3601 + 1, _3589), 0));
            float4 _3620 = probeVolumeImage.Load(int3(int2(_3601 + 2, _3589), 0));
            float4 _3627 = probeVolumeImage.Load(int3(int2(_3601 + 3, _3589), 0));
            float4 _3634 = probeVolumeImage.Load(int3(int2(_3601 + 4, _3589), 0));
            float4 _3641 = probeVolumeImage.Load(int3(int2(_3601 + 5, _3589), 0));
            float _3677 = 1.09254801273345947265625f * _2901.x;
            float3 _3707 = max(((((((((_3606.xyz * 0.2820949852466583251953125f) + (float3(_3606.w, _3613.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3613.zw, _3620.x) * (0.48860299587249755859375f * _2901.z))) + (_3620.yzw * (0.48860299587249755859375f * _2901.x))) + (_3627.xyz * (_3677 * _2901.y))) + (float3(_3627.w, _3634.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3634.zw, _3641.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3641.yzw * (_3677 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3601 + 6, _3589), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3712 = (_3086 * _3048) + _3076;
            int _3708;
            if (draw_probeGrid.z > 0.5f)
            {
                _3708 = ((_3048 * _3052) - 1) - _3712;
            }
            else
            {
                _3708 = _3712;
            }
            int _3720 = _3082 * 7;
            float4 _3725 = probeVolumeImage.Load(int3(int2(_3720, _3708), 0));
            float4 _3732 = probeVolumeImage.Load(int3(int2(_3720 + 1, _3708), 0));
            float4 _3739 = probeVolumeImage.Load(int3(int2(_3720 + 2, _3708), 0));
            float4 _3746 = probeVolumeImage.Load(int3(int2(_3720 + 3, _3708), 0));
            float4 _3753 = probeVolumeImage.Load(int3(int2(_3720 + 4, _3708), 0));
            float4 _3760 = probeVolumeImage.Load(int3(int2(_3720 + 5, _3708), 0));
            float _3796 = 1.09254801273345947265625f * _2901.x;
            float3 _3826 = max(((((((((_3725.xyz * 0.2820949852466583251953125f) + (float3(_3725.w, _3732.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3732.zw, _3739.x) * (0.48860299587249755859375f * _2901.z))) + (_3739.yzw * (0.48860299587249755859375f * _2901.x))) + (_3746.xyz * (_3796 * _2901.y))) + (float3(_3746.w, _3753.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3753.zw, _3760.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3760.yzw * (_3796 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3720 + 6, _3708), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3831 = (_3086 * _3048) + _3084;
            int _3827;
            if (draw_probeGrid.z > 0.5f)
            {
                _3827 = ((_3048 * _3052) - 1) - _3831;
            }
            else
            {
                _3827 = _3831;
            }
            int _3839 = _3072 * 7;
            float4 _3844 = probeVolumeImage.Load(int3(int2(_3839, _3827), 0));
            float4 _3851 = probeVolumeImage.Load(int3(int2(_3839 + 1, _3827), 0));
            float4 _3858 = probeVolumeImage.Load(int3(int2(_3839 + 2, _3827), 0));
            float4 _3865 = probeVolumeImage.Load(int3(int2(_3839 + 3, _3827), 0));
            float4 _3872 = probeVolumeImage.Load(int3(int2(_3839 + 4, _3827), 0));
            float4 _3879 = probeVolumeImage.Load(int3(int2(_3839 + 5, _3827), 0));
            float _3915 = 1.09254801273345947265625f * _2901.x;
            float3 _3945 = max(((((((((_3844.xyz * 0.2820949852466583251953125f) + (float3(_3844.w, _3851.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3851.zw, _3858.x) * (0.48860299587249755859375f * _2901.z))) + (_3858.yzw * (0.48860299587249755859375f * _2901.x))) + (_3865.xyz * (_3915 * _2901.y))) + (float3(_3865.w, _3872.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3872.zw, _3879.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3879.yzw * (_3915 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3839 + 6, _3827), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            int _3950 = (_3086 * _3048) + _3084;
            int _3946;
            if (draw_probeGrid.z > 0.5f)
            {
                _3946 = ((_3048 * _3052) - 1) - _3950;
            }
            else
            {
                _3946 = _3950;
            }
            int _3958 = _3082 * 7;
            float4 _3963 = probeVolumeImage.Load(int3(int2(_3958, _3946), 0));
            float4 _3970 = probeVolumeImage.Load(int3(int2(_3958 + 1, _3946), 0));
            float4 _3977 = probeVolumeImage.Load(int3(int2(_3958 + 2, _3946), 0));
            float4 _3984 = probeVolumeImage.Load(int3(int2(_3958 + 3, _3946), 0));
            float4 _3991 = probeVolumeImage.Load(int3(int2(_3958 + 4, _3946), 0));
            float4 _3998 = probeVolumeImage.Load(int3(int2(_3958 + 5, _3946), 0));
            float _4034 = 1.09254801273345947265625f * _2901.x;
            float3 _4064 = max(((((((((_3963.xyz * 0.2820949852466583251953125f) + (float3(_3963.w, _3970.xy) * (0.48860299587249755859375f * _2901.y))) + (float3(_3970.zw, _3977.x) * (0.48860299587249755859375f * _2901.z))) + (_3977.yzw * (0.48860299587249755859375f * _2901.x))) + (_3984.xyz * (_4034 * _2901.y))) + (float3(_3984.w, _3991.xy) * ((1.09254801273345947265625f * _2901.y) * _2901.z))) + (float3(_3991.zw, _3998.x) * (0.3153919875621795654296875f * (((3.0f * _2901.z) * _2901.z) - 1.0f)))) + (_3998.yzw * (_4034 * _2901.z))) + (probeVolumeImage.Load(int3(int2(_3958 + 6, _3946), 0)).xyz * (0.546274006366729736328125f * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), 0.0f.xxx);
            float3 _3101 = _3091.x.xxx;
            float3 _3107 = _3091.y.xxx;
            _2900 = lerp(lerp(lerp(_3231, _3350, _3101), lerp(_3469, _3588, _3101), _3107), lerp(lerp(_3707, _3826, _3101), lerp(_3945, _4064, _3101), _3107), _3091.z.xxx);
            break;
        }
        float3 _4068 = _2901 * _2901;
        float3 _4065;
        if (_2901.x >= 0.0f)
        {
            _4065 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4065 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4075 = _4065;
        if (_2901.y >= 0.0f)
        {
            _4065 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4065 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4083 = _4065;
        if (_2901.z >= 0.0f)
        {
            _4065 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4065 = draw_diffuseProbe.data[5].xyz;
        }
        _2900 = draw_environment.data[0].xyz + (((_4075 * _4068.x) + (_4083 * _4068.y)) + (_4065 * _4068.z));
        break;
    } while(false);
    int _4102 = int(draw_environment.data[0].w);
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
    float3 _4103;
    float _4104;
    float _4171;
    bool _4172;
    int _4173;
    int _4174;
    float _4175;
    float _4176;
    float4x4 _4177;
    bool _4178;
    bool _4179;
    bool _4180;
    float _4181;
    float4x4 _4182;
    float _4578;
    bool _4579;
    float _4781;
    bool _4782;
    float2 _4983;
    float2 _5047;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4102)
        {
            break;
        }
        int _4107 = 2 * i;
        int _4108 = 4 + _4107;
        bool _4113 = draw_environment.data[_4108].w > 0.0f;
        if (_4113)
        {
            _4103 = draw_environment.data[_4108].xyz - input_worldPosition;
        }
        else
        {
            _4103 = draw_environment.data[_4108].xyz;
        }
        float _4122 = max(length(_4103), 9.9999999747524270787835121154785e-07f);
        float3 L = _4103 / _4122.xxx;
        if (_4113)
        {
            _4104 = max(1.0f - (_4122 / draw_environment.data[_4108].w), 0.0f);
        }
        else
        {
            _4104 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _4104 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _4107].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _4107].xyz * _4104) * _4104;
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
                float _4187 = clamp(dot(_45, L), 0.0f, 1.0f);
                float _4189 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = draw_shadow.w == 5.0f;
                }
                if (_4172)
                {
                    int _4207 = int(draw_cascadeShadow.data[13].x);
                    if (_4207 < 2)
                    {
                        _4171 = 1.0f;
                        break;
                    }
                    float4x4 _4568 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _4572 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _4576 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _4238 = 1.0f - _4187;
                    float3 _4242 = input_worldPosition + (_45 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _4238)));
                    _4173 = 0;
                    for (;;)
                    {
                        if (!(_4173 < 3))
                        {
                            _4174 = -1;
                            _4175 = 0.0f;
                            break;
                        }
                        if (_4173 >= _4207)
                        {
                            _4174 = -1;
                            _4175 = 0.0f;
                            break;
                        }
                        if (_4173 == 0)
                        {
                            _4177 = _4568;
                        }
                        else
                        {
                            if (_4173 == 1)
                            {
                                _4177 = _4572;
                            }
                            else
                            {
                                _4177 = _4576;
                            }
                        }
                        float4 _4267 = mul(_4177, float4(_4242, 1.0f));
                        float _4269 = _4267.w;
                        float3 _4271 = _4267.xyz / _4269.xxx;
                        if (_4269 > 0.0f)
                        {
                            _4172 = abs(_4271.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4172 = false;
                        }
                        if (_4172)
                        {
                            _4178 = abs(_4271.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _4178 = false;
                        }
                        if (_4178)
                        {
                            _4179 = _4271.z >= 0.0f;
                        }
                        else
                        {
                            _4179 = false;
                        }
                        if (_4179)
                        {
                            _4180 = _4271.z <= 1.0f;
                        }
                        else
                        {
                            _4180 = false;
                        }
                        if (_4180)
                        {
                            _4174 = _4173;
                            _4175 = max(abs(_4271.x), abs(_4271.y));
                            break;
                        }
                        _4173++;
                        continue;
                    }
                    if (_4174 < 0)
                    {
                        _4171 = 1.0f;
                        break;
                    }
                    float _4321 = draw_cascadeShadow.data[14].z / float(_4207);
                    float _4326 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _4238));
                    bool _4330 = _4174 == 0;
                    if (_4330)
                    {
                        _4176 = 1.0f;
                    }
                    else
                    {
                        if (_4174 == 1)
                        {
                            _4176 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _4176 = 3.0f;
                        }
                    }
                    float _4340 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _4238);
                    if (_4330)
                    {
                        _4177 = _4568;
                    }
                    else
                    {
                        if (_4174 == 1)
                        {
                            _4177 = _4572;
                        }
                        else
                        {
                            _4177 = _4576;
                        }
                    }
                    float4 _4360 = float4(draw_cascadeShadow.data[14].x + (float(_4174) * _4321), draw_cascadeShadow.data[14].y, _4321, draw_cascadeShadow.data[14].w);
                    float _4362 = _4326 * _4176;
                    do
                    {
                        float4 _4590 = mul(_4177, float4(input_worldPosition + (_45 * (_4340 * _4176)), 1.0f));
                        float _4592 = _4590.w;
                        float3 _4594 = _4590.xyz / _4592.xxx;
                        if (_4592 <= 0.0f)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            float2 _4598 = abs(_4594.xy);
                            _4579 = any(bool2(_4598.x > 0.99500000476837158203125f.xx.x, _4598.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_4579)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            _4579 = _4594.z < 0.0f;
                        }
                        if (_4579)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            _4579 = _4594.z > 1.0f;
                        }
                        if (_4579)
                        {
                            _4578 = 1.0f;
                            break;
                        }
                        uint _4740_dummy_parameter;
                        uint2 _4740 = spvTextureSize(shadowImage, uint(0), _4740_dummy_parameter);
                        float2 _4747 = float2(float(_4740.x), float(_4740.y));
                        float2 _4620 = _4360.zw * _4747;
                        float2 _4625 = ((_4594.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4620;
                        int _4580 = 0;
                        float _4582 = 0.0f;
                        int _4581 = 0;
                        for (;;)
                        {
                            if (!(_4580 < 8))
                            {
                                break;
                            }
                            float _4750 = float(_4580);
                            float _4756 = (_4750 * 2.3999631404876708984375f) + _4189;
                            float2 _4646 = _4360.xy + (clamp(_4625 + ((float2(cos(_4756), sin(_4756)) * sqrt((_4750 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4620 - 0.5f.xx) / _4747);
                            float _4648 = _4646.y;
                            _4646.y = lerp(_4648, 1.0f - _4648, draw_options.z);
                            float _4763 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4646, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_4763 < (_4594.z - _4362))
                            {
                                _4582 += _4763;
                                _4581++;
                            }
                            _4580++;
                            continue;
                        }
                        if (_4581 == 0)
                        {
                            _4578 = 1.0f;
                            break;
                        }
                        float _4680 = _4594.z;
                        float _4685 = clamp(1.14999997615814208984375f + (max(_4680 - (_4582 / float(_4581)), 0.0f) * (130.0f / _4176)), 1.14999997615814208984375f, 7.5f);
                        _4580 = 0;
                        float _4584 = 0.0f;
                        for (;;)
                        {
                            if (!(_4580 < 16))
                            {
                                break;
                            }
                            float _4766 = float(_4580);
                            float _4772 = (_4766 * 2.3999631404876708984375f) + _4189;
                            float2 _4703 = _4360.xy + (clamp(_4625 + ((float2(cos(_4772), sin(_4772)) * sqrt((_4766 + 0.5f) * 0.0625f)) * _4685), 0.5f.xx, _4620 - 0.5f.xx) / _4747);
                            float _4705 = _4703.y;
                            _4703.y = lerp(_4705, 1.0f - _4705, draw_options.z);
                            if ((_4680 - _4362) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4703, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _4582 = 1.0f;
                            }
                            else
                            {
                                _4582 = 0.0f;
                            }
                            _4580++;
                            _4584 += _4582;
                            continue;
                        }
                        _4578 = 1.0f - (draw_cascadeShadow.data[13].z * (_4584 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4172 = (_4174 + 1) < _4207;
                    }
                    else
                    {
                        _4172 = false;
                    }
                    if (_4172)
                    {
                        float _4381 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4175);
                        if (_4381 > 0.0f)
                        {
                            int _4385 = _4174 + 1;
                            bool _4386 = _4385 == 1;
                            if (_4386)
                            {
                                _4181 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _4181 = 3.0f;
                            }
                            if (_4386)
                            {
                                _4182 = _4572;
                            }
                            else
                            {
                                _4182 = _4576;
                            }
                            float4 _4400 = float4(draw_cascadeShadow.data[14].x + (float(_4385) * _4321), draw_cascadeShadow.data[14].y, _4321, draw_cascadeShadow.data[14].w);
                            float _4402 = _4326 * _4181;
                            do
                            {
                                float4 _4793 = mul(_4182, float4(input_worldPosition + (_45 * (_4340 * _4181)), 1.0f));
                                float _4795 = _4793.w;
                                float3 _4797 = _4793.xyz / _4795.xxx;
                                if (_4795 <= 0.0f)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    float2 _4801 = abs(_4797.xy);
                                    _4782 = any(bool2(_4801.x > 0.99500000476837158203125f.xx.x, _4801.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_4782)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    _4782 = _4797.z < 0.0f;
                                }
                                if (_4782)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    _4782 = _4797.z > 1.0f;
                                }
                                if (_4782)
                                {
                                    _4781 = 1.0f;
                                    break;
                                }
                                uint _4943_dummy_parameter;
                                uint2 _4943 = spvTextureSize(shadowImage, uint(0), _4943_dummy_parameter);
                                float2 _4950 = float2(float(_4943.x), float(_4943.y));
                                float2 _4823 = _4400.zw * _4950;
                                float2 _4828 = ((_4797.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4823;
                                int _4783 = 0;
                                float _4785 = 0.0f;
                                int _4784 = 0;
                                for (;;)
                                {
                                    if (!(_4783 < 8))
                                    {
                                        break;
                                    }
                                    float _4953 = float(_4783);
                                    float _4959 = (_4953 * 2.3999631404876708984375f) + _4189;
                                    float2 _4849 = _4400.xy + (clamp(_4828 + ((float2(cos(_4959), sin(_4959)) * sqrt((_4953 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4823 - 0.5f.xx) / _4950);
                                    float _4851 = _4849.y;
                                    _4849.y = lerp(_4851, 1.0f - _4851, draw_options.z);
                                    float _4966 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4849, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4966 < (_4797.z - _4402))
                                    {
                                        _4785 += _4966;
                                        _4784++;
                                    }
                                    _4783++;
                                    continue;
                                }
                                if (_4784 == 0)
                                {
                                    _4781 = 1.0f;
                                    break;
                                }
                                float _4883 = _4797.z;
                                float _4888 = clamp(1.14999997615814208984375f + (max(_4883 - (_4785 / float(_4784)), 0.0f) * (130.0f / _4181)), 1.14999997615814208984375f, 7.5f);
                                _4783 = 0;
                                float _4787 = 0.0f;
                                for (;;)
                                {
                                    if (!(_4783 < 16))
                                    {
                                        break;
                                    }
                                    float _4969 = float(_4783);
                                    float _4975 = (_4969 * 2.3999631404876708984375f) + _4189;
                                    float2 _4906 = _4400.xy + (clamp(_4828 + ((float2(cos(_4975), sin(_4975)) * sqrt((_4969 + 0.5f) * 0.0625f)) * _4888), 0.5f.xx, _4823 - 0.5f.xx) / _4950);
                                    float _4908 = _4906.y;
                                    _4906.y = lerp(_4908, 1.0f - _4908, draw_options.z);
                                    if ((_4883 - _4402) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4906, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4785 = 1.0f;
                                    }
                                    else
                                    {
                                        _4785 = 0.0f;
                                    }
                                    _4783++;
                                    _4787 += _4785;
                                    continue;
                                }
                                _4781 = 1.0f - (draw_cascadeShadow.data[13].z * (_4787 * 0.0625f));
                                break;
                            } while(false);
                            _4171 = lerp(_4578, _4781, _4381);
                            break;
                        }
                    }
                    _4171 = _4578;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = draw_shadow.w == 3.0f;
                }
                if (!_4172)
                {
                    _4171 = 1.0f;
                    break;
                }
                float _4424 = 1.0f - _4187;
                float _4433 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _4424));
                float4 _4437 = mul(draw_shadowView, float4(input_worldPosition + (_45 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _4424))), 1.0f));
                float _4439 = _4437.w;
                float3 _4441 = _4437.xyz / _4439.xxx;
                if (_4439 <= 0.0f)
                {
                    _4172 = true;
                }
                else
                {
                    float2 _4445 = abs(_4441.xy);
                    _4172 = any(bool2(_4445.x > 0.99500000476837158203125f.xx.x, _4445.y > 0.99500000476837158203125f.xx.y));
                }
                if (_4172)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = _4441.z < 0.0f;
                }
                if (_4172)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = _4441.z > 1.0f;
                }
                if (_4172)
                {
                    _4171 = 1.0f;
                    break;
                }
                float2 _4988 = (_4441.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4983 = float2(_4988.x, 1.0f - _4988.y);
                }
                else
                {
                    _4983 = _4988;
                }
                uint _5007_dummy_parameter;
                uint2 _5007 = spvTextureSize(shadowImage, uint(0), _5007_dummy_parameter);
                float2 _4469 = 1.0f.xx / float2(float(_5007.x), float(_5007.y));
                _4173 = 0;
                _4175 = 0.0f;
                _4174 = 0;
                for (;;)
                {
                    if (!(_4173 < 8))
                    {
                        break;
                    }
                    float _5017 = float(_4173);
                    float _5023 = (_5017 * 2.3999631404876708984375f) + _4189;
                    float _5030 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4983 + (((float2(cos(_5023), sin(_5023)) * sqrt((_5017 + 0.5f) * 0.125f)) * 6.5f) * _4469), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_5030 < (_4441.z - _4433))
                    {
                        _4175 += _5030;
                        _4174++;
                    }
                    _4173++;
                    continue;
                }
                if (_4174 == 0)
                {
                    _4171 = 1.0f;
                    break;
                }
                float _4508 = _4441.z;
                float _4517 = clamp(1.25f + (max(_4508 - (_4175 / float(_4174)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _4173 = 0;
                _4176 = 0.0f;
                for (;;)
                {
                    if (!(_4173 < 16))
                    {
                        break;
                    }
                    float _5033 = float(_4173);
                    float _5039 = (_5033 * 2.3999631404876708984375f) + _4189;
                    if ((_4508 - _4433) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4983 + (((float2(cos(_5039), sin(_5039)) * sqrt((_5033 + 0.5f) * 0.0625f)) * _4517) * _4469), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _4175 = 1.0f;
                    }
                    else
                    {
                        _4175 = 0.0f;
                    }
                    _4173++;
                    _4176 += _4175;
                    continue;
                }
                _4171 = 1.0f - (draw_shadow.y * (_4176 * 0.0625f));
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
                    _5047 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _5047 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _5047, _2680, _2684).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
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
            float _2328 = ndlSun;
            float _2330 = microShadow;
            microShadow = _4171;
            ndlSun = _2330;
            shadowed = true;
            mainSunMask_1 = clamp((_2328 * _4171) * _2330, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _2347 = max(dot(N, L), 0.0f);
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
            nScale = (_2347 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _304)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _2347));
        continue;
    }
    float3 _5071 = input_worldPosition - draw_environment.data[2].xyz;
    float _5075 = length(_5071);
    float _5083 = (draw_environment.data[1].w * _5075) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _5086 = _5071 / max(_5075, 9.9999999747524270787835121154785e-07f).xxx;
    _5121 = false;
    float3 _5122;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _5121 = true;
            _5122 = draw_environment.data[1].xyz;
            break;
        }
        int _5123 = 0;
        float3 _5124;
        for (;;)
        {
            bool _5141_ladder_break = false;
            do
            {
                if (!(_5123 < int(draw_environment.data[0].w)))
                {
                    _5141_ladder_break = true;
                    break;
                }
                int _5152 = 2 * _5123;
                int _5153 = 4 + _5152;
                if (draw_environment.data[_5153].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _5124 = draw_environment.data[22].xyz;
                }
                else
                {
                    _5124 = draw_environment.data[_5153].xyz;
                }
                float _5176 = draw_environment.data[3].z * draw_environment.data[3].z;
                _5121 = true;
                _5122 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _5152].xyz * draw_environment.data[3].y) * ((1.0f - _5176) / pow(max((1.0f + _5176) - ((2.0f * draw_environment.data[3].z) * dot(_5086, normalize(_5124))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _5141_ladder_break = true;
                break;
            } while(false);
            if (_5141_ladder_break)
            {
                break;
            }
            _5123++;
            continue;
        }
        if (_5121)
        {
            break;
        }
        _5121 = true;
        _5122 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _5112 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_2900 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _2900 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * mapDepth) + direct)) + specTotal) + draw_emission.xyz, _5122, (1.0f - exp((-_5083) * _5083)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_5112) * _5112)).xxx) * alpha, alpha);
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
