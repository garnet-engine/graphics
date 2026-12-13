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

fragment stylizedLitFragment_out stylizedLitFragment(stylizedLitFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant StylizedLitParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], bool gl_FrontFacing [[front_facing]], float4 gl_FragCoord [[position]])
{
    bool _5599 = false;
    stylizedLitFragment_out out = {};
    float3 _2962 = float3(in.input_texcoord, 1.0);
    float _2966 = dot(draw.uvU.xyz, _2962);
    float _2970 = dot(draw.uvV.xyz, _2962);
    float2 _2959;
    if (draw.options.y > 0.0)
    {
        _2959 = float2(_2966, 1.0 - _2970);
    }
    else
    {
        _2959 = float2(_2966, _2970);
    }
    float3 _2984 = dfdx(in.input_worldPosition);
    float3 _2991 = dfdy(in.input_worldPosition);
    float3 _2988 = -_2991;
    float2 _2994 = dfdx(_2959);
    float2 _3001 = dfdy(_2959);
    float2 _2998 = -_3001;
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
        geomN = fast::normalize(cross(_2984, _2988));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _327 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    bool hasNormal_1 = abs(draw.mapFlags.y) > 0.5;
    bool hasOcclusion = abs(draw.mapFlags.z) > 0.5;
    float nScale;
    if (draw.physical.x > 0.5)
    {
        nScale = draw.physical.w;
    }
    else
    {
        nScale = 1.0;
    }
    bool hasNormal;
    if (!hasOcclusion)
    {
        hasNormal = draw.physical.x > 0.5;
    }
    else
    {
        hasNormal = false;
    }
    float pomScale;
    if (hasNormal)
    {
        pomScale = fast::clamp(draw.emission.w, 0.0, 2.0);
    }
    else
    {
        if (hasOcclusion)
        {
            pomScale = 0.0;
        }
        else
        {
            pomScale = 0.699999988079071044921875;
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
        float _395 = precise::max(dot(T_1, T_1), dot(B_1, B_1));
        if (_395 > 1.0000000133514319600180897396058e-10)
        {
            float _399 = rsqrt(_395);
            float3 T_2 = T_1 * _399;
            float3 B_2 = B_1 * _399;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                float2 deltaUV = ((float2(dot(T_2, _327), dot(B_2, _327)) / float2(precise::max(abs(dot(geomN, _327)), 0.449999988079071044921875))) * pomDepth) * float2(0.16666667163372039794921875);
                float2 _3019;
                if (draw.mapFlags.y < 0.0)
                {
                    _3019 = float2(_2959.x, 1.0 - _2959.y);
                }
                else
                {
                    _3019 = _2959;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _3019, gradient2d(_2994, _2998)).w;
                i = 0;
                curLayer = 0.0;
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
                    if (draw.mapFlags.y < 0.0)
                    {
                        _3031 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _3031 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _3031, gradient2d(_2994, _2998)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _3043;
                if (draw.mapFlags.y < 0.0)
                {
                    _3043 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _3043 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _3043, gradient2d(_2994, _2998)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2959;
            }
            float2 _3055;
            if (draw.mapFlags.y < 0.0)
            {
                _3055 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _3055 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _3055, gradient2d(_2994, _2998));
            float curH = _sampled.w;
            float2 _525 = ((_sampled.xy * 2.0) - float2(1.0)) * (nScale * 1.5499999523162841796875);
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            hasNormal = hasNormal_1;
            N = fast::normalize(((T_2 * _525.x) + (B_2 * _525.y)) + (geomN * precise::max((_sampled.z * 2.0) - 1.0, 0.25)));
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2959;
            mapDepth = 1.0;
            hasNormal = false;
            N = geomN;
            curLayer = 0.5;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2959;
        mapDepth = 1.0;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2994, _2998));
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
        float4 _594 = texel;
        float3 _599 = _594.xyz / float3(_594.w);
        float4 _5710 = _594;
        _5710.x = _599.x;
        _5710.y = _599.y;
        _5710.z = _599.z;
        texel = _5710;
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
        float2 _659 = (in.input_worldPosition.xz * 0.0900000035762786865234375) + float2(in.input_worldPosition.y * 0.14000000059604644775390625, 3.099999904632568359375);
        float2 _3069 = floor(_659);
        float2 _3070 = fract(_659);
        float2 _3075 = (_3070 * _3070) * (float2(3.0) - (_3070 * 2.0));
        float2 _3091 = fract(_3069 * float2(123.339996337890625, 456.209991455078125));
        float2 _3096 = _3091 + float2(dot(_3091, _3091 + float2(45.31999969482421875)));
        float2 _3104 = fract((_3069 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3109 = _3104 + float2(dot(_3104, _3104 + float2(45.31999969482421875)));
        float2 _3117 = fract((_3069 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3122 = _3117 + float2(dot(_3117, _3117 + float2(45.31999969482421875)));
        float2 _3130 = fract((_3069 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3135 = _3130 + float2(dot(_3130, _3130 + float2(45.31999969482421875)));
        float _3083 = _3075.x;
        float2 _715 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _3142 = floor(_715);
        float2 _3143 = fract(_715);
        float2 _3148 = (_3143 * _3143) * (float2(3.0) - (_3143 * 2.0));
        float2 _3164 = fract(_3142 * float2(123.339996337890625, 456.209991455078125));
        float2 _3169 = _3164 + float2(dot(_3164, _3164 + float2(45.31999969482421875)));
        float2 _3177 = fract((_3142 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3182 = _3177 + float2(dot(_3177, _3177 + float2(45.31999969482421875)));
        float2 _3190 = fract((_3142 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3195 = _3190 + float2(dot(_3190, _3190 + float2(45.31999969482421875)));
        float2 _3203 = fract((_3142 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3208 = _3203 + float2(dot(_3203, _3203 + float2(45.31999969482421875)));
        float _3156 = _3148.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_3096.x * _3096.y), fract(_3109.x * _3109.y), _3083), mix(fract(_3122.x * _3122.y), fract(_3135.x * _3135.y), _3083), _3075.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_3169.x * _3169.y), fract(_3182.x * _3182.y), _3156), mix(fract(_3195.x * _3195.y), fract(_3208.x * _3208.y), _3156), _3148.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float metallic;
    if (draw.physical.x > 0.5)
    {
        metallic = draw.physical.y;
    }
    else
    {
        metallic = 0.0;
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
    if (abs(draw.mapFlags.x) > 0.5)
    {
        float2 _3213;
        if (draw.mapFlags.x < 0.0)
        {
            _3213 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3213 = curUV;
        }
        float4 _sampled_1 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3213, gradient2d(_2994, _2998));
        rough = fast::clamp(rough * _sampled_1.y, 0.07999999821186065673828125, 1.0);
        metallic = fast::clamp(metallic * _sampled_1.z, 0.0, 1.0);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        float2 _3225;
        if (draw.mapFlags.z < 0.0)
        {
            _3225 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3225 = curUV;
        }
        ambientOcclusion = mapDepth * mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3225, gradient2d(_2994, _2998)).x, fast::clamp(draw.emission.w, 0.0, 1.0));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    float3 mappedEmission;
    if (abs(draw.mapFlags.w) > 0.5)
    {
        float2 _3237;
        if (draw.mapFlags.w < 0.0)
        {
            _3237 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3237 = curUV;
        }
        mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3237, gradient2d(_2994, _2998)).xyz;
    }
    else
    {
        mappedEmission = draw.emission.xyz;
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
    float3 _5683 = in.input_worldPosition;
    float3 _5684 = in.input_worldNormal;
    float2 _5685 = in.input_texcoord;
    float2 _5687 = in.input_texcoord1;
    float2 _5688 = in.input_texcoord2;
    float2 _5689 = in.input_texcoord3;
    float3 _3250;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3337 = abs(draw.lightmap.x) - 1.0;
            float2 _3339;
            do
            {
                if (_3337 > 2.5)
                {
                    _3339 = _5689;
                    break;
                }
                if (_3337 > 1.5)
                {
                    _3339 = _5688;
                    break;
                }
                if (_3337 > 0.5)
                {
                    _3339 = _5687;
                    break;
                }
                _3339 = _5685;
                break;
            } while(false);
            float2 _3323 = (_3339 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3362;
            if (draw.lightmap.x < 0.0)
            {
                _3362 = float2(_3323.x, 1.0 - _3323.y);
            }
            else
            {
                _3362 = _3323;
            }
            _3250 = lightmapImage.sample(lightmapImageSmplr, _3362).xyz * draw.lightmap.y;
            break;
        }
        float3 _3251;
        if (dot(_5684, _5684) > 0.0)
        {
            _3251 = fast::normalize(_5684);
        }
        else
        {
            _3251 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3398 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3402 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3411 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3413 = _3398 - 1;
            int _3415 = _3402 - 1;
            float3 _3418 = fast::clamp((_5683 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3411), float(_3413), float(_3415));
            int _3422 = clamp(int(floor(_3418.x)), 0, _3411);
            int _3426 = clamp(int(floor(_3418.y)), 0, _3413);
            int _3430 = clamp(int(floor(_3418.z)), 0, _3415);
            int _3432 = min((_3422 + 1), _3411);
            int _3434 = min((_3426 + 1), _3413);
            int _3436 = min((_3430 + 1), _3415);
            float3 _3441 = _3418 - float3(float(_3422), float(_3426), float(_3430));
            int _3467 = (_3430 * _3398) + _3426;
            int _3463;
            if (draw.probeGrid.z > 0.5)
            {
                _3463 = ((_3398 * _3402) - 1) - _3467;
            }
            else
            {
                _3463 = _3467;
            }
            int _3475 = _3422 * 7;
            float4 _3480 = probeVolumeImage.read(uint2(int2(_3475, _3463)), 0);
            float4 _3487 = probeVolumeImage.read(uint2(int2(_3475 + 1, _3463)), 0);
            float4 _3494 = probeVolumeImage.read(uint2(int2(_3475 + 2, _3463)), 0);
            float4 _3501 = probeVolumeImage.read(uint2(int2(_3475 + 3, _3463)), 0);
            float4 _3508 = probeVolumeImage.read(uint2(int2(_3475 + 4, _3463)), 0);
            float4 _3515 = probeVolumeImage.read(uint2(int2(_3475 + 5, _3463)), 0);
            float _3551 = 1.09254801273345947265625 * _3251.x;
            float3 _3581 = precise::max(((((((((_3480.xyz * 0.2820949852466583251953125) + (float3(_3480.w, _3487.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_3487.zw, _3494.x) * (0.48860299587249755859375 * _3251.z))) + (_3494.yzw * (0.48860299587249755859375 * _3251.x))) + (_3501.xyz * (_3551 * _3251.y))) + (float3(_3501.w, _3508.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_3508.zw, _3515.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_3515.yzw * (_3551 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_3475 + 6, _3463)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _3586 = (_3430 * _3398) + _3426;
            int _3582;
            if (draw.probeGrid.z > 0.5)
            {
                _3582 = ((_3398 * _3402) - 1) - _3586;
            }
            else
            {
                _3582 = _3586;
            }
            int _3594 = _3432 * 7;
            float4 _3599 = probeVolumeImage.read(uint2(int2(_3594, _3582)), 0);
            float4 _3606 = probeVolumeImage.read(uint2(int2(_3594 + 1, _3582)), 0);
            float4 _3613 = probeVolumeImage.read(uint2(int2(_3594 + 2, _3582)), 0);
            float4 _3620 = probeVolumeImage.read(uint2(int2(_3594 + 3, _3582)), 0);
            float4 _3627 = probeVolumeImage.read(uint2(int2(_3594 + 4, _3582)), 0);
            float4 _3634 = probeVolumeImage.read(uint2(int2(_3594 + 5, _3582)), 0);
            float _3670 = 1.09254801273345947265625 * _3251.x;
            float3 _3700 = precise::max(((((((((_3599.xyz * 0.2820949852466583251953125) + (float3(_3599.w, _3606.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_3606.zw, _3613.x) * (0.48860299587249755859375 * _3251.z))) + (_3613.yzw * (0.48860299587249755859375 * _3251.x))) + (_3620.xyz * (_3670 * _3251.y))) + (float3(_3620.w, _3627.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_3627.zw, _3634.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_3634.yzw * (_3670 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_3594 + 6, _3582)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _3705 = (_3430 * _3398) + _3434;
            int _3701;
            if (draw.probeGrid.z > 0.5)
            {
                _3701 = ((_3398 * _3402) - 1) - _3705;
            }
            else
            {
                _3701 = _3705;
            }
            int _3713 = _3422 * 7;
            float4 _3718 = probeVolumeImage.read(uint2(int2(_3713, _3701)), 0);
            float4 _3725 = probeVolumeImage.read(uint2(int2(_3713 + 1, _3701)), 0);
            float4 _3732 = probeVolumeImage.read(uint2(int2(_3713 + 2, _3701)), 0);
            float4 _3739 = probeVolumeImage.read(uint2(int2(_3713 + 3, _3701)), 0);
            float4 _3746 = probeVolumeImage.read(uint2(int2(_3713 + 4, _3701)), 0);
            float4 _3753 = probeVolumeImage.read(uint2(int2(_3713 + 5, _3701)), 0);
            float _3789 = 1.09254801273345947265625 * _3251.x;
            float3 _3819 = precise::max(((((((((_3718.xyz * 0.2820949852466583251953125) + (float3(_3718.w, _3725.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_3725.zw, _3732.x) * (0.48860299587249755859375 * _3251.z))) + (_3732.yzw * (0.48860299587249755859375 * _3251.x))) + (_3739.xyz * (_3789 * _3251.y))) + (float3(_3739.w, _3746.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_3746.zw, _3753.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_3753.yzw * (_3789 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_3713 + 6, _3701)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _3824 = (_3430 * _3398) + _3434;
            int _3820;
            if (draw.probeGrid.z > 0.5)
            {
                _3820 = ((_3398 * _3402) - 1) - _3824;
            }
            else
            {
                _3820 = _3824;
            }
            int _3832 = _3432 * 7;
            float4 _3837 = probeVolumeImage.read(uint2(int2(_3832, _3820)), 0);
            float4 _3844 = probeVolumeImage.read(uint2(int2(_3832 + 1, _3820)), 0);
            float4 _3851 = probeVolumeImage.read(uint2(int2(_3832 + 2, _3820)), 0);
            float4 _3858 = probeVolumeImage.read(uint2(int2(_3832 + 3, _3820)), 0);
            float4 _3865 = probeVolumeImage.read(uint2(int2(_3832 + 4, _3820)), 0);
            float4 _3872 = probeVolumeImage.read(uint2(int2(_3832 + 5, _3820)), 0);
            float _3908 = 1.09254801273345947265625 * _3251.x;
            float3 _3938 = precise::max(((((((((_3837.xyz * 0.2820949852466583251953125) + (float3(_3837.w, _3844.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_3844.zw, _3851.x) * (0.48860299587249755859375 * _3251.z))) + (_3851.yzw * (0.48860299587249755859375 * _3251.x))) + (_3858.xyz * (_3908 * _3251.y))) + (float3(_3858.w, _3865.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_3865.zw, _3872.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_3872.yzw * (_3908 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_3832 + 6, _3820)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _3943 = (_3436 * _3398) + _3426;
            int _3939;
            if (draw.probeGrid.z > 0.5)
            {
                _3939 = ((_3398 * _3402) - 1) - _3943;
            }
            else
            {
                _3939 = _3943;
            }
            int _3951 = _3422 * 7;
            float4 _3956 = probeVolumeImage.read(uint2(int2(_3951, _3939)), 0);
            float4 _3963 = probeVolumeImage.read(uint2(int2(_3951 + 1, _3939)), 0);
            float4 _3970 = probeVolumeImage.read(uint2(int2(_3951 + 2, _3939)), 0);
            float4 _3977 = probeVolumeImage.read(uint2(int2(_3951 + 3, _3939)), 0);
            float4 _3984 = probeVolumeImage.read(uint2(int2(_3951 + 4, _3939)), 0);
            float4 _3991 = probeVolumeImage.read(uint2(int2(_3951 + 5, _3939)), 0);
            float _4027 = 1.09254801273345947265625 * _3251.x;
            float3 _4057 = precise::max(((((((((_3956.xyz * 0.2820949852466583251953125) + (float3(_3956.w, _3963.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_3963.zw, _3970.x) * (0.48860299587249755859375 * _3251.z))) + (_3970.yzw * (0.48860299587249755859375 * _3251.x))) + (_3977.xyz * (_4027 * _3251.y))) + (float3(_3977.w, _3984.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_3984.zw, _3991.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_3991.yzw * (_4027 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_3951 + 6, _3939)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _4062 = (_3436 * _3398) + _3426;
            int _4058;
            if (draw.probeGrid.z > 0.5)
            {
                _4058 = ((_3398 * _3402) - 1) - _4062;
            }
            else
            {
                _4058 = _4062;
            }
            int _4070 = _3432 * 7;
            float4 _4075 = probeVolumeImage.read(uint2(int2(_4070, _4058)), 0);
            float4 _4082 = probeVolumeImage.read(uint2(int2(_4070 + 1, _4058)), 0);
            float4 _4089 = probeVolumeImage.read(uint2(int2(_4070 + 2, _4058)), 0);
            float4 _4096 = probeVolumeImage.read(uint2(int2(_4070 + 3, _4058)), 0);
            float4 _4103 = probeVolumeImage.read(uint2(int2(_4070 + 4, _4058)), 0);
            float4 _4110 = probeVolumeImage.read(uint2(int2(_4070 + 5, _4058)), 0);
            float _4146 = 1.09254801273345947265625 * _3251.x;
            float3 _4176 = precise::max(((((((((_4075.xyz * 0.2820949852466583251953125) + (float3(_4075.w, _4082.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_4082.zw, _4089.x) * (0.48860299587249755859375 * _3251.z))) + (_4089.yzw * (0.48860299587249755859375 * _3251.x))) + (_4096.xyz * (_4146 * _3251.y))) + (float3(_4096.w, _4103.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_4103.zw, _4110.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_4110.yzw * (_4146 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_4070 + 6, _4058)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _4181 = (_3436 * _3398) + _3434;
            int _4177;
            if (draw.probeGrid.z > 0.5)
            {
                _4177 = ((_3398 * _3402) - 1) - _4181;
            }
            else
            {
                _4177 = _4181;
            }
            int _4189 = _3422 * 7;
            float4 _4194 = probeVolumeImage.read(uint2(int2(_4189, _4177)), 0);
            float4 _4201 = probeVolumeImage.read(uint2(int2(_4189 + 1, _4177)), 0);
            float4 _4208 = probeVolumeImage.read(uint2(int2(_4189 + 2, _4177)), 0);
            float4 _4215 = probeVolumeImage.read(uint2(int2(_4189 + 3, _4177)), 0);
            float4 _4222 = probeVolumeImage.read(uint2(int2(_4189 + 4, _4177)), 0);
            float4 _4229 = probeVolumeImage.read(uint2(int2(_4189 + 5, _4177)), 0);
            float _4265 = 1.09254801273345947265625 * _3251.x;
            float3 _4295 = precise::max(((((((((_4194.xyz * 0.2820949852466583251953125) + (float3(_4194.w, _4201.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_4201.zw, _4208.x) * (0.48860299587249755859375 * _3251.z))) + (_4208.yzw * (0.48860299587249755859375 * _3251.x))) + (_4215.xyz * (_4265 * _3251.y))) + (float3(_4215.w, _4222.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_4222.zw, _4229.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_4229.yzw * (_4265 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_4189 + 6, _4177)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            int _4300 = (_3436 * _3398) + _3434;
            int _4296;
            if (draw.probeGrid.z > 0.5)
            {
                _4296 = ((_3398 * _3402) - 1) - _4300;
            }
            else
            {
                _4296 = _4300;
            }
            int _4308 = _3432 * 7;
            float4 _4313 = probeVolumeImage.read(uint2(int2(_4308, _4296)), 0);
            float4 _4320 = probeVolumeImage.read(uint2(int2(_4308 + 1, _4296)), 0);
            float4 _4327 = probeVolumeImage.read(uint2(int2(_4308 + 2, _4296)), 0);
            float4 _4334 = probeVolumeImage.read(uint2(int2(_4308 + 3, _4296)), 0);
            float4 _4341 = probeVolumeImage.read(uint2(int2(_4308 + 4, _4296)), 0);
            float4 _4348 = probeVolumeImage.read(uint2(int2(_4308 + 5, _4296)), 0);
            float _4384 = 1.09254801273345947265625 * _3251.x;
            float3 _4414 = precise::max(((((((((_4313.xyz * 0.2820949852466583251953125) + (float3(_4313.w, _4320.xy) * (0.48860299587249755859375 * _3251.y))) + (float3(_4320.zw, _4327.x) * (0.48860299587249755859375 * _3251.z))) + (_4327.yzw * (0.48860299587249755859375 * _3251.x))) + (_4334.xyz * (_4384 * _3251.y))) + (float3(_4334.w, _4341.xy) * ((1.09254801273345947265625 * _3251.y) * _3251.z))) + (float3(_4341.zw, _4348.x) * (0.3153919875621795654296875 * (((3.0 * _3251.z) * _3251.z) - 1.0)))) + (_4348.yzw * (_4384 * _3251.z))) + (probeVolumeImage.read(uint2(int2(_4308 + 6, _4296)), 0).xyz * (0.546274006366729736328125 * ((_3251.x * _3251.x) - (_3251.y * _3251.y)))), float3(0.0));
            float3 _3451 = float3(_3441.x);
            float3 _3457 = float3(_3441.y);
            _3250 = mix(mix(mix(_3581, _3700, _3451), mix(_3819, _3938, _3451), _3457), mix(mix(_4057, _4176, _3451), mix(_4295, _4414, _3451), _3457), float3(_3441.z));
            break;
        }
        float3 _4418 = _3251 * _3251;
        float3 _4415;
        if (_3251.x >= 0.0)
        {
            _4415 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4415 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4425 = _4415;
        if (_3251.y >= 0.0)
        {
            _4415 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4415 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4433 = _4415;
        if (_3251.z >= 0.0)
        {
            _4415 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4415 = draw.diffuseProbe.data[5].xyz;
        }
        _3250 = draw.environment.data[0].xyz + (((_4425 * _4418.x) + (_4433 * _4418.y)) + (_4415 * _4418.z));
        break;
    } while(false);
    float3 _1354 = mix(float3(1.0), albedo, float3(metallic));
    float3 specTotal;
    if (draw.environment.data[21].z > 0.0)
    {
        float3 _4445;
        if (dot(_327, _327) > 0.0)
        {
            _4445 = fast::normalize(reflect(-_327, N));
        }
        else
        {
            _4445 = N;
        }
        float3 _4446;
        if (abs(_4445.y) < 0.89999997615814208984375)
        {
            _4446 = float3(0.0, 1.0, 0.0);
        }
        else
        {
            _4446 = float3(1.0, 0.0, 0.0);
        }
        float3 _4471 = fast::normalize(cross(_4446, _4445));
        float3 _4473 = cross(_4445, _4471);
        float _4474 = rough * rough;
        float _4475 = _4474 * 5.0;
        float _4555 = acos(fast::clamp(_4445.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        int _4448 = 0;
        float3 _4447 = float3(0.0);
        float3 _4449;
        float _4450;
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
            float3 _4507 = fast::normalize(_4445 + (_4449 * _4450));
            float _4569 = acos(fast::clamp(_4507.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            _4448++;
            _4447 += specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4507.z, _4507.x) * 0.15915493667125701904296875), mix(_4569, 1.0 - _4569, draw.environment.data[21].w)), level(_4475)).xyz;
            continue;
        }
        float3 _4524 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
        specTotal = (((mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4445.z, _4445.x) * 0.15915493667125701904296875), mix(_4555, 1.0 - _4555, draw.environment.data[21].w)), level(_4475)).xyz, _4447 * 0.25, float3(_4474 * 0.800000011920928955078125)) * (_4524 + ((precise::max(float3(1.0 - rough), _4524) - _4524) * powr(1.0 - fast::clamp(dot(N, _327), 0.0, 1.0), 5.0)))) * (float3(1.0) + (_4524 * ((_4474 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = float3(0.0);
    }
    int _4580 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    float3 direct = float3(0.0);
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
        bool _4591 = draw.environment.data[_4586].w > 0.0;
        if (_4591)
        {
            _4581 = draw.environment.data[_4586].xyz - in.input_worldPosition;
        }
        else
        {
            _4581 = draw.environment.data[_4586].xyz;
        }
        float _4600 = precise::max(length(_4581), 9.9999999747524270787835121154785e-07);
        float3 L = _4581 / float3(_4600);
        if (_4591)
        {
            _4582 = precise::max(1.0 - (_4600 / draw.environment.data[_4586].w), 0.0);
        }
        else
        {
            _4582 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4582 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4585].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4585].xyz * _4582) * _4582;
        if (!shadowed)
        {
            _44 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _44 = false;
        }
        if (_44)
        {
            if (isFoliageCard)
            {
                _48 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _48 = geomN;
            }
            do
            {
                float _4665 = fast::clamp(dot(_48, L), 0.0, 1.0);
                float _4667 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = draw.shadow.w == 5.0;
                }
                if (_4650)
                {
                    int _4685 = int(draw.cascadeShadow.data[13].x);
                    if (_4685 < 2)
                    {
                        _4649 = 1.0;
                        break;
                    }
                    float4x4 _5046 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _5050 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _5054 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4716 = 1.0 - _4665;
                    float3 _4720 = in.input_worldPosition + (_48 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4716)));
                    _4651 = 0;
                    for (;;)
                    {
                        if (!(_4651 < 3))
                        {
                            _4652 = -1;
                            _4653 = 0.0;
                            break;
                        }
                        if (_4651 >= _4685)
                        {
                            _4652 = -1;
                            _4653 = 0.0;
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
                        float4 _4745 = float4(_4720, 1.0) * _4655;
                        float _4747 = _4745.w;
                        float3 _4749 = _4745.xyz / float3(_4747);
                        if (_4747 > 0.0)
                        {
                            _4650 = abs(_4749.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4650 = false;
                        }
                        if (_4650)
                        {
                            _4656 = abs(_4749.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4656 = false;
                        }
                        if (_4656)
                        {
                            _4657 = _4749.z >= 0.0;
                        }
                        else
                        {
                            _4657 = false;
                        }
                        if (_4657)
                        {
                            _4658 = _4749.z <= 1.0;
                        }
                        else
                        {
                            _4658 = false;
                        }
                        if (_4658)
                        {
                            _4652 = _4651;
                            _4653 = precise::max(abs(_4749.x), abs(_4749.y));
                            break;
                        }
                        _4651++;
                        continue;
                    }
                    if (_4652 < 0)
                    {
                        _4649 = 1.0;
                        break;
                    }
                    float _4799 = draw.cascadeShadow.data[14].z / float(_4685);
                    float _4804 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4716));
                    bool _4808 = _4652 == 0;
                    if (_4808)
                    {
                        _4654 = 1.0;
                    }
                    else
                    {
                        if (_4652 == 1)
                        {
                            _4654 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4654 = 3.0;
                        }
                    }
                    float _4818 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4716);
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
                    float4 _4838 = float4(draw.cascadeShadow.data[14].x + (float(_4652) * _4799), draw.cascadeShadow.data[14].y, _4799, draw.cascadeShadow.data[14].w);
                    float _4840 = _4804 * _4654;
                    do
                    {
                        float4 _5068 = float4(in.input_worldPosition + (_48 * (_4818 * _4654)), 1.0) * _4655;
                        float _5070 = _5068.w;
                        float3 _5072 = _5068.xyz / float3(_5070);
                        if (_5070 <= 0.0)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            _5057 = any(abs(_5072.xy) > float2(0.99500000476837158203125));
                        }
                        if (_5057)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            _5057 = _5072.z < 0.0;
                        }
                        if (_5057)
                        {
                            _5057 = true;
                        }
                        else
                        {
                            _5057 = _5072.z > 1.0;
                        }
                        if (_5057)
                        {
                            _5056 = 1.0;
                            break;
                        }
                        uint2 _5218 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _5225 = float2(float(_5218.x), float(_5218.y));
                        float2 _5098 = _4838.zw * _5225;
                        float2 _5103 = ((_5072.xy * float2(0.5, -0.5)) + float2(0.5)) * _5098;
                        int _5058 = 0;
                        float _5060 = 0.0;
                        int _5059 = 0;
                        for (;;)
                        {
                            if (!(_5058 < 8))
                            {
                                break;
                            }
                            float _5228 = float(_5058);
                            float _5234 = (_5228 * 2.3999631404876708984375) + _4667;
                            float2 _5124 = _4838.xy + (fast::clamp(_5103 + ((float2(cos(_5234), sin(_5234)) * sqrt((_5228 + 0.5) * 0.125)) * 5.5), float2(0.5), _5098 - float2(0.5)) / _5225);
                            float _5126 = _5124.y;
                            _5124.y = mix(_5126, 1.0 - _5126, draw.options.z);
                            float _5241 = dot(shadowImage.sample(shadowImageSmplr, _5124, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _5056 = 1.0;
                            break;
                        }
                        float _5158 = _5072.z;
                        float _5163 = fast::clamp(1.14999997615814208984375 + (precise::max(_5158 - (_5060 / float(_5059)), 0.0) * (130.0 / _4654)), 1.14999997615814208984375, 7.5);
                        _5058 = 0;
                        float _5062 = 0.0;
                        for (;;)
                        {
                            if (!(_5058 < 16))
                            {
                                break;
                            }
                            float _5244 = float(_5058);
                            float _5250 = (_5244 * 2.3999631404876708984375) + _4667;
                            float2 _5181 = _4838.xy + (fast::clamp(_5103 + ((float2(cos(_5250), sin(_5250)) * sqrt((_5244 + 0.5) * 0.0625)) * _5163), float2(0.5), _5098 - float2(0.5)) / _5225);
                            float _5183 = _5181.y;
                            _5181.y = mix(_5183, 1.0 - _5183, draw.options.z);
                            if ((_5158 - _4840) > dot(shadowImage.sample(shadowImageSmplr, _5181, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _5060 = 1.0;
                            }
                            else
                            {
                                _5060 = 0.0;
                            }
                            _5058++;
                            _5062 += _5060;
                            continue;
                        }
                        _5056 = 1.0 - (draw.cascadeShadow.data[13].z * (_5062 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4650 = (_4652 + 1) < _4685;
                    }
                    else
                    {
                        _4650 = false;
                    }
                    if (_4650)
                    {
                        float _4859 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4653);
                        if (_4859 > 0.0)
                        {
                            int _4863 = _4652 + 1;
                            bool _4864 = _4863 == 1;
                            if (_4864)
                            {
                                _4659 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4659 = 3.0;
                            }
                            if (_4864)
                            {
                                _4660 = _5050;
                            }
                            else
                            {
                                _4660 = _5054;
                            }
                            float4 _4878 = float4(draw.cascadeShadow.data[14].x + (float(_4863) * _4799), draw.cascadeShadow.data[14].y, _4799, draw.cascadeShadow.data[14].w);
                            float _4880 = _4804 * _4659;
                            do
                            {
                                float4 _5271 = float4(in.input_worldPosition + (_48 * (_4818 * _4659)), 1.0) * _4660;
                                float _5273 = _5271.w;
                                float3 _5275 = _5271.xyz / float3(_5273);
                                if (_5273 <= 0.0)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    _5260 = any(abs(_5275.xy) > float2(0.99500000476837158203125));
                                }
                                if (_5260)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    _5260 = _5275.z < 0.0;
                                }
                                if (_5260)
                                {
                                    _5260 = true;
                                }
                                else
                                {
                                    _5260 = _5275.z > 1.0;
                                }
                                if (_5260)
                                {
                                    _5259 = 1.0;
                                    break;
                                }
                                uint2 _5421 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _5428 = float2(float(_5421.x), float(_5421.y));
                                float2 _5301 = _4878.zw * _5428;
                                float2 _5306 = ((_5275.xy * float2(0.5, -0.5)) + float2(0.5)) * _5301;
                                int _5261 = 0;
                                float _5263 = 0.0;
                                int _5262 = 0;
                                for (;;)
                                {
                                    if (!(_5261 < 8))
                                    {
                                        break;
                                    }
                                    float _5431 = float(_5261);
                                    float _5437 = (_5431 * 2.3999631404876708984375) + _4667;
                                    float2 _5327 = _4878.xy + (fast::clamp(_5306 + ((float2(cos(_5437), sin(_5437)) * sqrt((_5431 + 0.5) * 0.125)) * 5.5), float2(0.5), _5301 - float2(0.5)) / _5428);
                                    float _5329 = _5327.y;
                                    _5327.y = mix(_5329, 1.0 - _5329, draw.options.z);
                                    float _5444 = dot(shadowImage.sample(shadowImageSmplr, _5327, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _5259 = 1.0;
                                    break;
                                }
                                float _5361 = _5275.z;
                                float _5366 = fast::clamp(1.14999997615814208984375 + (precise::max(_5361 - (_5263 / float(_5262)), 0.0) * (130.0 / _4659)), 1.14999997615814208984375, 7.5);
                                _5261 = 0;
                                float _5265 = 0.0;
                                for (;;)
                                {
                                    if (!(_5261 < 16))
                                    {
                                        break;
                                    }
                                    float _5447 = float(_5261);
                                    float _5453 = (_5447 * 2.3999631404876708984375) + _4667;
                                    float2 _5384 = _4878.xy + (fast::clamp(_5306 + ((float2(cos(_5453), sin(_5453)) * sqrt((_5447 + 0.5) * 0.0625)) * _5366), float2(0.5), _5301 - float2(0.5)) / _5428);
                                    float _5386 = _5384.y;
                                    _5384.y = mix(_5386, 1.0 - _5386, draw.options.z);
                                    if ((_5361 - _4880) > dot(shadowImage.sample(shadowImageSmplr, _5384, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5263 = 1.0;
                                    }
                                    else
                                    {
                                        _5263 = 0.0;
                                    }
                                    _5261++;
                                    _5265 += _5263;
                                    continue;
                                }
                                _5259 = 1.0 - (draw.cascadeShadow.data[13].z * (_5265 * 0.0625));
                                break;
                            } while(false);
                            _4649 = mix(_5056, _5259, _4859);
                            break;
                        }
                    }
                    _4649 = _5056;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = draw.shadow.w == 3.0;
                }
                if (!_4650)
                {
                    _4649 = 1.0;
                    break;
                }
                float _4902 = 1.0 - _4665;
                float _4911 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4902));
                float4 _4915 = draw.shadowView * float4(in.input_worldPosition + (_48 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4902))), 1.0);
                float _4917 = _4915.w;
                float3 _4919 = _4915.xyz / float3(_4917);
                if (_4917 <= 0.0)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = any(abs(_4919.xy) > float2(0.99500000476837158203125));
                }
                if (_4650)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = _4919.z < 0.0;
                }
                if (_4650)
                {
                    _4650 = true;
                }
                else
                {
                    _4650 = _4919.z > 1.0;
                }
                if (_4650)
                {
                    _4649 = 1.0;
                    break;
                }
                float2 _5466 = (_4919.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5461 = float2(_5466.x, 1.0 - _5466.y);
                }
                else
                {
                    _5461 = _5466;
                }
                uint2 _5485 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4947 = float2(1.0) / float2(float(_5485.x), float(_5485.y));
                _4651 = 0;
                _4653 = 0.0;
                _4652 = 0;
                for (;;)
                {
                    if (!(_4651 < 8))
                    {
                        break;
                    }
                    float _5495 = float(_4651);
                    float _5501 = (_5495 * 2.3999631404876708984375) + _4667;
                    float _5508 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5461 + (((float2(cos(_5501), sin(_5501)) * sqrt((_5495 + 0.5) * 0.125)) * 6.5) * _4947), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _4649 = 1.0;
                    break;
                }
                float _4986 = _4919.z;
                float _4995 = fast::clamp(1.25 + (precise::max(_4986 - (_4653 / float(_4652)), 0.0) * 140.0), 1.25, 8.5);
                _4651 = 0;
                _4654 = 0.0;
                for (;;)
                {
                    if (!(_4651 < 16))
                    {
                        break;
                    }
                    float _5511 = float(_4651);
                    float _5517 = (_5511 * 2.3999631404876708984375) + _4667;
                    if ((_4986 - _4911) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5461 + (((float2(cos(_5517), sin(_5517)) * sqrt((_5511 + 0.5) * 0.0625)) * _4995) * _4947), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4653 = 1.0;
                    }
                    else
                    {
                        _4653 = 0.0;
                    }
                    _4651++;
                    _4654 += _4653;
                    continue;
                }
                _4649 = 1.0 - (draw.shadow.y * (_4654 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _49 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _49 = false;
            }
            if (_49)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _5525 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5525 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _5525, gradient2d(_2994, _2998)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2639 = ndlSun;
            float _2641 = microShadow;
            microShadow = _4649;
            ndlSun = _2641;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_2639 * _4649) * _2641, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2658 = precise::max(dot(N, L), 0.0);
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
            nScale = (_2658 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * mix(1.0, ambientOcclusion, 0.449999988079071044921875));
        specTotal += (((((rad * _1354) * ((powr(precise::max(dot(N, fast::normalize(L + _327)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2658));
        continue;
    }
    float3 diffuseBase = albedo * (1.0 - metallic);
    float3 _5549 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5553 = length(_5549);
    float _5561 = (draw.environment.data[1].w * _5553) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5564 = _5549 / float3(precise::max(_5553, 9.9999999747524270787835121154785e-07));
    _5599 = false;
    float3 _5600;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5599 = true;
            _5600 = draw.environment.data[1].xyz;
            break;
        }
        int _5601 = 0;
        float3 _5602;
        for (;;)
        {
            bool _5619_ladder_break = false;
            do
            {
                if (!(_5601 < int(draw.environment.data[0].w)))
                {
                    _5619_ladder_break = true;
                    break;
                }
                int _5630 = 2 * _5601;
                int _5631 = 4 + _5630;
                if (draw.environment.data[_5631].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5602 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5602 = draw.environment.data[_5631].xyz;
                }
                float _5654 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5599 = true;
                _5600 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5630].xyz * draw.environment.data[3].y) * ((1.0 - _5654) / powr(precise::max((1.0 + _5654) - ((2.0 * draw.environment.data[3].z) * dot(_5564, fast::normalize(_5602))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _5600 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5590 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(diffuseBase * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), diffuseBase, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3250 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3250 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5600, float3(1.0 - exp((-_5561) * _5561))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5590) * _5590))) * alpha, alpha);
    return out;
}

