#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_matrix_float_4_4_32
{
    float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    float4x4 data[128];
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

struct Draw3D_std140
{
    float4x4 viewProjection;
    _Array_std140_matrix_float_4_4_32 models;
    float4 tint;
    float4 material;
    float4 attributes;
    float4 uvU;
    float4 uvV;
    _Array_std140_vector_float_4_23 environment;
    float4 options;
    float4x4 shadowView;
    float4 shadow;
    _Array_std140_matrix_float_4_4_128 joints;
    float4 physical;
    float4 emission;
    float4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    float4 outline;
    float4 clipPlane;
    float4x4 inverseViewProjection;
    float4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    float4 lightmap;
    float4 lightmapRect;
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
};

struct StylizedLitParameters_std140
{
    float waterY;
    int wetLine;
    float specularStrength;
    float worldVariation;
};

struct stylizedLitFragment_out
{
    float4 entryPointParam_stylizedLitFragment [[color(0)]];
};

struct stylizedLitFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment stylizedLitFragment_out stylizedLitFragment(stylizedLitFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant StylizedLitParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler normalMapSmplr [[sampler(4)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], bool gl_FrontFacing [[front_facing]], float4 gl_FragCoord [[position]])
{
    bool _5121 = false;
    stylizedLitFragment_out out = {};
    float3 _2648 = float3(in.input_texcoord, 1.0);
    float _2652 = dot(draw.uvU.xyz, _2648);
    float _2656 = dot(draw.uvV.xyz, _2648);
    float2 _2645;
    if (draw.options.y > 0.0)
    {
        _2645 = float2(_2652, 1.0 - _2656);
    }
    else
    {
        _2645 = float2(_2652, _2656);
    }
    float3 _2670 = dfdx(in.input_worldPosition);
    float3 _2677 = dfdy(in.input_worldPosition);
    float3 _2674 = -_2677;
    float2 _2680 = dfdx(_2645);
    float2 _2687 = dfdy(_2645);
    float2 _2684 = -_2687;
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float3 geomN;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        geomN = fast::normalize(in.input_worldNormal);
    }
    else
    {
        geomN = fast::normalize(cross(_2670, _2674));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _304 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    bool hasNormal_1 = abs(draw.mapFlags.y) > 0.5;
    float nScale;
    if (draw.physical.x > 0.5)
    {
        nScale = draw.physical.w;
    }
    else
    {
        nScale = 1.0;
    }
    float pomScale;
    if (draw.physical.x > 0.5)
    {
        pomScale = fast::clamp(draw.emission.w, 0.0, 2.0);
    }
    else
    {
        pomScale = 0.699999988079071044921875;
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
        float _356 = precise::max(dot(T_1, T_1), dot(B_1, B_1));
        if (_356 > 1.0000000133514319600180897396058e-10)
        {
            float _360 = rsqrt(_356);
            float3 T_2 = T_1 * _360;
            float3 B_2 = B_1 * _360;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                float2 deltaUV = ((float2(dot(T_2, _304), dot(B_2, _304)) / float2(precise::max(abs(dot(geomN, _304)), 0.449999988079071044921875))) * pomDepth) * float2(0.16666667163372039794921875);
                float2 _2705;
                if (draw.mapFlags.y < 0.0)
                {
                    _2705 = float2(_2645.x, 1.0 - _2645.y);
                }
                else
                {
                    _2705 = _2645;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2705, gradient2d(_2680, _2684)).w;
                i = 0;
                curLayer = 0.0;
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
                    if (draw.mapFlags.y < 0.0)
                    {
                        _2717 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2717 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2717, gradient2d(_2680, _2684)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2729;
                if (draw.mapFlags.y < 0.0)
                {
                    _2729 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2729 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _2729, gradient2d(_2680, _2684)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2645;
            }
            float2 _2741;
            if (draw.mapFlags.y < 0.0)
            {
                _2741 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2741 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _2741, gradient2d(_2680, _2684));
            float curH = _sampled.w;
            float2 _486 = ((_sampled.xy * 2.0) - float2(1.0)) * (nScale * 1.5499999523162841796875);
            hasNormal = hasNormal_1;
            N = fast::normalize(((T_2 * _486.x) + (B_2 * _486.y)) + (geomN * precise::max((_sampled.z * 2.0) - 1.0, 0.25)));
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2645;
            hasNormal = false;
            N = geomN;
            mapDepth = 1.0;
            curLayer = 0.5;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2645;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2680, _2684));
    bool isFoliageCard;
    if (draw.attributes.z > 0.0)
    {
        isFoliageCard = texel.w > 0.0;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        float4 _556 = texel;
        float3 _561 = _556.xyz / float3(_556.w);
        float4 _5230 = _556;
        _5230.x = _561.x;
        _5230.y = _561.y;
        _5230.z = _561.z;
        texel = _5230;
    }
    float alpha = (draw.tint.w * texel.w) * in.input_vertexColor.w;
    if (draw.material.x == 1.0)
    {
        isFoliageCard = alpha < draw.material.y;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        discard_fragment();
    }
    float3 albedo_1 = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        float2 _621 = (in.input_worldPosition.xz * 0.0900000035762786865234375) + float2(in.input_worldPosition.y * 0.14000000059604644775390625, 3.099999904632568359375);
        float2 _2755 = floor(_621);
        float2 _2756 = fract(_621);
        float2 _2761 = (_2756 * _2756) * (float2(3.0) - (_2756 * 2.0));
        float2 _2777 = fract(_2755 * float2(123.339996337890625, 456.209991455078125));
        float2 _2782 = _2777 + float2(dot(_2777, _2777 + float2(45.31999969482421875)));
        float2 _2790 = fract((_2755 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2795 = _2790 + float2(dot(_2790, _2790 + float2(45.31999969482421875)));
        float2 _2803 = fract((_2755 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2808 = _2803 + float2(dot(_2803, _2803 + float2(45.31999969482421875)));
        float2 _2816 = fract((_2755 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2821 = _2816 + float2(dot(_2816, _2816 + float2(45.31999969482421875)));
        float _2769 = _2761.x;
        float2 _677 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _2828 = floor(_677);
        float2 _2829 = fract(_677);
        float2 _2834 = (_2829 * _2829) * (float2(3.0) - (_2829 * 2.0));
        float2 _2850 = fract(_2828 * float2(123.339996337890625, 456.209991455078125));
        float2 _2855 = _2850 + float2(dot(_2850, _2850 + float2(45.31999969482421875)));
        float2 _2863 = fract((_2828 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2868 = _2863 + float2(dot(_2863, _2863 + float2(45.31999969482421875)));
        float2 _2876 = fract((_2828 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2881 = _2876 + float2(dot(_2876, _2876 + float2(45.31999969482421875)));
        float2 _2889 = fract((_2828 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2894 = _2889 + float2(dot(_2889, _2889 + float2(45.31999969482421875)));
        float _2842 = _2834.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2782.x * _2782.y), fract(_2795.x * _2795.y), _2769), mix(fract(_2808.x * _2808.y), fract(_2821.x * _2821.y), _2769), _2761.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2855.x * _2855.y), fract(_2868.x * _2868.y), _2842), mix(fract(_2881.x * _2881.y), fract(_2894.x * _2894.y), _2842), _2834.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float rough;
    if (draw.physical.x > 0.5)
    {
        rough = draw.physical.z;
    }
    else
    {
        rough = 0.7200000286102294921875;
    }
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.36000001430511474609375, in.input_worldPosition.y - parameters.waterY);
        rough = mix(rough, 0.14000000059604644775390625, wet);
        albedo *= mix(1.0, 0.62000000476837158203125, wet);
    }
    if (draw.material.x == 1.0)
    {
        isFoliageCard = !hasNormal;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        N = fast::normalize(mix(N, float3(0.0, 1.0, 0.0), float3(0.64999997615814208984375)));
    }
    float3 _5205 = in.input_worldPosition;
    float3 _5206 = in.input_worldNormal;
    float2 _5207 = in.input_texcoord;
    float2 _5209 = in.input_texcoord1;
    float2 _5210 = in.input_texcoord2;
    float2 _5211 = in.input_texcoord3;
    float3 _2900;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2987 = abs(draw.lightmap.x) - 1.0;
            float2 _2989;
            do
            {
                if (_2987 > 2.5)
                {
                    _2989 = _5211;
                    break;
                }
                if (_2987 > 1.5)
                {
                    _2989 = _5210;
                    break;
                }
                if (_2987 > 0.5)
                {
                    _2989 = _5209;
                    break;
                }
                _2989 = _5207;
                break;
            } while(false);
            float2 _2973 = (_2989 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3012;
            if (draw.lightmap.x < 0.0)
            {
                _3012 = float2(_2973.x, 1.0 - _2973.y);
            }
            else
            {
                _3012 = _2973;
            }
            _2900 = lightmapImage.sample(lightmapImageSmplr, _3012).xyz * draw.lightmap.y;
            break;
        }
        float3 _2901;
        if (dot(_5206, _5206) > 0.0)
        {
            _2901 = fast::normalize(_5206);
        }
        else
        {
            _2901 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3048 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3052 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3061 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3063 = _3048 - 1;
            int _3065 = _3052 - 1;
            float3 _3068 = fast::clamp((_5205 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3061), float(_3063), float(_3065));
            int _3072 = clamp(int(floor(_3068.x)), 0, _3061);
            int _3076 = clamp(int(floor(_3068.y)), 0, _3063);
            int _3080 = clamp(int(floor(_3068.z)), 0, _3065);
            int _3082 = min((_3072 + 1), _3061);
            int _3084 = min((_3076 + 1), _3063);
            int _3086 = min((_3080 + 1), _3065);
            float3 _3091 = _3068 - float3(float(_3072), float(_3076), float(_3080));
            int _3117 = (_3080 * _3048) + _3076;
            int _3113;
            if (draw.probeGrid.z > 0.5)
            {
                _3113 = ((_3048 * _3052) - 1) - _3117;
            }
            else
            {
                _3113 = _3117;
            }
            int _3125 = _3072 * 7;
            float4 _3130 = probeVolumeImage.read(uint2(int2(_3125, _3113)), 0);
            float4 _3137 = probeVolumeImage.read(uint2(int2(_3125 + 1, _3113)), 0);
            float4 _3144 = probeVolumeImage.read(uint2(int2(_3125 + 2, _3113)), 0);
            float4 _3151 = probeVolumeImage.read(uint2(int2(_3125 + 3, _3113)), 0);
            float4 _3158 = probeVolumeImage.read(uint2(int2(_3125 + 4, _3113)), 0);
            float4 _3165 = probeVolumeImage.read(uint2(int2(_3125 + 5, _3113)), 0);
            float _3201 = 1.09254801273345947265625 * _2901.x;
            float3 _3231 = precise::max(((((((((_3130.xyz * 0.2820949852466583251953125) + (float3(_3130.w, _3137.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3137.zw, _3144.x) * (0.48860299587249755859375 * _2901.z))) + (_3144.yzw * (0.48860299587249755859375 * _2901.x))) + (_3151.xyz * (_3201 * _2901.y))) + (float3(_3151.w, _3158.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3158.zw, _3165.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3165.yzw * (_3201 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3125 + 6, _3113)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3236 = (_3080 * _3048) + _3076;
            int _3232;
            if (draw.probeGrid.z > 0.5)
            {
                _3232 = ((_3048 * _3052) - 1) - _3236;
            }
            else
            {
                _3232 = _3236;
            }
            int _3244 = _3082 * 7;
            float4 _3249 = probeVolumeImage.read(uint2(int2(_3244, _3232)), 0);
            float4 _3256 = probeVolumeImage.read(uint2(int2(_3244 + 1, _3232)), 0);
            float4 _3263 = probeVolumeImage.read(uint2(int2(_3244 + 2, _3232)), 0);
            float4 _3270 = probeVolumeImage.read(uint2(int2(_3244 + 3, _3232)), 0);
            float4 _3277 = probeVolumeImage.read(uint2(int2(_3244 + 4, _3232)), 0);
            float4 _3284 = probeVolumeImage.read(uint2(int2(_3244 + 5, _3232)), 0);
            float _3320 = 1.09254801273345947265625 * _2901.x;
            float3 _3350 = precise::max(((((((((_3249.xyz * 0.2820949852466583251953125) + (float3(_3249.w, _3256.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3256.zw, _3263.x) * (0.48860299587249755859375 * _2901.z))) + (_3263.yzw * (0.48860299587249755859375 * _2901.x))) + (_3270.xyz * (_3320 * _2901.y))) + (float3(_3270.w, _3277.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3277.zw, _3284.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3284.yzw * (_3320 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3244 + 6, _3232)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3355 = (_3080 * _3048) + _3084;
            int _3351;
            if (draw.probeGrid.z > 0.5)
            {
                _3351 = ((_3048 * _3052) - 1) - _3355;
            }
            else
            {
                _3351 = _3355;
            }
            int _3363 = _3072 * 7;
            float4 _3368 = probeVolumeImage.read(uint2(int2(_3363, _3351)), 0);
            float4 _3375 = probeVolumeImage.read(uint2(int2(_3363 + 1, _3351)), 0);
            float4 _3382 = probeVolumeImage.read(uint2(int2(_3363 + 2, _3351)), 0);
            float4 _3389 = probeVolumeImage.read(uint2(int2(_3363 + 3, _3351)), 0);
            float4 _3396 = probeVolumeImage.read(uint2(int2(_3363 + 4, _3351)), 0);
            float4 _3403 = probeVolumeImage.read(uint2(int2(_3363 + 5, _3351)), 0);
            float _3439 = 1.09254801273345947265625 * _2901.x;
            float3 _3469 = precise::max(((((((((_3368.xyz * 0.2820949852466583251953125) + (float3(_3368.w, _3375.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3375.zw, _3382.x) * (0.48860299587249755859375 * _2901.z))) + (_3382.yzw * (0.48860299587249755859375 * _2901.x))) + (_3389.xyz * (_3439 * _2901.y))) + (float3(_3389.w, _3396.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3396.zw, _3403.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3403.yzw * (_3439 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3363 + 6, _3351)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3474 = (_3080 * _3048) + _3084;
            int _3470;
            if (draw.probeGrid.z > 0.5)
            {
                _3470 = ((_3048 * _3052) - 1) - _3474;
            }
            else
            {
                _3470 = _3474;
            }
            int _3482 = _3082 * 7;
            float4 _3487 = probeVolumeImage.read(uint2(int2(_3482, _3470)), 0);
            float4 _3494 = probeVolumeImage.read(uint2(int2(_3482 + 1, _3470)), 0);
            float4 _3501 = probeVolumeImage.read(uint2(int2(_3482 + 2, _3470)), 0);
            float4 _3508 = probeVolumeImage.read(uint2(int2(_3482 + 3, _3470)), 0);
            float4 _3515 = probeVolumeImage.read(uint2(int2(_3482 + 4, _3470)), 0);
            float4 _3522 = probeVolumeImage.read(uint2(int2(_3482 + 5, _3470)), 0);
            float _3558 = 1.09254801273345947265625 * _2901.x;
            float3 _3588 = precise::max(((((((((_3487.xyz * 0.2820949852466583251953125) + (float3(_3487.w, _3494.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3494.zw, _3501.x) * (0.48860299587249755859375 * _2901.z))) + (_3501.yzw * (0.48860299587249755859375 * _2901.x))) + (_3508.xyz * (_3558 * _2901.y))) + (float3(_3508.w, _3515.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3515.zw, _3522.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3522.yzw * (_3558 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3482 + 6, _3470)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3593 = (_3086 * _3048) + _3076;
            int _3589;
            if (draw.probeGrid.z > 0.5)
            {
                _3589 = ((_3048 * _3052) - 1) - _3593;
            }
            else
            {
                _3589 = _3593;
            }
            int _3601 = _3072 * 7;
            float4 _3606 = probeVolumeImage.read(uint2(int2(_3601, _3589)), 0);
            float4 _3613 = probeVolumeImage.read(uint2(int2(_3601 + 1, _3589)), 0);
            float4 _3620 = probeVolumeImage.read(uint2(int2(_3601 + 2, _3589)), 0);
            float4 _3627 = probeVolumeImage.read(uint2(int2(_3601 + 3, _3589)), 0);
            float4 _3634 = probeVolumeImage.read(uint2(int2(_3601 + 4, _3589)), 0);
            float4 _3641 = probeVolumeImage.read(uint2(int2(_3601 + 5, _3589)), 0);
            float _3677 = 1.09254801273345947265625 * _2901.x;
            float3 _3707 = precise::max(((((((((_3606.xyz * 0.2820949852466583251953125) + (float3(_3606.w, _3613.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3613.zw, _3620.x) * (0.48860299587249755859375 * _2901.z))) + (_3620.yzw * (0.48860299587249755859375 * _2901.x))) + (_3627.xyz * (_3677 * _2901.y))) + (float3(_3627.w, _3634.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3634.zw, _3641.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3641.yzw * (_3677 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3601 + 6, _3589)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3712 = (_3086 * _3048) + _3076;
            int _3708;
            if (draw.probeGrid.z > 0.5)
            {
                _3708 = ((_3048 * _3052) - 1) - _3712;
            }
            else
            {
                _3708 = _3712;
            }
            int _3720 = _3082 * 7;
            float4 _3725 = probeVolumeImage.read(uint2(int2(_3720, _3708)), 0);
            float4 _3732 = probeVolumeImage.read(uint2(int2(_3720 + 1, _3708)), 0);
            float4 _3739 = probeVolumeImage.read(uint2(int2(_3720 + 2, _3708)), 0);
            float4 _3746 = probeVolumeImage.read(uint2(int2(_3720 + 3, _3708)), 0);
            float4 _3753 = probeVolumeImage.read(uint2(int2(_3720 + 4, _3708)), 0);
            float4 _3760 = probeVolumeImage.read(uint2(int2(_3720 + 5, _3708)), 0);
            float _3796 = 1.09254801273345947265625 * _2901.x;
            float3 _3826 = precise::max(((((((((_3725.xyz * 0.2820949852466583251953125) + (float3(_3725.w, _3732.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3732.zw, _3739.x) * (0.48860299587249755859375 * _2901.z))) + (_3739.yzw * (0.48860299587249755859375 * _2901.x))) + (_3746.xyz * (_3796 * _2901.y))) + (float3(_3746.w, _3753.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3753.zw, _3760.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3760.yzw * (_3796 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3720 + 6, _3708)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3831 = (_3086 * _3048) + _3084;
            int _3827;
            if (draw.probeGrid.z > 0.5)
            {
                _3827 = ((_3048 * _3052) - 1) - _3831;
            }
            else
            {
                _3827 = _3831;
            }
            int _3839 = _3072 * 7;
            float4 _3844 = probeVolumeImage.read(uint2(int2(_3839, _3827)), 0);
            float4 _3851 = probeVolumeImage.read(uint2(int2(_3839 + 1, _3827)), 0);
            float4 _3858 = probeVolumeImage.read(uint2(int2(_3839 + 2, _3827)), 0);
            float4 _3865 = probeVolumeImage.read(uint2(int2(_3839 + 3, _3827)), 0);
            float4 _3872 = probeVolumeImage.read(uint2(int2(_3839 + 4, _3827)), 0);
            float4 _3879 = probeVolumeImage.read(uint2(int2(_3839 + 5, _3827)), 0);
            float _3915 = 1.09254801273345947265625 * _2901.x;
            float3 _3945 = precise::max(((((((((_3844.xyz * 0.2820949852466583251953125) + (float3(_3844.w, _3851.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3851.zw, _3858.x) * (0.48860299587249755859375 * _2901.z))) + (_3858.yzw * (0.48860299587249755859375 * _2901.x))) + (_3865.xyz * (_3915 * _2901.y))) + (float3(_3865.w, _3872.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3872.zw, _3879.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3879.yzw * (_3915 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3839 + 6, _3827)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            int _3950 = (_3086 * _3048) + _3084;
            int _3946;
            if (draw.probeGrid.z > 0.5)
            {
                _3946 = ((_3048 * _3052) - 1) - _3950;
            }
            else
            {
                _3946 = _3950;
            }
            int _3958 = _3082 * 7;
            float4 _3963 = probeVolumeImage.read(uint2(int2(_3958, _3946)), 0);
            float4 _3970 = probeVolumeImage.read(uint2(int2(_3958 + 1, _3946)), 0);
            float4 _3977 = probeVolumeImage.read(uint2(int2(_3958 + 2, _3946)), 0);
            float4 _3984 = probeVolumeImage.read(uint2(int2(_3958 + 3, _3946)), 0);
            float4 _3991 = probeVolumeImage.read(uint2(int2(_3958 + 4, _3946)), 0);
            float4 _3998 = probeVolumeImage.read(uint2(int2(_3958 + 5, _3946)), 0);
            float _4034 = 1.09254801273345947265625 * _2901.x;
            float3 _4064 = precise::max(((((((((_3963.xyz * 0.2820949852466583251953125) + (float3(_3963.w, _3970.xy) * (0.48860299587249755859375 * _2901.y))) + (float3(_3970.zw, _3977.x) * (0.48860299587249755859375 * _2901.z))) + (_3977.yzw * (0.48860299587249755859375 * _2901.x))) + (_3984.xyz * (_4034 * _2901.y))) + (float3(_3984.w, _3991.xy) * ((1.09254801273345947265625 * _2901.y) * _2901.z))) + (float3(_3991.zw, _3998.x) * (0.3153919875621795654296875 * (((3.0 * _2901.z) * _2901.z) - 1.0)))) + (_3998.yzw * (_4034 * _2901.z))) + (probeVolumeImage.read(uint2(int2(_3958 + 6, _3946)), 0).xyz * (0.546274006366729736328125 * ((_2901.x * _2901.x) - (_2901.y * _2901.y)))), float3(0.0));
            float3 _3101 = float3(_3091.x);
            float3 _3107 = float3(_3091.y);
            _2900 = mix(mix(mix(_3231, _3350, _3101), mix(_3469, _3588, _3101), _3107), mix(mix(_3707, _3826, _3101), mix(_3945, _4064, _3101), _3107), float3(_3091.z));
            break;
        }
        float3 _4068 = _2901 * _2901;
        float3 _4065;
        if (_2901.x >= 0.0)
        {
            _4065 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4065 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4075 = _4065;
        if (_2901.y >= 0.0)
        {
            _4065 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4065 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4083 = _4065;
        if (_2901.z >= 0.0)
        {
            _4065 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4065 = draw.diffuseProbe.data[5].xyz;
        }
        _2900 = draw.environment.data[0].xyz + (((_4075 * _4068.x) + (_4083 * _4068.y)) + (_4065 * _4068.z));
        break;
    } while(false);
    int _4102 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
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
        bool _4113 = draw.environment.data[_4108].w > 0.0;
        if (_4113)
        {
            _4103 = draw.environment.data[_4108].xyz - in.input_worldPosition;
        }
        else
        {
            _4103 = draw.environment.data[_4108].xyz;
        }
        float _4122 = precise::max(length(_4103), 9.9999999747524270787835121154785e-07);
        float3 L = _4103 / float3(_4122);
        if (_4113)
        {
            _4104 = precise::max(1.0 - (_4122 / draw.environment.data[_4108].w), 0.0);
        }
        else
        {
            _4104 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4104 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4107].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4107].xyz * _4104) * _4104;
        if (!shadowed)
        {
            _41 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _41 = false;
        }
        if (_41)
        {
            if (isFoliageCard)
            {
                _45 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _45 = geomN;
            }
            do
            {
                float _4187 = fast::clamp(dot(_45, L), 0.0, 1.0);
                float _4189 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = draw.shadow.w == 5.0;
                }
                if (_4172)
                {
                    int _4207 = int(draw.cascadeShadow.data[13].x);
                    if (_4207 < 2)
                    {
                        _4171 = 1.0;
                        break;
                    }
                    float4x4 _4568 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _4572 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _4576 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4238 = 1.0 - _4187;
                    float3 _4242 = in.input_worldPosition + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4238)));
                    _4173 = 0;
                    for (;;)
                    {
                        if (!(_4173 < 3))
                        {
                            _4174 = -1;
                            _4175 = 0.0;
                            break;
                        }
                        if (_4173 >= _4207)
                        {
                            _4174 = -1;
                            _4175 = 0.0;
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
                        float4 _4267 = float4(_4242, 1.0) * _4177;
                        float _4269 = _4267.w;
                        float3 _4271 = _4267.xyz / float3(_4269);
                        if (_4269 > 0.0)
                        {
                            _4172 = abs(_4271.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4172 = false;
                        }
                        if (_4172)
                        {
                            _4178 = abs(_4271.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4178 = false;
                        }
                        if (_4178)
                        {
                            _4179 = _4271.z >= 0.0;
                        }
                        else
                        {
                            _4179 = false;
                        }
                        if (_4179)
                        {
                            _4180 = _4271.z <= 1.0;
                        }
                        else
                        {
                            _4180 = false;
                        }
                        if (_4180)
                        {
                            _4174 = _4173;
                            _4175 = precise::max(abs(_4271.x), abs(_4271.y));
                            break;
                        }
                        _4173++;
                        continue;
                    }
                    if (_4174 < 0)
                    {
                        _4171 = 1.0;
                        break;
                    }
                    float _4321 = draw.cascadeShadow.data[14].z / float(_4207);
                    float _4326 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4238));
                    bool _4330 = _4174 == 0;
                    if (_4330)
                    {
                        _4176 = 1.0;
                    }
                    else
                    {
                        if (_4174 == 1)
                        {
                            _4176 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4176 = 3.0;
                        }
                    }
                    float _4340 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4238);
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
                    float4 _4360 = float4(draw.cascadeShadow.data[14].x + (float(_4174) * _4321), draw.cascadeShadow.data[14].y, _4321, draw.cascadeShadow.data[14].w);
                    float _4362 = _4326 * _4176;
                    do
                    {
                        float4 _4590 = float4(in.input_worldPosition + (_45 * (_4340 * _4176)), 1.0) * _4177;
                        float _4592 = _4590.w;
                        float3 _4594 = _4590.xyz / float3(_4592);
                        if (_4592 <= 0.0)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            _4579 = any(abs(_4594.xy) > float2(0.99500000476837158203125));
                        }
                        if (_4579)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            _4579 = _4594.z < 0.0;
                        }
                        if (_4579)
                        {
                            _4579 = true;
                        }
                        else
                        {
                            _4579 = _4594.z > 1.0;
                        }
                        if (_4579)
                        {
                            _4578 = 1.0;
                            break;
                        }
                        uint2 _4740 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _4747 = float2(float(_4740.x), float(_4740.y));
                        float2 _4620 = _4360.zw * _4747;
                        float2 _4625 = ((_4594.xy * float2(0.5, -0.5)) + float2(0.5)) * _4620;
                        int _4580 = 0;
                        float _4582 = 0.0;
                        int _4581 = 0;
                        for (;;)
                        {
                            if (!(_4580 < 8))
                            {
                                break;
                            }
                            float _4750 = float(_4580);
                            float _4756 = (_4750 * 2.3999631404876708984375) + _4189;
                            float2 _4646 = _4360.xy + (fast::clamp(_4625 + ((float2(cos(_4756), sin(_4756)) * sqrt((_4750 + 0.5) * 0.125)) * 5.5), float2(0.5), _4620 - float2(0.5)) / _4747);
                            float _4648 = _4646.y;
                            _4646.y = mix(_4648, 1.0 - _4648, draw.options.z);
                            float _4763 = dot(shadowImage.sample(shadowImageSmplr, _4646, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _4578 = 1.0;
                            break;
                        }
                        float _4680 = _4594.z;
                        float _4685 = fast::clamp(1.14999997615814208984375 + (precise::max(_4680 - (_4582 / float(_4581)), 0.0) * (130.0 / _4176)), 1.14999997615814208984375, 7.5);
                        _4580 = 0;
                        float _4584 = 0.0;
                        for (;;)
                        {
                            if (!(_4580 < 16))
                            {
                                break;
                            }
                            float _4766 = float(_4580);
                            float _4772 = (_4766 * 2.3999631404876708984375) + _4189;
                            float2 _4703 = _4360.xy + (fast::clamp(_4625 + ((float2(cos(_4772), sin(_4772)) * sqrt((_4766 + 0.5) * 0.0625)) * _4685), float2(0.5), _4620 - float2(0.5)) / _4747);
                            float _4705 = _4703.y;
                            _4703.y = mix(_4705, 1.0 - _4705, draw.options.z);
                            if ((_4680 - _4362) > dot(shadowImage.sample(shadowImageSmplr, _4703, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4582 = 1.0;
                            }
                            else
                            {
                                _4582 = 0.0;
                            }
                            _4580++;
                            _4584 += _4582;
                            continue;
                        }
                        _4578 = 1.0 - (draw.cascadeShadow.data[13].z * (_4584 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4172 = (_4174 + 1) < _4207;
                    }
                    else
                    {
                        _4172 = false;
                    }
                    if (_4172)
                    {
                        float _4381 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4175);
                        if (_4381 > 0.0)
                        {
                            int _4385 = _4174 + 1;
                            bool _4386 = _4385 == 1;
                            if (_4386)
                            {
                                _4181 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4181 = 3.0;
                            }
                            if (_4386)
                            {
                                _4182 = _4572;
                            }
                            else
                            {
                                _4182 = _4576;
                            }
                            float4 _4400 = float4(draw.cascadeShadow.data[14].x + (float(_4385) * _4321), draw.cascadeShadow.data[14].y, _4321, draw.cascadeShadow.data[14].w);
                            float _4402 = _4326 * _4181;
                            do
                            {
                                float4 _4793 = float4(in.input_worldPosition + (_45 * (_4340 * _4181)), 1.0) * _4182;
                                float _4795 = _4793.w;
                                float3 _4797 = _4793.xyz / float3(_4795);
                                if (_4795 <= 0.0)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    _4782 = any(abs(_4797.xy) > float2(0.99500000476837158203125));
                                }
                                if (_4782)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    _4782 = _4797.z < 0.0;
                                }
                                if (_4782)
                                {
                                    _4782 = true;
                                }
                                else
                                {
                                    _4782 = _4797.z > 1.0;
                                }
                                if (_4782)
                                {
                                    _4781 = 1.0;
                                    break;
                                }
                                uint2 _4943 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4950 = float2(float(_4943.x), float(_4943.y));
                                float2 _4823 = _4400.zw * _4950;
                                float2 _4828 = ((_4797.xy * float2(0.5, -0.5)) + float2(0.5)) * _4823;
                                int _4783 = 0;
                                float _4785 = 0.0;
                                int _4784 = 0;
                                for (;;)
                                {
                                    if (!(_4783 < 8))
                                    {
                                        break;
                                    }
                                    float _4953 = float(_4783);
                                    float _4959 = (_4953 * 2.3999631404876708984375) + _4189;
                                    float2 _4849 = _4400.xy + (fast::clamp(_4828 + ((float2(cos(_4959), sin(_4959)) * sqrt((_4953 + 0.5) * 0.125)) * 5.5), float2(0.5), _4823 - float2(0.5)) / _4950);
                                    float _4851 = _4849.y;
                                    _4849.y = mix(_4851, 1.0 - _4851, draw.options.z);
                                    float _4966 = dot(shadowImage.sample(shadowImageSmplr, _4849, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _4781 = 1.0;
                                    break;
                                }
                                float _4883 = _4797.z;
                                float _4888 = fast::clamp(1.14999997615814208984375 + (precise::max(_4883 - (_4785 / float(_4784)), 0.0) * (130.0 / _4181)), 1.14999997615814208984375, 7.5);
                                _4783 = 0;
                                float _4787 = 0.0;
                                for (;;)
                                {
                                    if (!(_4783 < 16))
                                    {
                                        break;
                                    }
                                    float _4969 = float(_4783);
                                    float _4975 = (_4969 * 2.3999631404876708984375) + _4189;
                                    float2 _4906 = _4400.xy + (fast::clamp(_4828 + ((float2(cos(_4975), sin(_4975)) * sqrt((_4969 + 0.5) * 0.0625)) * _4888), float2(0.5), _4823 - float2(0.5)) / _4950);
                                    float _4908 = _4906.y;
                                    _4906.y = mix(_4908, 1.0 - _4908, draw.options.z);
                                    if ((_4883 - _4402) > dot(shadowImage.sample(shadowImageSmplr, _4906, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4785 = 1.0;
                                    }
                                    else
                                    {
                                        _4785 = 0.0;
                                    }
                                    _4783++;
                                    _4787 += _4785;
                                    continue;
                                }
                                _4781 = 1.0 - (draw.cascadeShadow.data[13].z * (_4787 * 0.0625));
                                break;
                            } while(false);
                            _4171 = mix(_4578, _4781, _4381);
                            break;
                        }
                    }
                    _4171 = _4578;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = draw.shadow.w == 3.0;
                }
                if (!_4172)
                {
                    _4171 = 1.0;
                    break;
                }
                float _4424 = 1.0 - _4187;
                float _4433 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4424));
                float4 _4437 = draw.shadowView * float4(in.input_worldPosition + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4424))), 1.0);
                float _4439 = _4437.w;
                float3 _4441 = _4437.xyz / float3(_4439);
                if (_4439 <= 0.0)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = any(abs(_4441.xy) > float2(0.99500000476837158203125));
                }
                if (_4172)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = _4441.z < 0.0;
                }
                if (_4172)
                {
                    _4172 = true;
                }
                else
                {
                    _4172 = _4441.z > 1.0;
                }
                if (_4172)
                {
                    _4171 = 1.0;
                    break;
                }
                float2 _4988 = (_4441.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4983 = float2(_4988.x, 1.0 - _4988.y);
                }
                else
                {
                    _4983 = _4988;
                }
                uint2 _5007 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4469 = float2(1.0) / float2(float(_5007.x), float(_5007.y));
                _4173 = 0;
                _4175 = 0.0;
                _4174 = 0;
                for (;;)
                {
                    if (!(_4173 < 8))
                    {
                        break;
                    }
                    float _5017 = float(_4173);
                    float _5023 = (_5017 * 2.3999631404876708984375) + _4189;
                    float _5030 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4983 + (((float2(cos(_5023), sin(_5023)) * sqrt((_5017 + 0.5) * 0.125)) * 6.5) * _4469), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _4171 = 1.0;
                    break;
                }
                float _4508 = _4441.z;
                float _4517 = fast::clamp(1.25 + (precise::max(_4508 - (_4175 / float(_4174)), 0.0) * 140.0), 1.25, 8.5);
                _4173 = 0;
                _4176 = 0.0;
                for (;;)
                {
                    if (!(_4173 < 16))
                    {
                        break;
                    }
                    float _5033 = float(_4173);
                    float _5039 = (_5033 * 2.3999631404876708984375) + _4189;
                    if ((_4508 - _4433) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4983 + (((float2(cos(_5039), sin(_5039)) * sqrt((_5033 + 0.5) * 0.0625)) * _4517) * _4469), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4175 = 1.0;
                    }
                    else
                    {
                        _4175 = 0.0;
                    }
                    _4173++;
                    _4176 += _4175;
                    continue;
                }
                _4171 = 1.0 - (draw.shadow.y * (_4176 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _46 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _46 = false;
            }
            if (_46)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _5047 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5047 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _5047, gradient2d(_2680, _2684)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
            }
            else
            {
                microShadow = 1.0;
            }
            if (isFoliageCard)
            {
                ndlSun = precise::max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
            }
            else
            {
                ndlSun = precise::max(dot(N, L), 0.0);
            }
            float _2328 = ndlSun;
            float _2330 = microShadow;
            microShadow = _4171;
            ndlSun = _2330;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_2328 * _4171) * _2330, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2347 = precise::max(dot(N, L), 0.0);
        if (isFoliageCard)
        {
            wrap = precise::max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
        }
        else
        {
            wrap = precise::max((dot(N, L) + 0.100000001490116119384765625) * 0.90909087657928466796875, 0.0);
        }
        if (isFoliageCard)
        {
            nScale = wrap;
        }
        else
        {
            nScale = (_2347 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((powr(precise::max(dot(N, fast::normalize(L + _304)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2347));
        continue;
    }
    float3 _5071 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5075 = length(_5071);
    float _5083 = (draw.environment.data[1].w * _5075) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5086 = _5071 / float3(precise::max(_5075, 9.9999999747524270787835121154785e-07));
    _5121 = false;
    float3 _5122;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5121 = true;
            _5122 = draw.environment.data[1].xyz;
            break;
        }
        int _5123 = 0;
        float3 _5124;
        for (;;)
        {
            bool _5141_ladder_break = false;
            do
            {
                if (!(_5123 < int(draw.environment.data[0].w)))
                {
                    _5141_ladder_break = true;
                    break;
                }
                int _5152 = 2 * _5123;
                int _5153 = 4 + _5152;
                if (draw.environment.data[_5153].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5124 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5124 = draw.environment.data[_5153].xyz;
                }
                float _5176 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5121 = true;
                _5122 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5152].xyz * draw.environment.data[3].y) * ((1.0 - _5176) / powr(precise::max((1.0 + _5176) - ((2.0 * draw.environment.data[3].z) * dot(_5086, fast::normalize(_5124))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _5122 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5112 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2900 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2900 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _5122, float3(1.0 - exp((-_5083) * _5083))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5112) * _5112))) * alpha, alpha);
    return out;
}

