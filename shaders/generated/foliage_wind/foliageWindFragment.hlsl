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
    bool _4324 = false;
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
    float3 _2140 = float3(localUV, 1.0f);
    float _2144 = dot(draw_uvU.xyz, _2140);
    float _2148 = dot(draw_uvV.xyz, _2140);
    float2 _2137;
    if (draw_options.y > 0.0f)
    {
        _2137 = float2(_2144, 1.0f - _2148);
    }
    else
    {
        _2137 = float2(_2144, _2148);
    }
    float4 texel = base.Sample(_base_sampler, _2137);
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
        float4 _4431 = _345;
        _4431.x = _350.x;
        _4431.y = _350.y;
        _4431.z = _350.z;
        texel = _4431;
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
    float3 _4408 = input_worldPosition;
    float3 _4409 = input_worldNormal;
    float2 _4410 = input_texcoord;
    float2 _4412 = input_texcoord1;
    float2 _4413 = input_texcoord2;
    float2 _4414 = input_texcoord3;
    float3 _2168;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2232 = abs(draw_lightmap.x) - 1.0f;
            float2 _2234;
            do
            {
                if (_2232 > 2.5f)
                {
                    _2234 = _4414;
                    break;
                }
                if (_2232 > 1.5f)
                {
                    _2234 = _4413;
                    break;
                }
                if (_2232 > 0.5f)
                {
                    _2234 = _4412;
                    break;
                }
                _2234 = _4410;
                break;
            } while(false);
            float2 _2218 = (_2234 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2257;
            if (draw_lightmap.x < 0.0f)
            {
                _2257 = float2(_2218.x, 1.0f - _2218.y);
            }
            else
            {
                _2257 = _2218;
            }
            _2168 = lightmapImage.Sample(_lightmapImage_sampler, _2257).xyz * draw_lightmap.y;
            break;
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            float3 _2169;
            if (dot(_4409, _4409) > 0.0f)
            {
                _2169 = normalize(_4409);
            }
            else
            {
                _2169 = float3(0.0f, 1.0f, 0.0f);
            }
            int _2293 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2297 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2306 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2308 = _2293 - 1;
            int _2310 = _2297 - 1;
            float3 _2313 = clamp((_4408 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2306), float(_2308), float(_2310));
            int _2317 = clamp(int(floor(_2313.x)), 0, _2306);
            int _2321 = clamp(int(floor(_2313.y)), 0, _2308);
            int _2325 = clamp(int(floor(_2313.z)), 0, _2310);
            int _2327 = min((_2317 + 1), _2306);
            int _2329 = min((_2321 + 1), _2308);
            int _2331 = min((_2325 + 1), _2310);
            float3 _2336 = _2313 - float3(float(_2317), float(_2321), float(_2325));
            int _2362 = (_2325 * _2293) + _2321;
            int _2358;
            if (draw_probeGrid.z > 0.5f)
            {
                _2358 = ((_2293 * _2297) - 1) - _2362;
            }
            else
            {
                _2358 = _2362;
            }
            int _2370 = _2317 * 7;
            float4 _2375 = probeVolumeImage.Load(int3(int2(_2370, _2358), 0));
            float4 _2382 = probeVolumeImage.Load(int3(int2(_2370 + 1, _2358), 0));
            float4 _2389 = probeVolumeImage.Load(int3(int2(_2370 + 2, _2358), 0));
            float4 _2396 = probeVolumeImage.Load(int3(int2(_2370 + 3, _2358), 0));
            float4 _2403 = probeVolumeImage.Load(int3(int2(_2370 + 4, _2358), 0));
            float4 _2410 = probeVolumeImage.Load(int3(int2(_2370 + 5, _2358), 0));
            float _2446 = 1.09254801273345947265625f * _2169.x;
            float3 _2476 = max(((((((((_2375.xyz * 0.2820949852466583251953125f) + (float3(_2375.w, _2382.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2382.zw, _2389.x) * (0.48860299587249755859375f * _2169.z))) + (_2389.yzw * (0.48860299587249755859375f * _2169.x))) + (_2396.xyz * (_2446 * _2169.y))) + (float3(_2396.w, _2403.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2403.zw, _2410.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_2410.yzw * (_2446 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2370 + 6, _2358), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _2481 = (_2325 * _2293) + _2321;
            int _2477;
            if (draw_probeGrid.z > 0.5f)
            {
                _2477 = ((_2293 * _2297) - 1) - _2481;
            }
            else
            {
                _2477 = _2481;
            }
            int _2489 = _2327 * 7;
            float4 _2494 = probeVolumeImage.Load(int3(int2(_2489, _2477), 0));
            float4 _2501 = probeVolumeImage.Load(int3(int2(_2489 + 1, _2477), 0));
            float4 _2508 = probeVolumeImage.Load(int3(int2(_2489 + 2, _2477), 0));
            float4 _2515 = probeVolumeImage.Load(int3(int2(_2489 + 3, _2477), 0));
            float4 _2522 = probeVolumeImage.Load(int3(int2(_2489 + 4, _2477), 0));
            float4 _2529 = probeVolumeImage.Load(int3(int2(_2489 + 5, _2477), 0));
            float _2565 = 1.09254801273345947265625f * _2169.x;
            float3 _2595 = max(((((((((_2494.xyz * 0.2820949852466583251953125f) + (float3(_2494.w, _2501.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2501.zw, _2508.x) * (0.48860299587249755859375f * _2169.z))) + (_2508.yzw * (0.48860299587249755859375f * _2169.x))) + (_2515.xyz * (_2565 * _2169.y))) + (float3(_2515.w, _2522.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2522.zw, _2529.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_2529.yzw * (_2565 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2489 + 6, _2477), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _2600 = (_2325 * _2293) + _2329;
            int _2596;
            if (draw_probeGrid.z > 0.5f)
            {
                _2596 = ((_2293 * _2297) - 1) - _2600;
            }
            else
            {
                _2596 = _2600;
            }
            int _2608 = _2317 * 7;
            float4 _2613 = probeVolumeImage.Load(int3(int2(_2608, _2596), 0));
            float4 _2620 = probeVolumeImage.Load(int3(int2(_2608 + 1, _2596), 0));
            float4 _2627 = probeVolumeImage.Load(int3(int2(_2608 + 2, _2596), 0));
            float4 _2634 = probeVolumeImage.Load(int3(int2(_2608 + 3, _2596), 0));
            float4 _2641 = probeVolumeImage.Load(int3(int2(_2608 + 4, _2596), 0));
            float4 _2648 = probeVolumeImage.Load(int3(int2(_2608 + 5, _2596), 0));
            float _2684 = 1.09254801273345947265625f * _2169.x;
            float3 _2714 = max(((((((((_2613.xyz * 0.2820949852466583251953125f) + (float3(_2613.w, _2620.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2620.zw, _2627.x) * (0.48860299587249755859375f * _2169.z))) + (_2627.yzw * (0.48860299587249755859375f * _2169.x))) + (_2634.xyz * (_2684 * _2169.y))) + (float3(_2634.w, _2641.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2641.zw, _2648.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_2648.yzw * (_2684 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2608 + 6, _2596), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _2719 = (_2325 * _2293) + _2329;
            int _2715;
            if (draw_probeGrid.z > 0.5f)
            {
                _2715 = ((_2293 * _2297) - 1) - _2719;
            }
            else
            {
                _2715 = _2719;
            }
            int _2727 = _2327 * 7;
            float4 _2732 = probeVolumeImage.Load(int3(int2(_2727, _2715), 0));
            float4 _2739 = probeVolumeImage.Load(int3(int2(_2727 + 1, _2715), 0));
            float4 _2746 = probeVolumeImage.Load(int3(int2(_2727 + 2, _2715), 0));
            float4 _2753 = probeVolumeImage.Load(int3(int2(_2727 + 3, _2715), 0));
            float4 _2760 = probeVolumeImage.Load(int3(int2(_2727 + 4, _2715), 0));
            float4 _2767 = probeVolumeImage.Load(int3(int2(_2727 + 5, _2715), 0));
            float _2803 = 1.09254801273345947265625f * _2169.x;
            float3 _2833 = max(((((((((_2732.xyz * 0.2820949852466583251953125f) + (float3(_2732.w, _2739.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2739.zw, _2746.x) * (0.48860299587249755859375f * _2169.z))) + (_2746.yzw * (0.48860299587249755859375f * _2169.x))) + (_2753.xyz * (_2803 * _2169.y))) + (float3(_2753.w, _2760.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2760.zw, _2767.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_2767.yzw * (_2803 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2727 + 6, _2715), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _2838 = (_2331 * _2293) + _2321;
            int _2834;
            if (draw_probeGrid.z > 0.5f)
            {
                _2834 = ((_2293 * _2297) - 1) - _2838;
            }
            else
            {
                _2834 = _2838;
            }
            int _2846 = _2317 * 7;
            float4 _2851 = probeVolumeImage.Load(int3(int2(_2846, _2834), 0));
            float4 _2858 = probeVolumeImage.Load(int3(int2(_2846 + 1, _2834), 0));
            float4 _2865 = probeVolumeImage.Load(int3(int2(_2846 + 2, _2834), 0));
            float4 _2872 = probeVolumeImage.Load(int3(int2(_2846 + 3, _2834), 0));
            float4 _2879 = probeVolumeImage.Load(int3(int2(_2846 + 4, _2834), 0));
            float4 _2886 = probeVolumeImage.Load(int3(int2(_2846 + 5, _2834), 0));
            float _2922 = 1.09254801273345947265625f * _2169.x;
            float3 _2952 = max(((((((((_2851.xyz * 0.2820949852466583251953125f) + (float3(_2851.w, _2858.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2858.zw, _2865.x) * (0.48860299587249755859375f * _2169.z))) + (_2865.yzw * (0.48860299587249755859375f * _2169.x))) + (_2872.xyz * (_2922 * _2169.y))) + (float3(_2872.w, _2879.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2879.zw, _2886.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_2886.yzw * (_2922 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2846 + 6, _2834), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _2957 = (_2331 * _2293) + _2321;
            int _2953;
            if (draw_probeGrid.z > 0.5f)
            {
                _2953 = ((_2293 * _2297) - 1) - _2957;
            }
            else
            {
                _2953 = _2957;
            }
            int _2965 = _2327 * 7;
            float4 _2970 = probeVolumeImage.Load(int3(int2(_2965, _2953), 0));
            float4 _2977 = probeVolumeImage.Load(int3(int2(_2965 + 1, _2953), 0));
            float4 _2984 = probeVolumeImage.Load(int3(int2(_2965 + 2, _2953), 0));
            float4 _2991 = probeVolumeImage.Load(int3(int2(_2965 + 3, _2953), 0));
            float4 _2998 = probeVolumeImage.Load(int3(int2(_2965 + 4, _2953), 0));
            float4 _3005 = probeVolumeImage.Load(int3(int2(_2965 + 5, _2953), 0));
            float _3041 = 1.09254801273345947265625f * _2169.x;
            float3 _3071 = max(((((((((_2970.xyz * 0.2820949852466583251953125f) + (float3(_2970.w, _2977.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_2977.zw, _2984.x) * (0.48860299587249755859375f * _2169.z))) + (_2984.yzw * (0.48860299587249755859375f * _2169.x))) + (_2991.xyz * (_3041 * _2169.y))) + (float3(_2991.w, _2998.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_2998.zw, _3005.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_3005.yzw * (_3041 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_2965 + 6, _2953), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _3076 = (_2331 * _2293) + _2329;
            int _3072;
            if (draw_probeGrid.z > 0.5f)
            {
                _3072 = ((_2293 * _2297) - 1) - _3076;
            }
            else
            {
                _3072 = _3076;
            }
            int _3084 = _2317 * 7;
            float4 _3089 = probeVolumeImage.Load(int3(int2(_3084, _3072), 0));
            float4 _3096 = probeVolumeImage.Load(int3(int2(_3084 + 1, _3072), 0));
            float4 _3103 = probeVolumeImage.Load(int3(int2(_3084 + 2, _3072), 0));
            float4 _3110 = probeVolumeImage.Load(int3(int2(_3084 + 3, _3072), 0));
            float4 _3117 = probeVolumeImage.Load(int3(int2(_3084 + 4, _3072), 0));
            float4 _3124 = probeVolumeImage.Load(int3(int2(_3084 + 5, _3072), 0));
            float _3160 = 1.09254801273345947265625f * _2169.x;
            float3 _3190 = max(((((((((_3089.xyz * 0.2820949852466583251953125f) + (float3(_3089.w, _3096.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_3096.zw, _3103.x) * (0.48860299587249755859375f * _2169.z))) + (_3103.yzw * (0.48860299587249755859375f * _2169.x))) + (_3110.xyz * (_3160 * _2169.y))) + (float3(_3110.w, _3117.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_3117.zw, _3124.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_3124.yzw * (_3160 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_3084 + 6, _3072), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            int _3195 = (_2331 * _2293) + _2329;
            int _3191;
            if (draw_probeGrid.z > 0.5f)
            {
                _3191 = ((_2293 * _2297) - 1) - _3195;
            }
            else
            {
                _3191 = _3195;
            }
            int _3203 = _2327 * 7;
            float4 _3208 = probeVolumeImage.Load(int3(int2(_3203, _3191), 0));
            float4 _3215 = probeVolumeImage.Load(int3(int2(_3203 + 1, _3191), 0));
            float4 _3222 = probeVolumeImage.Load(int3(int2(_3203 + 2, _3191), 0));
            float4 _3229 = probeVolumeImage.Load(int3(int2(_3203 + 3, _3191), 0));
            float4 _3236 = probeVolumeImage.Load(int3(int2(_3203 + 4, _3191), 0));
            float4 _3243 = probeVolumeImage.Load(int3(int2(_3203 + 5, _3191), 0));
            float _3279 = 1.09254801273345947265625f * _2169.x;
            float3 _3309 = max(((((((((_3208.xyz * 0.2820949852466583251953125f) + (float3(_3208.w, _3215.xy) * (0.48860299587249755859375f * _2169.y))) + (float3(_3215.zw, _3222.x) * (0.48860299587249755859375f * _2169.z))) + (_3222.yzw * (0.48860299587249755859375f * _2169.x))) + (_3229.xyz * (_3279 * _2169.y))) + (float3(_3229.w, _3236.xy) * ((1.09254801273345947265625f * _2169.y) * _2169.z))) + (float3(_3236.zw, _3243.x) * (0.3153919875621795654296875f * (((3.0f * _2169.z) * _2169.z) - 1.0f)))) + (_3243.yzw * (_3279 * _2169.z))) + (probeVolumeImage.Load(int3(int2(_3203 + 6, _3191), 0)).xyz * (0.546274006366729736328125f * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), 0.0f.xxx);
            float3 _2346 = _2336.x.xxx;
            float3 _2352 = _2336.y.xxx;
            _2168 = lerp(lerp(lerp(_2476, _2595, _2346), lerp(_2714, _2833, _2346), _2352), lerp(lerp(_2952, _3071, _2346), lerp(_3190, _3309, _2346), _2352), _2336.z.xxx);
            break;
        }
        _2168 = draw_environment.data[0].xyz;
        break;
    } while(false);
    int _3317 = int(draw_environment.data[0].w);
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
        bool _3328 = draw_environment.data[_3323].w > 0.0f;
        if (_3328)
        {
            _3318 = draw_environment.data[_3323].xyz - input_worldPosition;
        }
        else
        {
            _3318 = draw_environment.data[_3323].xyz;
        }
        float _3337 = max(length(_3318), 9.9999999747524270787835121154785e-07f);
        float3 L = _3318 / _3337.xxx;
        if (_3328)
        {
            _3319 = max(1.0f - (_3337 / draw_environment.data[_3323].w), 0.0f);
        }
        else
        {
            _3319 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3319 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3322].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3322].xyz * _3319) * _3319;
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
                float _3402 = clamp(dot(_20, L), 0.0f, 1.0f);
                float _3404 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw_shadow.w == 5.0f;
                }
                if (_3387)
                {
                    int _3422 = int(draw_cascadeShadow.data[13].x);
                    if (_3422 < 2)
                    {
                        _3386 = 1.0f;
                        break;
                    }
                    float4x4 _3783 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3787 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3791 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3453 = 1.0f - _3402;
                    float3 _3457 = input_worldPosition + (_20 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3453)));
                    _3388 = 0;
                    for (;;)
                    {
                        if (!(_3388 < 3))
                        {
                            _3389 = -1;
                            _3390 = 0.0f;
                            break;
                        }
                        if (_3388 >= _3422)
                        {
                            _3389 = -1;
                            _3390 = 0.0f;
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
                        float4 _3482 = mul(_3392, float4(_3457, 1.0f));
                        float _3484 = _3482.w;
                        float3 _3486 = _3482.xyz / _3484.xxx;
                        if (_3484 > 0.0f)
                        {
                            _3387 = abs(_3486.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3387 = false;
                        }
                        if (_3387)
                        {
                            _3393 = abs(_3486.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3393 = false;
                        }
                        if (_3393)
                        {
                            _3394 = _3486.z >= 0.0f;
                        }
                        else
                        {
                            _3394 = false;
                        }
                        if (_3394)
                        {
                            _3395 = _3486.z <= 1.0f;
                        }
                        else
                        {
                            _3395 = false;
                        }
                        if (_3395)
                        {
                            _3389 = _3388;
                            _3390 = max(abs(_3486.x), abs(_3486.y));
                            break;
                        }
                        _3388++;
                        continue;
                    }
                    if (_3389 < 0)
                    {
                        _3386 = 1.0f;
                        break;
                    }
                    float _3536 = draw_cascadeShadow.data[14].z / float(_3422);
                    float _3541 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3453));
                    bool _3545 = _3389 == 0;
                    if (_3545)
                    {
                        _3391 = 1.0f;
                    }
                    else
                    {
                        if (_3389 == 1)
                        {
                            _3391 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3391 = 3.0f;
                        }
                    }
                    float _3555 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3453);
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
                    float4 _3575 = float4(draw_cascadeShadow.data[14].x + (float(_3389) * _3536), draw_cascadeShadow.data[14].y, _3536, draw_cascadeShadow.data[14].w);
                    float _3577 = _3541 * _3391;
                    do
                    {
                        float4 _3805 = mul(_3392, float4(input_worldPosition + (_20 * (_3555 * _3391)), 1.0f));
                        float _3807 = _3805.w;
                        float3 _3809 = _3805.xyz / _3807.xxx;
                        if (_3807 <= 0.0f)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            float2 _3813 = abs(_3809.xy);
                            _3794 = any(bool2(_3813.x > 0.99500000476837158203125f.xx.x, _3813.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z < 0.0f;
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z > 1.0f;
                        }
                        if (_3794)
                        {
                            _3793 = 1.0f;
                            break;
                        }
                        uint _3955_dummy_parameter;
                        uint2 _3955 = spvTextureSize(shadowImage, uint(0), _3955_dummy_parameter);
                        float2 _3962 = float2(float(_3955.x), float(_3955.y));
                        float2 _3835 = _3575.zw * _3962;
                        float2 _3840 = ((_3809.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3835;
                        int _3795 = 0;
                        float _3797 = 0.0f;
                        int _3796 = 0;
                        for (;;)
                        {
                            if (!(_3795 < 8))
                            {
                                break;
                            }
                            float _3965 = float(_3795);
                            float _3971 = (_3965 * 2.3999631404876708984375f) + _3404;
                            float2 _3861 = _3575.xy + (clamp(_3840 + ((float2(cos(_3971), sin(_3971)) * sqrt((_3965 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3835 - 0.5f.xx) / _3962);
                            float _3863 = _3861.y;
                            _3861.y = lerp(_3863, 1.0f - _3863, draw_options.z);
                            float _3978 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3861, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                            _3793 = 1.0f;
                            break;
                        }
                        float _3895 = _3809.z;
                        float _3900 = clamp(1.14999997615814208984375f + (max(_3895 - (_3797 / float(_3796)), 0.0f) * (130.0f / _3391)), 1.14999997615814208984375f, 7.5f);
                        _3795 = 0;
                        float _3799 = 0.0f;
                        for (;;)
                        {
                            if (!(_3795 < 16))
                            {
                                break;
                            }
                            float _3981 = float(_3795);
                            float _3987 = (_3981 * 2.3999631404876708984375f) + _3404;
                            float2 _3918 = _3575.xy + (clamp(_3840 + ((float2(cos(_3987), sin(_3987)) * sqrt((_3981 + 0.5f) * 0.0625f)) * _3900), 0.5f.xx, _3835 - 0.5f.xx) / _3962);
                            float _3920 = _3918.y;
                            _3918.y = lerp(_3920, 1.0f - _3920, draw_options.z);
                            if ((_3895 - _3577) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3918, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3797 = 1.0f;
                            }
                            else
                            {
                                _3797 = 0.0f;
                            }
                            _3795++;
                            _3799 += _3797;
                            continue;
                        }
                        _3793 = 1.0f - (draw_cascadeShadow.data[13].z * (_3799 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3387 = (_3389 + 1) < _3422;
                    }
                    else
                    {
                        _3387 = false;
                    }
                    if (_3387)
                    {
                        float _3596 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3390);
                        if (_3596 > 0.0f)
                        {
                            int _3600 = _3389 + 1;
                            bool _3601 = _3600 == 1;
                            if (_3601)
                            {
                                _3396 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3396 = 3.0f;
                            }
                            if (_3601)
                            {
                                _3397 = _3787;
                            }
                            else
                            {
                                _3397 = _3791;
                            }
                            float4 _3615 = float4(draw_cascadeShadow.data[14].x + (float(_3600) * _3536), draw_cascadeShadow.data[14].y, _3536, draw_cascadeShadow.data[14].w);
                            float _3617 = _3541 * _3396;
                            do
                            {
                                float4 _4008 = mul(_3397, float4(input_worldPosition + (_20 * (_3555 * _3396)), 1.0f));
                                float _4010 = _4008.w;
                                float3 _4012 = _4008.xyz / _4010.xxx;
                                if (_4010 <= 0.0f)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    float2 _4016 = abs(_4012.xy);
                                    _3997 = any(bool2(_4016.x > 0.99500000476837158203125f.xx.x, _4016.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z < 0.0f;
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z > 1.0f;
                                }
                                if (_3997)
                                {
                                    _3996 = 1.0f;
                                    break;
                                }
                                uint _4158_dummy_parameter;
                                uint2 _4158 = spvTextureSize(shadowImage, uint(0), _4158_dummy_parameter);
                                float2 _4165 = float2(float(_4158.x), float(_4158.y));
                                float2 _4038 = _3615.zw * _4165;
                                float2 _4043 = ((_4012.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4038;
                                int _3998 = 0;
                                float _4000 = 0.0f;
                                int _3999 = 0;
                                for (;;)
                                {
                                    if (!(_3998 < 8))
                                    {
                                        break;
                                    }
                                    float _4168 = float(_3998);
                                    float _4174 = (_4168 * 2.3999631404876708984375f) + _3404;
                                    float2 _4064 = _3615.xy + (clamp(_4043 + ((float2(cos(_4174), sin(_4174)) * sqrt((_4168 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4038 - 0.5f.xx) / _4165);
                                    float _4066 = _4064.y;
                                    _4064.y = lerp(_4066, 1.0f - _4066, draw_options.z);
                                    float _4181 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4064, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                    _3996 = 1.0f;
                                    break;
                                }
                                float _4098 = _4012.z;
                                float _4103 = clamp(1.14999997615814208984375f + (max(_4098 - (_4000 / float(_3999)), 0.0f) * (130.0f / _3396)), 1.14999997615814208984375f, 7.5f);
                                _3998 = 0;
                                float _4002 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3998 < 16))
                                    {
                                        break;
                                    }
                                    float _4184 = float(_3998);
                                    float _4190 = (_4184 * 2.3999631404876708984375f) + _3404;
                                    float2 _4121 = _3615.xy + (clamp(_4043 + ((float2(cos(_4190), sin(_4190)) * sqrt((_4184 + 0.5f) * 0.0625f)) * _4103), 0.5f.xx, _4038 - 0.5f.xx) / _4165);
                                    float _4123 = _4121.y;
                                    _4121.y = lerp(_4123, 1.0f - _4123, draw_options.z);
                                    if ((_4098 - _3617) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4121, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _4000 = 1.0f;
                                    }
                                    else
                                    {
                                        _4000 = 0.0f;
                                    }
                                    _3998++;
                                    _4002 += _4000;
                                    continue;
                                }
                                _3996 = 1.0f - (draw_cascadeShadow.data[13].z * (_4002 * 0.0625f));
                                break;
                            } while(false);
                            _3386 = lerp(_3793, _3996, _3596);
                            break;
                        }
                    }
                    _3386 = _3793;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw_shadow.w == 3.0f;
                }
                if (!_3387)
                {
                    _3386 = 1.0f;
                    break;
                }
                float _3639 = 1.0f - _3402;
                float _3648 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3639));
                float4 _3652 = mul(draw_shadowView, float4(input_worldPosition + (_20 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3639))), 1.0f));
                float _3654 = _3652.w;
                float3 _3656 = _3652.xyz / _3654.xxx;
                if (_3654 <= 0.0f)
                {
                    _3387 = true;
                }
                else
                {
                    float2 _3660 = abs(_3656.xy);
                    _3387 = any(bool2(_3660.x > 0.99500000476837158203125f.xx.x, _3660.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z < 0.0f;
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z > 1.0f;
                }
                if (_3387)
                {
                    _3386 = 1.0f;
                    break;
                }
                float2 _4203 = (_3656.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4198 = float2(_4203.x, 1.0f - _4203.y);
                }
                else
                {
                    _4198 = _4203;
                }
                uint _4222_dummy_parameter;
                uint2 _4222 = spvTextureSize(shadowImage, uint(0), _4222_dummy_parameter);
                float2 _3684 = 1.0f.xx / float2(float(_4222.x), float(_4222.y));
                _3388 = 0;
                _3390 = 0.0f;
                _3389 = 0;
                for (;;)
                {
                    if (!(_3388 < 8))
                    {
                        break;
                    }
                    float _4232 = float(_3388);
                    float _4238 = (_4232 * 2.3999631404876708984375f) + _3404;
                    float _4245 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4198 + (((float2(cos(_4238), sin(_4238)) * sqrt((_4232 + 0.5f) * 0.125f)) * 6.5f) * _3684), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                    _3386 = 1.0f;
                    break;
                }
                float _3723 = _3656.z;
                float _3732 = clamp(1.25f + (max(_3723 - (_3390 / float(_3389)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3388 = 0;
                _3391 = 0.0f;
                for (;;)
                {
                    if (!(_3388 < 16))
                    {
                        break;
                    }
                    float _4248 = float(_3388);
                    float _4254 = (_4248 * 2.3999631404876708984375f) + _3404;
                    if ((_3723 - _3648) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4198 + (((float2(cos(_4254), sin(_4254)) * sqrt((_4248 + 0.5f) * 0.0625f)) * _3732) * _3684), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3390 = 1.0f;
                    }
                    else
                    {
                        _3390 = 0.0f;
                    }
                    _3388++;
                    _3391 += _3390;
                    continue;
                }
                _3386 = 1.0f - (draw_shadow.y * (_3391 * 0.0625f));
                break;
            } while(false);
            push = _3386;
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
    float3 _4274 = input_worldPosition - draw_environment.data[2].xyz;
    float _4278 = length(_4274);
    float _4286 = (draw_environment.data[1].w * _4278) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4289 = _4274 / max(_4278, 9.9999999747524270787835121154785e-07f).xxx;
    _4324 = false;
    float3 _4325;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4324 = true;
            _4325 = draw_environment.data[1].xyz;
            break;
        }
        int _4326 = 0;
        float3 _4327;
        for (;;)
        {
            bool _4344_ladder_break = false;
            do
            {
                if (!(_4326 < int(draw_environment.data[0].w)))
                {
                    _4344_ladder_break = true;
                    break;
                }
                int _4355 = 2 * _4326;
                int _4356 = 4 + _4355;
                if (draw_environment.data[_4356].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4327 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4327 = draw_environment.data[_4356].xyz;
                }
                float _4379 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4324 = true;
                _4325 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4355].xyz * draw_environment.data[3].y) * ((1.0f - _4379) / pow(max((1.0f + _4379) - ((2.0f * draw_environment.data[3].z) * dot(_4289, normalize(_4327))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _4325 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4315 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_foliageWindFragment = float4(lerp(lerp(lit, _4325, (1.0f - exp((-_4286) * _4286)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4315) * _4315)).xxx) * alpha, alpha);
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
