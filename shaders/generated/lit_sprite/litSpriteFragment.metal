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

struct LitSpriteParameters_std140
{
    float wrapAmount;
    float rimStrength;
    float shadowStrength;
};

struct litSpriteFragment_out
{
    float4 entryPointParam_litSpriteFragment [[color(0)]];
};

struct litSpriteFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment litSpriteFragment_out litSpriteFragment(litSpriteFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant LitSpriteParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], float4 gl_FragCoord [[position]])
{
    bool _4288 = false;
    litSpriteFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float3 _2051 = float3(in.input_texcoord, 1.0);
    float _2055 = dot(draw.uvU.xyz, _2051);
    float _2059 = dot(draw.uvV.xyz, _2051);
    float2 _2048;
    if (draw.options.y > 0.0)
    {
        _2048 = float2(_2055, 1.0 - _2059);
    }
    else
    {
        _2048 = float2(_2055, _2059);
    }
    float4 texel = base.sample(baseSmplr, _2048);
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
        float4 _169 = texel;
        float3 _174 = _169.xyz / float3(_169.w);
        float4 _4390 = _169;
        _4390.x = _174.x;
        _4390.y = _174.y;
        _4390.z = _174.z;
        texel = _4390;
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
    float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
    float _225 = smoothstep(0.014999999664723873138427734375, 0.07999999821186065673828125, dot(albedo, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)));
    float3 _243 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    float _250 = fast::clamp((in.input_texcoord.x - 0.5) * 1.60000002384185791015625, -0.85000002384185791015625, 0.85000002384185791015625);
    float3 _267 = fast::normalize(((_243 * sqrt(precise::max(1.0 - (_250 * _250), 0.1500000059604644775390625))) + (fast::normalize(cross(float3(0.0, 1.0, 0.0), _243)) * _250)) + float3(0.0, 0.25, 0.0));
    float _274 = precise::max(parameters.wrapAmount, 0.3499999940395355224609375);
    float3 _4372 = in.input_worldPosition;
    float3 _4373 = in.input_worldNormal;
    float2 _4374 = in.input_texcoord;
    float2 _4376 = in.input_texcoord1;
    float2 _4377 = in.input_texcoord2;
    float2 _4378 = in.input_texcoord3;
    float3 _2079;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2166 = abs(draw.lightmap.x) - 1.0;
            float2 _2168;
            do
            {
                if (_2166 > 2.5)
                {
                    _2168 = _4378;
                    break;
                }
                if (_2166 > 1.5)
                {
                    _2168 = _4377;
                    break;
                }
                if (_2166 > 0.5)
                {
                    _2168 = _4376;
                    break;
                }
                _2168 = _4374;
                break;
            } while(false);
            float2 _2152 = (_2168 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2191;
            if (draw.lightmap.x < 0.0)
            {
                _2191 = float2(_2152.x, 1.0 - _2152.y);
            }
            else
            {
                _2191 = _2152;
            }
            _2079 = lightmapImage.sample(lightmapImageSmplr, _2191).xyz * draw.lightmap.y;
            break;
        }
        float3 _2080;
        if (dot(_4373, _4373) > 0.0)
        {
            _2080 = fast::normalize(_4373);
        }
        else
        {
            _2080 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _2227 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2231 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2240 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2242 = _2227 - 1;
            int _2244 = _2231 - 1;
            float3 _2247 = fast::clamp((_4372 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2240), float(_2242), float(_2244));
            int _2251 = clamp(int(floor(_2247.x)), 0, _2240);
            int _2255 = clamp(int(floor(_2247.y)), 0, _2242);
            int _2259 = clamp(int(floor(_2247.z)), 0, _2244);
            int _2261 = min((_2251 + 1), _2240);
            int _2263 = min((_2255 + 1), _2242);
            int _2265 = min((_2259 + 1), _2244);
            float3 _2270 = _2247 - float3(float(_2251), float(_2255), float(_2259));
            int _2296 = (_2259 * _2227) + _2255;
            int _2292;
            if (draw.probeGrid.z > 0.5)
            {
                _2292 = ((_2227 * _2231) - 1) - _2296;
            }
            else
            {
                _2292 = _2296;
            }
            int _2304 = _2251 * 7;
            float4 _2309 = probeVolumeImage.read(uint2(int2(_2304, _2292)), 0);
            float4 _2316 = probeVolumeImage.read(uint2(int2(_2304 + 1, _2292)), 0);
            float4 _2323 = probeVolumeImage.read(uint2(int2(_2304 + 2, _2292)), 0);
            float4 _2330 = probeVolumeImage.read(uint2(int2(_2304 + 3, _2292)), 0);
            float4 _2337 = probeVolumeImage.read(uint2(int2(_2304 + 4, _2292)), 0);
            float4 _2344 = probeVolumeImage.read(uint2(int2(_2304 + 5, _2292)), 0);
            float _2380 = 1.09254801273345947265625 * _2080.x;
            float3 _2410 = precise::max(((((((((_2309.xyz * 0.2820949852466583251953125) + (float3(_2309.w, _2316.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2316.zw, _2323.x) * (0.48860299587249755859375 * _2080.z))) + (_2323.yzw * (0.48860299587249755859375 * _2080.x))) + (_2330.xyz * (_2380 * _2080.y))) + (float3(_2330.w, _2337.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2337.zw, _2344.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2344.yzw * (_2380 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2304 + 6, _2292)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _2415 = (_2259 * _2227) + _2255;
            int _2411;
            if (draw.probeGrid.z > 0.5)
            {
                _2411 = ((_2227 * _2231) - 1) - _2415;
            }
            else
            {
                _2411 = _2415;
            }
            int _2423 = _2261 * 7;
            float4 _2428 = probeVolumeImage.read(uint2(int2(_2423, _2411)), 0);
            float4 _2435 = probeVolumeImage.read(uint2(int2(_2423 + 1, _2411)), 0);
            float4 _2442 = probeVolumeImage.read(uint2(int2(_2423 + 2, _2411)), 0);
            float4 _2449 = probeVolumeImage.read(uint2(int2(_2423 + 3, _2411)), 0);
            float4 _2456 = probeVolumeImage.read(uint2(int2(_2423 + 4, _2411)), 0);
            float4 _2463 = probeVolumeImage.read(uint2(int2(_2423 + 5, _2411)), 0);
            float _2499 = 1.09254801273345947265625 * _2080.x;
            float3 _2529 = precise::max(((((((((_2428.xyz * 0.2820949852466583251953125) + (float3(_2428.w, _2435.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2435.zw, _2442.x) * (0.48860299587249755859375 * _2080.z))) + (_2442.yzw * (0.48860299587249755859375 * _2080.x))) + (_2449.xyz * (_2499 * _2080.y))) + (float3(_2449.w, _2456.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2456.zw, _2463.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2463.yzw * (_2499 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2423 + 6, _2411)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _2534 = (_2259 * _2227) + _2263;
            int _2530;
            if (draw.probeGrid.z > 0.5)
            {
                _2530 = ((_2227 * _2231) - 1) - _2534;
            }
            else
            {
                _2530 = _2534;
            }
            int _2542 = _2251 * 7;
            float4 _2547 = probeVolumeImage.read(uint2(int2(_2542, _2530)), 0);
            float4 _2554 = probeVolumeImage.read(uint2(int2(_2542 + 1, _2530)), 0);
            float4 _2561 = probeVolumeImage.read(uint2(int2(_2542 + 2, _2530)), 0);
            float4 _2568 = probeVolumeImage.read(uint2(int2(_2542 + 3, _2530)), 0);
            float4 _2575 = probeVolumeImage.read(uint2(int2(_2542 + 4, _2530)), 0);
            float4 _2582 = probeVolumeImage.read(uint2(int2(_2542 + 5, _2530)), 0);
            float _2618 = 1.09254801273345947265625 * _2080.x;
            float3 _2648 = precise::max(((((((((_2547.xyz * 0.2820949852466583251953125) + (float3(_2547.w, _2554.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2554.zw, _2561.x) * (0.48860299587249755859375 * _2080.z))) + (_2561.yzw * (0.48860299587249755859375 * _2080.x))) + (_2568.xyz * (_2618 * _2080.y))) + (float3(_2568.w, _2575.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2575.zw, _2582.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2582.yzw * (_2618 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2542 + 6, _2530)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _2653 = (_2259 * _2227) + _2263;
            int _2649;
            if (draw.probeGrid.z > 0.5)
            {
                _2649 = ((_2227 * _2231) - 1) - _2653;
            }
            else
            {
                _2649 = _2653;
            }
            int _2661 = _2261 * 7;
            float4 _2666 = probeVolumeImage.read(uint2(int2(_2661, _2649)), 0);
            float4 _2673 = probeVolumeImage.read(uint2(int2(_2661 + 1, _2649)), 0);
            float4 _2680 = probeVolumeImage.read(uint2(int2(_2661 + 2, _2649)), 0);
            float4 _2687 = probeVolumeImage.read(uint2(int2(_2661 + 3, _2649)), 0);
            float4 _2694 = probeVolumeImage.read(uint2(int2(_2661 + 4, _2649)), 0);
            float4 _2701 = probeVolumeImage.read(uint2(int2(_2661 + 5, _2649)), 0);
            float _2737 = 1.09254801273345947265625 * _2080.x;
            float3 _2767 = precise::max(((((((((_2666.xyz * 0.2820949852466583251953125) + (float3(_2666.w, _2673.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2673.zw, _2680.x) * (0.48860299587249755859375 * _2080.z))) + (_2680.yzw * (0.48860299587249755859375 * _2080.x))) + (_2687.xyz * (_2737 * _2080.y))) + (float3(_2687.w, _2694.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2694.zw, _2701.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2701.yzw * (_2737 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2661 + 6, _2649)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _2772 = (_2265 * _2227) + _2255;
            int _2768;
            if (draw.probeGrid.z > 0.5)
            {
                _2768 = ((_2227 * _2231) - 1) - _2772;
            }
            else
            {
                _2768 = _2772;
            }
            int _2780 = _2251 * 7;
            float4 _2785 = probeVolumeImage.read(uint2(int2(_2780, _2768)), 0);
            float4 _2792 = probeVolumeImage.read(uint2(int2(_2780 + 1, _2768)), 0);
            float4 _2799 = probeVolumeImage.read(uint2(int2(_2780 + 2, _2768)), 0);
            float4 _2806 = probeVolumeImage.read(uint2(int2(_2780 + 3, _2768)), 0);
            float4 _2813 = probeVolumeImage.read(uint2(int2(_2780 + 4, _2768)), 0);
            float4 _2820 = probeVolumeImage.read(uint2(int2(_2780 + 5, _2768)), 0);
            float _2856 = 1.09254801273345947265625 * _2080.x;
            float3 _2886 = precise::max(((((((((_2785.xyz * 0.2820949852466583251953125) + (float3(_2785.w, _2792.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2792.zw, _2799.x) * (0.48860299587249755859375 * _2080.z))) + (_2799.yzw * (0.48860299587249755859375 * _2080.x))) + (_2806.xyz * (_2856 * _2080.y))) + (float3(_2806.w, _2813.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2813.zw, _2820.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2820.yzw * (_2856 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2780 + 6, _2768)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _2891 = (_2265 * _2227) + _2255;
            int _2887;
            if (draw.probeGrid.z > 0.5)
            {
                _2887 = ((_2227 * _2231) - 1) - _2891;
            }
            else
            {
                _2887 = _2891;
            }
            int _2899 = _2261 * 7;
            float4 _2904 = probeVolumeImage.read(uint2(int2(_2899, _2887)), 0);
            float4 _2911 = probeVolumeImage.read(uint2(int2(_2899 + 1, _2887)), 0);
            float4 _2918 = probeVolumeImage.read(uint2(int2(_2899 + 2, _2887)), 0);
            float4 _2925 = probeVolumeImage.read(uint2(int2(_2899 + 3, _2887)), 0);
            float4 _2932 = probeVolumeImage.read(uint2(int2(_2899 + 4, _2887)), 0);
            float4 _2939 = probeVolumeImage.read(uint2(int2(_2899 + 5, _2887)), 0);
            float _2975 = 1.09254801273345947265625 * _2080.x;
            float3 _3005 = precise::max(((((((((_2904.xyz * 0.2820949852466583251953125) + (float3(_2904.w, _2911.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_2911.zw, _2918.x) * (0.48860299587249755859375 * _2080.z))) + (_2918.yzw * (0.48860299587249755859375 * _2080.x))) + (_2925.xyz * (_2975 * _2080.y))) + (float3(_2925.w, _2932.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_2932.zw, _2939.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_2939.yzw * (_2975 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_2899 + 6, _2887)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _3010 = (_2265 * _2227) + _2263;
            int _3006;
            if (draw.probeGrid.z > 0.5)
            {
                _3006 = ((_2227 * _2231) - 1) - _3010;
            }
            else
            {
                _3006 = _3010;
            }
            int _3018 = _2251 * 7;
            float4 _3023 = probeVolumeImage.read(uint2(int2(_3018, _3006)), 0);
            float4 _3030 = probeVolumeImage.read(uint2(int2(_3018 + 1, _3006)), 0);
            float4 _3037 = probeVolumeImage.read(uint2(int2(_3018 + 2, _3006)), 0);
            float4 _3044 = probeVolumeImage.read(uint2(int2(_3018 + 3, _3006)), 0);
            float4 _3051 = probeVolumeImage.read(uint2(int2(_3018 + 4, _3006)), 0);
            float4 _3058 = probeVolumeImage.read(uint2(int2(_3018 + 5, _3006)), 0);
            float _3094 = 1.09254801273345947265625 * _2080.x;
            float3 _3124 = precise::max(((((((((_3023.xyz * 0.2820949852466583251953125) + (float3(_3023.w, _3030.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_3030.zw, _3037.x) * (0.48860299587249755859375 * _2080.z))) + (_3037.yzw * (0.48860299587249755859375 * _2080.x))) + (_3044.xyz * (_3094 * _2080.y))) + (float3(_3044.w, _3051.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_3051.zw, _3058.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_3058.yzw * (_3094 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_3018 + 6, _3006)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            int _3129 = (_2265 * _2227) + _2263;
            int _3125;
            if (draw.probeGrid.z > 0.5)
            {
                _3125 = ((_2227 * _2231) - 1) - _3129;
            }
            else
            {
                _3125 = _3129;
            }
            int _3137 = _2261 * 7;
            float4 _3142 = probeVolumeImage.read(uint2(int2(_3137, _3125)), 0);
            float4 _3149 = probeVolumeImage.read(uint2(int2(_3137 + 1, _3125)), 0);
            float4 _3156 = probeVolumeImage.read(uint2(int2(_3137 + 2, _3125)), 0);
            float4 _3163 = probeVolumeImage.read(uint2(int2(_3137 + 3, _3125)), 0);
            float4 _3170 = probeVolumeImage.read(uint2(int2(_3137 + 4, _3125)), 0);
            float4 _3177 = probeVolumeImage.read(uint2(int2(_3137 + 5, _3125)), 0);
            float _3213 = 1.09254801273345947265625 * _2080.x;
            float3 _3243 = precise::max(((((((((_3142.xyz * 0.2820949852466583251953125) + (float3(_3142.w, _3149.xy) * (0.48860299587249755859375 * _2080.y))) + (float3(_3149.zw, _3156.x) * (0.48860299587249755859375 * _2080.z))) + (_3156.yzw * (0.48860299587249755859375 * _2080.x))) + (_3163.xyz * (_3213 * _2080.y))) + (float3(_3163.w, _3170.xy) * ((1.09254801273345947265625 * _2080.y) * _2080.z))) + (float3(_3170.zw, _3177.x) * (0.3153919875621795654296875 * (((3.0 * _2080.z) * _2080.z) - 1.0)))) + (_3177.yzw * (_3213 * _2080.z))) + (probeVolumeImage.read(uint2(int2(_3137 + 6, _3125)), 0).xyz * (0.546274006366729736328125 * ((_2080.x * _2080.x) - (_2080.y * _2080.y)))), float3(0.0));
            float3 _2280 = float3(_2270.x);
            float3 _2286 = float3(_2270.y);
            _2079 = mix(mix(mix(_2410, _2529, _2280), mix(_2648, _2767, _2280), _2286), mix(mix(_2886, _3005, _2280), mix(_3124, _3243, _2280), _2286), float3(_2270.z));
            break;
        }
        float3 _3247 = _2080 * _2080;
        float3 _3244;
        if (_2080.x >= 0.0)
        {
            _3244 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3244 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3254 = _3244;
        if (_2080.y >= 0.0)
        {
            _3244 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3244 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3262 = _3244;
        if (_2080.z >= 0.0)
        {
            _3244 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3244 = draw.diffuseProbe.data[5].xyz;
        }
        _2079 = draw.environment.data[0].xyz + (((_3254 * _3247.x) + (_3262 * _3247.y)) + (_3244 * _3247.z));
        break;
    } while(false);
    int _3281 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (_2079 * 1.14999997615814208984375);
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
        bool _3292 = draw.environment.data[_3287].w > 0.0;
        if (_3292)
        {
            _3282 = draw.environment.data[_3287].xyz - in.input_worldPosition;
        }
        else
        {
            _3282 = draw.environment.data[_3287].xyz;
        }
        float _3301 = precise::max(length(_3282), 9.9999999747524270787835121154785e-07);
        float3 L = _3282 / float3(_3301);
        if (_3292)
        {
            _3283 = precise::max(1.0 - (_3301 / draw.environment.data[_3287].w), 0.0);
        }
        else
        {
            _3283 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3283 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3286].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3286].xyz * _3283) * _3283;
        if (!shadowed)
        {
            _24 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _24 = false;
        }
        if (_24)
        {
            do
            {
                float _3366 = fast::clamp(L.y, 0.0, 1.0);
                float _3368 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = draw.shadow.w == 5.0;
                }
                if (_3351)
                {
                    int _3386 = int(draw.cascadeShadow.data[13].x);
                    if (_3386 < 2)
                    {
                        _3350 = 1.0;
                        break;
                    }
                    float4x4 _3747 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3751 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3755 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3417 = 1.0 - _3366;
                    float3 _3421 = in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3417)));
                    _3352 = 0;
                    for (;;)
                    {
                        if (!(_3352 < 3))
                        {
                            _3353 = -1;
                            _3354 = 0.0;
                            break;
                        }
                        if (_3352 >= _3386)
                        {
                            _3353 = -1;
                            _3354 = 0.0;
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
                        float4 _3446 = float4(_3421, 1.0) * _3356;
                        float _3448 = _3446.w;
                        float3 _3450 = _3446.xyz / float3(_3448);
                        if (_3448 > 0.0)
                        {
                            _3351 = abs(_3450.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3351 = false;
                        }
                        if (_3351)
                        {
                            _3357 = abs(_3450.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3357 = false;
                        }
                        if (_3357)
                        {
                            _3358 = _3450.z >= 0.0;
                        }
                        else
                        {
                            _3358 = false;
                        }
                        if (_3358)
                        {
                            _3359 = _3450.z <= 1.0;
                        }
                        else
                        {
                            _3359 = false;
                        }
                        if (_3359)
                        {
                            _3353 = _3352;
                            _3354 = precise::max(abs(_3450.x), abs(_3450.y));
                            break;
                        }
                        _3352++;
                        continue;
                    }
                    if (_3353 < 0)
                    {
                        _3350 = 1.0;
                        break;
                    }
                    float _3500 = draw.cascadeShadow.data[14].z / float(_3386);
                    float _3505 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3417));
                    bool _3509 = _3353 == 0;
                    if (_3509)
                    {
                        _3355 = 1.0;
                    }
                    else
                    {
                        if (_3353 == 1)
                        {
                            _3355 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3355 = 3.0;
                        }
                    }
                    float _3519 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3417);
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
                    float4 _3539 = float4(draw.cascadeShadow.data[14].x + (float(_3353) * _3500), draw.cascadeShadow.data[14].y, _3500, draw.cascadeShadow.data[14].w);
                    float _3541 = _3505 * _3355;
                    do
                    {
                        float4 _3769 = float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (_3519 * _3355)), 1.0) * _3356;
                        float _3771 = _3769.w;
                        float3 _3773 = _3769.xyz / float3(_3771);
                        if (_3771 <= 0.0)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            _3758 = any(abs(_3773.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3758)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            _3758 = _3773.z < 0.0;
                        }
                        if (_3758)
                        {
                            _3758 = true;
                        }
                        else
                        {
                            _3758 = _3773.z > 1.0;
                        }
                        if (_3758)
                        {
                            _3757 = 1.0;
                            break;
                        }
                        uint2 _3919 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3926 = float2(float(_3919.x), float(_3919.y));
                        float2 _3799 = _3539.zw * _3926;
                        float2 _3804 = ((_3773.xy * float2(0.5, -0.5)) + float2(0.5)) * _3799;
                        int _3759 = 0;
                        float _3761 = 0.0;
                        int _3760 = 0;
                        for (;;)
                        {
                            if (!(_3759 < 8))
                            {
                                break;
                            }
                            float _3929 = float(_3759);
                            float _3935 = (_3929 * 2.3999631404876708984375) + _3368;
                            float2 _3825 = _3539.xy + (fast::clamp(_3804 + ((float2(cos(_3935), sin(_3935)) * sqrt((_3929 + 0.5) * 0.125)) * 5.5), float2(0.5), _3799 - float2(0.5)) / _3926);
                            float _3827 = _3825.y;
                            _3825.y = mix(_3827, 1.0 - _3827, draw.options.z);
                            float _3942 = dot(shadowImage.sample(shadowImageSmplr, _3825, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                            _3757 = 1.0;
                            break;
                        }
                        float _3859 = _3773.z;
                        float _3864 = fast::clamp(1.14999997615814208984375 + (precise::max(_3859 - (_3761 / float(_3760)), 0.0) * (130.0 / _3355)), 1.14999997615814208984375, 7.5);
                        _3759 = 0;
                        float _3763 = 0.0;
                        for (;;)
                        {
                            if (!(_3759 < 16))
                            {
                                break;
                            }
                            float _3945 = float(_3759);
                            float _3951 = (_3945 * 2.3999631404876708984375) + _3368;
                            float2 _3882 = _3539.xy + (fast::clamp(_3804 + ((float2(cos(_3951), sin(_3951)) * sqrt((_3945 + 0.5) * 0.0625)) * _3864), float2(0.5), _3799 - float2(0.5)) / _3926);
                            float _3884 = _3882.y;
                            _3882.y = mix(_3884, 1.0 - _3884, draw.options.z);
                            if ((_3859 - _3541) > dot(shadowImage.sample(shadowImageSmplr, _3882, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3761 = 1.0;
                            }
                            else
                            {
                                _3761 = 0.0;
                            }
                            _3759++;
                            _3763 += _3761;
                            continue;
                        }
                        _3757 = 1.0 - (draw.cascadeShadow.data[13].z * (_3763 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3351 = (_3353 + 1) < _3386;
                    }
                    else
                    {
                        _3351 = false;
                    }
                    if (_3351)
                    {
                        float _3560 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3354);
                        if (_3560 > 0.0)
                        {
                            int _3564 = _3353 + 1;
                            bool _3565 = _3564 == 1;
                            if (_3565)
                            {
                                _3360 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3360 = 3.0;
                            }
                            if (_3565)
                            {
                                _3361 = _3751;
                            }
                            else
                            {
                                _3361 = _3755;
                            }
                            float4 _3579 = float4(draw.cascadeShadow.data[14].x + (float(_3564) * _3500), draw.cascadeShadow.data[14].y, _3500, draw.cascadeShadow.data[14].w);
                            float _3581 = _3505 * _3360;
                            do
                            {
                                float4 _3972 = float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (_3519 * _3360)), 1.0) * _3361;
                                float _3974 = _3972.w;
                                float3 _3976 = _3972.xyz / float3(_3974);
                                if (_3974 <= 0.0)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    _3961 = any(abs(_3976.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3961)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    _3961 = _3976.z < 0.0;
                                }
                                if (_3961)
                                {
                                    _3961 = true;
                                }
                                else
                                {
                                    _3961 = _3976.z > 1.0;
                                }
                                if (_3961)
                                {
                                    _3960 = 1.0;
                                    break;
                                }
                                uint2 _4122 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4129 = float2(float(_4122.x), float(_4122.y));
                                float2 _4002 = _3579.zw * _4129;
                                float2 _4007 = ((_3976.xy * float2(0.5, -0.5)) + float2(0.5)) * _4002;
                                int _3962 = 0;
                                float _3964 = 0.0;
                                int _3963 = 0;
                                for (;;)
                                {
                                    if (!(_3962 < 8))
                                    {
                                        break;
                                    }
                                    float _4132 = float(_3962);
                                    float _4138 = (_4132 * 2.3999631404876708984375) + _3368;
                                    float2 _4028 = _3579.xy + (fast::clamp(_4007 + ((float2(cos(_4138), sin(_4138)) * sqrt((_4132 + 0.5) * 0.125)) * 5.5), float2(0.5), _4002 - float2(0.5)) / _4129);
                                    float _4030 = _4028.y;
                                    _4028.y = mix(_4030, 1.0 - _4030, draw.options.z);
                                    float _4145 = dot(shadowImage.sample(shadowImageSmplr, _4028, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                                    _3960 = 1.0;
                                    break;
                                }
                                float _4062 = _3976.z;
                                float _4067 = fast::clamp(1.14999997615814208984375 + (precise::max(_4062 - (_3964 / float(_3963)), 0.0) * (130.0 / _3360)), 1.14999997615814208984375, 7.5);
                                _3962 = 0;
                                float _3966 = 0.0;
                                for (;;)
                                {
                                    if (!(_3962 < 16))
                                    {
                                        break;
                                    }
                                    float _4148 = float(_3962);
                                    float _4154 = (_4148 * 2.3999631404876708984375) + _3368;
                                    float2 _4085 = _3579.xy + (fast::clamp(_4007 + ((float2(cos(_4154), sin(_4154)) * sqrt((_4148 + 0.5) * 0.0625)) * _4067), float2(0.5), _4002 - float2(0.5)) / _4129);
                                    float _4087 = _4085.y;
                                    _4085.y = mix(_4087, 1.0 - _4087, draw.options.z);
                                    if ((_4062 - _3581) > dot(shadowImage.sample(shadowImageSmplr, _4085, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3964 = 1.0;
                                    }
                                    else
                                    {
                                        _3964 = 0.0;
                                    }
                                    _3962++;
                                    _3966 += _3964;
                                    continue;
                                }
                                _3960 = 1.0 - (draw.cascadeShadow.data[13].z * (_3966 * 0.0625));
                                break;
                            } while(false);
                            _3350 = mix(_3757, _3960, _3560);
                            break;
                        }
                    }
                    _3350 = _3757;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = draw.shadow.w == 3.0;
                }
                if (!_3351)
                {
                    _3350 = 1.0;
                    break;
                }
                float _3603 = 1.0 - _3366;
                float _3612 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3603));
                float4 _3616 = draw.shadowView * float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3603))), 1.0);
                float _3618 = _3616.w;
                float3 _3620 = _3616.xyz / float3(_3618);
                if (_3618 <= 0.0)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = any(abs(_3620.xy) > float2(0.99500000476837158203125));
                }
                if (_3351)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = _3620.z < 0.0;
                }
                if (_3351)
                {
                    _3351 = true;
                }
                else
                {
                    _3351 = _3620.z > 1.0;
                }
                if (_3351)
                {
                    _3350 = 1.0;
                    break;
                }
                float2 _4167 = (_3620.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4162 = float2(_4167.x, 1.0 - _4167.y);
                }
                else
                {
                    _4162 = _4167;
                }
                uint2 _4186 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3648 = float2(1.0) / float2(float(_4186.x), float(_4186.y));
                _3352 = 0;
                _3354 = 0.0;
                _3353 = 0;
                for (;;)
                {
                    if (!(_3352 < 8))
                    {
                        break;
                    }
                    float _4196 = float(_3352);
                    float _4202 = (_4196 * 2.3999631404876708984375) + _3368;
                    float _4209 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4162 + (((float2(cos(_4202), sin(_4202)) * sqrt((_4196 + 0.5) * 0.125)) * 6.5) * _3648), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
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
                    _3350 = 1.0;
                    break;
                }
                float _3687 = _3620.z;
                float _3696 = fast::clamp(1.25 + (precise::max(_3687 - (_3354 / float(_3353)), 0.0) * 140.0), 1.25, 8.5);
                _3352 = 0;
                _3355 = 0.0;
                for (;;)
                {
                    if (!(_3352 < 16))
                    {
                        break;
                    }
                    float _4212 = float(_3352);
                    float _4218 = (_4212 * 2.3999631404876708984375) + _3368;
                    if ((_3687 - _3612) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4162 + (((float2(cos(_4218), sin(_4218)) * sqrt((_4212 + 0.5) * 0.0625)) * _3696) * _3648), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3354 = 1.0;
                    }
                    else
                    {
                        _3354 = 0.0;
                    }
                    _3352++;
                    _3355 += _3354;
                    continue;
                }
                _3350 = 1.0 - (draw.shadow.y * (_3355 * 0.0625));
                break;
            } while(false);
            vis = mix(1.0, _3350, fast::clamp(parameters.shadowStrength, 0.0, 1.0));
            shadowed = true;
        }
        else
        {
            vis = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (precise::max((dot(_267, L) + _274) / (1.0 + _274), 0.0) + ((powr(1.0 - precise::max(dot(_267, _243), 0.0), 2.5) * parameters.rimStrength) * _225))) * vis);
        continue;
    }
    float3 _4238 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4242 = length(_4238);
    float _4250 = (draw.environment.data[1].w * _4242) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4253 = _4238 / float3(precise::max(_4242, 9.9999999747524270787835121154785e-07));
    _4288 = false;
    float3 _4289;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4288 = true;
            _4289 = draw.environment.data[1].xyz;
            break;
        }
        int _4290 = 0;
        float3 _4291;
        for (;;)
        {
            bool _4308_ladder_break = false;
            do
            {
                if (!(_4290 < int(draw.environment.data[0].w)))
                {
                    _4308_ladder_break = true;
                    break;
                }
                int _4319 = 2 * _4290;
                int _4320 = 4 + _4319;
                if (draw.environment.data[_4320].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4291 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4291 = draw.environment.data[_4320].xyz;
                }
                float _4343 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4288 = true;
                _4289 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4319].xyz * draw.environment.data[3].y) * ((1.0 - _4343) / powr(precise::max((1.0 + _4343) - ((2.0 * draw.environment.data[3].z) * dot(_4253, fast::normalize(_4291))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        _4289 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4279 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_litSpriteFragment = float4(mix(mix(mix(albedo * 0.550000011920928955078125, lit, float3(_225)), _4289, float3(1.0 - exp((-_4250) * _4250))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4279) * _4279))) * alpha, alpha);
    return out;
}

