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
    bool _4989 = false;
    stylizedLitFragment_out out = {};
    float3 _2569 = float3(in.input_texcoord, 1.0);
    float _2573 = dot(draw.uvU.xyz, _2569);
    float _2577 = dot(draw.uvV.xyz, _2569);
    float2 _2566;
    if (draw.options.y > 0.0)
    {
        _2566 = float2(_2573, 1.0 - _2577);
    }
    else
    {
        _2566 = float2(_2573, _2577);
    }
    float3 _2591 = dfdx(in.input_worldPosition);
    float3 _2598 = dfdy(in.input_worldPosition);
    float3 _2595 = -_2598;
    float2 _2601 = dfdx(_2566);
    float2 _2608 = dfdy(_2566);
    float2 _2605 = -_2608;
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
        geomN = fast::normalize(cross(_2591, _2595));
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
        float3 _341 = cross(_2595, geomN);
        float3 _343 = cross(geomN, _2591);
        float3 T_1 = (_341 * _2601.x) + (_343 * _2605.x);
        float3 B_1 = (_341 * _2601.y) + (_343 * _2605.y);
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
                float2 _2626;
                if (draw.mapFlags.y < 0.0)
                {
                    _2626 = float2(_2566.x, 1.0 - _2566.y);
                }
                else
                {
                    _2626 = _2566;
                }
                mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2626, gradient2d(_2601, _2605)).w;
                i = 0;
                curLayer = 0.0;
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
                    if (draw.mapFlags.y < 0.0)
                    {
                        _2638 = float2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2638 = curUV_1;
                    }
                    mapDepth = 1.0 - normalMap.sample(normalMapSmplr, _2638, gradient2d(_2601, _2605)).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2650;
                if (draw.mapFlags.y < 0.0)
                {
                    _2650 = float2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2650 = prevUV;
                }
                curUV = mix(curUV, prevUV, float2(fast::clamp(afterD / precise::max(afterD - (1.16666662693023681640625 - (normalMap.sample(normalMapSmplr, _2650, gradient2d(_2601, _2605)).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2566;
            }
            float2 _2662;
            if (draw.mapFlags.y < 0.0)
            {
                _2662 = float2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2662 = curUV;
            }
            float4 _sampled = normalMap.sample(normalMapSmplr, _2662, gradient2d(_2601, _2605));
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
            curUV = _2566;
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
        curUV = _2566;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = float3(1.0, 0.0, 0.0);
        B = float3(0.0, 0.0, 1.0);
    }
    float4 texel = base.sample(baseSmplr, curUV, gradient2d(_2601, _2605));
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
        float4 _5098 = _556;
        _5098.x = _561.x;
        _5098.y = _561.y;
        _5098.z = _561.z;
        texel = _5098;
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
        float2 _2676 = floor(_621);
        float2 _2677 = fract(_621);
        float2 _2682 = (_2677 * _2677) * (float2(3.0) - (_2677 * 2.0));
        float2 _2698 = fract(_2676 * float2(123.339996337890625, 456.209991455078125));
        float2 _2703 = _2698 + float2(dot(_2698, _2698 + float2(45.31999969482421875)));
        float2 _2711 = fract((_2676 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2716 = _2711 + float2(dot(_2711, _2711 + float2(45.31999969482421875)));
        float2 _2724 = fract((_2676 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2729 = _2724 + float2(dot(_2724, _2724 + float2(45.31999969482421875)));
        float2 _2737 = fract((_2676 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2742 = _2737 + float2(dot(_2737, _2737 + float2(45.31999969482421875)));
        float _2690 = _2682.x;
        float2 _677 = (in.input_worldPosition.xz * 0.3400000035762786865234375) - float2(in.input_worldPosition.y * 0.2800000011920928955078125, 7.30000019073486328125);
        float2 _2749 = floor(_677);
        float2 _2750 = fract(_677);
        float2 _2755 = (_2750 * _2750) * (float2(3.0) - (_2750 * 2.0));
        float2 _2771 = fract(_2749 * float2(123.339996337890625, 456.209991455078125));
        float2 _2776 = _2771 + float2(dot(_2771, _2771 + float2(45.31999969482421875)));
        float2 _2784 = fract((_2749 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2789 = _2784 + float2(dot(_2784, _2784 + float2(45.31999969482421875)));
        float2 _2797 = fract((_2749 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2802 = _2797 + float2(dot(_2797, _2797 + float2(45.31999969482421875)));
        float2 _2810 = fract((_2749 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2815 = _2810 + float2(dot(_2810, _2810 + float2(45.31999969482421875)));
        float _2763 = _2755.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2703.x * _2703.y), fract(_2716.x * _2716.y), _2690), mix(fract(_2729.x * _2729.y), fract(_2742.x * _2742.y), _2690), _2682.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2776.x * _2776.y), fract(_2789.x * _2789.y), _2763), mix(fract(_2802.x * _2802.y), fract(_2815.x * _2815.y), _2763), _2755.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
    float3 _5073 = in.input_worldPosition;
    float3 _5074 = in.input_worldNormal;
    float2 _5075 = in.input_texcoord;
    float2 _5077 = in.input_texcoord1;
    float2 _5078 = in.input_texcoord2;
    float2 _5079 = in.input_texcoord3;
    float3 _2821;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2885 = abs(draw.lightmap.x) - 1.0;
            float2 _2887;
            do
            {
                if (_2885 > 2.5)
                {
                    _2887 = _5079;
                    break;
                }
                if (_2885 > 1.5)
                {
                    _2887 = _5078;
                    break;
                }
                if (_2885 > 0.5)
                {
                    _2887 = _5077;
                    break;
                }
                _2887 = _5075;
                break;
            } while(false);
            float2 _2871 = (_2887 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2910;
            if (draw.lightmap.x < 0.0)
            {
                _2910 = float2(_2871.x, 1.0 - _2871.y);
            }
            else
            {
                _2910 = _2871;
            }
            _2821 = lightmapImage.sample(lightmapImageSmplr, _2910).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            float3 _2822;
            if (dot(_5074, _5074) > 0.0)
            {
                _2822 = fast::normalize(_5074);
            }
            else
            {
                _2822 = float3(0.0, 1.0, 0.0);
            }
            int _2946 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2950 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2959 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2961 = _2946 - 1;
            int _2963 = _2950 - 1;
            float3 _2966 = fast::clamp((_5073 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2959), float(_2961), float(_2963));
            int _2970 = clamp(int(floor(_2966.x)), 0, _2959);
            int _2974 = clamp(int(floor(_2966.y)), 0, _2961);
            int _2978 = clamp(int(floor(_2966.z)), 0, _2963);
            int _2980 = min((_2970 + 1), _2959);
            int _2982 = min((_2974 + 1), _2961);
            int _2984 = min((_2978 + 1), _2963);
            float3 _2989 = _2966 - float3(float(_2970), float(_2974), float(_2978));
            int _3015 = (_2978 * _2946) + _2974;
            int _3011;
            if (draw.probeGrid.z > 0.5)
            {
                _3011 = ((_2946 * _2950) - 1) - _3015;
            }
            else
            {
                _3011 = _3015;
            }
            int _3023 = _2970 * 7;
            float4 _3028 = probeVolumeImage.read(uint2(int2(_3023, _3011)), 0);
            float4 _3035 = probeVolumeImage.read(uint2(int2(_3023 + 1, _3011)), 0);
            float4 _3042 = probeVolumeImage.read(uint2(int2(_3023 + 2, _3011)), 0);
            float4 _3049 = probeVolumeImage.read(uint2(int2(_3023 + 3, _3011)), 0);
            float4 _3056 = probeVolumeImage.read(uint2(int2(_3023 + 4, _3011)), 0);
            float4 _3063 = probeVolumeImage.read(uint2(int2(_3023 + 5, _3011)), 0);
            float _3099 = 1.09254801273345947265625 * _2822.x;
            float3 _3129 = precise::max(((((((((_3028.xyz * 0.2820949852466583251953125) + (float3(_3028.w, _3035.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3035.zw, _3042.x) * (0.48860299587249755859375 * _2822.z))) + (_3042.yzw * (0.48860299587249755859375 * _2822.x))) + (_3049.xyz * (_3099 * _2822.y))) + (float3(_3049.w, _3056.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3056.zw, _3063.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3063.yzw * (_3099 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3023 + 6, _3011)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3134 = (_2978 * _2946) + _2974;
            int _3130;
            if (draw.probeGrid.z > 0.5)
            {
                _3130 = ((_2946 * _2950) - 1) - _3134;
            }
            else
            {
                _3130 = _3134;
            }
            int _3142 = _2980 * 7;
            float4 _3147 = probeVolumeImage.read(uint2(int2(_3142, _3130)), 0);
            float4 _3154 = probeVolumeImage.read(uint2(int2(_3142 + 1, _3130)), 0);
            float4 _3161 = probeVolumeImage.read(uint2(int2(_3142 + 2, _3130)), 0);
            float4 _3168 = probeVolumeImage.read(uint2(int2(_3142 + 3, _3130)), 0);
            float4 _3175 = probeVolumeImage.read(uint2(int2(_3142 + 4, _3130)), 0);
            float4 _3182 = probeVolumeImage.read(uint2(int2(_3142 + 5, _3130)), 0);
            float _3218 = 1.09254801273345947265625 * _2822.x;
            float3 _3248 = precise::max(((((((((_3147.xyz * 0.2820949852466583251953125) + (float3(_3147.w, _3154.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3154.zw, _3161.x) * (0.48860299587249755859375 * _2822.z))) + (_3161.yzw * (0.48860299587249755859375 * _2822.x))) + (_3168.xyz * (_3218 * _2822.y))) + (float3(_3168.w, _3175.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3175.zw, _3182.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3182.yzw * (_3218 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3142 + 6, _3130)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3253 = (_2978 * _2946) + _2982;
            int _3249;
            if (draw.probeGrid.z > 0.5)
            {
                _3249 = ((_2946 * _2950) - 1) - _3253;
            }
            else
            {
                _3249 = _3253;
            }
            int _3261 = _2970 * 7;
            float4 _3266 = probeVolumeImage.read(uint2(int2(_3261, _3249)), 0);
            float4 _3273 = probeVolumeImage.read(uint2(int2(_3261 + 1, _3249)), 0);
            float4 _3280 = probeVolumeImage.read(uint2(int2(_3261 + 2, _3249)), 0);
            float4 _3287 = probeVolumeImage.read(uint2(int2(_3261 + 3, _3249)), 0);
            float4 _3294 = probeVolumeImage.read(uint2(int2(_3261 + 4, _3249)), 0);
            float4 _3301 = probeVolumeImage.read(uint2(int2(_3261 + 5, _3249)), 0);
            float _3337 = 1.09254801273345947265625 * _2822.x;
            float3 _3367 = precise::max(((((((((_3266.xyz * 0.2820949852466583251953125) + (float3(_3266.w, _3273.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3273.zw, _3280.x) * (0.48860299587249755859375 * _2822.z))) + (_3280.yzw * (0.48860299587249755859375 * _2822.x))) + (_3287.xyz * (_3337 * _2822.y))) + (float3(_3287.w, _3294.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3294.zw, _3301.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3301.yzw * (_3337 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3261 + 6, _3249)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3372 = (_2978 * _2946) + _2982;
            int _3368;
            if (draw.probeGrid.z > 0.5)
            {
                _3368 = ((_2946 * _2950) - 1) - _3372;
            }
            else
            {
                _3368 = _3372;
            }
            int _3380 = _2980 * 7;
            float4 _3385 = probeVolumeImage.read(uint2(int2(_3380, _3368)), 0);
            float4 _3392 = probeVolumeImage.read(uint2(int2(_3380 + 1, _3368)), 0);
            float4 _3399 = probeVolumeImage.read(uint2(int2(_3380 + 2, _3368)), 0);
            float4 _3406 = probeVolumeImage.read(uint2(int2(_3380 + 3, _3368)), 0);
            float4 _3413 = probeVolumeImage.read(uint2(int2(_3380 + 4, _3368)), 0);
            float4 _3420 = probeVolumeImage.read(uint2(int2(_3380 + 5, _3368)), 0);
            float _3456 = 1.09254801273345947265625 * _2822.x;
            float3 _3486 = precise::max(((((((((_3385.xyz * 0.2820949852466583251953125) + (float3(_3385.w, _3392.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3392.zw, _3399.x) * (0.48860299587249755859375 * _2822.z))) + (_3399.yzw * (0.48860299587249755859375 * _2822.x))) + (_3406.xyz * (_3456 * _2822.y))) + (float3(_3406.w, _3413.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3413.zw, _3420.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3420.yzw * (_3456 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3380 + 6, _3368)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3491 = (_2984 * _2946) + _2974;
            int _3487;
            if (draw.probeGrid.z > 0.5)
            {
                _3487 = ((_2946 * _2950) - 1) - _3491;
            }
            else
            {
                _3487 = _3491;
            }
            int _3499 = _2970 * 7;
            float4 _3504 = probeVolumeImage.read(uint2(int2(_3499, _3487)), 0);
            float4 _3511 = probeVolumeImage.read(uint2(int2(_3499 + 1, _3487)), 0);
            float4 _3518 = probeVolumeImage.read(uint2(int2(_3499 + 2, _3487)), 0);
            float4 _3525 = probeVolumeImage.read(uint2(int2(_3499 + 3, _3487)), 0);
            float4 _3532 = probeVolumeImage.read(uint2(int2(_3499 + 4, _3487)), 0);
            float4 _3539 = probeVolumeImage.read(uint2(int2(_3499 + 5, _3487)), 0);
            float _3575 = 1.09254801273345947265625 * _2822.x;
            float3 _3605 = precise::max(((((((((_3504.xyz * 0.2820949852466583251953125) + (float3(_3504.w, _3511.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3511.zw, _3518.x) * (0.48860299587249755859375 * _2822.z))) + (_3518.yzw * (0.48860299587249755859375 * _2822.x))) + (_3525.xyz * (_3575 * _2822.y))) + (float3(_3525.w, _3532.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3532.zw, _3539.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3539.yzw * (_3575 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3499 + 6, _3487)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3610 = (_2984 * _2946) + _2974;
            int _3606;
            if (draw.probeGrid.z > 0.5)
            {
                _3606 = ((_2946 * _2950) - 1) - _3610;
            }
            else
            {
                _3606 = _3610;
            }
            int _3618 = _2980 * 7;
            float4 _3623 = probeVolumeImage.read(uint2(int2(_3618, _3606)), 0);
            float4 _3630 = probeVolumeImage.read(uint2(int2(_3618 + 1, _3606)), 0);
            float4 _3637 = probeVolumeImage.read(uint2(int2(_3618 + 2, _3606)), 0);
            float4 _3644 = probeVolumeImage.read(uint2(int2(_3618 + 3, _3606)), 0);
            float4 _3651 = probeVolumeImage.read(uint2(int2(_3618 + 4, _3606)), 0);
            float4 _3658 = probeVolumeImage.read(uint2(int2(_3618 + 5, _3606)), 0);
            float _3694 = 1.09254801273345947265625 * _2822.x;
            float3 _3724 = precise::max(((((((((_3623.xyz * 0.2820949852466583251953125) + (float3(_3623.w, _3630.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3630.zw, _3637.x) * (0.48860299587249755859375 * _2822.z))) + (_3637.yzw * (0.48860299587249755859375 * _2822.x))) + (_3644.xyz * (_3694 * _2822.y))) + (float3(_3644.w, _3651.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3651.zw, _3658.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3658.yzw * (_3694 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3618 + 6, _3606)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3729 = (_2984 * _2946) + _2982;
            int _3725;
            if (draw.probeGrid.z > 0.5)
            {
                _3725 = ((_2946 * _2950) - 1) - _3729;
            }
            else
            {
                _3725 = _3729;
            }
            int _3737 = _2970 * 7;
            float4 _3742 = probeVolumeImage.read(uint2(int2(_3737, _3725)), 0);
            float4 _3749 = probeVolumeImage.read(uint2(int2(_3737 + 1, _3725)), 0);
            float4 _3756 = probeVolumeImage.read(uint2(int2(_3737 + 2, _3725)), 0);
            float4 _3763 = probeVolumeImage.read(uint2(int2(_3737 + 3, _3725)), 0);
            float4 _3770 = probeVolumeImage.read(uint2(int2(_3737 + 4, _3725)), 0);
            float4 _3777 = probeVolumeImage.read(uint2(int2(_3737 + 5, _3725)), 0);
            float _3813 = 1.09254801273345947265625 * _2822.x;
            float3 _3843 = precise::max(((((((((_3742.xyz * 0.2820949852466583251953125) + (float3(_3742.w, _3749.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3749.zw, _3756.x) * (0.48860299587249755859375 * _2822.z))) + (_3756.yzw * (0.48860299587249755859375 * _2822.x))) + (_3763.xyz * (_3813 * _2822.y))) + (float3(_3763.w, _3770.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3770.zw, _3777.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3777.yzw * (_3813 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3737 + 6, _3725)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            int _3848 = (_2984 * _2946) + _2982;
            int _3844;
            if (draw.probeGrid.z > 0.5)
            {
                _3844 = ((_2946 * _2950) - 1) - _3848;
            }
            else
            {
                _3844 = _3848;
            }
            int _3856 = _2980 * 7;
            float4 _3861 = probeVolumeImage.read(uint2(int2(_3856, _3844)), 0);
            float4 _3868 = probeVolumeImage.read(uint2(int2(_3856 + 1, _3844)), 0);
            float4 _3875 = probeVolumeImage.read(uint2(int2(_3856 + 2, _3844)), 0);
            float4 _3882 = probeVolumeImage.read(uint2(int2(_3856 + 3, _3844)), 0);
            float4 _3889 = probeVolumeImage.read(uint2(int2(_3856 + 4, _3844)), 0);
            float4 _3896 = probeVolumeImage.read(uint2(int2(_3856 + 5, _3844)), 0);
            float _3932 = 1.09254801273345947265625 * _2822.x;
            float3 _3962 = precise::max(((((((((_3861.xyz * 0.2820949852466583251953125) + (float3(_3861.w, _3868.xy) * (0.48860299587249755859375 * _2822.y))) + (float3(_3868.zw, _3875.x) * (0.48860299587249755859375 * _2822.z))) + (_3875.yzw * (0.48860299587249755859375 * _2822.x))) + (_3882.xyz * (_3932 * _2822.y))) + (float3(_3882.w, _3889.xy) * ((1.09254801273345947265625 * _2822.y) * _2822.z))) + (float3(_3889.zw, _3896.x) * (0.3153919875621795654296875 * (((3.0 * _2822.z) * _2822.z) - 1.0)))) + (_3896.yzw * (_3932 * _2822.z))) + (probeVolumeImage.read(uint2(int2(_3856 + 6, _3844)), 0).xyz * (0.546274006366729736328125 * ((_2822.x * _2822.x) - (_2822.y * _2822.y)))), float3(0.0));
            float3 _2999 = float3(_2989.x);
            float3 _3005 = float3(_2989.y);
            _2821 = mix(mix(mix(_3129, _3248, _2999), mix(_3367, _3486, _2999), _3005), mix(mix(_3605, _3724, _2999), mix(_3843, _3962, _2999), _3005), float3(_2989.z));
            break;
        }
        _2821 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3970 = int(draw.environment.data[0].w);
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
        bool _3981 = draw.environment.data[_3976].w > 0.0;
        if (_3981)
        {
            _3971 = draw.environment.data[_3976].xyz - in.input_worldPosition;
        }
        else
        {
            _3971 = draw.environment.data[_3976].xyz;
        }
        float _3990 = precise::max(length(_3971), 9.9999999747524270787835121154785e-07);
        float3 L = _3971 / float3(_3990);
        if (_3981)
        {
            _3972 = precise::max(1.0 - (_3990 / draw.environment.data[_3976].w), 0.0);
        }
        else
        {
            _3972 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3972 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3975].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3975].xyz * _3972) * _3972;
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
                float _4055 = fast::clamp(dot(_45, L), 0.0, 1.0);
                float _4057 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = draw.shadow.w == 5.0;
                }
                if (_4040)
                {
                    int _4075 = int(draw.cascadeShadow.data[13].x);
                    if (_4075 < 2)
                    {
                        _4039 = 1.0;
                        break;
                    }
                    float4x4 _4436 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _4440 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _4444 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4106 = 1.0 - _4055;
                    float3 _4110 = in.input_worldPosition + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4106)));
                    _4041 = 0;
                    for (;;)
                    {
                        if (!(_4041 < 3))
                        {
                            _4042 = -1;
                            _4043 = 0.0;
                            break;
                        }
                        if (_4041 >= _4075)
                        {
                            _4042 = -1;
                            _4043 = 0.0;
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
                        float4 _4135 = float4(_4110, 1.0) * _4045;
                        float _4137 = _4135.w;
                        float3 _4139 = _4135.xyz / float3(_4137);
                        if (_4137 > 0.0)
                        {
                            _4040 = abs(_4139.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4040 = false;
                        }
                        if (_4040)
                        {
                            _4046 = abs(_4139.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4046 = false;
                        }
                        if (_4046)
                        {
                            _4047 = _4139.z >= 0.0;
                        }
                        else
                        {
                            _4047 = false;
                        }
                        if (_4047)
                        {
                            _4048 = _4139.z <= 1.0;
                        }
                        else
                        {
                            _4048 = false;
                        }
                        if (_4048)
                        {
                            _4042 = _4041;
                            _4043 = precise::max(abs(_4139.x), abs(_4139.y));
                            break;
                        }
                        _4041++;
                        continue;
                    }
                    if (_4042 < 0)
                    {
                        _4039 = 1.0;
                        break;
                    }
                    float _4189 = draw.cascadeShadow.data[14].z / float(_4075);
                    float _4194 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4106));
                    bool _4198 = _4042 == 0;
                    if (_4198)
                    {
                        _4044 = 1.0;
                    }
                    else
                    {
                        if (_4042 == 1)
                        {
                            _4044 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4044 = 3.0;
                        }
                    }
                    float _4208 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4106);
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
                    float4 _4228 = float4(draw.cascadeShadow.data[14].x + (float(_4042) * _4189), draw.cascadeShadow.data[14].y, _4189, draw.cascadeShadow.data[14].w);
                    float _4230 = _4194 * _4044;
                    do
                    {
                        float4 _4458 = float4(in.input_worldPosition + (_45 * (_4208 * _4044)), 1.0) * _4045;
                        float _4460 = _4458.w;
                        float3 _4462 = _4458.xyz / float3(_4460);
                        if (_4460 <= 0.0)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            _4447 = any(abs(_4462.xy) > float2(0.99500000476837158203125));
                        }
                        if (_4447)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            _4447 = _4462.z < 0.0;
                        }
                        if (_4447)
                        {
                            _4447 = true;
                        }
                        else
                        {
                            _4447 = _4462.z > 1.0;
                        }
                        if (_4447)
                        {
                            _4446 = 1.0;
                            break;
                        }
                        uint2 _4608 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _4615 = float2(float(_4608.x), float(_4608.y));
                        float2 _4488 = _4228.zw * _4615;
                        float2 _4493 = ((_4462.xy * float2(0.5, -0.5)) + float2(0.5)) * _4488;
                        int _4448 = 0;
                        float _4450 = 0.0;
                        int _4449 = 0;
                        for (;;)
                        {
                            if (!(_4448 < 8))
                            {
                                break;
                            }
                            float _4618 = float(_4448);
                            float _4624 = (_4618 * 2.3999631404876708984375) + _4057;
                            float2 _4514 = _4228.xy + (fast::clamp(_4493 + ((float2(cos(_4624), sin(_4624)) * sqrt((_4618 + 0.5) * 0.125)) * 5.5), float2(0.5), _4488 - float2(0.5)) / _4615);
                            float _4516 = _4514.y;
                            _4514.y = mix(_4516, 1.0 - _4516, draw.options.z);
                            float _4631 = dot(shadowImage.sample(shadowImageSmplr, _4514, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _4446 = 1.0;
                            break;
                        }
                        float _4548 = _4462.z;
                        float _4553 = fast::clamp(1.14999997615814208984375 + (precise::max(_4548 - (_4450 / float(_4449)), 0.0) * (130.0 / _4044)), 1.14999997615814208984375, 7.5);
                        _4448 = 0;
                        float _4452 = 0.0;
                        for (;;)
                        {
                            if (!(_4448 < 16))
                            {
                                break;
                            }
                            float _4634 = float(_4448);
                            float _4640 = (_4634 * 2.3999631404876708984375) + _4057;
                            float2 _4571 = _4228.xy + (fast::clamp(_4493 + ((float2(cos(_4640), sin(_4640)) * sqrt((_4634 + 0.5) * 0.0625)) * _4553), float2(0.5), _4488 - float2(0.5)) / _4615);
                            float _4573 = _4571.y;
                            _4571.y = mix(_4573, 1.0 - _4573, draw.options.z);
                            if ((_4548 - _4230) > dot(shadowImage.sample(shadowImageSmplr, _4571, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4450 = 1.0;
                            }
                            else
                            {
                                _4450 = 0.0;
                            }
                            _4448++;
                            _4452 += _4450;
                            continue;
                        }
                        _4446 = 1.0 - (draw.cascadeShadow.data[13].z * (_4452 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4040 = (_4042 + 1) < _4075;
                    }
                    else
                    {
                        _4040 = false;
                    }
                    if (_4040)
                    {
                        float _4249 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4043);
                        if (_4249 > 0.0)
                        {
                            int _4253 = _4042 + 1;
                            bool _4254 = _4253 == 1;
                            if (_4254)
                            {
                                _4049 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4049 = 3.0;
                            }
                            if (_4254)
                            {
                                _4050 = _4440;
                            }
                            else
                            {
                                _4050 = _4444;
                            }
                            float4 _4268 = float4(draw.cascadeShadow.data[14].x + (float(_4253) * _4189), draw.cascadeShadow.data[14].y, _4189, draw.cascadeShadow.data[14].w);
                            float _4270 = _4194 * _4049;
                            do
                            {
                                float4 _4661 = float4(in.input_worldPosition + (_45 * (_4208 * _4049)), 1.0) * _4050;
                                float _4663 = _4661.w;
                                float3 _4665 = _4661.xyz / float3(_4663);
                                if (_4663 <= 0.0)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    _4650 = any(abs(_4665.xy) > float2(0.99500000476837158203125));
                                }
                                if (_4650)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    _4650 = _4665.z < 0.0;
                                }
                                if (_4650)
                                {
                                    _4650 = true;
                                }
                                else
                                {
                                    _4650 = _4665.z > 1.0;
                                }
                                if (_4650)
                                {
                                    _4649 = 1.0;
                                    break;
                                }
                                uint2 _4811 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4818 = float2(float(_4811.x), float(_4811.y));
                                float2 _4691 = _4268.zw * _4818;
                                float2 _4696 = ((_4665.xy * float2(0.5, -0.5)) + float2(0.5)) * _4691;
                                int _4651 = 0;
                                float _4653 = 0.0;
                                int _4652 = 0;
                                for (;;)
                                {
                                    if (!(_4651 < 8))
                                    {
                                        break;
                                    }
                                    float _4821 = float(_4651);
                                    float _4827 = (_4821 * 2.3999631404876708984375) + _4057;
                                    float2 _4717 = _4268.xy + (fast::clamp(_4696 + ((float2(cos(_4827), sin(_4827)) * sqrt((_4821 + 0.5) * 0.125)) * 5.5), float2(0.5), _4691 - float2(0.5)) / _4818);
                                    float _4719 = _4717.y;
                                    _4717.y = mix(_4719, 1.0 - _4719, draw.options.z);
                                    float _4834 = dot(shadowImage.sample(shadowImageSmplr, _4717, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _4649 = 1.0;
                                    break;
                                }
                                float _4751 = _4665.z;
                                float _4756 = fast::clamp(1.14999997615814208984375 + (precise::max(_4751 - (_4653 / float(_4652)), 0.0) * (130.0 / _4049)), 1.14999997615814208984375, 7.5);
                                _4651 = 0;
                                float _4655 = 0.0;
                                for (;;)
                                {
                                    if (!(_4651 < 16))
                                    {
                                        break;
                                    }
                                    float _4837 = float(_4651);
                                    float _4843 = (_4837 * 2.3999631404876708984375) + _4057;
                                    float2 _4774 = _4268.xy + (fast::clamp(_4696 + ((float2(cos(_4843), sin(_4843)) * sqrt((_4837 + 0.5) * 0.0625)) * _4756), float2(0.5), _4691 - float2(0.5)) / _4818);
                                    float _4776 = _4774.y;
                                    _4774.y = mix(_4776, 1.0 - _4776, draw.options.z);
                                    if ((_4751 - _4270) > dot(shadowImage.sample(shadowImageSmplr, _4774, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4653 = 1.0;
                                    }
                                    else
                                    {
                                        _4653 = 0.0;
                                    }
                                    _4651++;
                                    _4655 += _4653;
                                    continue;
                                }
                                _4649 = 1.0 - (draw.cascadeShadow.data[13].z * (_4655 * 0.0625));
                                break;
                            } while(false);
                            _4039 = mix(_4446, _4649, _4249);
                            break;
                        }
                    }
                    _4039 = _4446;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = draw.shadow.w == 3.0;
                }
                if (!_4040)
                {
                    _4039 = 1.0;
                    break;
                }
                float _4292 = 1.0 - _4055;
                float _4301 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4292));
                float4 _4305 = draw.shadowView * float4(in.input_worldPosition + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4292))), 1.0);
                float _4307 = _4305.w;
                float3 _4309 = _4305.xyz / float3(_4307);
                if (_4307 <= 0.0)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = any(abs(_4309.xy) > float2(0.99500000476837158203125));
                }
                if (_4040)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = _4309.z < 0.0;
                }
                if (_4040)
                {
                    _4040 = true;
                }
                else
                {
                    _4040 = _4309.z > 1.0;
                }
                if (_4040)
                {
                    _4039 = 1.0;
                    break;
                }
                float2 _4856 = (_4309.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4851 = float2(_4856.x, 1.0 - _4856.y);
                }
                else
                {
                    _4851 = _4856;
                }
                uint2 _4875 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4337 = float2(1.0) / float2(float(_4875.x), float(_4875.y));
                _4041 = 0;
                _4043 = 0.0;
                _4042 = 0;
                for (;;)
                {
                    if (!(_4041 < 8))
                    {
                        break;
                    }
                    float _4885 = float(_4041);
                    float _4891 = (_4885 * 2.3999631404876708984375) + _4057;
                    float _4898 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4851 + (((float2(cos(_4891), sin(_4891)) * sqrt((_4885 + 0.5) * 0.125)) * 6.5) * _4337), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _4039 = 1.0;
                    break;
                }
                float _4376 = _4309.z;
                float _4385 = fast::clamp(1.25 + (precise::max(_4376 - (_4043 / float(_4042)), 0.0) * 140.0), 1.25, 8.5);
                _4041 = 0;
                _4044 = 0.0;
                for (;;)
                {
                    if (!(_4041 < 16))
                    {
                        break;
                    }
                    float _4901 = float(_4041);
                    float _4907 = (_4901 * 2.3999631404876708984375) + _4057;
                    if ((_4376 - _4301) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4851 + (((float2(cos(_4907), sin(_4907)) * sqrt((_4901 + 0.5) * 0.0625)) * _4385) * _4337), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4043 = 1.0;
                    }
                    else
                    {
                        _4043 = 0.0;
                    }
                    _4041++;
                    _4044 += _4043;
                    continue;
                }
                _4039 = 1.0 - (draw.shadow.y * (_4044 * 0.0625));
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
                    _4915 = float2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _4915 = shUV;
                }
                microShadow = fast::clamp(1.0 - (precise::max(0.0, (normalMap.sample(normalMapSmplr, _4915, gradient2d(_2601, _2605)).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2249 = ndlSun;
            float _2251 = microShadow;
            microShadow = _4039;
            ndlSun = _2251;
            shadowed = true;
            mainSunMask_1 = fast::clamp((_2249 * _4039) * _2251, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2268 = precise::max(dot(N, L), 0.0);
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
            nScale = (_2268 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((powr(precise::max(dot(N, fast::normalize(L + _304)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2268));
        continue;
    }
    float3 _4939 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4943 = length(_4939);
    float _4951 = (draw.environment.data[1].w * _4943) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4954 = _4939 / float3(precise::max(_4943, 9.9999999747524270787835121154785e-07));
    _4989 = false;
    float3 _4990;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4989 = true;
            _4990 = draw.environment.data[1].xyz;
            break;
        }
        int _4991 = 0;
        float3 _4992;
        for (;;)
        {
            bool _5009_ladder_break = false;
            do
            {
                if (!(_4991 < int(draw.environment.data[0].w)))
                {
                    _5009_ladder_break = true;
                    break;
                }
                int _5020 = 2 * _4991;
                int _5021 = 4 + _5020;
                if (draw.environment.data[_5021].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4992 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4992 = draw.environment.data[_5021].xyz;
                }
                float _5044 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4989 = true;
                _4990 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5020].xyz * draw.environment.data[3].y) * ((1.0 - _5044) / powr(precise::max((1.0 + _5044) - ((2.0 * draw.environment.data[3].z) * dot(_4954, fast::normalize(_4992))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _4990 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4980 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_stylizedLitFragment = float4(mix(mix(((mix(albedo * float3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, float3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2821 * float3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2821 * float3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), float3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _4990, float3(1.0 - exp((-_4951) * _4951))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4980) * _4980))) * alpha, alpha);
    return out;
}

