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
    bool _4156 = false;
    litSpriteFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float3 _1972 = float3(in.input_texcoord, 1.0);
    float _1976 = dot(draw.uvU.xyz, _1972);
    float _1980 = dot(draw.uvV.xyz, _1972);
    float2 _1969;
    if (draw.options.y > 0.0)
    {
        _1969 = float2(_1976, 1.0 - _1980);
    }
    else
    {
        _1969 = float2(_1976, _1980);
    }
    float4 texel = base.sample(baseSmplr, _1969);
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
        float4 _4258 = _169;
        _4258.x = _174.x;
        _4258.y = _174.y;
        _4258.z = _174.z;
        texel = _4258;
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
    float3 _4240 = in.input_worldPosition;
    float3 _4241 = in.input_worldNormal;
    float2 _4242 = in.input_texcoord;
    float2 _4244 = in.input_texcoord1;
    float2 _4245 = in.input_texcoord2;
    float2 _4246 = in.input_texcoord3;
    float3 _2000;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2064 = abs(draw.lightmap.x) - 1.0;
            float2 _2066;
            do
            {
                if (_2064 > 2.5)
                {
                    _2066 = _4246;
                    break;
                }
                if (_2064 > 1.5)
                {
                    _2066 = _4245;
                    break;
                }
                if (_2064 > 0.5)
                {
                    _2066 = _4244;
                    break;
                }
                _2066 = _4242;
                break;
            } while(false);
            float2 _2050 = (_2066 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2089;
            if (draw.lightmap.x < 0.0)
            {
                _2089 = float2(_2050.x, 1.0 - _2050.y);
            }
            else
            {
                _2089 = _2050;
            }
            _2000 = lightmapImage.sample(lightmapImageSmplr, _2089).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            float3 _2001;
            if (dot(_4241, _4241) > 0.0)
            {
                _2001 = fast::normalize(_4241);
            }
            else
            {
                _2001 = float3(0.0, 1.0, 0.0);
            }
            int _2125 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2129 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2138 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2140 = _2125 - 1;
            int _2142 = _2129 - 1;
            float3 _2145 = fast::clamp((_4240 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2138), float(_2140), float(_2142));
            int _2149 = clamp(int(floor(_2145.x)), 0, _2138);
            int _2153 = clamp(int(floor(_2145.y)), 0, _2140);
            int _2157 = clamp(int(floor(_2145.z)), 0, _2142);
            int _2159 = min((_2149 + 1), _2138);
            int _2161 = min((_2153 + 1), _2140);
            int _2163 = min((_2157 + 1), _2142);
            float3 _2168 = _2145 - float3(float(_2149), float(_2153), float(_2157));
            int _2194 = (_2157 * _2125) + _2153;
            int _2190;
            if (draw.probeGrid.z > 0.5)
            {
                _2190 = ((_2125 * _2129) - 1) - _2194;
            }
            else
            {
                _2190 = _2194;
            }
            int _2202 = _2149 * 7;
            float4 _2207 = probeVolumeImage.read(uint2(int2(_2202, _2190)), 0);
            float4 _2214 = probeVolumeImage.read(uint2(int2(_2202 + 1, _2190)), 0);
            float4 _2221 = probeVolumeImage.read(uint2(int2(_2202 + 2, _2190)), 0);
            float4 _2228 = probeVolumeImage.read(uint2(int2(_2202 + 3, _2190)), 0);
            float4 _2235 = probeVolumeImage.read(uint2(int2(_2202 + 4, _2190)), 0);
            float4 _2242 = probeVolumeImage.read(uint2(int2(_2202 + 5, _2190)), 0);
            float _2278 = 1.09254801273345947265625 * _2001.x;
            float3 _2308 = precise::max(((((((((_2207.xyz * 0.2820949852466583251953125) + (float3(_2207.w, _2214.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2214.zw, _2221.x) * (0.48860299587249755859375 * _2001.z))) + (_2221.yzw * (0.48860299587249755859375 * _2001.x))) + (_2228.xyz * (_2278 * _2001.y))) + (float3(_2228.w, _2235.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2235.zw, _2242.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2242.yzw * (_2278 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2202 + 6, _2190)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2313 = (_2157 * _2125) + _2153;
            int _2309;
            if (draw.probeGrid.z > 0.5)
            {
                _2309 = ((_2125 * _2129) - 1) - _2313;
            }
            else
            {
                _2309 = _2313;
            }
            int _2321 = _2159 * 7;
            float4 _2326 = probeVolumeImage.read(uint2(int2(_2321, _2309)), 0);
            float4 _2333 = probeVolumeImage.read(uint2(int2(_2321 + 1, _2309)), 0);
            float4 _2340 = probeVolumeImage.read(uint2(int2(_2321 + 2, _2309)), 0);
            float4 _2347 = probeVolumeImage.read(uint2(int2(_2321 + 3, _2309)), 0);
            float4 _2354 = probeVolumeImage.read(uint2(int2(_2321 + 4, _2309)), 0);
            float4 _2361 = probeVolumeImage.read(uint2(int2(_2321 + 5, _2309)), 0);
            float _2397 = 1.09254801273345947265625 * _2001.x;
            float3 _2427 = precise::max(((((((((_2326.xyz * 0.2820949852466583251953125) + (float3(_2326.w, _2333.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2333.zw, _2340.x) * (0.48860299587249755859375 * _2001.z))) + (_2340.yzw * (0.48860299587249755859375 * _2001.x))) + (_2347.xyz * (_2397 * _2001.y))) + (float3(_2347.w, _2354.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2354.zw, _2361.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2361.yzw * (_2397 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2321 + 6, _2309)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2432 = (_2157 * _2125) + _2161;
            int _2428;
            if (draw.probeGrid.z > 0.5)
            {
                _2428 = ((_2125 * _2129) - 1) - _2432;
            }
            else
            {
                _2428 = _2432;
            }
            int _2440 = _2149 * 7;
            float4 _2445 = probeVolumeImage.read(uint2(int2(_2440, _2428)), 0);
            float4 _2452 = probeVolumeImage.read(uint2(int2(_2440 + 1, _2428)), 0);
            float4 _2459 = probeVolumeImage.read(uint2(int2(_2440 + 2, _2428)), 0);
            float4 _2466 = probeVolumeImage.read(uint2(int2(_2440 + 3, _2428)), 0);
            float4 _2473 = probeVolumeImage.read(uint2(int2(_2440 + 4, _2428)), 0);
            float4 _2480 = probeVolumeImage.read(uint2(int2(_2440 + 5, _2428)), 0);
            float _2516 = 1.09254801273345947265625 * _2001.x;
            float3 _2546 = precise::max(((((((((_2445.xyz * 0.2820949852466583251953125) + (float3(_2445.w, _2452.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2452.zw, _2459.x) * (0.48860299587249755859375 * _2001.z))) + (_2459.yzw * (0.48860299587249755859375 * _2001.x))) + (_2466.xyz * (_2516 * _2001.y))) + (float3(_2466.w, _2473.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2473.zw, _2480.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2480.yzw * (_2516 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2440 + 6, _2428)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2551 = (_2157 * _2125) + _2161;
            int _2547;
            if (draw.probeGrid.z > 0.5)
            {
                _2547 = ((_2125 * _2129) - 1) - _2551;
            }
            else
            {
                _2547 = _2551;
            }
            int _2559 = _2159 * 7;
            float4 _2564 = probeVolumeImage.read(uint2(int2(_2559, _2547)), 0);
            float4 _2571 = probeVolumeImage.read(uint2(int2(_2559 + 1, _2547)), 0);
            float4 _2578 = probeVolumeImage.read(uint2(int2(_2559 + 2, _2547)), 0);
            float4 _2585 = probeVolumeImage.read(uint2(int2(_2559 + 3, _2547)), 0);
            float4 _2592 = probeVolumeImage.read(uint2(int2(_2559 + 4, _2547)), 0);
            float4 _2599 = probeVolumeImage.read(uint2(int2(_2559 + 5, _2547)), 0);
            float _2635 = 1.09254801273345947265625 * _2001.x;
            float3 _2665 = precise::max(((((((((_2564.xyz * 0.2820949852466583251953125) + (float3(_2564.w, _2571.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2571.zw, _2578.x) * (0.48860299587249755859375 * _2001.z))) + (_2578.yzw * (0.48860299587249755859375 * _2001.x))) + (_2585.xyz * (_2635 * _2001.y))) + (float3(_2585.w, _2592.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2592.zw, _2599.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2599.yzw * (_2635 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2559 + 6, _2547)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2670 = (_2163 * _2125) + _2153;
            int _2666;
            if (draw.probeGrid.z > 0.5)
            {
                _2666 = ((_2125 * _2129) - 1) - _2670;
            }
            else
            {
                _2666 = _2670;
            }
            int _2678 = _2149 * 7;
            float4 _2683 = probeVolumeImage.read(uint2(int2(_2678, _2666)), 0);
            float4 _2690 = probeVolumeImage.read(uint2(int2(_2678 + 1, _2666)), 0);
            float4 _2697 = probeVolumeImage.read(uint2(int2(_2678 + 2, _2666)), 0);
            float4 _2704 = probeVolumeImage.read(uint2(int2(_2678 + 3, _2666)), 0);
            float4 _2711 = probeVolumeImage.read(uint2(int2(_2678 + 4, _2666)), 0);
            float4 _2718 = probeVolumeImage.read(uint2(int2(_2678 + 5, _2666)), 0);
            float _2754 = 1.09254801273345947265625 * _2001.x;
            float3 _2784 = precise::max(((((((((_2683.xyz * 0.2820949852466583251953125) + (float3(_2683.w, _2690.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2690.zw, _2697.x) * (0.48860299587249755859375 * _2001.z))) + (_2697.yzw * (0.48860299587249755859375 * _2001.x))) + (_2704.xyz * (_2754 * _2001.y))) + (float3(_2704.w, _2711.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2711.zw, _2718.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2718.yzw * (_2754 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2678 + 6, _2666)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2789 = (_2163 * _2125) + _2153;
            int _2785;
            if (draw.probeGrid.z > 0.5)
            {
                _2785 = ((_2125 * _2129) - 1) - _2789;
            }
            else
            {
                _2785 = _2789;
            }
            int _2797 = _2159 * 7;
            float4 _2802 = probeVolumeImage.read(uint2(int2(_2797, _2785)), 0);
            float4 _2809 = probeVolumeImage.read(uint2(int2(_2797 + 1, _2785)), 0);
            float4 _2816 = probeVolumeImage.read(uint2(int2(_2797 + 2, _2785)), 0);
            float4 _2823 = probeVolumeImage.read(uint2(int2(_2797 + 3, _2785)), 0);
            float4 _2830 = probeVolumeImage.read(uint2(int2(_2797 + 4, _2785)), 0);
            float4 _2837 = probeVolumeImage.read(uint2(int2(_2797 + 5, _2785)), 0);
            float _2873 = 1.09254801273345947265625 * _2001.x;
            float3 _2903 = precise::max(((((((((_2802.xyz * 0.2820949852466583251953125) + (float3(_2802.w, _2809.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2809.zw, _2816.x) * (0.48860299587249755859375 * _2001.z))) + (_2816.yzw * (0.48860299587249755859375 * _2001.x))) + (_2823.xyz * (_2873 * _2001.y))) + (float3(_2823.w, _2830.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2830.zw, _2837.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2837.yzw * (_2873 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2797 + 6, _2785)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _2908 = (_2163 * _2125) + _2161;
            int _2904;
            if (draw.probeGrid.z > 0.5)
            {
                _2904 = ((_2125 * _2129) - 1) - _2908;
            }
            else
            {
                _2904 = _2908;
            }
            int _2916 = _2149 * 7;
            float4 _2921 = probeVolumeImage.read(uint2(int2(_2916, _2904)), 0);
            float4 _2928 = probeVolumeImage.read(uint2(int2(_2916 + 1, _2904)), 0);
            float4 _2935 = probeVolumeImage.read(uint2(int2(_2916 + 2, _2904)), 0);
            float4 _2942 = probeVolumeImage.read(uint2(int2(_2916 + 3, _2904)), 0);
            float4 _2949 = probeVolumeImage.read(uint2(int2(_2916 + 4, _2904)), 0);
            float4 _2956 = probeVolumeImage.read(uint2(int2(_2916 + 5, _2904)), 0);
            float _2992 = 1.09254801273345947265625 * _2001.x;
            float3 _3022 = precise::max(((((((((_2921.xyz * 0.2820949852466583251953125) + (float3(_2921.w, _2928.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_2928.zw, _2935.x) * (0.48860299587249755859375 * _2001.z))) + (_2935.yzw * (0.48860299587249755859375 * _2001.x))) + (_2942.xyz * (_2992 * _2001.y))) + (float3(_2942.w, _2949.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_2949.zw, _2956.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_2956.yzw * (_2992 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_2916 + 6, _2904)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            int _3027 = (_2163 * _2125) + _2161;
            int _3023;
            if (draw.probeGrid.z > 0.5)
            {
                _3023 = ((_2125 * _2129) - 1) - _3027;
            }
            else
            {
                _3023 = _3027;
            }
            int _3035 = _2159 * 7;
            float4 _3040 = probeVolumeImage.read(uint2(int2(_3035, _3023)), 0);
            float4 _3047 = probeVolumeImage.read(uint2(int2(_3035 + 1, _3023)), 0);
            float4 _3054 = probeVolumeImage.read(uint2(int2(_3035 + 2, _3023)), 0);
            float4 _3061 = probeVolumeImage.read(uint2(int2(_3035 + 3, _3023)), 0);
            float4 _3068 = probeVolumeImage.read(uint2(int2(_3035 + 4, _3023)), 0);
            float4 _3075 = probeVolumeImage.read(uint2(int2(_3035 + 5, _3023)), 0);
            float _3111 = 1.09254801273345947265625 * _2001.x;
            float3 _3141 = precise::max(((((((((_3040.xyz * 0.2820949852466583251953125) + (float3(_3040.w, _3047.xy) * (0.48860299587249755859375 * _2001.y))) + (float3(_3047.zw, _3054.x) * (0.48860299587249755859375 * _2001.z))) + (_3054.yzw * (0.48860299587249755859375 * _2001.x))) + (_3061.xyz * (_3111 * _2001.y))) + (float3(_3061.w, _3068.xy) * ((1.09254801273345947265625 * _2001.y) * _2001.z))) + (float3(_3068.zw, _3075.x) * (0.3153919875621795654296875 * (((3.0 * _2001.z) * _2001.z) - 1.0)))) + (_3075.yzw * (_3111 * _2001.z))) + (probeVolumeImage.read(uint2(int2(_3035 + 6, _3023)), 0).xyz * (0.546274006366729736328125 * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), float3(0.0));
            float3 _2178 = float3(_2168.x);
            float3 _2184 = float3(_2168.y);
            _2000 = mix(mix(mix(_2308, _2427, _2178), mix(_2546, _2665, _2178), _2184), mix(mix(_2784, _2903, _2178), mix(_3022, _3141, _2178), _2184), float3(_2168.z));
            break;
        }
        _2000 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3149 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (_2000 * 1.14999997615814208984375);
    bool _24;
    float vis;
    float3 _3150;
    float _3151;
    float _3218;
    bool _3219;
    int _3220;
    int _3221;
    float _3222;
    float _3223;
    float4x4 _3224;
    bool _3225;
    bool _3226;
    bool _3227;
    float _3228;
    float4x4 _3229;
    float _3625;
    bool _3626;
    float _3828;
    bool _3829;
    float2 _4030;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3149)
        {
            break;
        }
        int _3154 = 2 * i;
        int _3155 = 4 + _3154;
        bool _3160 = draw.environment.data[_3155].w > 0.0;
        if (_3160)
        {
            _3150 = draw.environment.data[_3155].xyz - in.input_worldPosition;
        }
        else
        {
            _3150 = draw.environment.data[_3155].xyz;
        }
        float _3169 = precise::max(length(_3150), 9.9999999747524270787835121154785e-07);
        float3 L = _3150 / float3(_3169);
        if (_3160)
        {
            _3151 = precise::max(1.0 - (_3169 / draw.environment.data[_3155].w), 0.0);
        }
        else
        {
            _3151 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3151 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3154].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3154].xyz * _3151) * _3151;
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
                float _3234 = fast::clamp(L.y, 0.0, 1.0);
                float _3236 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = draw.shadow.w == 5.0;
                }
                if (_3219)
                {
                    int _3254 = int(draw.cascadeShadow.data[13].x);
                    if (_3254 < 2)
                    {
                        _3218 = 1.0;
                        break;
                    }
                    float4x4 _3615 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _3619 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _3623 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3285 = 1.0 - _3234;
                    float3 _3289 = in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3285)));
                    _3220 = 0;
                    for (;;)
                    {
                        if (!(_3220 < 3))
                        {
                            _3221 = -1;
                            _3222 = 0.0;
                            break;
                        }
                        if (_3220 >= _3254)
                        {
                            _3221 = -1;
                            _3222 = 0.0;
                            break;
                        }
                        if (_3220 == 0)
                        {
                            _3224 = _3615;
                        }
                        else
                        {
                            if (_3220 == 1)
                            {
                                _3224 = _3619;
                            }
                            else
                            {
                                _3224 = _3623;
                            }
                        }
                        float4 _3314 = float4(_3289, 1.0) * _3224;
                        float _3316 = _3314.w;
                        float3 _3318 = _3314.xyz / float3(_3316);
                        if (_3316 > 0.0)
                        {
                            _3219 = abs(_3318.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3219 = false;
                        }
                        if (_3219)
                        {
                            _3225 = abs(_3318.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3225 = false;
                        }
                        if (_3225)
                        {
                            _3226 = _3318.z >= 0.0;
                        }
                        else
                        {
                            _3226 = false;
                        }
                        if (_3226)
                        {
                            _3227 = _3318.z <= 1.0;
                        }
                        else
                        {
                            _3227 = false;
                        }
                        if (_3227)
                        {
                            _3221 = _3220;
                            _3222 = precise::max(abs(_3318.x), abs(_3318.y));
                            break;
                        }
                        _3220++;
                        continue;
                    }
                    if (_3221 < 0)
                    {
                        _3218 = 1.0;
                        break;
                    }
                    float _3368 = draw.cascadeShadow.data[14].z / float(_3254);
                    float _3373 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3285));
                    bool _3377 = _3221 == 0;
                    if (_3377)
                    {
                        _3223 = 1.0;
                    }
                    else
                    {
                        if (_3221 == 1)
                        {
                            _3223 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3223 = 3.0;
                        }
                    }
                    float _3387 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3285);
                    if (_3377)
                    {
                        _3224 = _3615;
                    }
                    else
                    {
                        if (_3221 == 1)
                        {
                            _3224 = _3619;
                        }
                        else
                        {
                            _3224 = _3623;
                        }
                    }
                    float4 _3407 = float4(draw.cascadeShadow.data[14].x + (float(_3221) * _3368), draw.cascadeShadow.data[14].y, _3368, draw.cascadeShadow.data[14].w);
                    float _3409 = _3373 * _3223;
                    do
                    {
                        float4 _3637 = float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (_3387 * _3223)), 1.0) * _3224;
                        float _3639 = _3637.w;
                        float3 _3641 = _3637.xyz / float3(_3639);
                        if (_3639 <= 0.0)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            _3626 = any(abs(_3641.xy) > float2(0.99500000476837158203125));
                        }
                        if (_3626)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            _3626 = _3641.z < 0.0;
                        }
                        if (_3626)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            _3626 = _3641.z > 1.0;
                        }
                        if (_3626)
                        {
                            _3625 = 1.0;
                            break;
                        }
                        uint2 _3787 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3794 = float2(float(_3787.x), float(_3787.y));
                        float2 _3667 = _3407.zw * _3794;
                        float2 _3672 = ((_3641.xy * float2(0.5, -0.5)) + float2(0.5)) * _3667;
                        int _3627 = 0;
                        float _3629 = 0.0;
                        int _3628 = 0;
                        for (;;)
                        {
                            if (!(_3627 < 8))
                            {
                                break;
                            }
                            float _3797 = float(_3627);
                            float _3803 = (_3797 * 2.3999631404876708984375) + _3236;
                            float2 _3693 = _3407.xy + (fast::clamp(_3672 + ((float2(cos(_3803), sin(_3803)) * sqrt((_3797 + 0.5) * 0.125)) * 5.5), float2(0.5), _3667 - float2(0.5)) / _3794);
                            float _3695 = _3693.y;
                            _3693.y = mix(_3695, 1.0 - _3695, draw.options.z);
                            float _3810 = dot(shadowImage.sample(shadowImageSmplr, _3693, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3810 < (_3641.z - _3409))
                            {
                                _3629 += _3810;
                                _3628++;
                            }
                            _3627++;
                            continue;
                        }
                        if (_3628 == 0)
                        {
                            _3625 = 1.0;
                            break;
                        }
                        float _3727 = _3641.z;
                        float _3732 = fast::clamp(1.14999997615814208984375 + (precise::max(_3727 - (_3629 / float(_3628)), 0.0) * (130.0 / _3223)), 1.14999997615814208984375, 7.5);
                        _3627 = 0;
                        float _3631 = 0.0;
                        for (;;)
                        {
                            if (!(_3627 < 16))
                            {
                                break;
                            }
                            float _3813 = float(_3627);
                            float _3819 = (_3813 * 2.3999631404876708984375) + _3236;
                            float2 _3750 = _3407.xy + (fast::clamp(_3672 + ((float2(cos(_3819), sin(_3819)) * sqrt((_3813 + 0.5) * 0.0625)) * _3732), float2(0.5), _3667 - float2(0.5)) / _3794);
                            float _3752 = _3750.y;
                            _3750.y = mix(_3752, 1.0 - _3752, draw.options.z);
                            if ((_3727 - _3409) > dot(shadowImage.sample(shadowImageSmplr, _3750, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3629 = 1.0;
                            }
                            else
                            {
                                _3629 = 0.0;
                            }
                            _3627++;
                            _3631 += _3629;
                            continue;
                        }
                        _3625 = 1.0 - (draw.cascadeShadow.data[13].z * (_3631 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3219 = (_3221 + 1) < _3254;
                    }
                    else
                    {
                        _3219 = false;
                    }
                    if (_3219)
                    {
                        float _3428 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3222);
                        if (_3428 > 0.0)
                        {
                            int _3432 = _3221 + 1;
                            bool _3433 = _3432 == 1;
                            if (_3433)
                            {
                                _3228 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3228 = 3.0;
                            }
                            if (_3433)
                            {
                                _3229 = _3619;
                            }
                            else
                            {
                                _3229 = _3623;
                            }
                            float4 _3447 = float4(draw.cascadeShadow.data[14].x + (float(_3432) * _3368), draw.cascadeShadow.data[14].y, _3368, draw.cascadeShadow.data[14].w);
                            float _3449 = _3373 * _3228;
                            do
                            {
                                float4 _3840 = float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (_3387 * _3228)), 1.0) * _3229;
                                float _3842 = _3840.w;
                                float3 _3844 = _3840.xyz / float3(_3842);
                                if (_3842 <= 0.0)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    _3829 = any(abs(_3844.xy) > float2(0.99500000476837158203125));
                                }
                                if (_3829)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    _3829 = _3844.z < 0.0;
                                }
                                if (_3829)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    _3829 = _3844.z > 1.0;
                                }
                                if (_3829)
                                {
                                    _3828 = 1.0;
                                    break;
                                }
                                uint2 _3990 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _3997 = float2(float(_3990.x), float(_3990.y));
                                float2 _3870 = _3447.zw * _3997;
                                float2 _3875 = ((_3844.xy * float2(0.5, -0.5)) + float2(0.5)) * _3870;
                                int _3830 = 0;
                                float _3832 = 0.0;
                                int _3831 = 0;
                                for (;;)
                                {
                                    if (!(_3830 < 8))
                                    {
                                        break;
                                    }
                                    float _4000 = float(_3830);
                                    float _4006 = (_4000 * 2.3999631404876708984375) + _3236;
                                    float2 _3896 = _3447.xy + (fast::clamp(_3875 + ((float2(cos(_4006), sin(_4006)) * sqrt((_4000 + 0.5) * 0.125)) * 5.5), float2(0.5), _3870 - float2(0.5)) / _3997);
                                    float _3898 = _3896.y;
                                    _3896.y = mix(_3898, 1.0 - _3898, draw.options.z);
                                    float _4013 = dot(shadowImage.sample(shadowImageSmplr, _3896, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4013 < (_3844.z - _3449))
                                    {
                                        _3832 += _4013;
                                        _3831++;
                                    }
                                    _3830++;
                                    continue;
                                }
                                if (_3831 == 0)
                                {
                                    _3828 = 1.0;
                                    break;
                                }
                                float _3930 = _3844.z;
                                float _3935 = fast::clamp(1.14999997615814208984375 + (precise::max(_3930 - (_3832 / float(_3831)), 0.0) * (130.0 / _3228)), 1.14999997615814208984375, 7.5);
                                _3830 = 0;
                                float _3834 = 0.0;
                                for (;;)
                                {
                                    if (!(_3830 < 16))
                                    {
                                        break;
                                    }
                                    float _4016 = float(_3830);
                                    float _4022 = (_4016 * 2.3999631404876708984375) + _3236;
                                    float2 _3953 = _3447.xy + (fast::clamp(_3875 + ((float2(cos(_4022), sin(_4022)) * sqrt((_4016 + 0.5) * 0.0625)) * _3935), float2(0.5), _3870 - float2(0.5)) / _3997);
                                    float _3955 = _3953.y;
                                    _3953.y = mix(_3955, 1.0 - _3955, draw.options.z);
                                    if ((_3930 - _3449) > dot(shadowImage.sample(shadowImageSmplr, _3953, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3832 = 1.0;
                                    }
                                    else
                                    {
                                        _3832 = 0.0;
                                    }
                                    _3830++;
                                    _3834 += _3832;
                                    continue;
                                }
                                _3828 = 1.0 - (draw.cascadeShadow.data[13].z * (_3834 * 0.0625));
                                break;
                            } while(false);
                            _3218 = mix(_3625, _3828, _3428);
                            break;
                        }
                    }
                    _3218 = _3625;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = draw.shadow.w == 3.0;
                }
                if (!_3219)
                {
                    _3218 = 1.0;
                    break;
                }
                float _3471 = 1.0 - _3234;
                float _3480 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3471));
                float4 _3484 = draw.shadowView * float4(in.input_worldPosition + (float3(0.0, 1.0, 0.0) * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3471))), 1.0);
                float _3486 = _3484.w;
                float3 _3488 = _3484.xyz / float3(_3486);
                if (_3486 <= 0.0)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = any(abs(_3488.xy) > float2(0.99500000476837158203125));
                }
                if (_3219)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = _3488.z < 0.0;
                }
                if (_3219)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = _3488.z > 1.0;
                }
                if (_3219)
                {
                    _3218 = 1.0;
                    break;
                }
                float2 _4035 = (_3488.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4030 = float2(_4035.x, 1.0 - _4035.y);
                }
                else
                {
                    _4030 = _4035;
                }
                uint2 _4054 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3516 = float2(1.0) / float2(float(_4054.x), float(_4054.y));
                _3220 = 0;
                _3222 = 0.0;
                _3221 = 0;
                for (;;)
                {
                    if (!(_3220 < 8))
                    {
                        break;
                    }
                    float _4064 = float(_3220);
                    float _4070 = (_4064 * 2.3999631404876708984375) + _3236;
                    float _4077 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4030 + (((float2(cos(_4070), sin(_4070)) * sqrt((_4064 + 0.5) * 0.125)) * 6.5) * _3516), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4077 < (_3488.z - _3480))
                    {
                        _3222 += _4077;
                        _3221++;
                    }
                    _3220++;
                    continue;
                }
                if (_3221 == 0)
                {
                    _3218 = 1.0;
                    break;
                }
                float _3555 = _3488.z;
                float _3564 = fast::clamp(1.25 + (precise::max(_3555 - (_3222 / float(_3221)), 0.0) * 140.0), 1.25, 8.5);
                _3220 = 0;
                _3223 = 0.0;
                for (;;)
                {
                    if (!(_3220 < 16))
                    {
                        break;
                    }
                    float _4080 = float(_3220);
                    float _4086 = (_4080 * 2.3999631404876708984375) + _3236;
                    if ((_3555 - _3480) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4030 + (((float2(cos(_4086), sin(_4086)) * sqrt((_4080 + 0.5) * 0.0625)) * _3564) * _3516), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3222 = 1.0;
                    }
                    else
                    {
                        _3222 = 0.0;
                    }
                    _3220++;
                    _3223 += _3222;
                    continue;
                }
                _3218 = 1.0 - (draw.shadow.y * (_3223 * 0.0625));
                break;
            } while(false);
            vis = mix(1.0, _3218, fast::clamp(parameters.shadowStrength, 0.0, 1.0));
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
    float3 _4106 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4110 = length(_4106);
    float _4118 = (draw.environment.data[1].w * _4110) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4121 = _4106 / float3(precise::max(_4110, 9.9999999747524270787835121154785e-07));
    _4156 = false;
    float3 _4157;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4156 = true;
            _4157 = draw.environment.data[1].xyz;
            break;
        }
        int _4158 = 0;
        float3 _4159;
        for (;;)
        {
            bool _4176_ladder_break = false;
            do
            {
                if (!(_4158 < int(draw.environment.data[0].w)))
                {
                    _4176_ladder_break = true;
                    break;
                }
                int _4187 = 2 * _4158;
                int _4188 = 4 + _4187;
                if (draw.environment.data[_4188].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4159 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4159 = draw.environment.data[_4188].xyz;
                }
                float _4211 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4156 = true;
                _4157 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4187].xyz * draw.environment.data[3].y) * ((1.0 - _4211) / powr(precise::max((1.0 + _4211) - ((2.0 * draw.environment.data[3].z) * dot(_4121, fast::normalize(_4159))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4176_ladder_break = true;
                break;
            } while(false);
            if (_4176_ladder_break)
            {
                break;
            }
            _4158++;
            continue;
        }
        if (_4156)
        {
            break;
        }
        _4156 = true;
        _4157 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4147 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_litSpriteFragment = float4(mix(mix(mix(albedo * 0.550000011920928955078125, lit, float3(_225)), _4157, float3(1.0 - exp((-_4118) * _4118))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4147) * _4147))) * alpha, alpha);
    return out;
}

