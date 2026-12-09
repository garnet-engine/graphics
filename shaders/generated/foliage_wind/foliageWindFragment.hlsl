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

cbuffer FoliageWindParameters_std140 : register(b9, space0)
{
    int parameters_mode : packoffset(c0);
    float parameters_swayAmplitude : packoffset(c0.y);
    float parameters_translucency : packoffset(c0.z);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 input_vertexColor;
static float3 input_worldNormal;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_foliageWindFragment;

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
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_foliageWindFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _4456 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float amp = max(parameters_swayAmplitude, 0.0199999995529651641845703125f) * max(draw_sceneEnv.data[0].w, 0.3499999940395355224609375f);
    float2 localUV = input_texcoord;
    bool _177 = parameters_mode < 1;
    float push;
    if (_177)
    {
        float _183 = clamp(1.0f - localUV.y, 0.0f, 1.0f);
        if (draw_sceneEnv.data[1].w > 0.00999999977648258209228515625f)
        {
            float2 delta = input_worldPosition.xz - draw_sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05f))) * (1.0f - smoothstep(0.0f, draw_sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875f;
        }
        else
        {
            push = 0.0f;
        }
        float2 _220 = localUV;
        _220.x = clamp(_220.x + ((((sin((draw_sceneEnv.data[0].x * 2.2000000476837158203125f) + (dot(input_worldPosition.xz, draw_sceneEnv.data[0].yz) * 0.449999988079071044921875f)) * 0.064999997615814208984375f) * amp) + push) * (_183 * _183)), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
        localUV = _220;
    }
    else
    {
        if (parameters_mode < 2)
        {
            float flutter = ((sin(((draw_sceneEnv.data[0].x * 2.599999904632568359375f) + (input_worldPosition.x * 0.699999988079071044921875f)) + (input_worldPosition.z * 0.5f)) * 0.0320000015199184417724609375f) * amp) * length(localUV - 0.5f.xx);
            localUV = clamp(localUV + float2(flutter, flutter * 0.60000002384185791015625f), 0.00200000009499490261077880859375f.xx, 0.99800002574920654296875f.xx);
        }
        else
        {
            float2 _262 = localUV;
            float _265 = clamp(1.0f - _262.y, 0.0f, 1.0f);
            _262.x = clamp(_262.x + (((sin(((draw_sceneEnv.data[0].x * 1.89999997615814208984375f) + (input_worldPosition.x * 0.60000002384185791015625f)) - (_265 * 3.2000000476837158203125f)) * 0.10999999940395355224609375f) * amp) * _265), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
            localUV = _262;
        }
    }
    float3 _2219 = float3(localUV, 1.0f);
    float _2223 = dot(draw_uvU.xyz, _2219);
    float _2227 = dot(draw_uvV.xyz, _2219);
    float2 _2216;
    if (draw_options.y > 0.0f)
    {
        _2216 = float2(_2223, 1.0f - _2227);
    }
    else
    {
        _2216 = float2(_2223, _2227);
    }
    float4 texel = base.Sample(_base_sampler, _2216);
    bool shadowed;
    if (draw_attributes.z > 0.0f)
    {
        shadowed = texel.w > 0.0f;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _345 = texel;
        float3 _350 = _345.xyz / _345.w.xxx;
        float4 _4563 = _345;
        _4563.x = _350.x;
        _4563.y = _350.y;
        _4563.z = _350.z;
        texel = _4563;
    }
    float alpha = (draw_tint.w * texel.w) * input_vertexColor.w;
    if (draw_material.x == 1.0f)
    {
        shadowed = alpha < draw_material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard;
    }
    float3 albedo_1 = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float3 albedo;
    if (_177)
    {
        albedo = albedo_1 * lerp(0.7200000286102294921875f, 0.959999978542327880859375f, clamp(1.0f - localUV.y, 0.0f, 1.0f));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 _20;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        _20 = normalize(input_worldNormal);
    }
    else
    {
        _20 = float3(0.0f, 1.0f, 0.0f);
    }
    float3 _433 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float3 _4540 = input_worldPosition;
    float3 _4541 = input_worldNormal;
    float2 _4542 = input_texcoord;
    float2 _4544 = input_texcoord1;
    float2 _4545 = input_texcoord2;
    float2 _4546 = input_texcoord3;
    float3 _2247;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2334 = abs(draw_lightmap.x) - 1.0f;
            float2 _2336;
            do
            {
                if (_2334 > 2.5f)
                {
                    _2336 = _4546;
                    break;
                }
                if (_2334 > 1.5f)
                {
                    _2336 = _4545;
                    break;
                }
                if (_2334 > 0.5f)
                {
                    _2336 = _4544;
                    break;
                }
                _2336 = _4542;
                break;
            } while(false);
            float2 _2320 = (_2336 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2359;
            if (draw_lightmap.x < 0.0f)
            {
                _2359 = float2(_2320.x, 1.0f - _2320.y);
            }
            else
            {
                _2359 = _2320;
            }
            _2247 = lightmapImage.Sample(_lightmapImage_sampler, _2359).xyz * draw_lightmap.y;
            break;
        }
        float3 _2248;
        if (dot(_4541, _4541) > 0.0f)
        {
            _2248 = normalize(_4541);
        }
        else
        {
            _2248 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _2395 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2399 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2408 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2410 = _2395 - 1;
            int _2412 = _2399 - 1;
            float3 _2415 = clamp((_4540 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2408), float(_2410), float(_2412));
            int _2419 = clamp(int(floor(_2415.x)), 0, _2408);
            int _2423 = clamp(int(floor(_2415.y)), 0, _2410);
            int _2427 = clamp(int(floor(_2415.z)), 0, _2412);
            int _2429 = min((_2419 + 1), _2408);
            int _2431 = min((_2423 + 1), _2410);
            int _2433 = min((_2427 + 1), _2412);
            float3 _2438 = _2415 - float3(float(_2419), float(_2423), float(_2427));
            int _2464 = (_2427 * _2395) + _2423;
            int _2460;
            if (draw_probeGrid.z > 0.5f)
            {
                _2460 = ((_2395 * _2399) - 1) - _2464;
            }
            else
            {
                _2460 = _2464;
            }
            int _2472 = _2419 * 7;
            float4 _2477 = probeVolumeImage.Load(int3(int2(_2472, _2460), 0));
            float4 _2484 = probeVolumeImage.Load(int3(int2(_2472 + 1, _2460), 0));
            float4 _2491 = probeVolumeImage.Load(int3(int2(_2472 + 2, _2460), 0));
            float4 _2498 = probeVolumeImage.Load(int3(int2(_2472 + 3, _2460), 0));
            float4 _2505 = probeVolumeImage.Load(int3(int2(_2472 + 4, _2460), 0));
            float4 _2512 = probeVolumeImage.Load(int3(int2(_2472 + 5, _2460), 0));
            float _2548 = 1.09254801273345947265625f * _2248.x;
            float3 _2578 = max(((((((((_2477.xyz * 0.2820949852466583251953125f) + (float3(_2477.w, _2484.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_2484.zw, _2491.x) * (0.48860299587249755859375f * _2248.z))) + (_2491.yzw * (0.48860299587249755859375f * _2248.x))) + (_2498.xyz * (_2548 * _2248.y))) + (float3(_2498.w, _2505.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_2505.zw, _2512.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_2512.yzw * (_2548 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_2472 + 6, _2460), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _2583 = (_2427 * _2395) + _2423;
            int _2579;
            if (draw_probeGrid.z > 0.5f)
            {
                _2579 = ((_2395 * _2399) - 1) - _2583;
            }
            else
            {
                _2579 = _2583;
            }
            int _2591 = _2429 * 7;
            float4 _2596 = probeVolumeImage.Load(int3(int2(_2591, _2579), 0));
            float4 _2603 = probeVolumeImage.Load(int3(int2(_2591 + 1, _2579), 0));
            float4 _2610 = probeVolumeImage.Load(int3(int2(_2591 + 2, _2579), 0));
            float4 _2617 = probeVolumeImage.Load(int3(int2(_2591 + 3, _2579), 0));
            float4 _2624 = probeVolumeImage.Load(int3(int2(_2591 + 4, _2579), 0));
            float4 _2631 = probeVolumeImage.Load(int3(int2(_2591 + 5, _2579), 0));
            float _2667 = 1.09254801273345947265625f * _2248.x;
            float3 _2697 = max(((((((((_2596.xyz * 0.2820949852466583251953125f) + (float3(_2596.w, _2603.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_2603.zw, _2610.x) * (0.48860299587249755859375f * _2248.z))) + (_2610.yzw * (0.48860299587249755859375f * _2248.x))) + (_2617.xyz * (_2667 * _2248.y))) + (float3(_2617.w, _2624.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_2624.zw, _2631.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_2631.yzw * (_2667 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_2591 + 6, _2579), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _2702 = (_2427 * _2395) + _2431;
            int _2698;
            if (draw_probeGrid.z > 0.5f)
            {
                _2698 = ((_2395 * _2399) - 1) - _2702;
            }
            else
            {
                _2698 = _2702;
            }
            int _2710 = _2419 * 7;
            float4 _2715 = probeVolumeImage.Load(int3(int2(_2710, _2698), 0));
            float4 _2722 = probeVolumeImage.Load(int3(int2(_2710 + 1, _2698), 0));
            float4 _2729 = probeVolumeImage.Load(int3(int2(_2710 + 2, _2698), 0));
            float4 _2736 = probeVolumeImage.Load(int3(int2(_2710 + 3, _2698), 0));
            float4 _2743 = probeVolumeImage.Load(int3(int2(_2710 + 4, _2698), 0));
            float4 _2750 = probeVolumeImage.Load(int3(int2(_2710 + 5, _2698), 0));
            float _2786 = 1.09254801273345947265625f * _2248.x;
            float3 _2816 = max(((((((((_2715.xyz * 0.2820949852466583251953125f) + (float3(_2715.w, _2722.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_2722.zw, _2729.x) * (0.48860299587249755859375f * _2248.z))) + (_2729.yzw * (0.48860299587249755859375f * _2248.x))) + (_2736.xyz * (_2786 * _2248.y))) + (float3(_2736.w, _2743.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_2743.zw, _2750.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_2750.yzw * (_2786 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_2710 + 6, _2698), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _2821 = (_2427 * _2395) + _2431;
            int _2817;
            if (draw_probeGrid.z > 0.5f)
            {
                _2817 = ((_2395 * _2399) - 1) - _2821;
            }
            else
            {
                _2817 = _2821;
            }
            int _2829 = _2429 * 7;
            float4 _2834 = probeVolumeImage.Load(int3(int2(_2829, _2817), 0));
            float4 _2841 = probeVolumeImage.Load(int3(int2(_2829 + 1, _2817), 0));
            float4 _2848 = probeVolumeImage.Load(int3(int2(_2829 + 2, _2817), 0));
            float4 _2855 = probeVolumeImage.Load(int3(int2(_2829 + 3, _2817), 0));
            float4 _2862 = probeVolumeImage.Load(int3(int2(_2829 + 4, _2817), 0));
            float4 _2869 = probeVolumeImage.Load(int3(int2(_2829 + 5, _2817), 0));
            float _2905 = 1.09254801273345947265625f * _2248.x;
            float3 _2935 = max(((((((((_2834.xyz * 0.2820949852466583251953125f) + (float3(_2834.w, _2841.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_2841.zw, _2848.x) * (0.48860299587249755859375f * _2248.z))) + (_2848.yzw * (0.48860299587249755859375f * _2248.x))) + (_2855.xyz * (_2905 * _2248.y))) + (float3(_2855.w, _2862.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_2862.zw, _2869.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_2869.yzw * (_2905 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_2829 + 6, _2817), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _2940 = (_2433 * _2395) + _2423;
            int _2936;
            if (draw_probeGrid.z > 0.5f)
            {
                _2936 = ((_2395 * _2399) - 1) - _2940;
            }
            else
            {
                _2936 = _2940;
            }
            int _2948 = _2419 * 7;
            float4 _2953 = probeVolumeImage.Load(int3(int2(_2948, _2936), 0));
            float4 _2960 = probeVolumeImage.Load(int3(int2(_2948 + 1, _2936), 0));
            float4 _2967 = probeVolumeImage.Load(int3(int2(_2948 + 2, _2936), 0));
            float4 _2974 = probeVolumeImage.Load(int3(int2(_2948 + 3, _2936), 0));
            float4 _2981 = probeVolumeImage.Load(int3(int2(_2948 + 4, _2936), 0));
            float4 _2988 = probeVolumeImage.Load(int3(int2(_2948 + 5, _2936), 0));
            float _3024 = 1.09254801273345947265625f * _2248.x;
            float3 _3054 = max(((((((((_2953.xyz * 0.2820949852466583251953125f) + (float3(_2953.w, _2960.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_2960.zw, _2967.x) * (0.48860299587249755859375f * _2248.z))) + (_2967.yzw * (0.48860299587249755859375f * _2248.x))) + (_2974.xyz * (_3024 * _2248.y))) + (float3(_2974.w, _2981.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_2981.zw, _2988.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_2988.yzw * (_3024 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_2948 + 6, _2936), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _3059 = (_2433 * _2395) + _2423;
            int _3055;
            if (draw_probeGrid.z > 0.5f)
            {
                _3055 = ((_2395 * _2399) - 1) - _3059;
            }
            else
            {
                _3055 = _3059;
            }
            int _3067 = _2429 * 7;
            float4 _3072 = probeVolumeImage.Load(int3(int2(_3067, _3055), 0));
            float4 _3079 = probeVolumeImage.Load(int3(int2(_3067 + 1, _3055), 0));
            float4 _3086 = probeVolumeImage.Load(int3(int2(_3067 + 2, _3055), 0));
            float4 _3093 = probeVolumeImage.Load(int3(int2(_3067 + 3, _3055), 0));
            float4 _3100 = probeVolumeImage.Load(int3(int2(_3067 + 4, _3055), 0));
            float4 _3107 = probeVolumeImage.Load(int3(int2(_3067 + 5, _3055), 0));
            float _3143 = 1.09254801273345947265625f * _2248.x;
            float3 _3173 = max(((((((((_3072.xyz * 0.2820949852466583251953125f) + (float3(_3072.w, _3079.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_3079.zw, _3086.x) * (0.48860299587249755859375f * _2248.z))) + (_3086.yzw * (0.48860299587249755859375f * _2248.x))) + (_3093.xyz * (_3143 * _2248.y))) + (float3(_3093.w, _3100.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_3100.zw, _3107.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_3107.yzw * (_3143 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_3067 + 6, _3055), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _3178 = (_2433 * _2395) + _2431;
            int _3174;
            if (draw_probeGrid.z > 0.5f)
            {
                _3174 = ((_2395 * _2399) - 1) - _3178;
            }
            else
            {
                _3174 = _3178;
            }
            int _3186 = _2419 * 7;
            float4 _3191 = probeVolumeImage.Load(int3(int2(_3186, _3174), 0));
            float4 _3198 = probeVolumeImage.Load(int3(int2(_3186 + 1, _3174), 0));
            float4 _3205 = probeVolumeImage.Load(int3(int2(_3186 + 2, _3174), 0));
            float4 _3212 = probeVolumeImage.Load(int3(int2(_3186 + 3, _3174), 0));
            float4 _3219 = probeVolumeImage.Load(int3(int2(_3186 + 4, _3174), 0));
            float4 _3226 = probeVolumeImage.Load(int3(int2(_3186 + 5, _3174), 0));
            float _3262 = 1.09254801273345947265625f * _2248.x;
            float3 _3292 = max(((((((((_3191.xyz * 0.2820949852466583251953125f) + (float3(_3191.w, _3198.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_3198.zw, _3205.x) * (0.48860299587249755859375f * _2248.z))) + (_3205.yzw * (0.48860299587249755859375f * _2248.x))) + (_3212.xyz * (_3262 * _2248.y))) + (float3(_3212.w, _3219.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_3219.zw, _3226.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_3226.yzw * (_3262 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_3186 + 6, _3174), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            int _3297 = (_2433 * _2395) + _2431;
            int _3293;
            if (draw_probeGrid.z > 0.5f)
            {
                _3293 = ((_2395 * _2399) - 1) - _3297;
            }
            else
            {
                _3293 = _3297;
            }
            int _3305 = _2429 * 7;
            float4 _3310 = probeVolumeImage.Load(int3(int2(_3305, _3293), 0));
            float4 _3317 = probeVolumeImage.Load(int3(int2(_3305 + 1, _3293), 0));
            float4 _3324 = probeVolumeImage.Load(int3(int2(_3305 + 2, _3293), 0));
            float4 _3331 = probeVolumeImage.Load(int3(int2(_3305 + 3, _3293), 0));
            float4 _3338 = probeVolumeImage.Load(int3(int2(_3305 + 4, _3293), 0));
            float4 _3345 = probeVolumeImage.Load(int3(int2(_3305 + 5, _3293), 0));
            float _3381 = 1.09254801273345947265625f * _2248.x;
            float3 _3411 = max(((((((((_3310.xyz * 0.2820949852466583251953125f) + (float3(_3310.w, _3317.xy) * (0.48860299587249755859375f * _2248.y))) + (float3(_3317.zw, _3324.x) * (0.48860299587249755859375f * _2248.z))) + (_3324.yzw * (0.48860299587249755859375f * _2248.x))) + (_3331.xyz * (_3381 * _2248.y))) + (float3(_3331.w, _3338.xy) * ((1.09254801273345947265625f * _2248.y) * _2248.z))) + (float3(_3338.zw, _3345.x) * (0.3153919875621795654296875f * (((3.0f * _2248.z) * _2248.z) - 1.0f)))) + (_3345.yzw * (_3381 * _2248.z))) + (probeVolumeImage.Load(int3(int2(_3305 + 6, _3293), 0)).xyz * (0.546274006366729736328125f * ((_2248.x * _2248.x) - (_2248.y * _2248.y)))), 0.0f.xxx);
            float3 _2448 = _2438.x.xxx;
            float3 _2454 = _2438.y.xxx;
            _2247 = lerp(lerp(lerp(_2578, _2697, _2448), lerp(_2816, _2935, _2448), _2454), lerp(lerp(_3054, _3173, _2448), lerp(_3292, _3411, _2448), _2454), _2438.z.xxx);
            break;
        }
        float3 _3415 = _2248 * _2248;
        float3 _3412;
        if (_2248.x >= 0.0f)
        {
            _3412 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _3412 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _3422 = _3412;
        if (_2248.y >= 0.0f)
        {
            _3412 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _3412 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _3430 = _3412;
        if (_2248.z >= 0.0f)
        {
            _3412 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _3412 = draw_diffuseProbe.data[5].xyz;
        }
        _2247 = draw_environment.data[0].xyz + (((_3422 * _3415.x) + (_3430 * _3415.y)) + (_3412 * _3415.z));
        break;
    } while(false);
    int _3449 = int(draw_environment.data[0].w);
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
        bool _3460 = draw_environment.data[_3455].w > 0.0f;
        if (_3460)
        {
            _3450 = draw_environment.data[_3455].xyz - input_worldPosition;
        }
        else
        {
            _3450 = draw_environment.data[_3455].xyz;
        }
        float _3469 = max(length(_3450), 9.9999999747524270787835121154785e-07f);
        float3 L = _3450 / _3469.xxx;
        if (_3460)
        {
            _3451 = max(1.0f - (_3469 / draw_environment.data[_3455].w), 0.0f);
        }
        else
        {
            _3451 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3451 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3454].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3454].xyz * _3451) * _3451;
        if (!shadowed)
        {
            _30 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _30 = false;
        }
        if (_30)
        {
            do
            {
                float _3534 = clamp(dot(_20, L), 0.0f, 1.0f);
                float _3536 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = draw_shadow.w == 5.0f;
                }
                if (_3519)
                {
                    int _3554 = int(draw_cascadeShadow.data[13].x);
                    if (_3554 < 2)
                    {
                        _3518 = 1.0f;
                        break;
                    }
                    float4x4 _3915 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3919 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3923 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3585 = 1.0f - _3534;
                    float3 _3589 = input_worldPosition + (_20 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3585)));
                    _3520 = 0;
                    for (;;)
                    {
                        if (!(_3520 < 3))
                        {
                            _3521 = -1;
                            _3522 = 0.0f;
                            break;
                        }
                        if (_3520 >= _3554)
                        {
                            _3521 = -1;
                            _3522 = 0.0f;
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
                        float4 _3614 = mul(_3524, float4(_3589, 1.0f));
                        float _3616 = _3614.w;
                        float3 _3618 = _3614.xyz / _3616.xxx;
                        if (_3616 > 0.0f)
                        {
                            _3519 = abs(_3618.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3519 = false;
                        }
                        if (_3519)
                        {
                            _3525 = abs(_3618.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3525 = false;
                        }
                        if (_3525)
                        {
                            _3526 = _3618.z >= 0.0f;
                        }
                        else
                        {
                            _3526 = false;
                        }
                        if (_3526)
                        {
                            _3527 = _3618.z <= 1.0f;
                        }
                        else
                        {
                            _3527 = false;
                        }
                        if (_3527)
                        {
                            _3521 = _3520;
                            _3522 = max(abs(_3618.x), abs(_3618.y));
                            break;
                        }
                        _3520++;
                        continue;
                    }
                    if (_3521 < 0)
                    {
                        _3518 = 1.0f;
                        break;
                    }
                    float _3668 = draw_cascadeShadow.data[14].z / float(_3554);
                    float _3673 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3585));
                    bool _3677 = _3521 == 0;
                    if (_3677)
                    {
                        _3523 = 1.0f;
                    }
                    else
                    {
                        if (_3521 == 1)
                        {
                            _3523 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3523 = 3.0f;
                        }
                    }
                    float _3687 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3585);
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
                    float4 _3707 = float4(draw_cascadeShadow.data[14].x + (float(_3521) * _3668), draw_cascadeShadow.data[14].y, _3668, draw_cascadeShadow.data[14].w);
                    float _3709 = _3673 * _3523;
                    do
                    {
                        float4 _3937 = mul(_3524, float4(input_worldPosition + (_20 * (_3687 * _3523)), 1.0f));
                        float _3939 = _3937.w;
                        float3 _3941 = _3937.xyz / _3939.xxx;
                        if (_3939 <= 0.0f)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            float2 _3945 = abs(_3941.xy);
                            _3926 = any(bool2(_3945.x > 0.99500000476837158203125f.xx.x, _3945.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3926)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            _3926 = _3941.z < 0.0f;
                        }
                        if (_3926)
                        {
                            _3926 = true;
                        }
                        else
                        {
                            _3926 = _3941.z > 1.0f;
                        }
                        if (_3926)
                        {
                            _3925 = 1.0f;
                            break;
                        }
                        uint _4087_dummy_parameter;
                        uint2 _4087 = spvTextureSize(shadowImage, uint(0), _4087_dummy_parameter);
                        float2 _4094 = float2(float(_4087.x), float(_4087.y));
                        float2 _3967 = _3707.zw * _4094;
                        float2 _3972 = ((_3941.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3967;
                        int _3927 = 0;
                        float _3929 = 0.0f;
                        int _3928 = 0;
                        for (;;)
                        {
                            if (!(_3927 < 8))
                            {
                                break;
                            }
                            float _4097 = float(_3927);
                            float _4103 = (_4097 * 2.3999631404876708984375f) + _3536;
                            float2 _3993 = _3707.xy + (clamp(_3972 + ((float2(cos(_4103), sin(_4103)) * sqrt((_4097 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3967 - 0.5f.xx) / _4094);
                            float _3995 = _3993.y;
                            _3993.y = lerp(_3995, 1.0f - _3995, draw_options.z);
                            float _4110 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3993, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _3925 = 1.0f;
                            break;
                        }
                        float _4027 = _3941.z;
                        float _4032 = clamp(1.14999997615814208984375f + (max(_4027 - (_3929 / float(_3928)), 0.0f) * (130.0f / _3523)), 1.14999997615814208984375f, 7.5f);
                        _3927 = 0;
                        float _3931 = 0.0f;
                        for (;;)
                        {
                            if (!(_3927 < 16))
                            {
                                break;
                            }
                            float _4113 = float(_3927);
                            float _4119 = (_4113 * 2.3999631404876708984375f) + _3536;
                            float2 _4050 = _3707.xy + (clamp(_3972 + ((float2(cos(_4119), sin(_4119)) * sqrt((_4113 + 0.5f) * 0.0625f)) * _4032), 0.5f.xx, _3967 - 0.5f.xx) / _4094);
                            float _4052 = _4050.y;
                            _4050.y = lerp(_4052, 1.0f - _4052, draw_options.z);
                            if ((_4027 - _3709) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4050, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3929 = 1.0f;
                            }
                            else
                            {
                                _3929 = 0.0f;
                            }
                            _3927++;
                            _3931 += _3929;
                            continue;
                        }
                        _3925 = 1.0f - (draw_cascadeShadow.data[13].z * (_3931 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3519 = (_3521 + 1) < _3554;
                    }
                    else
                    {
                        _3519 = false;
                    }
                    if (_3519)
                    {
                        float _3728 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3522);
                        if (_3728 > 0.0f)
                        {
                            int _3732 = _3521 + 1;
                            bool _3733 = _3732 == 1;
                            if (_3733)
                            {
                                _3528 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3528 = 3.0f;
                            }
                            if (_3733)
                            {
                                _3529 = _3919;
                            }
                            else
                            {
                                _3529 = _3923;
                            }
                            float4 _3747 = float4(draw_cascadeShadow.data[14].x + (float(_3732) * _3668), draw_cascadeShadow.data[14].y, _3668, draw_cascadeShadow.data[14].w);
                            float _3749 = _3673 * _3528;
                            do
                            {
                                float4 _4140 = mul(_3529, float4(input_worldPosition + (_20 * (_3687 * _3528)), 1.0f));
                                float _4142 = _4140.w;
                                float3 _4144 = _4140.xyz / _4142.xxx;
                                if (_4142 <= 0.0f)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    float2 _4148 = abs(_4144.xy);
                                    _4129 = any(bool2(_4148.x > 0.99500000476837158203125f.xx.x, _4148.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_4129)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    _4129 = _4144.z < 0.0f;
                                }
                                if (_4129)
                                {
                                    _4129 = true;
                                }
                                else
                                {
                                    _4129 = _4144.z > 1.0f;
                                }
                                if (_4129)
                                {
                                    _4128 = 1.0f;
                                    break;
                                }
                                uint _4290_dummy_parameter;
                                uint2 _4290 = spvTextureSize(shadowImage, uint(0), _4290_dummy_parameter);
                                float2 _4297 = float2(float(_4290.x), float(_4290.y));
                                float2 _4170 = _3747.zw * _4297;
                                float2 _4175 = ((_4144.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4170;
                                int _4130 = 0;
                                float _4132 = 0.0f;
                                int _4131 = 0;
                                for (;;)
                                {
                                    if (!(_4130 < 8))
                                    {
                                        break;
                                    }
                                    float _4300 = float(_4130);
                                    float _4306 = (_4300 * 2.3999631404876708984375f) + _3536;
                                    float2 _4196 = _3747.xy + (clamp(_4175 + ((float2(cos(_4306), sin(_4306)) * sqrt((_4300 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4170 - 0.5f.xx) / _4297);
                                    float _4198 = _4196.y;
                                    _4196.y = lerp(_4198, 1.0f - _4198, draw_options.z);
                                    float _4313 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4196, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _4128 = 1.0f;
                                    break;
                                }
                                float _4230 = _4144.z;
                                float _4235 = clamp(1.14999997615814208984375f + (max(_4230 - (_4132 / float(_4131)), 0.0f) * (130.0f / _3528)), 1.14999997615814208984375f, 7.5f);
                                _4130 = 0;
                                float _4134 = 0.0f;
                                for (;;)
                                {
                                    if (!(_4130 < 16))
                                    {
                                        break;
                                    }
                                    float _4316 = float(_4130);
                                    float _4322 = (_4316 * 2.3999631404876708984375f) + _3536;
                                    float2 _4253 = _3747.xy + (clamp(_4175 + ((float2(cos(_4322), sin(_4322)) * sqrt((_4316 + 0.5f) * 0.0625f)) * _4235), 0.5f.xx, _4170 - 0.5f.xx) / _4297);
                                    float _4255 = _4253.y;
                                    _4253.y = lerp(_4255, 1.0f - _4255, draw_options.z);
                                    if ((_4230 - _3749) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4253, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4132 = 1.0f;
                                    }
                                    else
                                    {
                                        _4132 = 0.0f;
                                    }
                                    _4130++;
                                    _4134 += _4132;
                                    continue;
                                }
                                _4128 = 1.0f - (draw_cascadeShadow.data[13].z * (_4134 * 0.0625f));
                                break;
                            } while(false);
                            _3518 = lerp(_3925, _4128, _3728);
                            break;
                        }
                    }
                    _3518 = _3925;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = draw_shadow.w == 3.0f;
                }
                if (!_3519)
                {
                    _3518 = 1.0f;
                    break;
                }
                float _3771 = 1.0f - _3534;
                float _3780 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3771));
                float4 _3784 = mul(draw_shadowView, float4(input_worldPosition + (_20 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3771))), 1.0f));
                float _3786 = _3784.w;
                float3 _3788 = _3784.xyz / _3786.xxx;
                if (_3786 <= 0.0f)
                {
                    _3519 = true;
                }
                else
                {
                    float2 _3792 = abs(_3788.xy);
                    _3519 = any(bool2(_3792.x > 0.99500000476837158203125f.xx.x, _3792.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3519)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = _3788.z < 0.0f;
                }
                if (_3519)
                {
                    _3519 = true;
                }
                else
                {
                    _3519 = _3788.z > 1.0f;
                }
                if (_3519)
                {
                    _3518 = 1.0f;
                    break;
                }
                float2 _4335 = (_3788.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4330 = float2(_4335.x, 1.0f - _4335.y);
                }
                else
                {
                    _4330 = _4335;
                }
                uint _4354_dummy_parameter;
                uint2 _4354 = spvTextureSize(shadowImage, uint(0), _4354_dummy_parameter);
                float2 _3816 = 1.0f.xx / float2(float(_4354.x), float(_4354.y));
                _3520 = 0;
                _3522 = 0.0f;
                _3521 = 0;
                for (;;)
                {
                    if (!(_3520 < 8))
                    {
                        break;
                    }
                    float _4364 = float(_3520);
                    float _4370 = (_4364 * 2.3999631404876708984375f) + _3536;
                    float _4377 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4330 + (((float2(cos(_4370), sin(_4370)) * sqrt((_4364 + 0.5f) * 0.125f)) * 6.5f) * _3816), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _3518 = 1.0f;
                    break;
                }
                float _3855 = _3788.z;
                float _3864 = clamp(1.25f + (max(_3855 - (_3522 / float(_3521)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3520 = 0;
                _3523 = 0.0f;
                for (;;)
                {
                    if (!(_3520 < 16))
                    {
                        break;
                    }
                    float _4380 = float(_3520);
                    float _4386 = (_4380 * 2.3999631404876708984375f) + _3536;
                    if ((_3855 - _3780) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4330 + (((float2(cos(_4386), sin(_4386)) * sqrt((_4380 + 0.5f) * 0.0625f)) * _3864) * _3816), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3522 = 1.0f;
                    }
                    else
                    {
                        _3522 = 0.0f;
                    }
                    _3520++;
                    _3523 += _3522;
                    continue;
                }
                _3518 = 1.0f - (draw_shadow.y * (_3523 * 0.0625f));
                break;
            } while(false);
            push = _3518;
            shadowed = true;
        }
        else
        {
            push = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_20, L) + 0.3499999940395355224609375f) * 0.740740716457366943359375f, 0.0f) + (pow(clamp(dot(_433, -L), 0.0f, 1.0f), 2.5f) * parameters_translucency))) * push);
        continue;
    }
    float3 _4406 = input_worldPosition - draw_environment.data[2].xyz;
    float _4410 = length(_4406);
    float _4418 = (draw_environment.data[1].w * _4410) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4421 = _4406 / max(_4410, 9.9999999747524270787835121154785e-07f).xxx;
    _4456 = false;
    float3 _4457;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4456 = true;
            _4457 = draw_environment.data[1].xyz;
            break;
        }
        int _4458 = 0;
        float3 _4459;
        for (;;)
        {
            bool _4476_ladder_break = false;
            do
            {
                if (!(_4458 < int(draw_environment.data[0].w)))
                {
                    _4476_ladder_break = true;
                    break;
                }
                int _4487 = 2 * _4458;
                int _4488 = 4 + _4487;
                if (draw_environment.data[_4488].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4459 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4459 = draw_environment.data[_4488].xyz;
                }
                float _4511 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4456 = true;
                _4457 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4487].xyz * draw_environment.data[3].y) * ((1.0f - _4511) / pow(max((1.0f + _4511) - ((2.0f * draw_environment.data[3].z) * dot(_4421, normalize(_4459))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _4457 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4447 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_foliageWindFragment = float4(lerp(lerp(lit, _4457, (1.0f - exp((-_4418) * _4418)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4447) * _4447)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_foliageWindFragment = entryPointParam_foliageWindFragment;
    return stage_output;
}
