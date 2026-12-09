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
    bool _5607 = false;
    stylizedLitFragment_out out = {};
    float3 _2935 = float3(in.input_texcoord, 1.0);
    float _2939 = dot(draw.uvU.xyz, _2935);
    float _2943 = dot(draw.uvV.xyz, _2935);
    float2 _2932;
    if (draw.options.y > 0.0)
    {
        _2932 = float2(_2939, 1.0 - _2943);
    }
    else
    {
        _2932 = float2(_2939, _2943);
    }
    float3 _2957 = dfdx(in.input_worldPosition);
    float3 _2964 = dfdy(in.input_worldPosition);
    float3 _2961 = -_2964;
    float2 _2967 = dfdx(_2932);
    float2 _2974 = dfdy(_2932);
    float2 _2971 = -_2974;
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
        geomN = fast::normalize(cross(_2957, _2961));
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
        float3 _380 = cross(_2961, geomN);
        float3 _382 = cross(geomN, _2957);
        float3 T_1 = (_380 * _2967.x) + (_382 * _2971.x);
        float3 B_1 = (_380 * _2967.y) + (_382 * _2971.y);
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
                float2 _2992;
                if (draw.mapFlags.y < 0.0)
                {
                    _2992 = float2(_2932.x, 1.0 - _2932.y);
                }
                else
                {
                    _2992 = _2932;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2992, gradient2d(_2967, _2971)).w;
                i = 0;
                curLayer = 0.0;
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
                    if (draw.mapFlags.y < 0.0)
                    {
                        _3004 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _3004 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _3004, gradient2d(_2967, _2971)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _3016;
                if (draw.mapFlags.y < 0.0)
                {
                    _3016 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _3016 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _3016, gradient2d(_2967, _2971)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2932;
            }
            float2 _3028;
            if (draw.mapFlags.y < 0.0)
            {
                _3028 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _3028 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _3028, gradient2d(_2967, _2971));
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
            curUV = _2932;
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
        curUV = _2932;
        mapDepth = 1.0;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2967, _2971));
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
        float4 _5718 = _594;
        _5718.x = _599.x;
        _5718.y = _599.y;
        _5718.z = _599.z;
        texel = _5718;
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
        float2 _3042 = floor(_659);
        float2 _3043 = fract(_659);
        float2 _3048 = (_3043 * _3043) * (float2(3.0) - (_3043 * 2.0));
        float2 _3064 = fract(_3042 * float2(123.339996337890625, 456.209991455078125));
        float2 _3069 = _3064 + float2(dot(_3064, _3064 + float2(45.31999969482421875)));
        float2 _3077 = fract((_3042 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3082 = _3077 + float2(dot(_3077, _3077 + float2(45.31999969482421875)));
        float2 _3090 = fract((_3042 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3095 = _3090 + float2(dot(_3090, _3090 + float2(45.31999969482421875)));
        float2 _3103 = fract((_3042 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3108 = _3103 + float2(dot(_3103, _3103 + float2(45.31999969482421875)));
        float _3056 = _3048.x;
        float2 _715 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _3115 = floor(_715);
        float2 _3116 = fract(_715);
        float2 _3121 = (_3116 * _3116) * (float2(3.0) - (_3116 * 2.0));
        float2 _3137 = fract(_3115 * float2(123.339996337890625, 456.209991455078125));
        float2 _3142 = _3137 + float2(dot(_3137, _3137 + float2(45.31999969482421875)));
        float2 _3150 = fract((_3115 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3155 = _3150 + float2(dot(_3150, _3150 + float2(45.31999969482421875)));
        float2 _3163 = fract((_3115 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3168 = _3163 + float2(dot(_3163, _3163 + float2(45.31999969482421875)));
        float2 _3176 = fract((_3115 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _3181 = _3176 + float2(dot(_3176, _3176 + float2(45.31999969482421875)));
        float _3129 = _3121.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_3069.x * _3069.y), fract(_3082.x * _3082.y), _3056), mix(fract(_3095.x * _3095.y), fract(_3108.x * _3108.y), _3056), _3048.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_3142.x * _3142.y), fract(_3155.x * _3155.y), _3129), mix(fract(_3168.x * _3168.y), fract(_3181.x * _3181.y), _3129), _3121.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
        float2 _3186;
        if (draw.mapFlags.x < 0.0)
        {
            _3186 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3186 = curUV;
        }
        float4 _sampled_1 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3186, gradient2d(_2967, _2971));
        rough = fast::clamp(rough * _sampled_1.y, 0.07999999821186065673828125, 1.0);
        metallic = fast::clamp(metallic * _sampled_1.z, 0.0, 1.0);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        float2 _3198;
        if (draw.mapFlags.z < 0.0)
        {
            _3198 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3198 = curUV;
        }
        ambientOcclusion = mapDepth * mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3198, gradient2d(_2967, _2971)).x, fast::clamp(draw.emission.w, 0.0, 1.0));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    float3 mappedEmission;
    if (abs(draw.mapFlags.w) > 0.5)
    {
        float2 _3210;
        if (draw.mapFlags.w < 0.0)
        {
            _3210 = float2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3210 = curUV;
        }
        mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3210, gradient2d(_2967, _2971)).xyz;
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
    float3 _5691 = in.input_worldPosition;
    float3 _5692 = in.input_worldNormal;
    float2 _5693 = in.input_texcoord;
    float2 _5695 = in.input_texcoord1;
    float2 _5696 = in.input_texcoord2;
    float2 _5697 = in.input_texcoord3;
    float3 _3223;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3310 = abs(draw.lightmap.x) - 1.0;
            float2 _3312;
            do
            {
                if (_3310 > 2.5)
                {
                    _3312 = _5697;
                    break;
                }
                if (_3310 > 1.5)
                {
                    _3312 = _5696;
                    break;
                }
                if (_3310 > 0.5)
                {
                    _3312 = _5695;
                    break;
                }
                _3312 = _5693;
                break;
            } while(false);
            float2 _3296 = (_3312 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3335;
            if (draw.lightmap.x < 0.0)
            {
                _3335 = float2(_3296.x, 1.0 - _3296.y);
            }
            else
            {
                _3335 = _3296;
            }
            _3223 = lightmapImage.sample(lightmapImageSmplr, _3335).xyz * draw.lightmap.y;
            break;
        }
        float3 _3224;
        if (dot(_5692, _5692) > 0.0)
        {
            _3224 = fast::normalize(_5692);
        }
        else
        {
            _3224 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3371 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3375 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3384 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3386 = _3371 - 1;
            int _3388 = _3375 - 1;
            float3 _3391 = fast::clamp((_5691 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3384), float(_3386), float(_3388));
            int _3395 = clamp(int(floor(_3391.x)), 0, _3384);
            int _3399 = clamp(int(floor(_3391.y)), 0, _3386);
            int _3403 = clamp(int(floor(_3391.z)), 0, _3388);
            int _3405 = min((_3395 + 1), _3384);
            int _3407 = min((_3399 + 1), _3386);
            int _3409 = min((_3403 + 1), _3388);
            float3 _3414 = _3391 - float3(float(_3395), float(_3399), float(_3403));
            int _3440 = (_3403 * _3371) + _3399;
            int _3436;
            if (draw.probeGrid.z > 0.5)
            {
                _3436 = ((_3371 * _3375) - 1) - _3440;
            }
            else
            {
                _3436 = _3440;
            }
            int _3448 = _3395 * 7;
            float4 _3453 = probeVolumeImage.read(uint2(int2(_3448, _3436)), 0);
            float4 _3460 = probeVolumeImage.read(uint2(int2(_3448 + 1, _3436)), 0);
            float4 _3467 = probeVolumeImage.read(uint2(int2(_3448 + 2, _3436)), 0);
            float4 _3474 = probeVolumeImage.read(uint2(int2(_3448 + 3, _3436)), 0);
            float4 _3481 = probeVolumeImage.read(uint2(int2(_3448 + 4, _3436)), 0);
            float4 _3488 = probeVolumeImage.read(uint2(int2(_3448 + 5, _3436)), 0);
            float _3524 = 1.09254801273345947265625 * _3224.x;
            float3 _3554 = precise::max(((((((((_3453.xyz * 0.2820949852466583251953125) + (float3(_3453.w, _3460.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_3460.zw, _3467.x) * (0.48860299587249755859375 * _3224.z))) + (_3467.yzw * (0.48860299587249755859375 * _3224.x))) + (_3474.xyz * (_3524 * _3224.y))) + (float3(_3474.w, _3481.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_3481.zw, _3488.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_3488.yzw * (_3524 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_3448 + 6, _3436)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _3559 = (_3403 * _3371) + _3399;
            int _3555;
            if (draw.probeGrid.z > 0.5)
            {
                _3555 = ((_3371 * _3375) - 1) - _3559;
            }
            else
            {
                _3555 = _3559;
            }
            int _3567 = _3405 * 7;
            float4 _3572 = probeVolumeImage.read(uint2(int2(_3567, _3555)), 0);
            float4 _3579 = probeVolumeImage.read(uint2(int2(_3567 + 1, _3555)), 0);
            float4 _3586 = probeVolumeImage.read(uint2(int2(_3567 + 2, _3555)), 0);
            float4 _3593 = probeVolumeImage.read(uint2(int2(_3567 + 3, _3555)), 0);
            float4 _3600 = probeVolumeImage.read(uint2(int2(_3567 + 4, _3555)), 0);
            float4 _3607 = probeVolumeImage.read(uint2(int2(_3567 + 5, _3555)), 0);
            float _3643 = 1.09254801273345947265625 * _3224.x;
            float3 _3673 = precise::max(((((((((_3572.xyz * 0.2820949852466583251953125) + (float3(_3572.w, _3579.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_3579.zw, _3586.x) * (0.48860299587249755859375 * _3224.z))) + (_3586.yzw * (0.48860299587249755859375 * _3224.x))) + (_3593.xyz * (_3643 * _3224.y))) + (float3(_3593.w, _3600.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_3600.zw, _3607.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_3607.yzw * (_3643 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_3567 + 6, _3555)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _3678 = (_3403 * _3371) + _3407;
            int _3674;
            if (draw.probeGrid.z > 0.5)
            {
                _3674 = ((_3371 * _3375) - 1) - _3678;
            }
            else
            {
                _3674 = _3678;
            }
            int _3686 = _3395 * 7;
            float4 _3691 = probeVolumeImage.read(uint2(int2(_3686, _3674)), 0);
            float4 _3698 = probeVolumeImage.read(uint2(int2(_3686 + 1, _3674)), 0);
            float4 _3705 = probeVolumeImage.read(uint2(int2(_3686 + 2, _3674)), 0);
            float4 _3712 = probeVolumeImage.read(uint2(int2(_3686 + 3, _3674)), 0);
            float4 _3719 = probeVolumeImage.read(uint2(int2(_3686 + 4, _3674)), 0);
            float4 _3726 = probeVolumeImage.read(uint2(int2(_3686 + 5, _3674)), 0);
            float _3762 = 1.09254801273345947265625 * _3224.x;
            float3 _3792 = precise::max(((((((((_3691.xyz * 0.2820949852466583251953125) + (float3(_3691.w, _3698.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_3698.zw, _3705.x) * (0.48860299587249755859375 * _3224.z))) + (_3705.yzw * (0.48860299587249755859375 * _3224.x))) + (_3712.xyz * (_3762 * _3224.y))) + (float3(_3712.w, _3719.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_3719.zw, _3726.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_3726.yzw * (_3762 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_3686 + 6, _3674)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _3797 = (_3403 * _3371) + _3407;
            int _3793;
            if (draw.probeGrid.z > 0.5)
            {
                _3793 = ((_3371 * _3375) - 1) - _3797;
            }
            else
            {
                _3793 = _3797;
            }
            int _3805 = _3405 * 7;
            float4 _3810 = probeVolumeImage.read(uint2(int2(_3805, _3793)), 0);
            float4 _3817 = probeVolumeImage.read(uint2(int2(_3805 + 1, _3793)), 0);
            float4 _3824 = probeVolumeImage.read(uint2(int2(_3805 + 2, _3793)), 0);
            float4 _3831 = probeVolumeImage.read(uint2(int2(_3805 + 3, _3793)), 0);
            float4 _3838 = probeVolumeImage.read(uint2(int2(_3805 + 4, _3793)), 0);
            float4 _3845 = probeVolumeImage.read(uint2(int2(_3805 + 5, _3793)), 0);
            float _3881 = 1.09254801273345947265625 * _3224.x;
            float3 _3911 = precise::max(((((((((_3810.xyz * 0.2820949852466583251953125) + (float3(_3810.w, _3817.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_3817.zw, _3824.x) * (0.48860299587249755859375 * _3224.z))) + (_3824.yzw * (0.48860299587249755859375 * _3224.x))) + (_3831.xyz * (_3881 * _3224.y))) + (float3(_3831.w, _3838.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_3838.zw, _3845.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_3845.yzw * (_3881 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_3805 + 6, _3793)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _3916 = (_3409 * _3371) + _3399;
            int _3912;
            if (draw.probeGrid.z > 0.5)
            {
                _3912 = ((_3371 * _3375) - 1) - _3916;
            }
            else
            {
                _3912 = _3916;
            }
            int _3924 = _3395 * 7;
            float4 _3929 = probeVolumeImage.read(uint2(int2(_3924, _3912)), 0);
            float4 _3936 = probeVolumeImage.read(uint2(int2(_3924 + 1, _3912)), 0);
            float4 _3943 = probeVolumeImage.read(uint2(int2(_3924 + 2, _3912)), 0);
            float4 _3950 = probeVolumeImage.read(uint2(int2(_3924 + 3, _3912)), 0);
            float4 _3957 = probeVolumeImage.read(uint2(int2(_3924 + 4, _3912)), 0);
            float4 _3964 = probeVolumeImage.read(uint2(int2(_3924 + 5, _3912)), 0);
            float _4000 = 1.09254801273345947265625 * _3224.x;
            float3 _4030 = precise::max(((((((((_3929.xyz * 0.2820949852466583251953125) + (float3(_3929.w, _3936.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_3936.zw, _3943.x) * (0.48860299587249755859375 * _3224.z))) + (_3943.yzw * (0.48860299587249755859375 * _3224.x))) + (_3950.xyz * (_4000 * _3224.y))) + (float3(_3950.w, _3957.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_3957.zw, _3964.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_3964.yzw * (_4000 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_3924 + 6, _3912)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _4035 = (_3409 * _3371) + _3399;
            int _4031;
            if (draw.probeGrid.z > 0.5)
            {
                _4031 = ((_3371 * _3375) - 1) - _4035;
            }
            else
            {
                _4031 = _4035;
            }
            int _4043 = _3405 * 7;
            float4 _4048 = probeVolumeImage.read(uint2(int2(_4043, _4031)), 0);
            float4 _4055 = probeVolumeImage.read(uint2(int2(_4043 + 1, _4031)), 0);
            float4 _4062 = probeVolumeImage.read(uint2(int2(_4043 + 2, _4031)), 0);
            float4 _4069 = probeVolumeImage.read(uint2(int2(_4043 + 3, _4031)), 0);
            float4 _4076 = probeVolumeImage.read(uint2(int2(_4043 + 4, _4031)), 0);
            float4 _4083 = probeVolumeImage.read(uint2(int2(_4043 + 5, _4031)), 0);
            float _4119 = 1.09254801273345947265625 * _3224.x;
            float3 _4149 = precise::max(((((((((_4048.xyz * 0.2820949852466583251953125) + (float3(_4048.w, _4055.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_4055.zw, _4062.x) * (0.48860299587249755859375 * _3224.z))) + (_4062.yzw * (0.48860299587249755859375 * _3224.x))) + (_4069.xyz * (_4119 * _3224.y))) + (float3(_4069.w, _4076.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_4076.zw, _4083.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_4083.yzw * (_4119 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_4043 + 6, _4031)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _4154 = (_3409 * _3371) + _3407;
            int _4150;
            if (draw.probeGrid.z > 0.5)
            {
                _4150 = ((_3371 * _3375) - 1) - _4154;
            }
            else
            {
                _4150 = _4154;
            }
            int _4162 = _3395 * 7;
            float4 _4167 = probeVolumeImage.read(uint2(int2(_4162, _4150)), 0);
            float4 _4174 = probeVolumeImage.read(uint2(int2(_4162 + 1, _4150)), 0);
            float4 _4181 = probeVolumeImage.read(uint2(int2(_4162 + 2, _4150)), 0);
            float4 _4188 = probeVolumeImage.read(uint2(int2(_4162 + 3, _4150)), 0);
            float4 _4195 = probeVolumeImage.read(uint2(int2(_4162 + 4, _4150)), 0);
            float4 _4202 = probeVolumeImage.read(uint2(int2(_4162 + 5, _4150)), 0);
            float _4238 = 1.09254801273345947265625 * _3224.x;
            float3 _4268 = precise::max(((((((((_4167.xyz * 0.2820949852466583251953125) + (float3(_4167.w, _4174.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_4174.zw, _4181.x) * (0.48860299587249755859375 * _3224.z))) + (_4181.yzw * (0.48860299587249755859375 * _3224.x))) + (_4188.xyz * (_4238 * _3224.y))) + (float3(_4188.w, _4195.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_4195.zw, _4202.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_4202.yzw * (_4238 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_4162 + 6, _4150)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            int _4273 = (_3409 * _3371) + _3407;
            int _4269;
            if (draw.probeGrid.z > 0.5)
            {
                _4269 = ((_3371 * _3375) - 1) - _4273;
            }
            else
            {
                _4269 = _4273;
            }
            int _4281 = _3405 * 7;
            float4 _4286 = probeVolumeImage.read(uint2(int2(_4281, _4269)), 0);
            float4 _4293 = probeVolumeImage.read(uint2(int2(_4281 + 1, _4269)), 0);
            float4 _4300 = probeVolumeImage.read(uint2(int2(_4281 + 2, _4269)), 0);
            float4 _4307 = probeVolumeImage.read(uint2(int2(_4281 + 3, _4269)), 0);
            float4 _4314 = probeVolumeImage.read(uint2(int2(_4281 + 4, _4269)), 0);
            float4 _4321 = probeVolumeImage.read(uint2(int2(_4281 + 5, _4269)), 0);
            float _4357 = 1.09254801273345947265625 * _3224.x;
            float3 _4387 = precise::max(((((((((_4286.xyz * 0.2820949852466583251953125) + (float3(_4286.w, _4293.xy) * (0.48860299587249755859375 * _3224.y))) + (float3(_4293.zw, _4300.x) * (0.48860299587249755859375 * _3224.z))) + (_4300.yzw * (0.48860299587249755859375 * _3224.x))) + (_4307.xyz * (_4357 * _3224.y))) + (float3(_4307.w, _4314.xy) * ((1.09254801273345947265625 * _3224.y) * _3224.z))) + (float3(_4314.zw, _4321.x) * (0.3153919875621795654296875 * (((3.0 * _3224.z) * _3224.z) - 1.0)))) + (_4321.yzw * (_4357 * _3224.z))) + (probeVolumeImage.read(uint2(int2(_4281 + 6, _4269)), 0).xyz * (0.546274006366729736328125 * ((_3224.x * _3224.x) - (_3224.y * _3224.y)))), float3(0.0));
            float3 _3424 = float3(_3414.x);
            float3 _3430 = float3(_3414.y);
            _3223 = mix(mix(mix(_3554, _3673, _3424), mix(_3792, _3911, _3424), _3430), mix(mix(_4030, _4149, _3424), mix(_4268, _4387, _3424), _3430), float3(_3414.z));
            break;
        }
        float3 _4391 = _3224 * _3224;
        float3 _4388;
        if (_3224.x >= 0.0)
        {
            _4388 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4388 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4398 = _4388;
        if (_3224.y >= 0.0)
        {
            _4388 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4388 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4406 = _4388;
        if (_3224.z >= 0.0)
        {
            _4388 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4388 = draw.diffuseProbe.data[5].xyz;
        }
        _3223 = draw.environment.data[0].xyz + (((_4398 * _4391.x) + (_4406 * _4391.y)) + (_4388 * _4391.z));
        break;
    } while(false);
    float3 _1354 = mix(float3(1.0), albedo, float3(metallic));
    float3 specTotal;
    if (draw.environment.data[21].z > 0.0)
    {
        float3 _4418;
        if (dot(_327, _327) > 0.0)
        {
            _4418 = fast::normalize(reflect(-_327, N));
        }
        else
        {
            _4418 = N;
        }
        float3 _4419;
        if (abs(_4418.y) < 0.89999997615814208984375)
        {
            _4419 = float3(0.0, 1.0, 0.0);
        }
        else
        {
            _4419 = float3(1.0, 0.0, 0.0);
        }
        float3 _4440 = fast::normalize(cross(_4419, _4418));
        float _4443 = rough * rough;
        float _4444 = _4443 * 5.0;
        float _4521 = acos(fast::clamp(_4418.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        float3 _4451 = _4440 * _4443;
        float3 _4454 = fast::normalize(_4418 + _4451);
        float _4535 = acos(fast::clamp(_4454.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        float3 _4462 = fast::normalize(_4418 - _4451);
        float _4549 = acos(fast::clamp(_4462.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        float3 _4469 = cross(_4418, _4440) * _4443;
        float3 _4472 = fast::normalize(_4418 + _4469);
        float _4563 = acos(fast::clamp(_4472.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        float3 _4481 = fast::normalize(_4418 - _4469);
        float _4577 = acos(fast::clamp(_4481.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        float3 _4491 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
        float3 _4508 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4418.z, _4418.x) * 0.15915493667125701904296875), mix(_4521, 1.0 - _4521, draw.environment.data[21].w)), level(_4444)).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4454.z, _4454.x) * 0.15915493667125701904296875), mix(_4535, 1.0 - _4535, draw.environment.data[21].w)), level(_4444)).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4462.z, _4462.x) * 0.15915493667125701904296875), mix(_4549, 1.0 - _4549, draw.environment.data[21].w)), level(_4444)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4472.z, _4472.x) * 0.15915493667125701904296875), mix(_4563, 1.0 - _4563, draw.environment.data[21].w)), level(_4444)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_4481.z, _4481.x) * 0.15915493667125701904296875), mix(_4577, 1.0 - _4577, draw.environment.data[21].w)), level(_4444)).xyz) * 0.25, float3(_4443 * 0.800000011920928955078125)) * (_4491 + ((precise::max(float3(1.0 - rough), _4491) - _4491) * powr(1.0 - fast::clamp(dot(N, _327), 0.0, 1.0), 5.0)));
        specTotal = ((_4508 * (float3(1.0) + (_4491 * ((_4443 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = float3(0.0);
    }
    int _4588 = int(draw.environment.data[0].w);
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
        bool _4599 = draw.environment.data[_4594].w > 0.0;
        if (_4599)
        {
            _4589 = draw.environment.data[_4594].xyz - in.input_worldPosition;
        }
        else
        {
            _4589 = draw.environment.data[_4594].xyz;
        }
        float _4608 = precise::max(length(_4589), 9.9999999747524270787835121154785e-07);
        float3 L = _4589 / float3(_4608);
        if (_4599)
        {
            _4590 = precise::max(1.0 - (_4608 / draw.environment.data[_4594].w), 0.0);
        }
        else
        {
            _4590 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4590 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4593].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4593].xyz * _4590) * _4590;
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
                float _4673 = fast::clamp(dot(_48, L), 0.0, 1.0);
                float _4675 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = draw.shadow.w == 5.0;
                }
                if (_4658)
                {
                    int _4693 = int(draw.cascadeShadow.data[13].x);
                    if (_4693 < 2)
                    {
                        _4657 = 1.0;
                        break;
                    }
                    float4x4 _5054 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _5058 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _5062 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4724 = 1.0 - _4673;
                    float3 _4728 = in.input_worldPosition + (_48 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4724)));
                    _4659 = 0;
                    for (;;)
                    {
                        if (!(_4659 < 3))
                        {
                            _4660 = -1;
                            _4661 = 0.0;
                            break;
                        }
                        if (_4659 >= _4693)
                        {
                            _4660 = -1;
                            _4661 = 0.0;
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
                        float4 _4753 = float4(_4728, 1.0) * _4663;
                        float _4755 = _4753.w;
                        float3 _4757 = _4753.xyz / float3(_4755);
                        if (_4755 > 0.0)
                        {
                            _4658 = abs(_4757.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4658 = false;
                        }
                        if (_4658)
                        {
                            _4664 = abs(_4757.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4664 = false;
                        }
                        if (_4664)
                        {
                            _4665 = _4757.z >= 0.0;
                        }
                        else
                        {
                            _4665 = false;
                        }
                        if (_4665)
                        {
                            _4666 = _4757.z <= 1.0;
                        }
                        else
                        {
                            _4666 = false;
                        }
                        if (_4666)
                        {
                            _4660 = _4659;
                            _4661 = precise::max(abs(_4757.x), abs(_4757.y));
                            break;
                        }
                        _4659++;
                        continue;
                    }
                    if (_4660 < 0)
                    {
                        _4657 = 1.0;
                        break;
                    }
                    float _4807 = draw.cascadeShadow.data[14].z / float(_4693);
                    float _4812 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4724));
                    bool _4816 = _4660 == 0;
                    if (_4816)
                    {
                        _4662 = 1.0;
                    }
                    else
                    {
                        if (_4660 == 1)
                        {
                            _4662 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4662 = 3.0;
                        }
                    }
                    float _4826 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4724);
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
                    float4 _4846 = float4(draw.cascadeShadow.data[14].x + (float(_4660) * _4807), draw.cascadeShadow.data[14].y, _4807, draw.cascadeShadow.data[14].w);
                    float _4848 = _4812 * _4662;
                    do
                    {
                        float4 _5076 = float4(in.input_worldPosition + (_48 * (_4826 * _4662)), 1.0) * _4663;
                        float _5078 = _5076.w;
                        float3 _5080 = _5076.xyz / float3(_5078);
                        if (_5078 <= 0.0)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            _5065 = any(abs(_5080.xy) > float2(0.99500000476837158203125));
                        }
                        if (_5065)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            _5065 = _5080.z < 0.0;
                        }
                        if (_5065)
                        {
                            _5065 = true;
                        }
                        else
                        {
                            _5065 = _5080.z > 1.0;
                        }
                        if (_5065)
                        {
                            _5064 = 1.0;
                            break;
                        }
                        uint2 _5226 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _5233 = float2(float(_5226.x), float(_5226.y));
                        float2 _5106 = _4846.zw * _5233;
                        float2 _5111 = ((_5080.xy * float2(0.5, -0.5)) + float2(0.5)) * _5106;
                        int _5066 = 0;
                        float _5068 = 0.0;
                        int _5067 = 0;
                        for (;;)
                        {
                            if (!(_5066 < 8))
                            {
                                break;
                            }
                            float _5236 = float(_5066);
                            float _5242 = (_5236 * 2.3999631404876708984375) + _4675;
                            float2 _5132 = _4846.xy + (fast::clamp(_5111 + ((float2(cos(_5242), sin(_5242)) * sqrt((_5236 + 0.5) * 0.125)) * 5.5), float2(0.5), _5106 - float2(0.5)) / _5233);
                            float _5134 = _5132.y;
                            _5132.y = mix(_5134, 1.0 - _5134, draw.options.z);
                            float _5249 = dot(shadowImage.sample(shadowImageSmplr, _5132, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _5064 = 1.0;
                            break;
                        }
                        float _5166 = _5080.z;
                        float _5171 = fast::clamp(1.14999997615814208984375 + (precise::max(_5166 - (_5068 / float(_5067)), 0.0) * (130.0 / _4662)), 1.14999997615814208984375, 7.5);
                        _5066 = 0;
                        float _5070 = 0.0;
                        for (;;)
                        {
                            if (!(_5066 < 16))
                            {
                                break;
                            }
                            float _5252 = float(_5066);
                            float _5258 = (_5252 * 2.3999631404876708984375) + _4675;
                            float2 _5189 = _4846.xy + (fast::clamp(_5111 + ((float2(cos(_5258), sin(_5258)) * sqrt((_5252 + 0.5) * 0.0625)) * _5171), float2(0.5), _5106 - float2(0.5)) / _5233);
                            float _5191 = _5189.y;
                            _5189.y = mix(_5191, 1.0 - _5191, draw.options.z);
                            if ((_5166 - _4848) > dot(shadowImage.sample(shadowImageSmplr, _5189, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _5068 = 1.0;
                            }
                            else
                            {
                                _5068 = 0.0;
                            }
                            _5066++;
                            _5070 += _5068;
                            continue;
                        }
                        _5064 = 1.0 - (draw.cascadeShadow.data[13].z * (_5070 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4658 = (_4660 + 1) < _4693;
                    }
                    else
                    {
                        _4658 = false;
                    }
                    if (_4658)
                    {
                        float _4867 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4661);
                        if (_4867 > 0.0)
                        {
                            int _4871 = _4660 + 1;
                            bool _4872 = _4871 == 1;
                            if (_4872)
                            {
                                _4667 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4667 = 3.0;
                            }
                            if (_4872)
                            {
                                _4668 = _5058;
                            }
                            else
                            {
                                _4668 = _5062;
                            }
                            float4 _4886 = float4(draw.cascadeShadow.data[14].x + (float(_4871) * _4807), draw.cascadeShadow.data[14].y, _4807, draw.cascadeShadow.data[14].w);
                            float _4888 = _4812 * _4667;
                            do
                            {
                                float4 _5279 = float4(in.input_worldPosition + (_48 * (_4826 * _4667)), 1.0) * _4668;
                                float _5281 = _5279.w;
                                float3 _5283 = _5279.xyz / float3(_5281);
                                if (_5281 <= 0.0)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    _5268 = any(abs(_5283.xy) > float2(0.99500000476837158203125));
                                }
                                if (_5268)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    _5268 = _5283.z < 0.0;
                                }
                                if (_5268)
                                {
                                    _5268 = true;
                                }
                                else
                                {
                                    _5268 = _5283.z > 1.0;
                                }
                                if (_5268)
                                {
                                    _5267 = 1.0;
                                    break;
                                }
                                uint2 _5429 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _5436 = float2(float(_5429.x), float(_5429.y));
                                float2 _5309 = _4886.zw * _5436;
                                float2 _5314 = ((_5283.xy * float2(0.5, -0.5)) + float2(0.5)) * _5309;
                                int _5269 = 0;
                                float _5271 = 0.0;
                                int _5270 = 0;
                                for (;;)
                                {
                                    if (!(_5269 < 8))
                                    {
                                        break;
                                    }
                                    float _5439 = float(_5269);
                                    float _5445 = (_5439 * 2.3999631404876708984375) + _4675;
                                    float2 _5335 = _4886.xy + (fast::clamp(_5314 + ((float2(cos(_5445), sin(_5445)) * sqrt((_5439 + 0.5) * 0.125)) * 5.5), float2(0.5), _5309 - float2(0.5)) / _5436);
                                    float _5337 = _5335.y;
                                    _5335.y = mix(_5337, 1.0 - _5337, draw.options.z);
                                    float _5452 = dot(shadowImage.sample(shadowImageSmplr, _5335, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _5267 = 1.0;
                                    break;
                                }
                                float _5369 = _5283.z;
                                float _5374 = fast::clamp(1.14999997615814208984375 + (precise::max(_5369 - (_5271 / float(_5270)), 0.0) * (130.0 / _4667)), 1.14999997615814208984375, 7.5);
                                _5269 = 0;
                                float _5273 = 0.0;
                                for (;;)
                                {
                                    if (!(_5269 < 16))
                                    {
                                        break;
                                    }
                                    float _5455 = float(_5269);
                                    float _5461 = (_5455 * 2.3999631404876708984375) + _4675;
                                    float2 _5392 = _4886.xy + (fast::clamp(_5314 + ((float2(cos(_5461), sin(_5461)) * sqrt((_5455 + 0.5) * 0.0625)) * _5374), float2(0.5), _5309 - float2(0.5)) / _5436);
                                    float _5394 = _5392.y;
                                    _5392.y = mix(_5394, 1.0 - _5394, draw.options.z);
                                    if ((_5369 - _4888) > dot(shadowImage.sample(shadowImageSmplr, _5392, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5271 = 1.0;
                                    }
                                    else
                                    {
                                        _5271 = 0.0;
                                    }
                                    _5269++;
                                    _5273 += _5271;
                                    continue;
                                }
                                _5267 = 1.0 - (draw.cascadeShadow.data[13].z * (_5273 * 0.0625));
                                break;
                            } while(false);
                            _4657 = mix(_5064, _5267, _4867);
                            break;
                        }
                    }
                    _4657 = _5064;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = draw.shadow.w == 3.0;
                }
                if (!_4658)
                {
                    _4657 = 1.0;
                    break;
                }
                float _4910 = 1.0 - _4673;
                float _4919 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4910));
                float4 _4923 = draw.shadowView * float4(in.input_worldPosition + (_48 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4910))), 1.0);
                float _4925 = _4923.w;
                float3 _4927 = _4923.xyz / float3(_4925);
                if (_4925 <= 0.0)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = any(abs(_4927.xy) > float2(0.99500000476837158203125));
                }
                if (_4658)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = _4927.z < 0.0;
                }
                if (_4658)
                {
                    _4658 = true;
                }
                else
                {
                    _4658 = _4927.z > 1.0;
                }
                if (_4658)
                {
                    _4657 = 1.0;
                    break;
                }
                float2 _5474 = (_4927.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5469 = float2(_5474.x, 1.0 - _5474.y);
                }
                else
                {
                    _5469 = _5474;
                }
                uint2 _5493 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4955 = float2(1.0) / float2(float(_5493.x), float(_5493.y));
                _4659 = 0;
                _4661 = 0.0;
                _4660 = 0;
                for (;;)
                {
                    if (!(_4659 < 8))
                    {
                        break;
                    }
                    float _5503 = float(_4659);
                    float _5509 = (_5503 * 2.3999631404876708984375) + _4675;
                    float _5516 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5469 + (((float2(cos(_5509), sin(_5509)) * sqrt((_5503 + 0.5) * 0.125)) * 6.5) * _4955), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _4657 = 1.0;
                    break;
                }
                float _4994 = _4927.z;
                float _5003 = fast::clamp(1.25 + (precise::max(_4994 - (_4661 / float(_4660)), 0.0) * 140.0), 1.25, 8.5);
                _4659 = 0;
                _4662 = 0.0;
                for (;;)
                {
                    if (!(_4659 < 16))
                    {
                        break;
                    }
                    float _5519 = float(_4659);
                    float _5525 = (_5519 * 2.3999631404876708984375) + _4675;
                    if ((_4994 - _4919) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_5469 + (((float2(cos(_5525), sin(_5525)) * sqrt((_5519 + 0.5) * 0.0625)) * _5003) * _4955), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4661 = 1.0;
                    }
                    else
                    {
                        _4661 = 0.0;
                    }
                    _4659++;
                    _4662 += _4661;
                    continue;
                }
                _4657 = 1.0 - (draw.shadow.y * (_4662 * 0.0625));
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
                    _5533 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5533 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _5533, gradient2d(_2967, _2971)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2612 = ndlSun;
            float _2614 = microShadow;
            microShadow = _4657;
            ndlSun = _2614;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_2612 * _4657) * _2614, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2631 = precise::max(dot(N, L), 0.0);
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
            nScale = (_2631 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * mix(1.0, ambientOcclusion, 0.449999988079071044921875));
        specTotal += (((((rad * _1354) * ((powr(precise::max(dot(N, fast::normalize(L + _327)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2631));
        continue;
    }
    float3 diffuseBase = albedo * (1.0 - metallic);
    float3 _5557 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5561 = length(_5557);
    float _5569 = (draw.environment.data[1].w * _5561) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5572 = _5557 / float3(precise::max(_5561, 9.9999999747524270787835121154785e-07));
    _5607 = false;
    float3 _5608;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5607 = true;
            _5608 = draw.environment.data[1].xyz;
            break;
        }
        int _5609 = 0;
        float3 _5610;
        for (;;)
        {
            bool _5627_ladder_break = false;
            do
            {
                if (!(_5609 < int(draw.environment.data[0].w)))
                {
                    _5627_ladder_break = true;
                    break;
                }
                int _5638 = 2 * _5609;
                int _5639 = 4 + _5638;
                if (draw.environment.data[_5639].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5610 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5610 = draw.environment.data[_5639].xyz;
                }
                float _5662 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5607 = true;
                _5608 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5638].xyz * draw.environment.data[3].y) * ((1.0 - _5662) / powr(precise::max((1.0 + _5662) - ((2.0 * draw.environment.data[3].z) * dot(_5572, fast::normalize(_5610))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _5608 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5598 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(diffuseBase * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), diffuseBase, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3223 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3223 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5608, float3(1.0 - exp((-_5569) * _5569))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5598) * _5598))) * alpha, alpha);
    return out;
}

