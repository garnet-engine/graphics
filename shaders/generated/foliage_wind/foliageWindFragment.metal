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
    bool _4456 = false;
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
    float3 _2219 = float3(localUV, 1.0);
    float _2223 = dot(draw.uvU.xyz, _2219);
    float _2227 = dot(draw.uvV.xyz, _2219);
    float2 _2216;
    if (draw.options.y > 0.0)
    {
        _2216 = float2(_2223, 1.0 - _2227);
    }
    else
    {
        _2216 = float2(_2223, _2227);
    }
    float4 texel = base.sample(baseSmplr, _2216);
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
        float4 _4563 = _345;
        _4563.x = _350.x;
        _4563.y = _350.y;
        _4563.z = _350.z;
        texel = _4563;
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
    float3 _4540 = in.input_worldPosition;
    float3 _4541 = in.input_worldNormal;
    float2 _4542 = in.input_texcoord;
    float2 _4544 = in.input_texcoord1;
    float2 _4545 = in.input_texcoord2;
    float2 _4546 = in.input_texcoord3;
    float3 _2247;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2334 = abs(draw.lightmap.x) - 1.0;
            float2 _2336;
            do
            {
                if (_2334 > 2.5)
                {
                    _2336 = _4546;
                    break;
                }
                if (_2334 > 1.5)
                {
                    _2336 = _4545;
                    break;
                }
                if (_2334 > 0.5)
                {
                    _2336 = _4544;
                    break;
                }
                _2336 = _4542;
                break;
            } while(false);
            float2 _2320 = (_2336 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2359;
            if (draw.lightmap.x < 0.0)
            {
                _2359 = float2(_2320.x, 1.0 - _2320.y);
            }
            else
            {
                _2359 = _2320;
            }
            _2247 = lightmapImage.sample(lightmapImageSmplr, _2359).xyz * draw.lightmap.y;
            break;
        }
        float3 _2248;
        if (dot(_4541, _4541) > 0.0)
        {
            _2248 = fast::normalize(_4541);
        }
        else
        {
            _2248 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _2395 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2399 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2408 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2410 = _2395 - 1;
            int _2412 = _2399 - 1;
            float3 _2415 = fast::clamp((_4540 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2408), float(_2410), float(_2412));
            int _2419 = clamp(int(floor(_2415.x)), 0, _2408);
            int _2423 = clamp(int(floor(_2415.y)), 0, _2410);
            int _2427 = clamp(int(floor(_2415.z)), 0, _2412);
            int _2429 = min((_2419 + 1), _2408);
            int _2431 = min((_2423 + 1), _2410);
            int _2433 = min((_2427 + 1), _2412);
            float3 _2438 = _2415 - float3(float(_2419), float(_2423), float(_2427));
            int _2464 = (_2427 * _2395) + _2423;
            int _2460;
            if (draw.probeGrid.z > 0.5)
            {
                _2460 = ((_2395 * _2399) - 1) - _2464;
            }
            else
            {
                _2460 = _2464;
            }
            int _2472 = _2419 * 7;
            float4 _2477 = probeVolumeImage.read(uint2(int2(_2472, _2460)), 0);
            float4 _2484 = probeVolumeImage.read(uint2(int2(_2472 + 1, _2460)), 0);
            float4 _2491 = probeVolumeImage.read(uint2(int2(_2472 + 2, _2460)), 0);
            float4 _2498 = probeVolumeImage.read(uint2(int2(_2472 + 3, _2460)), 0);
            float4 _2505 = probeVolumeImage.read(uint2(int2(_2472 + 4, _2460)), 0);
            float4 _2512 = probeVolumeImage.read(uint2(int2(_2472 + 5, _2460)), 0);
            float _2548 = 1.09254801273345947265625 * _2248.x;
            float3 _2578 = precise::max(((((((((_2477.xyz * 0.2820949852466583251953125) + (float3(_2477.w, _2484.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_2484.zw, _2491.x) * (0.48860299587249755859375 * _2248.z))) + (_2491.yzw * (0.48860299587249755859375 * _2248.x))) + (_2498.xyz * (_2548 * _2248.y))) + (float3(_2498.w, _2505.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_2505.zw, _2512.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_2512.yzw * (_2548 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_2472 + 6, _2460)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _2583 = (_2427 * _2395) + _2423;
            int _2579;
            if (draw.probeGrid.z > 0.5)
            {
                _2579 = ((_2395 * _2399) - 1) - _2583;
            }
            else
            {
                _2579 = _2583;
            }
            int _2591 = _2429 * 7;
            float4 _2596 = probeVolumeImage.read(uint2(int2(_2591, _2579)), 0);
            float4 _2603 = probeVolumeImage.read(uint2(int2(_2591 + 1, _2579)), 0);
            float4 _2610 = probeVolumeImage.read(uint2(int2(_2591 + 2, _2579)), 0);
            float4 _2617 = probeVolumeImage.read(uint2(int2(_2591 + 3, _2579)), 0);
            float4 _2624 = probeVolumeImage.read(uint2(int2(_2591 + 4, _2579)), 0);
            float4 _2631 = probeVolumeImage.read(uint2(int2(_2591 + 5, _2579)), 0);
            float _2667 = 1.09254801273345947265625 * _2248.x;
            float3 _2697 = precise::max(((((((((_2596.xyz * 0.2820949852466583251953125) + (float3(_2596.w, _2603.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_2603.zw, _2610.x) * (0.48860299587249755859375 * _2248.z))) + (_2610.yzw * (0.48860299587249755859375 * _2248.x))) + (_2617.xyz * (_2667 * _2248.y))) + (float3(_2617.w, _2624.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_2624.zw, _2631.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_2631.yzw * (_2667 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_2591 + 6, _2579)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _2702 = (_2427 * _2395) + _2431;
            int _2698;
            if (draw.probeGrid.z > 0.5)
            {
                _2698 = ((_2395 * _2399) - 1) - _2702;
            }
            else
            {
                _2698 = _2702;
            }
            int _2710 = _2419 * 7;
            float4 _2715 = probeVolumeImage.read(uint2(int2(_2710, _2698)), 0);
            float4 _2722 = probeVolumeImage.read(uint2(int2(_2710 + 1, _2698)), 0);
            float4 _2729 = probeVolumeImage.read(uint2(int2(_2710 + 2, _2698)), 0);
            float4 _2736 = probeVolumeImage.read(uint2(int2(_2710 + 3, _2698)), 0);
            float4 _2743 = probeVolumeImage.read(uint2(int2(_2710 + 4, _2698)), 0);
            float4 _2750 = probeVolumeImage.read(uint2(int2(_2710 + 5, _2698)), 0);
            float _2786 = 1.09254801273345947265625 * _2248.x;
            float3 _2816 = precise::max(((((((((_2715.xyz * 0.2820949852466583251953125) + (float3(_2715.w, _2722.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_2722.zw, _2729.x) * (0.48860299587249755859375 * _2248.z))) + (_2729.yzw * (0.48860299587249755859375 * _2248.x))) + (_2736.xyz * (_2786 * _2248.y))) + (float3(_2736.w, _2743.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_2743.zw, _2750.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_2750.yzw * (_2786 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_2710 + 6, _2698)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _2821 = (_2427 * _2395) + _2431;
            int _2817;
            if (draw.probeGrid.z > 0.5)
            {
                _2817 = ((_2395 * _2399) - 1) - _2821;
            }
            else
            {
                _2817 = _2821;
            }
            int _2829 = _2429 * 7;
            float4 _2834 = probeVolumeImage.read(uint2(int2(_2829, _2817)), 0);
            float4 _2841 = probeVolumeImage.read(uint2(int2(_2829 + 1, _2817)), 0);
            float4 _2848 = probeVolumeImage.read(uint2(int2(_2829 + 2, _2817)), 0);
            float4 _2855 = probeVolumeImage.read(uint2(int2(_2829 + 3, _2817)), 0);
            float4 _2862 = probeVolumeImage.read(uint2(int2(_2829 + 4, _2817)), 0);
            float4 _2869 = probeVolumeImage.read(uint2(int2(_2829 + 5, _2817)), 0);
            float _2905 = 1.09254801273345947265625 * _2248.x;
            float3 _2935 = precise::max(((((((((_2834.xyz * 0.2820949852466583251953125) + (float3(_2834.w, _2841.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_2841.zw, _2848.x) * (0.48860299587249755859375 * _2248.z))) + (_2848.yzw * (0.48860299587249755859375 * _2248.x))) + (_2855.xyz * (_2905 * _2248.y))) + (float3(_2855.w, _2862.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_2862.zw, _2869.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_2869.yzw * (_2905 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_2829 + 6, _2817)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _2940 = (_2433 * _2395) + _2423;
            int _2936;
            if (draw.probeGrid.z > 0.5)
            {
                _2936 = ((_2395 * _2399) - 1) - _2940;
            }
            else
            {
                _2936 = _2940;
            }
            int _2948 = _2419 * 7;
            float4 _2953 = probeVolumeImage.read(uint2(int2(_2948, _2936)), 0);
            float4 _2960 = probeVolumeImage.read(uint2(int2(_2948 + 1, _2936)), 0);
            float4 _2967 = probeVolumeImage.read(uint2(int2(_2948 + 2, _2936)), 0);
            float4 _2974 = probeVolumeImage.read(uint2(int2(_2948 + 3, _2936)), 0);
            float4 _2981 = probeVolumeImage.read(uint2(int2(_2948 + 4, _2936)), 0);
            float4 _2988 = probeVolumeImage.read(uint2(int2(_2948 + 5, _2936)), 0);
            float _3024 = 1.09254801273345947265625 * _2248.x;
            float3 _3054 = precise::max(((((((((_2953.xyz * 0.2820949852466583251953125) + (float3(_2953.w, _2960.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_2960.zw, _2967.x) * (0.48860299587249755859375 * _2248.z))) + (_2967.yzw * (0.48860299587249755859375 * _2248.x))) + (_2974.xyz * (_3024 * _2248.y))) + (float3(_2974.w, _2981.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_2981.zw, _2988.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_2988.yzw * (_3024 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_2948 + 6, _2936)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _3059 = (_2433 * _2395) + _2423;
            int _3055;
            if (draw.probeGrid.z > 0.5)
            {
                _3055 = ((_2395 * _2399) - 1) - _3059;
            }
            else
            {
                _3055 = _3059;
            }
            int _3067 = _2429 * 7;
            float4 _3072 = probeVolumeImage.read(uint2(int2(_3067, _3055)), 0);
            float4 _3079 = probeVolumeImage.read(uint2(int2(_3067 + 1, _3055)), 0);
            float4 _3086 = probeVolumeImage.read(uint2(int2(_3067 + 2, _3055)), 0);
            float4 _3093 = probeVolumeImage.read(uint2(int2(_3067 + 3, _3055)), 0);
            float4 _3100 = probeVolumeImage.read(uint2(int2(_3067 + 4, _3055)), 0);
            float4 _3107 = probeVolumeImage.read(uint2(int2(_3067 + 5, _3055)), 0);
            float _3143 = 1.09254801273345947265625 * _2248.x;
            float3 _3173 = precise::max(((((((((_3072.xyz * 0.2820949852466583251953125) + (float3(_3072.w, _3079.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_3079.zw, _3086.x) * (0.48860299587249755859375 * _2248.z))) + (_3086.yzw * (0.48860299587249755859375 * _2248.x))) + (_3093.xyz * (_3143 * _2248.y))) + (float3(_3093.w, _3100.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_3100.zw, _3107.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_3107.yzw * (_3143 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_3067 + 6, _3055)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _3178 = (_2433 * _2395) + _2431;
            int _3174;
            if (draw.probeGrid.z > 0.5)
            {
                _3174 = ((_2395 * _2399) - 1) - _3178;
            }
            else
            {
                _3174 = _3178;
            }
            int _3186 = _2419 * 7;
            float4 _3191 = probeVolumeImage.read(uint2(int2(_3186, _3174)), 0);
            float4 _3198 = probeVolumeImage.read(uint2(int2(_3186 + 1, _3174)), 0);
            float4 _3205 = probeVolumeImage.read(uint2(int2(_3186 + 2, _3174)), 0);
            float4 _3212 = probeVolumeImage.read(uint2(int2(_3186 + 3, _3174)), 0);
            float4 _3219 = probeVolumeImage.read(uint2(int2(_3186 + 4, _3174)), 0);
            float4 _3226 = probeVolumeImage.read(uint2(int2(_3186 + 5, _3174)), 0);
            float _3262 = 1.09254801273345947265625 * _2248.x;
            float3 _3292 = precise::max(((((((((_3191.xyz * 0.2820949852466583251953125) + (float3(_3191.w, _3198.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_3198.zw, _3205.x) * (0.48860299587249755859375 * _2248.z))) + (_3205.yzw * (0.48860299587249755859375 * _2248.x))) + (_3212.xyz * (_3262 * _2248.y))) + (float3(_3212.w, _3219.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_3219.zw, _3226.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_3226.yzw * (_3262 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_3186 + 6, _3174)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            int _3297 = (_2433 * _2395) + _2431;
            int _3293;
            if (draw.probeGrid.z > 0.5)
            {
                _3293 = ((_2395 * _2399) - 1) - _3297;
            }
            else
            {
                _3293 = _3297;
            }
            int _3305 = _2429 * 7;
            float4 _3310 = probeVolumeImage.read(uint2(int2(_3305, _3293)), 0);
            float4 _3317 = probeVolumeImage.read(uint2(int2(_3305 + 1, _3293)), 0);
            float4 _3324 = probeVolumeImage.read(uint2(int2(_3305 + 2, _3293)), 0);
            float4 _3331 = probeVolumeImage.read(uint2(int2(_3305 + 3, _3293)), 0);
            float4 _3338 = probeVolumeImage.read(uint2(int2(_3305 + 4, _3293)), 0);
            float4 _3345 = probeVolumeImage.read(uint2(int2(_3305 + 5, _3293)), 0);
            float _3381 = 1.09254801273345947265625 * _2248.x;
            float3 _3411 = precise::max(((((((((_3310.xyz * 0.2820949852466583251953125) + (float3(_3310.w, _3317.xy) * (0.48860299587249755859375 * _2248.y))) + (float3(_3317.zw, _3324.x) * (0.48860299587249755859375 * _2248.z))) + (_3324.yzw * (0.48860299587249755859375 * _2248.x))) + (_3331.xyz * (_3381 * _2248.y))) + (float3(_3331.w, _3338.xy) * ((1.09254801273345947265625 * _2248.y) * _2248.z))) + (float3(_3338.zw, _3345.x) * (0.3153919875621795654296875 * (((3.0 * _2248.z) * _2248.z) - 1.0)))) + (_3345.yzw * (_3381 * _2248.z))) + (probeVolumeImage.read(uint2(int2(_3305 + 6, _3293)), 0).xyz * (0.546274006366729736328125 * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), float3(0.0));
            float3 _2448 = float3(_2438.x);
            float3 _2454 = float3(_2438.y);
            _2247 = mix(mix(mix(_2578, _2697, _2448), mix(_2816, _2935, _2448), _2454), mix(mix(_3054, _3173, _2448), mix(_3292, _3411, _2448), _2454), float3(_2438.z));
            break;
        }
        float3 _3415 = _2248 * _2248;
        float3 _3412;
        if (_2248.x >= 0.0)
        {
            _3412 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3412 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3422 = _3412;
        if (_2248.y >= 0.0)
        {
            _3412 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3412 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3430 = _3412;
        if (_2248.z >= 0.0)
        {
            _3412 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3412 = draw.diffuseProbe.data[5].xyz;
        }
        _2247 = draw.environment.data[0].xyz + (((_3422 * _3415.x) + (_3430 * _3415.y)) + (_3412 * _3415.z));
        break;
    } while(false);
    int _3449 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * _2247;
    bool _30;
    float3 _3450;
    float _3451;
    float _3518;
    bool _3519;
    int _3520;
    int _3521;
    float _3522;
    float _3523;
    float4x4 _3524;
    bool _3525;
    bool _3526;
    bool _3527;
    float _3528;
    float4x4 _3529;
    float _3925;
    bool _3926;
    float _4128;
    bool _4129;
    float2 _4330;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3449)
        {
            break;
        }
        int _3454 = 2 * i;
        int _3455 = 4 + _3454;
        bool _3460 = draw.environment.data[_3455].w > 0.0;
        if (_3460)
        {
            _3450 = draw.environment.data[_3455].xyz - in.input_worldPosition;
        }
        else
        {
            _3450 = draw.environment.data[_3455].xyz;
        }
        float _3469 = precise::max(length(_3450), 9.9999999747524270787835121154785e-07);
        float3 L = _3450 / float3(_3469);
        if (_3460)
        {
            _3451 = precise::max(1.0 - (_3469 / draw.environment.data[_3455].w), 0.0);
        }
        else
        {
            _3451 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3451 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3454].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3454].xyz * _3451) * _3451;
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
                float _3534 = fast::clamp(dot(_20, L), 0.0, 1.0);
                float _3536 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = draw.shadow.w == 5.0;
                }
                if (_3519)
                {
                    int _3554 = int(draw.cascadeShadow.data[13].x);
                    if (_3554 < 2)
                    {
                        _3518 = 1.0;
                        break;
                    }
                    float4x4 _3915 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3919 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3923 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3585 = 1.0 - _3534;
                    float3 _3589 = in.input_worldPosition + (_20 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3585)));
                    _3520 = 0;
                    for (;;)
                    {
                        if (!(_3520 < 3))
                        {
                            _3521 = -1;
                            _3522 = 0.0;
                            break;
                        }
                        if (_3520 >= _3554)
                        {
                            _3521 = -1;
                            _3522 = 0.0;
                            break;
                        }
                        if (_3520 == 0)
                        {
                            _3524 = _3915;
                        }
                        else
                        {
                            if (_3520 == 1)
                            {
                                _3524 = _3919;
                            }
                            else
                            {
                                _3524 = _3923;
                            }
                        }
                        float4 _3614 = float4(_3589, 1.0) * _3524;
                        float _3616 = _3614.w;
                        float3 _3618 = _3614.xyz / float3(_3616);
                        if (_3616 > 0.0)
                        {
                            _3519 = abs(_3618.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3519 = false;
                        }
                        if (_3519)
                        {
                            _3525 = abs(_3618.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3525 = false;
                        }
                        if (_3525)
                        {
                            _3526 = _3618.z >= 0.0;
                        }
                        else
                        {
                            _3526 = false;
                        }
                        if (_3526)
                        {
                            _3527 = _3618.z <= 1.0;
                        }
                        else
                        {
                            _3527 = false;
                        }
                        if (_3527)
                        {
                            _3521 = _3520;
                            _3522 = precise::max(abs(_3618.x), abs(_3618.y));
                            break;
                        }
                        _3520++;
                        continue;
                    }
                    if (_3521 < 0)
                    {
                        _3518 = 1.0;
                        break;
                    }
                    float _3668 = draw.cascadeShadow.data[14].z / float(_3554);
                    float _3673 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3585));
                    bool _3677 = _3521 == 0;
                    if (_3677)
                    {
                        _3523 = 1.0;
                    }
                    else
                    {
                        if (_3521 == 1)
                        {
                            _3523 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3523 = 3.0;
                        }
                    }
                    float _3687 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3585);
                    if (_3677)
                    {
                        _3524 = _3915;
                    }
                    else
                    {
                        if (_3521 == 1)
                        {
                            _3524 = _3919;
                        }
                        else
                        {
                            _3524 = _3923;
                        }
                    }
                    float4 _3707 = float4(draw.cascadeShadow.data[14].x + (float(_3521) * _3668), draw.cascadeShadow.data[14].y, _3668, draw.cascadeShadow.data[14].w);
                    float _3709 = _3673 * _3523;
                    do
                    {
                        float4 _3937 = float4(in.input_worldPosition + (_20 * (_3687 * _3523)), 1.0) * _3524;
                        float _3939 = _3937.w;
                        float3 _3941 = _3937.xyz / float3(_3939);
                        if (_3939 <= 0.0)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            _3926 = any(abs(_3941.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3926)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            _3926 = _3941.z < 0.0;
                        }
                        if (_3926)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            _3926 = _3941.z > 1.0;
                        }
                        if (_3926)
                        {
                            _3925 = 1.0;
                            break;
                        }
                        uint2 _4087 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _4094 = float2(float(_4087.x), float(_4087.y));
                        float2 _3967 = _3707.zw * _4094;
                        float2 _3972 = ((_3941.xy * float2(0.5, -0.5)) + float2(0.5)) * _3967;
                        int _3927 = 0;
                        float _3929 = 0.0;
                        int _3928 = 0;
                        for (;;)
                        {
                            if (!(_3927 < 8))
                            {
                                break;
                            }
                            float _4097 = float(_3927);
                            float _4103 = (_4097 * 2.3999631404876708984375) + _3536;
                            float2 _3993 = _3707.xy + (fast::clamp(_3972 + ((float2(cos(_4103), sin(_4103)) * sqrt((_4097 + 0.5) * 0.125)) * 5.5), float2(0.5), _3967 - float2(0.5)) / _4094);
                            float _3995 = _3993.y;
                            _3993.y = mix(_3995, 1.0 - _3995, draw.options.z);
                            float _4110 = dot(shadowImage.sample(shadowImageSmplr, _3993, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4110 < (_3941.z - _3709))
                            {
                                _3929 += _4110;
                                _3928++;
                            }
                            _3927++;
                            continue;
                        }
                        if (_3928 == 0)
                        {
                            _3925 = 1.0;
                            break;
                        }
                        float _4027 = _3941.z;
                        float _4032 = fast::clamp(1.14999997615814208984375 + (precise::max(_4027 - (_3929 / float(_3928)), 0.0) * (130.0 / _3523)), 1.14999997615814208984375, 7.5);
                        _3927 = 0;
                        float _3931 = 0.0;
                        for (;;)
                        {
                            if (!(_3927 < 16))
                            {
                                break;
                            }
                            float _4113 = float(_3927);
                            float _4119 = (_4113 * 2.3999631404876708984375) + _3536;
                            float2 _4050 = _3707.xy + (fast::clamp(_3972 + ((float2(cos(_4119), sin(_4119)) * sqrt((_4113 + 0.5) * 0.0625)) * _4032), float2(0.5), _3967 - float2(0.5)) / _4094);
                            float _4052 = _4050.y;
                            _4050.y = mix(_4052, 1.0 - _4052, draw.options.z);
                            if ((_4027 - _3709) > dot(shadowImage.sample(shadowImageSmplr, _4050, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3929 = 1.0;
                            }
                            else
                            {
                                _3929 = 0.0;
                            }
                            _3927++;
                            _3931 += _3929;
                            continue;
                        }
                        _3925 = 1.0 - (draw.cascadeShadow.data[13].z * (_3931 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3519 = (_3521 + 1) < _3554;
                    }
                    else
                    {
                        _3519 = false;
                    }
                    if (_3519)
                    {
                        float _3728 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3522);
                        if (_3728 > 0.0)
                        {
                            int _3732 = _3521 + 1;
                            bool _3733 = _3732 == 1;
                            if (_3733)
                            {
                                _3528 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3528 = 3.0;
                            }
                            if (_3733)
                            {
                                _3529 = _3919;
                            }
                            else
                            {
                                _3529 = _3923;
                            }
                            float4 _3747 = float4(draw.cascadeShadow.data[14].x + (float(_3732) * _3668), draw.cascadeShadow.data[14].y, _3668, draw.cascadeShadow.data[14].w);
                            float _3749 = _3673 * _3528;
                            do
                            {
                                float4 _4140 = float4(in.input_worldPosition + (_20 * (_3687 * _3528)), 1.0) * _3529;
                                float _4142 = _4140.w;
                                float3 _4144 = _4140.xyz / float3(_4142);
                                if (_4142 <= 0.0)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    _4129 = any(abs(_4144.xy) > float2(0.99500000476837158203125));
                                }
                                if (_4129)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    _4129 = _4144.z < 0.0;
                                }
                                if (_4129)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    _4129 = _4144.z > 1.0;
                                }
                                if (_4129)
                                {
                                    _4128 = 1.0;
                                    break;
                                }
                                uint2 _4290 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4297 = float2(float(_4290.x), float(_4290.y));
                                float2 _4170 = _3747.zw * _4297;
                                float2 _4175 = ((_4144.xy * float2(0.5, -0.5)) + float2(0.5)) * _4170;
                                int _4130 = 0;
                                float _4132 = 0.0;
                                int _4131 = 0;
                                for (;;)
                                {
                                    if (!(_4130 < 8))
                                    {
                                        break;
                                    }
                                    float _4300 = float(_4130);
                                    float _4306 = (_4300 * 2.3999631404876708984375) + _3536;
                                    float2 _4196 = _3747.xy + (fast::clamp(_4175 + ((float2(cos(_4306), sin(_4306)) * sqrt((_4300 + 0.5) * 0.125)) * 5.5), float2(0.5), _4170 - float2(0.5)) / _4297);
                                    float _4198 = _4196.y;
                                    _4196.y = mix(_4198, 1.0 - _4198, draw.options.z);
                                    float _4313 = dot(shadowImage.sample(shadowImageSmplr, _4196, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4313 < (_4144.z - _3749))
                                    {
                                        _4132 += _4313;
                                        _4131++;
                                    }
                                    _4130++;
                                    continue;
                                }
                                if (_4131 == 0)
                                {
                                    _4128 = 1.0;
                                    break;
                                }
                                float _4230 = _4144.z;
                                float _4235 = fast::clamp(1.14999997615814208984375 + (precise::max(_4230 - (_4132 / float(_4131)), 0.0) * (130.0 / _3528)), 1.14999997615814208984375, 7.5);
                                _4130 = 0;
                                float _4134 = 0.0;
                                for (;;)
                                {
                                    if (!(_4130 < 16))
                                    {
                                        break;
                                    }
                                    float _4316 = float(_4130);
                                    float _4322 = (_4316 * 2.3999631404876708984375) + _3536;
                                    float2 _4253 = _3747.xy + (fast::clamp(_4175 + ((float2(cos(_4322), sin(_4322)) * sqrt((_4316 + 0.5) * 0.0625)) * _4235), float2(0.5), _4170 - float2(0.5)) / _4297);
                                    float _4255 = _4253.y;
                                    _4253.y = mix(_4255, 1.0 - _4255, draw.options.z);
                                    if ((_4230 - _3749) > dot(shadowImage.sample(shadowImageSmplr, _4253, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4132 = 1.0;
                                    }
                                    else
                                    {
                                        _4132 = 0.0;
                                    }
                                    _4130++;
                                    _4134 += _4132;
                                    continue;
                                }
                                _4128 = 1.0 - (draw.cascadeShadow.data[13].z * (_4134 * 0.0625));
                                break;
                            } while(false);
                            _3518 = mix(_3925, _4128, _3728);
                            break;
                        }
                    }
                    _3518 = _3925;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = draw.shadow.w == 3.0;
                }
                if (!_3519)
                {
                    _3518 = 1.0;
                    break;
                }
                float _3771 = 1.0 - _3534;
                float _3780 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3771));
                float4 _3784 = draw.shadowView * float4(in.input_worldPosition + (_20 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3771))), 1.0);
                float _3786 = _3784.w;
                float3 _3788 = _3784.xyz / float3(_3786);
                if (_3786 <= 0.0)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = any(abs(_3788.xy) > float2(0.99500000476837158203125));
                }
                if (_3519)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = _3788.z < 0.0;
                }
                if (_3519)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = _3788.z > 1.0;
                }
                if (_3519)
                {
                    _3518 = 1.0;
                    break;
                }
                float2 _4335 = (_3788.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4330 = float2(_4335.x, 1.0 - _4335.y);
                }
                else
                {
                    _4330 = _4335;
                }
                uint2 _4354 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3816 = float2(1.0) / float2(float(_4354.x), float(_4354.y));
                _3520 = 0;
                _3522 = 0.0;
                _3521 = 0;
                for (;;)
                {
                    if (!(_3520 < 8))
                    {
                        break;
                    }
                    float _4364 = float(_3520);
                    float _4370 = (_4364 * 2.3999631404876708984375) + _3536;
                    float _4377 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4330 + (((float2(cos(_4370), sin(_4370)) * sqrt((_4364 + 0.5) * 0.125)) * 6.5) * _3816), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4377 < (_3788.z - _3780))
                    {
                        _3522 += _4377;
                        _3521++;
                    }
                    _3520++;
                    continue;
                }
                if (_3521 == 0)
                {
                    _3518 = 1.0;
                    break;
                }
                float _3855 = _3788.z;
                float _3864 = fast::clamp(1.25 + (precise::max(_3855 - (_3522 / float(_3521)), 0.0) * 140.0), 1.25, 8.5);
                _3520 = 0;
                _3523 = 0.0;
                for (;;)
                {
                    if (!(_3520 < 16))
                    {
                        break;
                    }
                    float _4380 = float(_3520);
                    float _4386 = (_4380 * 2.3999631404876708984375) + _3536;
                    if ((_3855 - _3780) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4330 + (((float2(cos(_4386), sin(_4386)) * sqrt((_4380 + 0.5) * 0.0625)) * _3864) * _3816), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3522 = 1.0;
                    }
                    else
                    {
                        _3522 = 0.0;
                    }
                    _3520++;
                    _3523 += _3522;
                    continue;
                }
                _3518 = 1.0 - (draw.shadow.y * (_3523 * 0.0625));
                break;
            } while(false);
            push = _3518;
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
    float3 _4406 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4410 = length(_4406);
    float _4418 = (draw.environment.data[1].w * _4410) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4421 = _4406 / float3(precise::max(_4410, 9.9999999747524270787835121154785e-07));
    _4456 = false;
    float3 _4457;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4456 = true;
            _4457 = draw.environment.data[1].xyz;
            break;
        }
        int _4458 = 0;
        float3 _4459;
        for (;;)
        {
            bool _4476_ladder_break = false;
            do
            {
                if (!(_4458 < int(draw.environment.data[0].w)))
                {
                    _4476_ladder_break = true;
                    break;
                }
                int _4487 = 2 * _4458;
                int _4488 = 4 + _4487;
                if (draw.environment.data[_4488].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4459 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4459 = draw.environment.data[_4488].xyz;
                }
                float _4511 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4456 = true;
                _4457 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4487].xyz * draw.environment.data[3].y) * ((1.0 - _4511) / powr(precise::max((1.0 + _4511) - ((2.0 * draw.environment.data[3].z) * dot(_4421, fast::normalize(_4459))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4476_ladder_break = true;
                break;
            } while(false);
            if (_4476_ladder_break)
            {
                break;
            }
            _4458++;
            continue;
        }
        if (_4456)
        {
            break;
        }
        _4456 = true;
        _4457 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4447 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_foliageWindFragment = float4(mix(mix(lit, _4457, float3(1.0 - exp((-_4418) * _4418))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4447) * _4447))) * alpha, alpha);
    return out;
}

