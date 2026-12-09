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

cbuffer LitSpriteParameters_std140 : register(b9, space0)
{
    float parameters_wrapAmount : packoffset(c0);
    float parameters_rimStrength : packoffset(c0.y);
    float parameters_shadowStrength : packoffset(c0.z);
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
static float4 entryPointParam_litSpriteFragment;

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
    float4 entryPointParam_litSpriteFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _4288 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 _2051 = float3(input_texcoord, 1.0f);
    float _2055 = dot(draw_uvU.xyz, _2051);
    float _2059 = dot(draw_uvV.xyz, _2051);
    float2 _2048;
    if (draw_options.y > 0.0f)
    {
        _2048 = float2(_2055, 1.0f - _2059);
    }
    else
    {
        _2048 = float2(_2055, _2059);
    }
    float4 texel = base.Sample(_base_sampler, _2048);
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
        float4 _169 = texel;
        float3 _174 = _169.xyz / _169.w.xxx;
        float4 _4390 = _169;
        _4390.x = _174.x;
        _4390.y = _174.y;
        _4390.z = _174.z;
        texel = _4390;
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
    float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float _225 = smoothstep(0.014999999664723873138427734375f, 0.07999999821186065673828125f, dot(albedo, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)));
    float3 _243 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float _250 = clamp((input_texcoord.x - 0.5f) * 1.60000002384185791015625f, -0.85000002384185791015625f, 0.85000002384185791015625f);
    float3 _267 = normalize(((_243 * sqrt(max(1.0f - (_250 * _250), 0.1500000059604644775390625f))) + (normalize(cross(float3(0.0f, 1.0f, 0.0f), _243)) * _250)) + float3(0.0f, 0.25f, 0.0f));
    float _274 = max(parameters_wrapAmount, 0.3499999940395355224609375f);
    float3 _4372 = input_worldPosition;
    float3 _4373 = input_worldNormal;
    float2 _4374 = input_texcoord;
    float2 _4376 = input_texcoord1;
    float2 _4377 = input_texcoord2;
    float2 _4378 = input_texcoord3;
    float3 _2079;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2166 = abs(draw_lightmap.x) - 1.0f;
            float2 _2168;
            do
            {
                if (_2166 > 2.5f)
                {
                    _2168 = _4378;
                    break;
                }
                if (_2166 > 1.5f)
                {
                    _2168 = _4377;
                    break;
                }
                if (_2166 > 0.5f)
                {
                    _2168 = _4376;
                    break;
                }
                _2168 = _4374;
                break;
            } while(false);
            float2 _2152 = (_2168 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2191;
            if (draw_lightmap.x < 0.0f)
            {
                _2191 = float2(_2152.x, 1.0f - _2152.y);
            }
            else
            {
                _2191 = _2152;
            }
            _2079 = lightmapImage.Sample(_lightmapImage_sampler, _2191).xyz * draw_lightmap.y;
            break;
        }
        float3 _2080;
        if (dot(_4373, _4373) > 0.0f)
        {
            _2080 = normalize(_4373);
        }
        else
        {
            _2080 = float3(0.0f, 1.0f, 0.0f);
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            int _2227 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2231 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2240 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2242 = _2227 - 1;
            int _2244 = _2231 - 1;
            float3 _2247 = clamp((_4372 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2240), float(_2242), float(_2244));
            int _2251 = clamp(int(floor(_2247.x)), 0, _2240);
            int _2255 = clamp(int(floor(_2247.y)), 0, _2242);
            int _2259 = clamp(int(floor(_2247.z)), 0, _2244);
            int _2261 = min((_2251 + 1), _2240);
            int _2263 = min((_2255 + 1), _2242);
            int _2265 = min((_2259 + 1), _2244);
            float3 _2270 = _2247 - float3(float(_2251), float(_2255), float(_2259));
            int _2296 = (_2259 * _2227) + _2255;
            int _2292;
            if (draw_probeGrid.z > 0.5f)
            {
                _2292 = ((_2227 * _2231) - 1) - _2296;
            }
            else
            {
                _2292 = _2296;
            }
            int _2304 = _2251 * 7;
            float4 _2309 = probeVolumeImage.Load(int3(int2(_2304, _2292), 0));
            float4 _2316 = probeVolumeImage.Load(int3(int2(_2304 + 1, _2292), 0));
            float4 _2323 = probeVolumeImage.Load(int3(int2(_2304 + 2, _2292), 0));
            float4 _2330 = probeVolumeImage.Load(int3(int2(_2304 + 3, _2292), 0));
            float4 _2337 = probeVolumeImage.Load(int3(int2(_2304 + 4, _2292), 0));
            float4 _2344 = probeVolumeImage.Load(int3(int2(_2304 + 5, _2292), 0));
            float _2380 = 1.09254801273345947265625f * _2080.x;
            float3 _2410 = max(((((((((_2309.xyz * 0.2820949852466583251953125f) + (float3(_2309.w, _2316.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2316.zw, _2323.x) * (0.48860299587249755859375f * _2080.z))) + (_2323.yzw * (0.48860299587249755859375f * _2080.x))) + (_2330.xyz * (_2380 * _2080.y))) + (float3(_2330.w, _2337.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2337.zw, _2344.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2344.yzw * (_2380 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2304 + 6, _2292), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _2415 = (_2259 * _2227) + _2255;
            int _2411;
            if (draw_probeGrid.z > 0.5f)
            {
                _2411 = ((_2227 * _2231) - 1) - _2415;
            }
            else
            {
                _2411 = _2415;
            }
            int _2423 = _2261 * 7;
            float4 _2428 = probeVolumeImage.Load(int3(int2(_2423, _2411), 0));
            float4 _2435 = probeVolumeImage.Load(int3(int2(_2423 + 1, _2411), 0));
            float4 _2442 = probeVolumeImage.Load(int3(int2(_2423 + 2, _2411), 0));
            float4 _2449 = probeVolumeImage.Load(int3(int2(_2423 + 3, _2411), 0));
            float4 _2456 = probeVolumeImage.Load(int3(int2(_2423 + 4, _2411), 0));
            float4 _2463 = probeVolumeImage.Load(int3(int2(_2423 + 5, _2411), 0));
            float _2499 = 1.09254801273345947265625f * _2080.x;
            float3 _2529 = max(((((((((_2428.xyz * 0.2820949852466583251953125f) + (float3(_2428.w, _2435.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2435.zw, _2442.x) * (0.48860299587249755859375f * _2080.z))) + (_2442.yzw * (0.48860299587249755859375f * _2080.x))) + (_2449.xyz * (_2499 * _2080.y))) + (float3(_2449.w, _2456.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2456.zw, _2463.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2463.yzw * (_2499 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2423 + 6, _2411), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _2534 = (_2259 * _2227) + _2263;
            int _2530;
            if (draw_probeGrid.z > 0.5f)
            {
                _2530 = ((_2227 * _2231) - 1) - _2534;
            }
            else
            {
                _2530 = _2534;
            }
            int _2542 = _2251 * 7;
            float4 _2547 = probeVolumeImage.Load(int3(int2(_2542, _2530), 0));
            float4 _2554 = probeVolumeImage.Load(int3(int2(_2542 + 1, _2530), 0));
            float4 _2561 = probeVolumeImage.Load(int3(int2(_2542 + 2, _2530), 0));
            float4 _2568 = probeVolumeImage.Load(int3(int2(_2542 + 3, _2530), 0));
            float4 _2575 = probeVolumeImage.Load(int3(int2(_2542 + 4, _2530), 0));
            float4 _2582 = probeVolumeImage.Load(int3(int2(_2542 + 5, _2530), 0));
            float _2618 = 1.09254801273345947265625f * _2080.x;
            float3 _2648 = max(((((((((_2547.xyz * 0.2820949852466583251953125f) + (float3(_2547.w, _2554.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2554.zw, _2561.x) * (0.48860299587249755859375f * _2080.z))) + (_2561.yzw * (0.48860299587249755859375f * _2080.x))) + (_2568.xyz * (_2618 * _2080.y))) + (float3(_2568.w, _2575.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2575.zw, _2582.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2582.yzw * (_2618 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2542 + 6, _2530), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _2653 = (_2259 * _2227) + _2263;
            int _2649;
            if (draw_probeGrid.z > 0.5f)
            {
                _2649 = ((_2227 * _2231) - 1) - _2653;
            }
            else
            {
                _2649 = _2653;
            }
            int _2661 = _2261 * 7;
            float4 _2666 = probeVolumeImage.Load(int3(int2(_2661, _2649), 0));
            float4 _2673 = probeVolumeImage.Load(int3(int2(_2661 + 1, _2649), 0));
            float4 _2680 = probeVolumeImage.Load(int3(int2(_2661 + 2, _2649), 0));
            float4 _2687 = probeVolumeImage.Load(int3(int2(_2661 + 3, _2649), 0));
            float4 _2694 = probeVolumeImage.Load(int3(int2(_2661 + 4, _2649), 0));
            float4 _2701 = probeVolumeImage.Load(int3(int2(_2661 + 5, _2649), 0));
            float _2737 = 1.09254801273345947265625f * _2080.x;
            float3 _2767 = max(((((((((_2666.xyz * 0.2820949852466583251953125f) + (float3(_2666.w, _2673.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2673.zw, _2680.x) * (0.48860299587249755859375f * _2080.z))) + (_2680.yzw * (0.48860299587249755859375f * _2080.x))) + (_2687.xyz * (_2737 * _2080.y))) + (float3(_2687.w, _2694.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2694.zw, _2701.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2701.yzw * (_2737 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2661 + 6, _2649), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _2772 = (_2265 * _2227) + _2255;
            int _2768;
            if (draw_probeGrid.z > 0.5f)
            {
                _2768 = ((_2227 * _2231) - 1) - _2772;
            }
            else
            {
                _2768 = _2772;
            }
            int _2780 = _2251 * 7;
            float4 _2785 = probeVolumeImage.Load(int3(int2(_2780, _2768), 0));
            float4 _2792 = probeVolumeImage.Load(int3(int2(_2780 + 1, _2768), 0));
            float4 _2799 = probeVolumeImage.Load(int3(int2(_2780 + 2, _2768), 0));
            float4 _2806 = probeVolumeImage.Load(int3(int2(_2780 + 3, _2768), 0));
            float4 _2813 = probeVolumeImage.Load(int3(int2(_2780 + 4, _2768), 0));
            float4 _2820 = probeVolumeImage.Load(int3(int2(_2780 + 5, _2768), 0));
            float _2856 = 1.09254801273345947265625f * _2080.x;
            float3 _2886 = max(((((((((_2785.xyz * 0.2820949852466583251953125f) + (float3(_2785.w, _2792.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2792.zw, _2799.x) * (0.48860299587249755859375f * _2080.z))) + (_2799.yzw * (0.48860299587249755859375f * _2080.x))) + (_2806.xyz * (_2856 * _2080.y))) + (float3(_2806.w, _2813.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2813.zw, _2820.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2820.yzw * (_2856 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2780 + 6, _2768), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _2891 = (_2265 * _2227) + _2255;
            int _2887;
            if (draw_probeGrid.z > 0.5f)
            {
                _2887 = ((_2227 * _2231) - 1) - _2891;
            }
            else
            {
                _2887 = _2891;
            }
            int _2899 = _2261 * 7;
            float4 _2904 = probeVolumeImage.Load(int3(int2(_2899, _2887), 0));
            float4 _2911 = probeVolumeImage.Load(int3(int2(_2899 + 1, _2887), 0));
            float4 _2918 = probeVolumeImage.Load(int3(int2(_2899 + 2, _2887), 0));
            float4 _2925 = probeVolumeImage.Load(int3(int2(_2899 + 3, _2887), 0));
            float4 _2932 = probeVolumeImage.Load(int3(int2(_2899 + 4, _2887), 0));
            float4 _2939 = probeVolumeImage.Load(int3(int2(_2899 + 5, _2887), 0));
            float _2975 = 1.09254801273345947265625f * _2080.x;
            float3 _3005 = max(((((((((_2904.xyz * 0.2820949852466583251953125f) + (float3(_2904.w, _2911.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_2911.zw, _2918.x) * (0.48860299587249755859375f * _2080.z))) + (_2918.yzw * (0.48860299587249755859375f * _2080.x))) + (_2925.xyz * (_2975 * _2080.y))) + (float3(_2925.w, _2932.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_2932.zw, _2939.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_2939.yzw * (_2975 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_2899 + 6, _2887), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _3010 = (_2265 * _2227) + _2263;
            int _3006;
            if (draw_probeGrid.z > 0.5f)
            {
                _3006 = ((_2227 * _2231) - 1) - _3010;
            }
            else
            {
                _3006 = _3010;
            }
            int _3018 = _2251 * 7;
            float4 _3023 = probeVolumeImage.Load(int3(int2(_3018, _3006), 0));
            float4 _3030 = probeVolumeImage.Load(int3(int2(_3018 + 1, _3006), 0));
            float4 _3037 = probeVolumeImage.Load(int3(int2(_3018 + 2, _3006), 0));
            float4 _3044 = probeVolumeImage.Load(int3(int2(_3018 + 3, _3006), 0));
            float4 _3051 = probeVolumeImage.Load(int3(int2(_3018 + 4, _3006), 0));
            float4 _3058 = probeVolumeImage.Load(int3(int2(_3018 + 5, _3006), 0));
            float _3094 = 1.09254801273345947265625f * _2080.x;
            float3 _3124 = max(((((((((_3023.xyz * 0.2820949852466583251953125f) + (float3(_3023.w, _3030.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_3030.zw, _3037.x) * (0.48860299587249755859375f * _2080.z))) + (_3037.yzw * (0.48860299587249755859375f * _2080.x))) + (_3044.xyz * (_3094 * _2080.y))) + (float3(_3044.w, _3051.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_3051.zw, _3058.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_3058.yzw * (_3094 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_3018 + 6, _3006), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            int _3129 = (_2265 * _2227) + _2263;
            int _3125;
            if (draw_probeGrid.z > 0.5f)
            {
                _3125 = ((_2227 * _2231) - 1) - _3129;
            }
            else
            {
                _3125 = _3129;
            }
            int _3137 = _2261 * 7;
            float4 _3142 = probeVolumeImage.Load(int3(int2(_3137, _3125), 0));
            float4 _3149 = probeVolumeImage.Load(int3(int2(_3137 + 1, _3125), 0));
            float4 _3156 = probeVolumeImage.Load(int3(int2(_3137 + 2, _3125), 0));
            float4 _3163 = probeVolumeImage.Load(int3(int2(_3137 + 3, _3125), 0));
            float4 _3170 = probeVolumeImage.Load(int3(int2(_3137 + 4, _3125), 0));
            float4 _3177 = probeVolumeImage.Load(int3(int2(_3137 + 5, _3125), 0));
            float _3213 = 1.09254801273345947265625f * _2080.x;
            float3 _3243 = max(((((((((_3142.xyz * 0.2820949852466583251953125f) + (float3(_3142.w, _3149.xy) * (0.48860299587249755859375f * _2080.y))) + (float3(_3149.zw, _3156.x) * (0.48860299587249755859375f * _2080.z))) + (_3156.yzw * (0.48860299587249755859375f * _2080.x))) + (_3163.xyz * (_3213 * _2080.y))) + (float3(_3163.w, _3170.xy) * ((1.09254801273345947265625f * _2080.y) * _2080.z))) + (float3(_3170.zw, _3177.x) * (0.3153919875621795654296875f * (((3.0f * _2080.z) * _2080.z) - 1.0f)))) + (_3177.yzw * (_3213 * _2080.z))) + (probeVolumeImage.Load(int3(int2(_3137 + 6, _3125), 0)).xyz * (0.546274006366729736328125f * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), 0.0f.xxx);
            float3 _2280 = _2270.x.xxx;
            float3 _2286 = _2270.y.xxx;
            _2079 = lerp(lerp(lerp(_2410, _2529, _2280), lerp(_2648, _2767, _2280), _2286), lerp(lerp(_2886, _3005, _2280), lerp(_3124, _3243, _2280), _2286), _2270.z.xxx);
            break;
        }
        float3 _3247 = _2080 * _2080;
        float3 _3244;
        if (_2080.x >= 0.0f)
        {
            _3244 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _3244 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _3254 = _3244;
        if (_2080.y >= 0.0f)
        {
            _3244 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _3244 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _3262 = _3244;
        if (_2080.z >= 0.0f)
        {
            _3244 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _3244 = draw_diffuseProbe.data[5].xyz;
        }
        _2079 = draw_environment.data[0].xyz + (((_3254 * _3247.x) + (_3262 * _3247.y)) + (_3244 * _3247.z));
        break;
    } while(false);
    int _3281 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (_2079 * 1.14999997615814208984375f);
    bool _24;
    float vis;
    float3 _3282;
    float _3283;
    float _3350;
    bool _3351;
    int _3352;
    int _3353;
    float _3354;
    float _3355;
    float4x4 _3356;
    bool _3357;
    bool _3358;
    bool _3359;
    float _3360;
    float4x4 _3361;
    float _3757;
    bool _3758;
    float _3960;
    bool _3961;
    float2 _4162;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3281)
        {
            break;
        }
        int _3286 = 2 * i;
        int _3287 = 4 + _3286;
        bool _3292 = draw_environment.data[_3287].w > 0.0f;
        if (_3292)
        {
            _3282 = draw_environment.data[_3287].xyz - input_worldPosition;
        }
        else
        {
            _3282 = draw_environment.data[_3287].xyz;
        }
        float _3301 = max(length(_3282), 9.9999999747524270787835121154785e-07f);
        float3 L = _3282 / _3301.xxx;
        if (_3292)
        {
            _3283 = max(1.0f - (_3301 / draw_environment.data[_3287].w), 0.0f);
        }
        else
        {
            _3283 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3283 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3286].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3286].xyz * _3283) * _3283;
        if (!shadowed)
        {
            _24 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _24 = false;
        }
        if (_24)
        {
            do
            {
                float _3366 = clamp(L.y, 0.0f, 1.0f);
                float _3368 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = draw_shadow.w == 5.0f;
                }
                if (_3351)
                {
                    int _3386 = int(draw_cascadeShadow.data[13].x);
                    if (_3386 < 2)
                    {
                        _3350 = 1.0f;
                        break;
                    }
                    float4x4 _3747 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3751 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3755 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3417 = 1.0f - _3366;
                    float3 _3421 = input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3417)));
                    _3352 = 0;
                    for (;;)
                    {
                        if (!(_3352 < 3))
                        {
                            _3353 = -1;
                            _3354 = 0.0f;
                            break;
                        }
                        if (_3352 >= _3386)
                        {
                            _3353 = -1;
                            _3354 = 0.0f;
                            break;
                        }
                        if (_3352 == 0)
                        {
                            _3356 = _3747;
                        }
                        else
                        {
                            if (_3352 == 1)
                            {
                                _3356 = _3751;
                            }
                            else
                            {
                                _3356 = _3755;
                            }
                        }
                        float4 _3446 = mul(_3356, float4(_3421, 1.0f));
                        float _3448 = _3446.w;
                        float3 _3450 = _3446.xyz / _3448.xxx;
                        if (_3448 > 0.0f)
                        {
                            _3351 = abs(_3450.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3351 = false;
                        }
                        if (_3351)
                        {
                            _3357 = abs(_3450.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3357 = false;
                        }
                        if (_3357)
                        {
                            _3358 = _3450.z >= 0.0f;
                        }
                        else
                        {
                            _3358 = false;
                        }
                        if (_3358)
                        {
                            _3359 = _3450.z <= 1.0f;
                        }
                        else
                        {
                            _3359 = false;
                        }
                        if (_3359)
                        {
                            _3353 = _3352;
                            _3354 = max(abs(_3450.x), abs(_3450.y));
                            break;
                        }
                        _3352++;
                        continue;
                    }
                    if (_3353 < 0)
                    {
                        _3350 = 1.0f;
                        break;
                    }
                    float _3500 = draw_cascadeShadow.data[14].z / float(_3386);
                    float _3505 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3417));
                    bool _3509 = _3353 == 0;
                    if (_3509)
                    {
                        _3355 = 1.0f;
                    }
                    else
                    {
                        if (_3353 == 1)
                        {
                            _3355 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3355 = 3.0f;
                        }
                    }
                    float _3519 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3417);
                    if (_3509)
                    {
                        _3356 = _3747;
                    }
                    else
                    {
                        if (_3353 == 1)
                        {
                            _3356 = _3751;
                        }
                        else
                        {
                            _3356 = _3755;
                        }
                    }
                    float4 _3539 = float4(draw_cascadeShadow.data[14].x + (float(_3353) * _3500), draw_cascadeShadow.data[14].y, _3500, draw_cascadeShadow.data[14].w);
                    float _3541 = _3505 * _3355;
                    do
                    {
                        float4 _3769 = mul(_3356, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_3519 * _3355)), 1.0f));
                        float _3771 = _3769.w;
                        float3 _3773 = _3769.xyz / _3771.xxx;
                        if (_3771 <= 0.0f)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            float2 _3777 = abs(_3773.xy);
                            _3758 = any(bool2(_3777.x > 0.99500000476837158203125f.xx.x, _3777.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3758)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            _3758 = _3773.z < 0.0f;
                        }
                        if (_3758)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            _3758 = _3773.z > 1.0f;
                        }
                        if (_3758)
                        {
                            _3757 = 1.0f;
                            break;
                        }
                        uint _3919_dummy_parameter;
                        uint2 _3919 = spvTextureSize(shadowImage, uint(0), _3919_dummy_parameter);
                        float2 _3926 = float2(float(_3919.x), float(_3919.y));
                        float2 _3799 = _3539.zw * _3926;
                        float2 _3804 = ((_3773.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3799;
                        int _3759 = 0;
                        float _3761 = 0.0f;
                        int _3760 = 0;
                        for (;;)
                        {
                            if (!(_3759 < 8))
                            {
                                break;
                            }
                            float _3929 = float(_3759);
                            float _3935 = (_3929 * 2.3999631404876708984375f) + _3368;
                            float2 _3825 = _3539.xy + (clamp(_3804 + ((float2(cos(_3935), sin(_3935)) * sqrt((_3929 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3799 - 0.5f.xx) / _3926);
                            float _3827 = _3825.y;
                            _3825.y = lerp(_3827, 1.0f - _3827, draw_options.z);
                            float _3942 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3825, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_3942 < (_3773.z - _3541))
                            {
                                _3761 += _3942;
                                _3760++;
                            }
                            _3759++;
                            continue;
                        }
                        if (_3760 == 0)
                        {
                            _3757 = 1.0f;
                            break;
                        }
                        float _3859 = _3773.z;
                        float _3864 = clamp(1.14999997615814208984375f + (max(_3859 - (_3761 / float(_3760)), 0.0f) * (130.0f / _3355)), 1.14999997615814208984375f, 7.5f);
                        _3759 = 0;
                        float _3763 = 0.0f;
                        for (;;)
                        {
                            if (!(_3759 < 16))
                            {
                                break;
                            }
                            float _3945 = float(_3759);
                            float _3951 = (_3945 * 2.3999631404876708984375f) + _3368;
                            float2 _3882 = _3539.xy + (clamp(_3804 + ((float2(cos(_3951), sin(_3951)) * sqrt((_3945 + 0.5f) * 0.0625f)) * _3864), 0.5f.xx, _3799 - 0.5f.xx) / _3926);
                            float _3884 = _3882.y;
                            _3882.y = lerp(_3884, 1.0f - _3884, draw_options.z);
                            if ((_3859 - _3541) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3882, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3761 = 1.0f;
                            }
                            else
                            {
                                _3761 = 0.0f;
                            }
                            _3759++;
                            _3763 += _3761;
                            continue;
                        }
                        _3757 = 1.0f - (draw_cascadeShadow.data[13].z * (_3763 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3351 = (_3353 + 1) < _3386;
                    }
                    else
                    {
                        _3351 = false;
                    }
                    if (_3351)
                    {
                        float _3560 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3354);
                        if (_3560 > 0.0f)
                        {
                            int _3564 = _3353 + 1;
                            bool _3565 = _3564 == 1;
                            if (_3565)
                            {
                                _3360 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3360 = 3.0f;
                            }
                            if (_3565)
                            {
                                _3361 = _3751;
                            }
                            else
                            {
                                _3361 = _3755;
                            }
                            float4 _3579 = float4(draw_cascadeShadow.data[14].x + (float(_3564) * _3500), draw_cascadeShadow.data[14].y, _3500, draw_cascadeShadow.data[14].w);
                            float _3581 = _3505 * _3360;
                            do
                            {
                                float4 _3972 = mul(_3361, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_3519 * _3360)), 1.0f));
                                float _3974 = _3972.w;
                                float3 _3976 = _3972.xyz / _3974.xxx;
                                if (_3974 <= 0.0f)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    float2 _3980 = abs(_3976.xy);
                                    _3961 = any(bool2(_3980.x > 0.99500000476837158203125f.xx.x, _3980.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3961)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    _3961 = _3976.z < 0.0f;
                                }
                                if (_3961)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    _3961 = _3976.z > 1.0f;
                                }
                                if (_3961)
                                {
                                    _3960 = 1.0f;
                                    break;
                                }
                                uint _4122_dummy_parameter;
                                uint2 _4122 = spvTextureSize(shadowImage, uint(0), _4122_dummy_parameter);
                                float2 _4129 = float2(float(_4122.x), float(_4122.y));
                                float2 _4002 = _3579.zw * _4129;
                                float2 _4007 = ((_3976.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _4002;
                                int _3962 = 0;
                                float _3964 = 0.0f;
                                int _3963 = 0;
                                for (;;)
                                {
                                    if (!(_3962 < 8))
                                    {
                                        break;
                                    }
                                    float _4132 = float(_3962);
                                    float _4138 = (_4132 * 2.3999631404876708984375f) + _3368;
                                    float2 _4028 = _3579.xy + (clamp(_4007 + ((float2(cos(_4138), sin(_4138)) * sqrt((_4132 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _4002 - 0.5f.xx) / _4129);
                                    float _4030 = _4028.y;
                                    _4028.y = lerp(_4030, 1.0f - _4030, draw_options.z);
                                    float _4145 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _4028, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4145 < (_3976.z - _3581))
                                    {
                                        _3964 += _4145;
                                        _3963++;
                                    }
                                    _3962++;
                                    continue;
                                }
                                if (_3963 == 0)
                                {
                                    _3960 = 1.0f;
                                    break;
                                }
                                float _4062 = _3976.z;
                                float _4067 = clamp(1.14999997615814208984375f + (max(_4062 - (_3964 / float(_3963)), 0.0f) * (130.0f / _3360)), 1.14999997615814208984375f, 7.5f);
                                _3962 = 0;
                                float _3966 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3962 < 16))
                                    {
                                        break;
                                    }
                                    float _4148 = float(_3962);
                                    float _4154 = (_4148 * 2.3999631404876708984375f) + _3368;
                                    float2 _4085 = _3579.xy + (clamp(_4007 + ((float2(cos(_4154), sin(_4154)) * sqrt((_4148 + 0.5f) * 0.0625f)) * _4067), 0.5f.xx, _4002 - 0.5f.xx) / _4129);
                                    float _4087 = _4085.y;
                                    _4085.y = lerp(_4087, 1.0f - _4087, draw_options.z);
                                    if ((_4062 - _3581) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4085, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3964 = 1.0f;
                                    }
                                    else
                                    {
                                        _3964 = 0.0f;
                                    }
                                    _3962++;
                                    _3966 += _3964;
                                    continue;
                                }
                                _3960 = 1.0f - (draw_cascadeShadow.data[13].z * (_3966 * 0.0625f));
                                break;
                            } while(false);
                            _3350 = lerp(_3757, _3960, _3560);
                            break;
                        }
                    }
                    _3350 = _3757;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = draw_shadow.w == 3.0f;
                }
                if (!_3351)
                {
                    _3350 = 1.0f;
                    break;
                }
                float _3603 = 1.0f - _3366;
                float _3612 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3603));
                float4 _3616 = mul(draw_shadowView, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3603))), 1.0f));
                float _3618 = _3616.w;
                float3 _3620 = _3616.xyz / _3618.xxx;
                if (_3618 <= 0.0f)
                {
                    _3351 = true;
                }
                else
                {
                    float2 _3624 = abs(_3620.xy);
                    _3351 = any(bool2(_3624.x > 0.99500000476837158203125f.xx.x, _3624.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3351)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = _3620.z < 0.0f;
                }
                if (_3351)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = _3620.z > 1.0f;
                }
                if (_3351)
                {
                    _3350 = 1.0f;
                    break;
                }
                float2 _4167 = (_3620.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4162 = float2(_4167.x, 1.0f - _4167.y);
                }
                else
                {
                    _4162 = _4167;
                }
                uint _4186_dummy_parameter;
                uint2 _4186 = spvTextureSize(shadowImage, uint(0), _4186_dummy_parameter);
                float2 _3648 = 1.0f.xx / float2(float(_4186.x), float(_4186.y));
                _3352 = 0;
                _3354 = 0.0f;
                _3353 = 0;
                for (;;)
                {
                    if (!(_3352 < 8))
                    {
                        break;
                    }
                    float _4196 = float(_3352);
                    float _4202 = (_4196 * 2.3999631404876708984375f) + _3368;
                    float _4209 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4162 + (((float2(cos(_4202), sin(_4202)) * sqrt((_4196 + 0.5f) * 0.125f)) * 6.5f) * _3648), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_4209 < (_3620.z - _3612))
                    {
                        _3354 += _4209;
                        _3353++;
                    }
                    _3352++;
                    continue;
                }
                if (_3353 == 0)
                {
                    _3350 = 1.0f;
                    break;
                }
                float _3687 = _3620.z;
                float _3696 = clamp(1.25f + (max(_3687 - (_3354 / float(_3353)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3352 = 0;
                _3355 = 0.0f;
                for (;;)
                {
                    if (!(_3352 < 16))
                    {
                        break;
                    }
                    float _4212 = float(_3352);
                    float _4218 = (_4212 * 2.3999631404876708984375f) + _3368;
                    if ((_3687 - _3612) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4162 + (((float2(cos(_4218), sin(_4218)) * sqrt((_4212 + 0.5f) * 0.0625f)) * _3696) * _3648), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3354 = 1.0f;
                    }
                    else
                    {
                        _3354 = 0.0f;
                    }
                    _3352++;
                    _3355 += _3354;
                    continue;
                }
                _3350 = 1.0f - (draw_shadow.y * (_3355 * 0.0625f));
                break;
            } while(false);
            vis = lerp(1.0f, _3350, clamp(parameters_shadowStrength, 0.0f, 1.0f));
            shadowed = true;
        }
        else
        {
            vis = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_267, L) + _274) / (1.0f + _274), 0.0f) + ((pow(1.0f - max(dot(_267, _243), 0.0f), 2.5f) * parameters_rimStrength) * _225))) * vis);
        continue;
    }
    float3 _4238 = input_worldPosition - draw_environment.data[2].xyz;
    float _4242 = length(_4238);
    float _4250 = (draw_environment.data[1].w * _4242) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4253 = _4238 / max(_4242, 9.9999999747524270787835121154785e-07f).xxx;
    _4288 = false;
    float3 _4289;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4288 = true;
            _4289 = draw_environment.data[1].xyz;
            break;
        }
        int _4290 = 0;
        float3 _4291;
        for (;;)
        {
            bool _4308_ladder_break = false;
            do
            {
                if (!(_4290 < int(draw_environment.data[0].w)))
                {
                    _4308_ladder_break = true;
                    break;
                }
                int _4319 = 2 * _4290;
                int _4320 = 4 + _4319;
                if (draw_environment.data[_4320].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4291 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4291 = draw_environment.data[_4320].xyz;
                }
                float _4343 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4288 = true;
                _4289 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4319].xyz * draw_environment.data[3].y) * ((1.0f - _4343) / pow(max((1.0f + _4343) - ((2.0f * draw_environment.data[3].z) * dot(_4253, normalize(_4291))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _4308_ladder_break = true;
                break;
            } while(false);
            if (_4308_ladder_break)
            {
                break;
            }
            _4290++;
            continue;
        }
        if (_4288)
        {
            break;
        }
        _4288 = true;
        _4289 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4279 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_litSpriteFragment = float4(lerp(lerp(lerp(albedo * 0.550000011920928955078125f, lit, _225.xxx), _4289, (1.0f - exp((-_4250) * _4250)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4279) * _4279)).xxx) * alpha, alpha);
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
    stage_output.entryPointParam_litSpriteFragment = entryPointParam_litSpriteFragment;
    return stage_output;
}
