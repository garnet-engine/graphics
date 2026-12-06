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

struct FoliageWindParameters_std140
{
    int mode;
    float swayAmplitude;
    float translucency;
};

struct foliageWindFragment_out
{
    float4 entryPointParam_foliageWindFragment [[color(0)]];
};

struct foliageWindFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment foliageWindFragment_out foliageWindFragment(foliageWindFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant FoliageWindParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], float4 gl_FragCoord [[position]])
{
    bool _4324 = false;
    foliageWindFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float amp = precise::max(parameters.swayAmplitude, 0.0199999995529651641845703125) * precise::max(draw.sceneEnv.data[0].w, 0.3499999940395355224609375);
    float2 localUV = in.input_texcoord;
    bool _177 = parameters.mode < 1;
    float push;
    if (_177)
    {
        float _183 = fast::clamp(1.0 - localUV.y, 0.0, 1.0);
        if (draw.sceneEnv.data[1].w > 0.00999999977648258209228515625)
        {
            float2 delta = in.input_worldPosition.xz - draw.sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05))) * (1.0 - smoothstep(0.0, draw.sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875;
        }
        else
        {
            push = 0.0;
        }
        float2 _220 = localUV;
        _220.x = fast::clamp(_220.x + ((((sin((draw.sceneEnv.data[0].x * 2.2000000476837158203125) + (dot(in.input_worldPosition.xz, draw.sceneEnv.data[0].yz) * 0.449999988079071044921875)) * 0.064999997615814208984375) * amp) + push) * (_183 * _183)), 0.00200000009499490261077880859375, 0.99800002574920654296875);
        localUV = _220;
    }
    else
    {
        if (parameters.mode < 2)
        {
            float flutter = ((sin(((draw.sceneEnv.data[0].x * 2.599999904632568359375) + (in.input_worldPosition.x * 0.699999988079071044921875)) + (in.input_worldPosition.z * 0.5)) * 0.0320000015199184417724609375) * amp) * length(localUV - float2(0.5));
            localUV = fast::clamp(localUV + float2(flutter, flutter * 0.60000002384185791015625), float2(0.00200000009499490261077880859375), float2(0.99800002574920654296875));
        }
        else
        {
            float2 _262 = localUV;
            float _265 = fast::clamp(1.0 - _262.y, 0.0, 1.0);
            _262.x = fast::clamp(_262.x + (((sin(((draw.sceneEnv.data[0].x * 1.89999997615814208984375) + (in.input_worldPosition.x * 0.60000002384185791015625)) - (_265 * 3.2000000476837158203125)) * 0.10999999940395355224609375) * amp) * _265), 0.00200000009499490261077880859375, 0.99800002574920654296875);
            localUV = _262;
        }
    }
    float3 _2140 = float3(localUV, 1.0);
    float _2144 = dot(draw.uvU.xyz, _2140);
    float _2148 = dot(draw.uvV.xyz, _2140);
    float2 _2137;
    if (draw.options.y > 0.0)
    {
        _2137 = float2(_2144, 1.0 - _2148);
    }
    else
    {
        _2137 = float2(_2144, _2148);
    }
    float4 texel = base.sample(baseSmplr, _2137);
    bool shadowed;
    if (draw.attributes.z > 0.0)
    {
        shadowed = texel.w > 0.0;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _345 = texel;
        float3 _350 = _345.xyz / float3(_345.w);
        float4 _4431 = _345;
        _4431.x = _350.x;
        _4431.y = _350.y;
        _4431.z = _350.z;
        texel = _4431;
    }
    float alpha = (draw.tint.w * texel.w) * in.input_vertexColor.w;
    if (draw.material.x == 1.0)
    {
        shadowed = alpha < draw.material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard_fragment();
    }
    float3 albedo_1 = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
    float3 albedo;
    if (_177)
    {
        albedo = albedo_1 * mix(0.7200000286102294921875, 0.959999978542327880859375, fast::clamp(1.0 - localUV.y, 0.0, 1.0));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 _20;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        _20 = fast::normalize(in.input_worldNormal);
    }
    else
    {
        _20 = float3(0.0, 1.0, 0.0);
    }
    float3 _433 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    float3 _4408 = in.input_worldPosition;
    float3 _4409 = in.input_worldNormal;
    float2 _4410 = in.input_texcoord;
    float2 _4412 = in.input_texcoord1;
    float2 _4413 = in.input_texcoord2;
    float2 _4414 = in.input_texcoord3;
    float3 _2168;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2232 = abs(draw.lightmap.x) - 1.0;
            float2 _2234;
            do
            {
                if (_2232 > 2.5)
                {
                    _2234 = _4414;
                    break;
                }
                if (_2232 > 1.5)
                {
                    _2234 = _4413;
                    break;
                }
                if (_2232 > 0.5)
                {
                    _2234 = _4412;
                    break;
                }
                _2234 = _4410;
                break;
            } while(false);
            float2 _2218 = (_2234 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2257;
            if (draw.lightmap.x < 0.0)
            {
                _2257 = float2(_2218.x, 1.0 - _2218.y);
            }
            else
            {
                _2257 = _2218;
            }
            _2168 = lightmapImage.sample(lightmapImageSmplr, _2257).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            float3 _2169;
            if (dot(_4409, _4409) > 0.0)
            {
                _2169 = fast::normalize(_4409);
            }
            else
            {
                _2169 = float3(0.0, 1.0, 0.0);
            }
            int _2293 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2297 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2306 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2308 = _2293 - 1;
            int _2310 = _2297 - 1;
            float3 _2313 = fast::clamp((_4408 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2306), float(_2308), float(_2310));
            int _2317 = clamp(int(floor(_2313.x)), 0, _2306);
            int _2321 = clamp(int(floor(_2313.y)), 0, _2308);
            int _2325 = clamp(int(floor(_2313.z)), 0, _2310);
            int _2327 = min((_2317 + 1), _2306);
            int _2329 = min((_2321 + 1), _2308);
            int _2331 = min((_2325 + 1), _2310);
            float3 _2336 = _2313 - float3(float(_2317), float(_2321), float(_2325));
            int _2362 = (_2325 * _2293) + _2321;
            int _2358;
            if (draw.probeGrid.z > 0.5)
            {
                _2358 = ((_2293 * _2297) - 1) - _2362;
            }
            else
            {
                _2358 = _2362;
            }
            int _2370 = _2317 * 7;
            float4 _2375 = probeVolumeImage.read(uint2(int2(_2370, _2358)), 0);
            float4 _2382 = probeVolumeImage.read(uint2(int2(_2370 + 1, _2358)), 0);
            float4 _2389 = probeVolumeImage.read(uint2(int2(_2370 + 2, _2358)), 0);
            float4 _2396 = probeVolumeImage.read(uint2(int2(_2370 + 3, _2358)), 0);
            float4 _2403 = probeVolumeImage.read(uint2(int2(_2370 + 4, _2358)), 0);
            float4 _2410 = probeVolumeImage.read(uint2(int2(_2370 + 5, _2358)), 0);
            float _2446 = 1.09254801273345947265625 * _2169.x;
            float3 _2476 = precise::max(((((((((_2375.xyz * 0.2820949852466583251953125) + (float3(_2375.w, _2382.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2382.zw, _2389.x) * (0.48860299587249755859375 * _2169.z))) + (_2389.yzw * (0.48860299587249755859375 * _2169.x))) + (_2396.xyz * (_2446 * _2169.y))) + (float3(_2396.w, _2403.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2403.zw, _2410.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2410.yzw * (_2446 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2370 + 6, _2358)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _2481 = (_2325 * _2293) + _2321;
            int _2477;
            if (draw.probeGrid.z > 0.5)
            {
                _2477 = ((_2293 * _2297) - 1) - _2481;
            }
            else
            {
                _2477 = _2481;
            }
            int _2489 = _2327 * 7;
            float4 _2494 = probeVolumeImage.read(uint2(int2(_2489, _2477)), 0);
            float4 _2501 = probeVolumeImage.read(uint2(int2(_2489 + 1, _2477)), 0);
            float4 _2508 = probeVolumeImage.read(uint2(int2(_2489 + 2, _2477)), 0);
            float4 _2515 = probeVolumeImage.read(uint2(int2(_2489 + 3, _2477)), 0);
            float4 _2522 = probeVolumeImage.read(uint2(int2(_2489 + 4, _2477)), 0);
            float4 _2529 = probeVolumeImage.read(uint2(int2(_2489 + 5, _2477)), 0);
            float _2565 = 1.09254801273345947265625 * _2169.x;
            float3 _2595 = precise::max(((((((((_2494.xyz * 0.2820949852466583251953125) + (float3(_2494.w, _2501.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2501.zw, _2508.x) * (0.48860299587249755859375 * _2169.z))) + (_2508.yzw * (0.48860299587249755859375 * _2169.x))) + (_2515.xyz * (_2565 * _2169.y))) + (float3(_2515.w, _2522.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2522.zw, _2529.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2529.yzw * (_2565 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2489 + 6, _2477)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _2600 = (_2325 * _2293) + _2329;
            int _2596;
            if (draw.probeGrid.z > 0.5)
            {
                _2596 = ((_2293 * _2297) - 1) - _2600;
            }
            else
            {
                _2596 = _2600;
            }
            int _2608 = _2317 * 7;
            float4 _2613 = probeVolumeImage.read(uint2(int2(_2608, _2596)), 0);
            float4 _2620 = probeVolumeImage.read(uint2(int2(_2608 + 1, _2596)), 0);
            float4 _2627 = probeVolumeImage.read(uint2(int2(_2608 + 2, _2596)), 0);
            float4 _2634 = probeVolumeImage.read(uint2(int2(_2608 + 3, _2596)), 0);
            float4 _2641 = probeVolumeImage.read(uint2(int2(_2608 + 4, _2596)), 0);
            float4 _2648 = probeVolumeImage.read(uint2(int2(_2608 + 5, _2596)), 0);
            float _2684 = 1.09254801273345947265625 * _2169.x;
            float3 _2714 = precise::max(((((((((_2613.xyz * 0.2820949852466583251953125) + (float3(_2613.w, _2620.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2620.zw, _2627.x) * (0.48860299587249755859375 * _2169.z))) + (_2627.yzw * (0.48860299587249755859375 * _2169.x))) + (_2634.xyz * (_2684 * _2169.y))) + (float3(_2634.w, _2641.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2641.zw, _2648.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2648.yzw * (_2684 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2608 + 6, _2596)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _2719 = (_2325 * _2293) + _2329;
            int _2715;
            if (draw.probeGrid.z > 0.5)
            {
                _2715 = ((_2293 * _2297) - 1) - _2719;
            }
            else
            {
                _2715 = _2719;
            }
            int _2727 = _2327 * 7;
            float4 _2732 = probeVolumeImage.read(uint2(int2(_2727, _2715)), 0);
            float4 _2739 = probeVolumeImage.read(uint2(int2(_2727 + 1, _2715)), 0);
            float4 _2746 = probeVolumeImage.read(uint2(int2(_2727 + 2, _2715)), 0);
            float4 _2753 = probeVolumeImage.read(uint2(int2(_2727 + 3, _2715)), 0);
            float4 _2760 = probeVolumeImage.read(uint2(int2(_2727 + 4, _2715)), 0);
            float4 _2767 = probeVolumeImage.read(uint2(int2(_2727 + 5, _2715)), 0);
            float _2803 = 1.09254801273345947265625 * _2169.x;
            float3 _2833 = precise::max(((((((((_2732.xyz * 0.2820949852466583251953125) + (float3(_2732.w, _2739.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2739.zw, _2746.x) * (0.48860299587249755859375 * _2169.z))) + (_2746.yzw * (0.48860299587249755859375 * _2169.x))) + (_2753.xyz * (_2803 * _2169.y))) + (float3(_2753.w, _2760.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2760.zw, _2767.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2767.yzw * (_2803 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2727 + 6, _2715)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _2838 = (_2331 * _2293) + _2321;
            int _2834;
            if (draw.probeGrid.z > 0.5)
            {
                _2834 = ((_2293 * _2297) - 1) - _2838;
            }
            else
            {
                _2834 = _2838;
            }
            int _2846 = _2317 * 7;
            float4 _2851 = probeVolumeImage.read(uint2(int2(_2846, _2834)), 0);
            float4 _2858 = probeVolumeImage.read(uint2(int2(_2846 + 1, _2834)), 0);
            float4 _2865 = probeVolumeImage.read(uint2(int2(_2846 + 2, _2834)), 0);
            float4 _2872 = probeVolumeImage.read(uint2(int2(_2846 + 3, _2834)), 0);
            float4 _2879 = probeVolumeImage.read(uint2(int2(_2846 + 4, _2834)), 0);
            float4 _2886 = probeVolumeImage.read(uint2(int2(_2846 + 5, _2834)), 0);
            float _2922 = 1.09254801273345947265625 * _2169.x;
            float3 _2952 = precise::max(((((((((_2851.xyz * 0.2820949852466583251953125) + (float3(_2851.w, _2858.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2858.zw, _2865.x) * (0.48860299587249755859375 * _2169.z))) + (_2865.yzw * (0.48860299587249755859375 * _2169.x))) + (_2872.xyz * (_2922 * _2169.y))) + (float3(_2872.w, _2879.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2879.zw, _2886.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2886.yzw * (_2922 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2846 + 6, _2834)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _2957 = (_2331 * _2293) + _2321;
            int _2953;
            if (draw.probeGrid.z > 0.5)
            {
                _2953 = ((_2293 * _2297) - 1) - _2957;
            }
            else
            {
                _2953 = _2957;
            }
            int _2965 = _2327 * 7;
            float4 _2970 = probeVolumeImage.read(uint2(int2(_2965, _2953)), 0);
            float4 _2977 = probeVolumeImage.read(uint2(int2(_2965 + 1, _2953)), 0);
            float4 _2984 = probeVolumeImage.read(uint2(int2(_2965 + 2, _2953)), 0);
            float4 _2991 = probeVolumeImage.read(uint2(int2(_2965 + 3, _2953)), 0);
            float4 _2998 = probeVolumeImage.read(uint2(int2(_2965 + 4, _2953)), 0);
            float4 _3005 = probeVolumeImage.read(uint2(int2(_2965 + 5, _2953)), 0);
            float _3041 = 1.09254801273345947265625 * _2169.x;
            float3 _3071 = precise::max(((((((((_2970.xyz * 0.2820949852466583251953125) + (float3(_2970.w, _2977.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_2977.zw, _2984.x) * (0.48860299587249755859375 * _2169.z))) + (_2984.yzw * (0.48860299587249755859375 * _2169.x))) + (_2991.xyz * (_3041 * _2169.y))) + (float3(_2991.w, _2998.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_2998.zw, _3005.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3005.yzw * (_3041 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_2965 + 6, _2953)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _3076 = (_2331 * _2293) + _2329;
            int _3072;
            if (draw.probeGrid.z > 0.5)
            {
                _3072 = ((_2293 * _2297) - 1) - _3076;
            }
            else
            {
                _3072 = _3076;
            }
            int _3084 = _2317 * 7;
            float4 _3089 = probeVolumeImage.read(uint2(int2(_3084, _3072)), 0);
            float4 _3096 = probeVolumeImage.read(uint2(int2(_3084 + 1, _3072)), 0);
            float4 _3103 = probeVolumeImage.read(uint2(int2(_3084 + 2, _3072)), 0);
            float4 _3110 = probeVolumeImage.read(uint2(int2(_3084 + 3, _3072)), 0);
            float4 _3117 = probeVolumeImage.read(uint2(int2(_3084 + 4, _3072)), 0);
            float4 _3124 = probeVolumeImage.read(uint2(int2(_3084 + 5, _3072)), 0);
            float _3160 = 1.09254801273345947265625 * _2169.x;
            float3 _3190 = precise::max(((((((((_3089.xyz * 0.2820949852466583251953125) + (float3(_3089.w, _3096.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_3096.zw, _3103.x) * (0.48860299587249755859375 * _2169.z))) + (_3103.yzw * (0.48860299587249755859375 * _2169.x))) + (_3110.xyz * (_3160 * _2169.y))) + (float3(_3110.w, _3117.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_3117.zw, _3124.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3124.yzw * (_3160 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_3084 + 6, _3072)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            int _3195 = (_2331 * _2293) + _2329;
            int _3191;
            if (draw.probeGrid.z > 0.5)
            {
                _3191 = ((_2293 * _2297) - 1) - _3195;
            }
            else
            {
                _3191 = _3195;
            }
            int _3203 = _2327 * 7;
            float4 _3208 = probeVolumeImage.read(uint2(int2(_3203, _3191)), 0);
            float4 _3215 = probeVolumeImage.read(uint2(int2(_3203 + 1, _3191)), 0);
            float4 _3222 = probeVolumeImage.read(uint2(int2(_3203 + 2, _3191)), 0);
            float4 _3229 = probeVolumeImage.read(uint2(int2(_3203 + 3, _3191)), 0);
            float4 _3236 = probeVolumeImage.read(uint2(int2(_3203 + 4, _3191)), 0);
            float4 _3243 = probeVolumeImage.read(uint2(int2(_3203 + 5, _3191)), 0);
            float _3279 = 1.09254801273345947265625 * _2169.x;
            float3 _3309 = precise::max(((((((((_3208.xyz * 0.2820949852466583251953125) + (float3(_3208.w, _3215.xy) * (0.48860299587249755859375 * _2169.y))) + (float3(_3215.zw, _3222.x) * (0.48860299587249755859375 * _2169.z))) + (_3222.yzw * (0.48860299587249755859375 * _2169.x))) + (_3229.xyz * (_3279 * _2169.y))) + (float3(_3229.w, _3236.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (float3(_3236.zw, _3243.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3243.yzw * (_3279 * _2169.z))) + (probeVolumeImage.read(uint2(int2(_3203 + 6, _3191)), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), float3(0.0));
            float3 _2346 = float3(_2336.x);
            float3 _2352 = float3(_2336.y);
            _2168 = mix(mix(mix(_2476, _2595, _2346), mix(_2714, _2833, _2346), _2352), mix(mix(_2952, _3071, _2346), mix(_3190, _3309, _2346), _2352), float3(_2336.z));
            break;
        }
        _2168 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3317 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * _2168;
    bool _30;
    float3 _3318;
    float _3319;
    float _3386;
    bool _3387;
    int _3388;
    int _3389;
    float _3390;
    float _3391;
    float4x4 _3392;
    bool _3393;
    bool _3394;
    bool _3395;
    float _3396;
    float4x4 _3397;
    float _3793;
    bool _3794;
    float _3996;
    bool _3997;
    float2 _4198;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3317)
        {
            break;
        }
        int _3322 = 2 * i;
        int _3323 = 4 + _3322;
        bool _3328 = draw.environment.data[_3323].w > 0.0;
        if (_3328)
        {
            _3318 = draw.environment.data[_3323].xyz - in.input_worldPosition;
        }
        else
        {
            _3318 = draw.environment.data[_3323].xyz;
        }
        float _3337 = precise::max(length(_3318), 9.9999999747524270787835121154785e-07);
        float3 L = _3318 / float3(_3337);
        if (_3328)
        {
            _3319 = precise::max(1.0 - (_3337 / draw.environment.data[_3323].w), 0.0);
        }
        else
        {
            _3319 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3319 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3322].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3322].xyz * _3319) * _3319;
        if (!shadowed)
        {
            _30 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _30 = false;
        }
        if (_30)
        {
            do
            {
                float _3402 = fast::clamp(dot(_20, L), 0.0, 1.0);
                float _3404 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw.shadow.w == 5.0;
                }
                if (_3387)
                {
                    int _3422 = int(draw.cascadeShadow.data[13].x);
                    if (_3422 < 2)
                    {
                        _3386 = 1.0;
                        break;
                    }
                    float4x4 _3783 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3787 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3791 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3453 = 1.0 - _3402;
                    float3 _3457 = in.input_worldPosition + (_20 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3453)));
                    _3388 = 0;
                    for (;;)
                    {
                        if (!(_3388 < 3))
                        {
                            _3389 = -1;
                            _3390 = 0.0;
                            break;
                        }
                        if (_3388 >= _3422)
                        {
                            _3389 = -1;
                            _3390 = 0.0;
                            break;
                        }
                        if (_3388 == 0)
                        {
                            _3392 = _3783;
                        }
                        else
                        {
                            if (_3388 == 1)
                            {
                                _3392 = _3787;
                            }
                            else
                            {
                                _3392 = _3791;
                            }
                        }
                        float4 _3482 = float4(_3457, 1.0) * _3392;
                        float _3484 = _3482.w;
                        float3 _3486 = _3482.xyz / float3(_3484);
                        if (_3484 > 0.0)
                        {
                            _3387 = abs(_3486.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3387 = false;
                        }
                        if (_3387)
                        {
                            _3393 = abs(_3486.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3393 = false;
                        }
                        if (_3393)
                        {
                            _3394 = _3486.z >= 0.0;
                        }
                        else
                        {
                            _3394 = false;
                        }
                        if (_3394)
                        {
                            _3395 = _3486.z <= 1.0;
                        }
                        else
                        {
                            _3395 = false;
                        }
                        if (_3395)
                        {
                            _3389 = _3388;
                            _3390 = precise::max(abs(_3486.x), abs(_3486.y));
                            break;
                        }
                        _3388++;
                        continue;
                    }
                    if (_3389 < 0)
                    {
                        _3386 = 1.0;
                        break;
                    }
                    float _3536 = draw.cascadeShadow.data[14].z / float(_3422);
                    float _3541 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3453));
                    bool _3545 = _3389 == 0;
                    if (_3545)
                    {
                        _3391 = 1.0;
                    }
                    else
                    {
                        if (_3389 == 1)
                        {
                            _3391 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3391 = 3.0;
                        }
                    }
                    float _3555 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3453);
                    if (_3545)
                    {
                        _3392 = _3783;
                    }
                    else
                    {
                        if (_3389 == 1)
                        {
                            _3392 = _3787;
                        }
                        else
                        {
                            _3392 = _3791;
                        }
                    }
                    float4 _3575 = float4(draw.cascadeShadow.data[14].x + (float(_3389) * _3536), draw.cascadeShadow.data[14].y, _3536, draw.cascadeShadow.data[14].w);
                    float _3577 = _3541 * _3391;
                    do
                    {
                        float4 _3805 = float4(in.input_worldPosition + (_20 * (_3555 * _3391)), 1.0) * _3392;
                        float _3807 = _3805.w;
                        float3 _3809 = _3805.xyz / float3(_3807);
                        if (_3807 <= 0.0)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = any(abs(_3809.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z < 0.0;
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z > 1.0;
                        }
                        if (_3794)
                        {
                            _3793 = 1.0;
                            break;
                        }
                        uint2 _3955 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3962 = float2(float(_3955.x), float(_3955.y));
                        float2 _3835 = _3575.zw * _3962;
                        float2 _3840 = ((_3809.xy * float2(0.5, -0.5)) + float2(0.5)) * _3835;
                        int _3795 = 0;
                        float _3797 = 0.0;
                        int _3796 = 0;
                        for (;;)
                        {
                            if (!(_3795 < 8))
                            {
                                break;
                            }
                            float _3965 = float(_3795);
                            float _3971 = (_3965 * 2.3999631404876708984375) + _3404;
                            float2 _3861 = _3575.xy + (fast::clamp(_3840 + ((float2(cos(_3971), sin(_3971)) * sqrt((_3965 + 0.5) * 0.125)) * 5.5), float2(0.5), _3835 - float2(0.5)) / _3962);
                            float _3863 = _3861.y;
                            _3861.y = mix(_3863, 1.0 - _3863, draw.options.z);
                            float _3978 = dot(shadowImage.sample(shadowImageSmplr, _3861, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3978 < (_3809.z - _3577))
                            {
                                _3797 += _3978;
                                _3796++;
                            }
                            _3795++;
                            continue;
                        }
                        if (_3796 == 0)
                        {
                            _3793 = 1.0;
                            break;
                        }
                        float _3895 = _3809.z;
                        float _3900 = fast::clamp(1.14999997615814208984375 + (precise::max(_3895 - (_3797 / float(_3796)), 0.0) * (130.0 / _3391)), 1.14999997615814208984375, 7.5);
                        _3795 = 0;
                        float _3799 = 0.0;
                        for (;;)
                        {
                            if (!(_3795 < 16))
                            {
                                break;
                            }
                            float _3981 = float(_3795);
                            float _3987 = (_3981 * 2.3999631404876708984375) + _3404;
                            float2 _3918 = _3575.xy + (fast::clamp(_3840 + ((float2(cos(_3987), sin(_3987)) * sqrt((_3981 + 0.5) * 0.0625)) * _3900), float2(0.5), _3835 - float2(0.5)) / _3962);
                            float _3920 = _3918.y;
                            _3918.y = mix(_3920, 1.0 - _3920, draw.options.z);
                            if ((_3895 - _3577) > dot(shadowImage.sample(shadowImageSmplr, _3918, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3797 = 1.0;
                            }
                            else
                            {
                                _3797 = 0.0;
                            }
                            _3795++;
                            _3799 += _3797;
                            continue;
                        }
                        _3793 = 1.0 - (draw.cascadeShadow.data[13].z * (_3799 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3387 = (_3389 + 1) < _3422;
                    }
                    else
                    {
                        _3387 = false;
                    }
                    if (_3387)
                    {
                        float _3596 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3390);
                        if (_3596 > 0.0)
                        {
                            int _3600 = _3389 + 1;
                            bool _3601 = _3600 == 1;
                            if (_3601)
                            {
                                _3396 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3396 = 3.0;
                            }
                            if (_3601)
                            {
                                _3397 = _3787;
                            }
                            else
                            {
                                _3397 = _3791;
                            }
                            float4 _3615 = float4(draw.cascadeShadow.data[14].x + (float(_3600) * _3536), draw.cascadeShadow.data[14].y, _3536, draw.cascadeShadow.data[14].w);
                            float _3617 = _3541 * _3396;
                            do
                            {
                                float4 _4008 = float4(in.input_worldPosition + (_20 * (_3555 * _3396)), 1.0) * _3397;
                                float _4010 = _4008.w;
                                float3 _4012 = _4008.xyz / float3(_4010);
                                if (_4010 <= 0.0)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = any(abs(_4012.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z < 0.0;
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z > 1.0;
                                }
                                if (_3997)
                                {
                                    _3996 = 1.0;
                                    break;
                                }
                                uint2 _4158 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4165 = float2(float(_4158.x), float(_4158.y));
                                float2 _4038 = _3615.zw * _4165;
                                float2 _4043 = ((_4012.xy * float2(0.5, -0.5)) + float2(0.5)) * _4038;
                                int _3998 = 0;
                                float _4000 = 0.0;
                                int _3999 = 0;
                                for (;;)
                                {
                                    if (!(_3998 < 8))
                                    {
                                        break;
                                    }
                                    float _4168 = float(_3998);
                                    float _4174 = (_4168 * 2.3999631404876708984375) + _3404;
                                    float2 _4064 = _3615.xy + (fast::clamp(_4043 + ((float2(cos(_4174), sin(_4174)) * sqrt((_4168 + 0.5) * 0.125)) * 5.5), float2(0.5), _4038 - float2(0.5)) / _4165);
                                    float _4066 = _4064.y;
                                    _4064.y = mix(_4066, 1.0 - _4066, draw.options.z);
                                    float _4181 = dot(shadowImage.sample(shadowImageSmplr, _4064, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4181 < (_4012.z - _3617))
                                    {
                                        _4000 += _4181;
                                        _3999++;
                                    }
                                    _3998++;
                                    continue;
                                }
                                if (_3999 == 0)
                                {
                                    _3996 = 1.0;
                                    break;
                                }
                                float _4098 = _4012.z;
                                float _4103 = fast::clamp(1.14999997615814208984375 + (precise::max(_4098 - (_4000 / float(_3999)), 0.0) * (130.0 / _3396)), 1.14999997615814208984375, 7.5);
                                _3998 = 0;
                                float _4002 = 0.0;
                                for (;;)
                                {
                                    if (!(_3998 < 16))
                                    {
                                        break;
                                    }
                                    float _4184 = float(_3998);
                                    float _4190 = (_4184 * 2.3999631404876708984375) + _3404;
                                    float2 _4121 = _3615.xy + (fast::clamp(_4043 + ((float2(cos(_4190), sin(_4190)) * sqrt((_4184 + 0.5) * 0.0625)) * _4103), float2(0.5), _4038 - float2(0.5)) / _4165);
                                    float _4123 = _4121.y;
                                    _4121.y = mix(_4123, 1.0 - _4123, draw.options.z);
                                    if ((_4098 - _3617) > dot(shadowImage.sample(shadowImageSmplr, _4121, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4000 = 1.0;
                                    }
                                    else
                                    {
                                        _4000 = 0.0;
                                    }
                                    _3998++;
                                    _4002 += _4000;
                                    continue;
                                }
                                _3996 = 1.0 - (draw.cascadeShadow.data[13].z * (_4002 * 0.0625));
                                break;
                            } while(false);
                            _3386 = mix(_3793, _3996, _3596);
                            break;
                        }
                    }
                    _3386 = _3793;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw.shadow.w == 3.0;
                }
                if (!_3387)
                {
                    _3386 = 1.0;
                    break;
                }
                float _3639 = 1.0 - _3402;
                float _3648 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3639));
                float4 _3652 = draw.shadowView * float4(in.input_worldPosition + (_20 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3639))), 1.0);
                float _3654 = _3652.w;
                float3 _3656 = _3652.xyz / float3(_3654);
                if (_3654 <= 0.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = any(abs(_3656.xy) > float2(0.99500000476837158203125));
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z < 0.0;
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z > 1.0;
                }
                if (_3387)
                {
                    _3386 = 1.0;
                    break;
                }
                float2 _4203 = (_3656.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4198 = float2(_4203.x, 1.0 - _4203.y);
                }
                else
                {
                    _4198 = _4203;
                }
                uint2 _4222 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3684 = float2(1.0) / float2(float(_4222.x), float(_4222.y));
                _3388 = 0;
                _3390 = 0.0;
                _3389 = 0;
                for (;;)
                {
                    if (!(_3388 < 8))
                    {
                        break;
                    }
                    float _4232 = float(_3388);
                    float _4238 = (_4232 * 2.3999631404876708984375) + _3404;
                    float _4245 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4198 + (((float2(cos(_4238), sin(_4238)) * sqrt((_4232 + 0.5) * 0.125)) * 6.5) * _3684), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4245 < (_3656.z - _3648))
                    {
                        _3390 += _4245;
                        _3389++;
                    }
                    _3388++;
                    continue;
                }
                if (_3389 == 0)
                {
                    _3386 = 1.0;
                    break;
                }
                float _3723 = _3656.z;
                float _3732 = fast::clamp(1.25 + (precise::max(_3723 - (_3390 / float(_3389)), 0.0) * 140.0), 1.25, 8.5);
                _3388 = 0;
                _3391 = 0.0;
                for (;;)
                {
                    if (!(_3388 < 16))
                    {
                        break;
                    }
                    float _4248 = float(_3388);
                    float _4254 = (_4248 * 2.3999631404876708984375) + _3404;
                    if ((_3723 - _3648) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4198 + (((float2(cos(_4254), sin(_4254)) * sqrt((_4248 + 0.5) * 0.0625)) * _3732) * _3684), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3390 = 1.0;
                    }
                    else
                    {
                        _3390 = 0.0;
                    }
                    _3388++;
                    _3391 += _3390;
                    continue;
                }
                _3386 = 1.0 - (draw.shadow.y * (_3391 * 0.0625));
                break;
            } while(false);
            push = _3386;
            shadowed = true;
        }
        else
        {
            push = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (precise::max((dot(_20, L) + 0.3499999940395355224609375) * 0.740740716457366943359375, 0.0) + (powr(fast::clamp(dot(_433, -L), 0.0, 1.0), 2.5) * parameters.translucency))) * push);
        continue;
    }
    float3 _4274 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4278 = length(_4274);
    float _4286 = (draw.environment.data[1].w * _4278) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4289 = _4274 / float3(precise::max(_4278, 9.9999999747524270787835121154785e-07));
    _4324 = false;
    float3 _4325;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4324 = true;
            _4325 = draw.environment.data[1].xyz;
            break;
        }
        int _4326 = 0;
        float3 _4327;
        for (;;)
        {
            bool _4344_ladder_break = false;
            do
            {
                if (!(_4326 < int(draw.environment.data[0].w)))
                {
                    _4344_ladder_break = true;
                    break;
                }
                int _4355 = 2 * _4326;
                int _4356 = 4 + _4355;
                if (draw.environment.data[_4356].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4327 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4327 = draw.environment.data[_4356].xyz;
                }
                float _4379 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4324 = true;
                _4325 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4355].xyz * draw.environment.data[3].y) * ((1.0 - _4379) / powr(precise::max((1.0 + _4379) - ((2.0 * draw.environment.data[3].z) * dot(_4289, fast::normalize(_4327))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4344_ladder_break = true;
                break;
            } while(false);
            if (_4344_ladder_break)
            {
                break;
            }
            _4326++;
            continue;
        }
        if (_4324)
        {
            break;
        }
        _4324 = true;
        _4325 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4315 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_foliageWindFragment = float4(mix(mix(lit, _4325, float3(1.0 - exp((-_4286) * _4286))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4315) * _4315))) * alpha, alpha);
    return out;
}

