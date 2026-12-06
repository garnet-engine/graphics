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

struct ProjectedDecalParameters_std140
{
    float4x4 inverseModel;
    packed_float3 decalForward;
    float opacity;
    packed_float3 decalRight;
    float angleCutoff;
    float angleFade;
    float depthFade;
    float edgeFade;
    int ormPacked;
};

struct projectedDecalFragment_out
{
    float4 entryPointParam_projectedDecalFragment [[color(0)]];
};

fragment projectedDecalFragment_out projectedDecalFragment(constant Draw3D_std140& draw [[buffer(2)]], constant ProjectedDecalParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> sceneDepthImage [[texture(8)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler sceneDepthImageSmplr [[sampler(8)]], float4 gl_FragCoord [[position]])
{
    bool _3332 = false;
    projectedDecalFragment_out out = {};
    uint2 _2120 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
    float4 _2111 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_2120.x), float(_2120.y))) - int2(1)), 0).xy), 0);
    float _2113 = _2111.x;
    float2 _226 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
    _226.y = _226.y * draw.sceneDepthParams.w;
    float4 _240 = draw.inverseViewProjection * float4(_226, _2113, 1.0);
    float _241 = _240.w;
    float invW;
    if (abs(_241) > 9.9999999747524270787835121154785e-07)
    {
        invW = 1.0 / _241;
    }
    else
    {
        invW = 1.0;
    }
    float3 sceneWorld = _240.xyz * invW;
    float4 _260 = parameters.inverseModel * float4(sceneWorld, 1.0);
    float _262 = _260.x;
    float _263 = _262 + 0.5;
    float _265 = _260.y;
    float2 rawUV = float2(_263, 0.5 - _265);
    float3 _2131 = float3(rawUV, 1.0);
    float _2135 = dot(draw.uvU.xyz, _2131);
    float _2139 = dot(draw.uvV.xyz, _2131);
    float2 _2128;
    if (draw.options.y > 0.0)
    {
        _2128 = float2(_2135, 1.0 - _2139);
    }
    else
    {
        _2128 = float2(_2135, _2139);
    }
    float3 _2153 = dfdx(sceneWorld);
    float3 _2160 = dfdy(sceneWorld);
    float2 _2163 = dfdx(rawUV);
    float2 _2170 = dfdy(rawUV);
    float2 _2167 = -_2170;
    float2 _2173 = dfdx(_2128);
    float2 _2180 = dfdy(_2128);
    if (_2113 >= 0.999998986721038818359375)
    {
        discard_fragment();
    }
    if ((dot(draw.clipPlane.xyz, sceneWorld) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float _362 = abs(_262);
    bool shadowed;
    if (_362 > 0.5)
    {
        shadowed = true;
    }
    else
    {
        shadowed = abs(_265) > 0.5;
    }
    if (shadowed)
    {
        shadowed = true;
    }
    else
    {
        shadowed = abs(_260.z) > 0.5;
    }
    if (shadowed)
    {
        discard_fragment();
    }
    float3 _384 = cross(_2153, -_2160);
    float3 decalFwd;
    if (length(float3(parameters.decalForward)) > 9.9999997473787516355514526367188e-05)
    {
        decalFwd = fast::normalize(float3(parameters.decalForward));
    }
    else
    {
        decalFwd = float3(0.0, 0.0, 1.0);
    }
    float3 surfaceN;
    if (dot(_384, _384) > 9.9999999600419720025001879548654e-13)
    {
        surfaceN = fast::normalize(_384);
    }
    else
    {
        surfaceN = decalFwd;
    }
    float _411 = dot(surfaceN, decalFwd);
    float _416 = fast::clamp(parameters.angleCutoff, 0.0, 0.999000012874603271484375);
    if (_411 <= _416)
    {
        discard_fragment();
    }
    float depthFade;
    if (parameters.depthFade > 0.0005000000237487256526947021484375)
    {
        depthFade = 1.0 - smoothstep(0.5 - parameters.depthFade, 0.5, abs(_260.z));
    }
    else
    {
        depthFade = 1.0;
    }
    float edgeFade;
    if (parameters.edgeFade > 0.0005000000237487256526947021484375)
    {
        edgeFade = 1.0 - smoothstep(0.5 - parameters.edgeFade, 0.5, precise::max(_362, abs(_265)));
    }
    else
    {
        edgeFade = 1.0;
    }
    float4 texel = base.sample(baseSmplr, _2128, gradient2d(_2173, -_2180));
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
        float4 _478 = texel;
        float3 _483 = _478.xyz / float3(_478.w);
        float4 _3427 = _478;
        _3427.x = _483.x;
        _3427.y = _483.y;
        _3427.z = _483.z;
        texel = _3427;
    }
    float alpha = ((((texel.w * draw.tint.w) * fast::clamp(parameters.opacity, 0.0, 1.0)) * smoothstep(_416, precise::min(_416 + precise::max(parameters.angleFade, 0.001000000047497451305389404296875), 1.0), _411)) * depthFade) * edgeFade;
    if (alpha <= 0.001000000047497451305389404296875)
    {
        discard_fragment();
    }
    float3 albedo = texel.xyz * draw.tint.xyz;
    float metallic;
    if (draw.physical.x > 0.5)
    {
        metallic = draw.physical.y;
    }
    else
    {
        metallic = 0.0;
    }
    float roughness;
    if (draw.physical.x > 0.5)
    {
        roughness = draw.physical.z;
    }
    else
    {
        roughness = 0.75;
    }
    float normalScale;
    if (draw.physical.x > 0.5)
    {
        normalScale = draw.physical.w;
    }
    else
    {
        normalScale = 1.0;
    }
    float occlusionStrength;
    if (draw.physical.x > 0.5)
    {
        occlusionStrength = draw.emission.w;
    }
    else
    {
        occlusionStrength = 1.0;
    }
    float3 emission;
    if (draw.physical.x > 0.5)
    {
        emission = draw.emission.xyz;
    }
    else
    {
        emission = float3(0.0);
    }
    float occlusion;
    if (abs(draw.mapFlags.x) > 0.5)
    {
        float2 _2191;
        if (draw.mapFlags.x < 0.0)
        {
            _2191 = float2(_263, _265 + 0.5);
        }
        else
        {
            _2191 = rawUV;
        }
        float4 _sampled = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2191, gradient2d(_2163, _2167));
        if (parameters.ormPacked != 0)
        {
            occlusion = mix(1.0, _sampled.x, occlusionStrength);
        }
        else
        {
            occlusion = 1.0;
        }
        metallic *= _sampled.z;
        roughness *= _sampled.y;
    }
    else
    {
        occlusion = 1.0;
    }
    if (abs(draw.mapFlags.z) > 0.5)
    {
        float2 _2203;
        if (draw.mapFlags.z < 0.0)
        {
            _2203 = float2(_263, _265 + 0.5);
        }
        else
        {
            _2203 = rawUV;
        }
        occlusion *= mix(1.0, occlusionMap.sample(occlusionMapSmplr, _2203, gradient2d(_2163, _2167)).x, occlusionStrength);
    }
    if (abs(draw.mapFlags.w) > 0.5)
    {
        float2 _2215;
        if (draw.mapFlags.w < 0.0)
        {
            _2215 = float2(_263, _265 + 0.5);
        }
        else
        {
            _2215 = rawUV;
        }
        emission *= emissiveMap.sample(emissiveMapSmplr, _2215, gradient2d(_2163, _2167)).xyz;
    }
    float3 rightHint;
    float3 N;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        if (length(float3(parameters.decalRight)) > 9.9999997473787516355514526367188e-05)
        {
            rightHint = fast::normalize(float3(parameters.decalRight));
        }
        else
        {
            rightHint = float3(1.0, 0.0, 0.0);
        }
        float3 tangent = rightHint - (surfaceN * dot(rightHint, surfaceN));
        float _691 = dot(tangent, tangent);
        if (_691 > 9.9999999747524270787835121154785e-07)
        {
            float3 tangent_1 = tangent * rsqrt(_691);
            float2 _2227;
            if (draw.mapFlags.y < 0.0)
            {
                _2227 = float2(_263, _265 + 0.5);
            }
            else
            {
                _2227 = rawUV;
            }
            float3 nSample = (normalMap.sample(normalMapSmplr, _2227, gradient2d(_2163, _2167)).xyz * 2.0) - float3(1.0);
            float3 perturbed = ((tangent_1 * (nSample.x * normalScale)) + (fast::normalize(cross(surfaceN, tangent_1)) * (nSample.y * normalScale))) + (surfaceN * precise::max(nSample.z, 0.0500000007450580596923828125));
            if (dot(perturbed, perturbed) > 1.0000000133514319600180897396058e-10)
            {
                N = fast::normalize(perturbed);
            }
            else
            {
                N = surfaceN;
            }
        }
        else
        {
            N = surfaceN;
        }
    }
    else
    {
        N = surfaceN;
    }
    if (draw.material.z > 0.5)
    {
        rightHint = albedo + emission;
    }
    else
    {
        float3 _765 = fast::normalize(draw.environment.data[2].xyz - sceneWorld);
        int _2253 = int(draw.environment.data[0].w);
        shadowed = false;
        int i = 0;
        rightHint = float3(0.0);
        bool _36;
        float vis;
        float3 _2254;
        float _2255;
        float _2322;
        bool _2323;
        int _2324;
        int _2325;
        float _2326;
        float _2327;
        float4x4 _2328;
        bool _2329;
        bool _2330;
        bool _2331;
        float _2332;
        float4x4 _2333;
        float _2729;
        bool _2730;
        float _2932;
        bool _2933;
        float2 _3134;
        float3 _3199;
        for (;;)
        {
            if (!(i < 8))
            {
                break;
            }
            if (i >= _2253)
            {
                break;
            }
            int _2258 = 2 * i;
            int _2259 = 4 + _2258;
            bool _2264 = draw.environment.data[_2259].w > 0.0;
            if (_2264)
            {
                _2254 = draw.environment.data[_2259].xyz - sceneWorld;
            }
            else
            {
                _2254 = draw.environment.data[_2259].xyz;
            }
            float _2273 = precise::max(length(_2254), 9.9999999747524270787835121154785e-07);
            float3 L = _2254 / float3(_2273);
            if (_2264)
            {
                _2255 = precise::max(1.0 - (_2273 / draw.environment.data[_2259].w), 0.0);
            }
            else
            {
                _2255 = 1.0;
            }
            if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
            {
                _2255 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2258].w, dot(-L, draw.spotCones.data[i].xyz));
            }
            float3 rad = (draw.environment.data[5 + _2258].xyz * _2255) * _2255;
            if (!shadowed)
            {
                _36 = draw.environment.data[4 + (2 * i)].w == 0.0;
            }
            else
            {
                _36 = false;
            }
            if (_36)
            {
                do
                {
                    float _2338 = fast::clamp(dot(surfaceN, L), 0.0, 1.0);
                    float _2340 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    if (draw.shadow.w == 4.0)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = draw.shadow.w == 5.0;
                    }
                    if (_2323)
                    {
                        int _2358 = int(draw.cascadeShadow.data[13].x);
                        if (_2358 < 2)
                        {
                            _2322 = 1.0;
                            break;
                        }
                        float4x4 _2719 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        float4x4 _2723 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        float4x4 _2727 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _2389 = 1.0 - _2338;
                        float3 _2393 = sceneWorld + (surfaceN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2389)));
                        _2324 = 0;
                        for (;;)
                        {
                            if (!(_2324 < 3))
                            {
                                _2325 = -1;
                                _2326 = 0.0;
                                break;
                            }
                            if (_2324 >= _2358)
                            {
                                _2325 = -1;
                                _2326 = 0.0;
                                break;
                            }
                            if (_2324 == 0)
                            {
                                _2328 = _2719;
                            }
                            else
                            {
                                if (_2324 == 1)
                                {
                                    _2328 = _2723;
                                }
                                else
                                {
                                    _2328 = _2727;
                                }
                            }
                            float4 _2418 = float4(_2393, 1.0) * _2328;
                            float _2420 = _2418.w;
                            float3 _2422 = _2418.xyz / float3(_2420);
                            if (_2420 > 0.0)
                            {
                                _2323 = abs(_2422.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _2323 = false;
                            }
                            if (_2323)
                            {
                                _2329 = abs(_2422.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _2329 = false;
                            }
                            if (_2329)
                            {
                                _2330 = _2422.z >= 0.0;
                            }
                            else
                            {
                                _2330 = false;
                            }
                            if (_2330)
                            {
                                _2331 = _2422.z <= 1.0;
                            }
                            else
                            {
                                _2331 = false;
                            }
                            if (_2331)
                            {
                                _2325 = _2324;
                                _2326 = precise::max(abs(_2422.x), abs(_2422.y));
                                break;
                            }
                            _2324++;
                            continue;
                        }
                        if (_2325 < 0)
                        {
                            _2322 = 1.0;
                            break;
                        }
                        float _2472 = draw.cascadeShadow.data[14].z / float(_2358);
                        float _2477 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2389));
                        bool _2481 = _2325 == 0;
                        if (_2481)
                        {
                            _2327 = 1.0;
                        }
                        else
                        {
                            if (_2325 == 1)
                            {
                                _2327 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2327 = 3.0;
                            }
                        }
                        float _2491 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2389);
                        if (_2481)
                        {
                            _2328 = _2719;
                        }
                        else
                        {
                            if (_2325 == 1)
                            {
                                _2328 = _2723;
                            }
                            else
                            {
                                _2328 = _2727;
                            }
                        }
                        float4 _2511 = float4(draw.cascadeShadow.data[14].x + (float(_2325) * _2472), draw.cascadeShadow.data[14].y, _2472, draw.cascadeShadow.data[14].w);
                        float _2513 = _2477 * _2327;
                        do
                        {
                            float4 _2741 = float4(sceneWorld + (surfaceN * (_2491 * _2327)), 1.0) * _2328;
                            float _2743 = _2741.w;
                            float3 _2745 = _2741.xyz / float3(_2743);
                            if (_2743 <= 0.0)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                _2730 = any(abs(_2745.xy) > float2(0.99500000476837158203125));
                            }
                            if (_2730)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                _2730 = _2745.z < 0.0;
                            }
                            if (_2730)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                _2730 = _2745.z > 1.0;
                            }
                            if (_2730)
                            {
                                _2729 = 1.0;
                                break;
                            }
                            uint2 _2891 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _2898 = float2(float(_2891.x), float(_2891.y));
                            float2 _2771 = _2511.zw * _2898;
                            float2 _2776 = ((_2745.xy * float2(0.5, -0.5)) + float2(0.5)) * _2771;
                            int _2731 = 0;
                            float _2733 = 0.0;
                            int _2732 = 0;
                            for (;;)
                            {
                                if (!(_2731 < 8))
                                {
                                    break;
                                }
                                float _2901 = float(_2731);
                                float _2907 = (_2901 * 2.3999631404876708984375) + _2340;
                                float2 _2797 = _2511.xy + (fast::clamp(_2776 + ((float2(cos(_2907), sin(_2907)) * sqrt((_2901 + 0.5) * 0.125)) * 5.5), float2(0.5), _2771 - float2(0.5)) / _2898);
                                float _2799 = _2797.y;
                                _2797.y = mix(_2799, 1.0 - _2799, draw.options.z);
                                float _2914 = dot(shadowImage.sample(shadowImageSmplr, _2797, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_2914 < (_2745.z - _2513))
                                {
                                    _2733 += _2914;
                                    _2732++;
                                }
                                _2731++;
                                continue;
                            }
                            if (_2732 == 0)
                            {
                                _2729 = 1.0;
                                break;
                            }
                            float _2831 = _2745.z;
                            float _2836 = fast::clamp(1.14999997615814208984375 + (precise::max(_2831 - (_2733 / float(_2732)), 0.0) * (130.0 / _2327)), 1.14999997615814208984375, 7.5);
                            _2731 = 0;
                            float _2735 = 0.0;
                            for (;;)
                            {
                                if (!(_2731 < 16))
                                {
                                    break;
                                }
                                float _2917 = float(_2731);
                                float _2923 = (_2917 * 2.3999631404876708984375) + _2340;
                                float2 _2854 = _2511.xy + (fast::clamp(_2776 + ((float2(cos(_2923), sin(_2923)) * sqrt((_2917 + 0.5) * 0.0625)) * _2836), float2(0.5), _2771 - float2(0.5)) / _2898);
                                float _2856 = _2854.y;
                                _2854.y = mix(_2856, 1.0 - _2856, draw.options.z);
                                if ((_2831 - _2513) > dot(shadowImage.sample(shadowImageSmplr, _2854, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _2733 = 1.0;
                                }
                                else
                                {
                                    _2733 = 0.0;
                                }
                                _2731++;
                                _2735 += _2733;
                                continue;
                            }
                            _2729 = 1.0 - (draw.cascadeShadow.data[13].z * (_2735 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _2323 = (_2325 + 1) < _2358;
                        }
                        else
                        {
                            _2323 = false;
                        }
                        if (_2323)
                        {
                            float _2532 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2326);
                            if (_2532 > 0.0)
                            {
                                int _2536 = _2325 + 1;
                                bool _2537 = _2536 == 1;
                                if (_2537)
                                {
                                    _2332 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _2332 = 3.0;
                                }
                                if (_2537)
                                {
                                    _2333 = _2723;
                                }
                                else
                                {
                                    _2333 = _2727;
                                }
                                float4 _2551 = float4(draw.cascadeShadow.data[14].x + (float(_2536) * _2472), draw.cascadeShadow.data[14].y, _2472, draw.cascadeShadow.data[14].w);
                                float _2553 = _2477 * _2332;
                                do
                                {
                                    float4 _2944 = float4(sceneWorld + (surfaceN * (_2491 * _2332)), 1.0) * _2333;
                                    float _2946 = _2944.w;
                                    float3 _2948 = _2944.xyz / float3(_2946);
                                    if (_2946 <= 0.0)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        _2933 = any(abs(_2948.xy) > float2(0.99500000476837158203125));
                                    }
                                    if (_2933)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        _2933 = _2948.z < 0.0;
                                    }
                                    if (_2933)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        _2933 = _2948.z > 1.0;
                                    }
                                    if (_2933)
                                    {
                                        _2932 = 1.0;
                                        break;
                                    }
                                    uint2 _3094 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                    float2 _3101 = float2(float(_3094.x), float(_3094.y));
                                    float2 _2974 = _2551.zw * _3101;
                                    float2 _2979 = ((_2948.xy * float2(0.5, -0.5)) + float2(0.5)) * _2974;
                                    int _2934 = 0;
                                    float _2936 = 0.0;
                                    int _2935 = 0;
                                    for (;;)
                                    {
                                        if (!(_2934 < 8))
                                        {
                                            break;
                                        }
                                        float _3104 = float(_2934);
                                        float _3110 = (_3104 * 2.3999631404876708984375) + _2340;
                                        float2 _3000 = _2551.xy + (fast::clamp(_2979 + ((float2(cos(_3110), sin(_3110)) * sqrt((_3104 + 0.5) * 0.125)) * 5.5), float2(0.5), _2974 - float2(0.5)) / _3101);
                                        float _3002 = _3000.y;
                                        _3000.y = mix(_3002, 1.0 - _3002, draw.options.z);
                                        float _3117 = dot(shadowImage.sample(shadowImageSmplr, _3000, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_3117 < (_2948.z - _2553))
                                        {
                                            _2936 += _3117;
                                            _2935++;
                                        }
                                        _2934++;
                                        continue;
                                    }
                                    if (_2935 == 0)
                                    {
                                        _2932 = 1.0;
                                        break;
                                    }
                                    float _3034 = _2948.z;
                                    float _3039 = fast::clamp(1.14999997615814208984375 + (precise::max(_3034 - (_2936 / float(_2935)), 0.0) * (130.0 / _2332)), 1.14999997615814208984375, 7.5);
                                    _2934 = 0;
                                    float _2938 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_2934 < 16))
                                        {
                                            break;
                                        }
                                        float _3120 = float(_2934);
                                        float _3126 = (_3120 * 2.3999631404876708984375) + _2340;
                                        float2 _3057 = _2551.xy + (fast::clamp(_2979 + ((float2(cos(_3126), sin(_3126)) * sqrt((_3120 + 0.5) * 0.0625)) * _3039), float2(0.5), _2974 - float2(0.5)) / _3101);
                                        float _3059 = _3057.y;
                                        _3057.y = mix(_3059, 1.0 - _3059, draw.options.z);
                                        if ((_3034 - _2553) > dot(shadowImage.sample(shadowImageSmplr, _3057, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _2936 = 1.0;
                                        }
                                        else
                                        {
                                            _2936 = 0.0;
                                        }
                                        _2934++;
                                        _2938 += _2936;
                                        continue;
                                    }
                                    _2932 = 1.0 - (draw.cascadeShadow.data[13].z * (_2938 * 0.0625));
                                    break;
                                } while(false);
                                _2322 = mix(_2729, _2932, _2532);
                                break;
                            }
                        }
                        _2322 = _2729;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = draw.shadow.w == 3.0;
                    }
                    if (!_2323)
                    {
                        _2322 = 1.0;
                        break;
                    }
                    float _2575 = 1.0 - _2338;
                    float _2584 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2575));
                    float4 _2588 = draw.shadowView * float4(sceneWorld + (surfaceN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2575))), 1.0);
                    float _2590 = _2588.w;
                    float3 _2592 = _2588.xyz / float3(_2590);
                    if (_2590 <= 0.0)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = any(abs(_2592.xy) > float2(0.99500000476837158203125));
                    }
                    if (_2323)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = _2592.z < 0.0;
                    }
                    if (_2323)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = _2592.z > 1.0;
                    }
                    if (_2323)
                    {
                        _2322 = 1.0;
                        break;
                    }
                    float2 _3139 = (_2592.xy * float2(0.5, -0.5)) + float2(0.5);
                    if (draw.options.z > 0.0)
                    {
                        _3134 = float2(_3139.x, 1.0 - _3139.y);
                    }
                    else
                    {
                        _3134 = _3139;
                    }
                    uint2 _3158 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _2620 = float2(1.0) / float2(float(_3158.x), float(_3158.y));
                    _2324 = 0;
                    _2326 = 0.0;
                    _2325 = 0;
                    for (;;)
                    {
                        if (!(_2324 < 8))
                        {
                            break;
                        }
                        float _3168 = float(_2324);
                        float _3174 = (_3168 * 2.3999631404876708984375) + _2340;
                        float _3181 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3134 + (((float2(cos(_3174), sin(_3174)) * sqrt((_3168 + 0.5) * 0.125)) * 6.5) * _2620), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_3181 < (_2592.z - _2584))
                        {
                            _2326 += _3181;
                            _2325++;
                        }
                        _2324++;
                        continue;
                    }
                    if (_2325 == 0)
                    {
                        _2322 = 1.0;
                        break;
                    }
                    float _2659 = _2592.z;
                    float _2668 = fast::clamp(1.25 + (precise::max(_2659 - (_2326 / float(_2325)), 0.0) * 140.0), 1.25, 8.5);
                    _2324 = 0;
                    _2327 = 0.0;
                    for (;;)
                    {
                        if (!(_2324 < 16))
                        {
                            break;
                        }
                        float _3184 = float(_2324);
                        float _3190 = (_3184 * 2.3999631404876708984375) + _2340;
                        if ((_2659 - _2584) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_3134 + (((float2(cos(_3190), sin(_3190)) * sqrt((_3184 + 0.5) * 0.0625)) * _2668) * _2620), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _2326 = 1.0;
                        }
                        else
                        {
                            _2326 = 0.0;
                        }
                        _2324++;
                        _2327 += _2326;
                        continue;
                    }
                    _2322 = 1.0 - (draw.shadow.y * (_2327 * 0.0625));
                    break;
                } while(false);
                vis = _2322;
                shadowed = true;
            }
            else
            {
                vis = 1.0;
            }
            do
            {
                float _3204 = precise::max(dot(N, L), 0.0);
                if (_3204 <= 0.0)
                {
                    _3199 = float3(0.0);
                    break;
                }
                float _3209 = precise::max(dot(N, _765), 0.001000000047497451305389404296875);
                float3 _3210 = _765 + L;
                float3 _3214 = _3210 * rsqrt(precise::max(dot(_3210, _3210), 9.9999999747524270787835121154785e-07));
                float _3216 = precise::max(dot(N, _3214), 0.0);
                float _3219 = precise::max(roughness, 0.0900000035762786865234375);
                float _3222 = ((_3219 * _3219) * _3219) * _3219;
                float _3226 = ((_3216 * _3216) * (_3222 - 1.0)) + 1.0;
                float _3231 = 1.0 - _3222;
                float3 _3245 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                float3 _3250 = _3245 + ((float3(1.0) - _3245) * powr(1.0 - fast::clamp(dot(_765, _3214), 0.0, 1.0), 5.0));
                _3199 = (((((float3(1.0) - _3250) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_3250 * (_3222 / ((3.1415927410125732421875 * _3226) * _3226))) * (0.5 / precise::max((_3204 * sqrt(((_3209 * _3209) * _3231) + _3222)) + (_3209 * sqrt(((_3204 * _3204) * _3231) + _3222)), 9.9999997473787516355514526367188e-06)))) * _3204;
                break;
            } while(false);
            i++;
            rightHint += ((rad * _3199) * vis);
            continue;
        }
        rightHint = ((((draw.environment.data[0].xyz * albedo) * (1.0 - metallic)) * occlusion) + rightHint) + emission;
    }
    float _3272 = sceneWorld.y;
    float3 _3282 = sceneWorld - draw.environment.data[2].xyz;
    float _3286 = length(_3282);
    float _3294 = (draw.environment.data[1].w * _3286) * exp(fast::clamp((-(_3272 - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _3297 = _3282 / float3(precise::max(_3286, 9.9999999747524270787835121154785e-07));
    _3332 = false;
    float3 _3333;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3332 = true;
            _3333 = draw.environment.data[1].xyz;
            break;
        }
        int _3334 = 0;
        float3 _3335;
        for (;;)
        {
            bool _3352_ladder_break = false;
            do
            {
                if (!(_3334 < int(draw.environment.data[0].w)))
                {
                    _3352_ladder_break = true;
                    break;
                }
                int _3363 = 2 * _3334;
                int _3364 = 4 + _3363;
                if (draw.environment.data[_3364].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3335 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3335 = draw.environment.data[_3364].xyz;
                }
                float _3387 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3332 = true;
                _3333 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3363].xyz * draw.environment.data[3].y) * ((1.0 - _3387) / powr(precise::max((1.0 + _3387) - ((2.0 * draw.environment.data[3].z) * dot(_3297, fast::normalize(_3335))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3352_ladder_break = true;
                break;
            } while(false);
            if (_3352_ladder_break)
            {
                break;
            }
            _3334++;
            continue;
        }
        if (_3332)
        {
            break;
        }
        _3332 = true;
        _3333 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3323 = (draw.environment.data[20].w * length(sceneWorld - draw.environment.data[2].xyz)) * exp(fast::clamp((-(_3272 - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_projectedDecalFragment = float4(mix(mix(rightHint, _3333, float3(1.0 - exp((-_3294) * _3294))), draw.environment.data[20].xyz, float3(1.0 - exp((-_3323) * _3323))) * alpha, alpha);
    return out;
}

