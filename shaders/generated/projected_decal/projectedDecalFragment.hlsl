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

cbuffer ProjectedDecalParameters_std140 : register(b9, space0)
{
    column_major float4x4 parameters_inverseModel : packoffset(c0);
    float3 parameters_decalForward : packoffset(c4);
    float parameters_opacity : packoffset(c4.w);
    float3 parameters_decalRight : packoffset(c5);
    float parameters_angleCutoff : packoffset(c5.w);
    float parameters_angleFade : packoffset(c6);
    float parameters_depthFade : packoffset(c6.y);
    float parameters_edgeFade : packoffset(c6.z);
    int parameters_ormPacked : packoffset(c6.w);
};

Texture2D<float4> sceneDepthImage : register(t8, space0);
SamplerState _sceneDepthImage_sampler : register(s8, space0);
Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> metallicRoughnessMap : register(t3, space0);
SamplerState _metallicRoughnessMap_sampler : register(s3, space0);
Texture2D<float4> occlusionMap : register(t5, space0);
SamplerState _occlusionMap_sampler : register(s5, space0);
Texture2D<float4> emissiveMap : register(t6, space0);
SamplerState _emissiveMap_sampler : register(s6, space0);
Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float4 entryPointParam_projectedDecalFragment;

struct SPIRV_Cross_Input
{
    float3 garnet_link0 : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 garnet_link3 : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_projectedDecalFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _3332 = false;
    uint _2120_dummy_parameter;
    uint2 _2120 = spvTextureSize(sceneDepthImage, uint(0), _2120_dummy_parameter);
    float4 _2111 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_2120.x), float(_2120.y))) - int2(1, 1)), 0).xy, 0));
    float _2113 = _2111.x;
    float2 _226 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
    _226.y = _226.y * draw_sceneDepthParams.w;
    float4 _240 = mul(draw_inverseViewProjection, float4(_226, _2113, 1.0f));
    float _241 = _240.w;
    float invW;
    if (abs(_241) > 9.9999999747524270787835121154785e-07f)
    {
        invW = 1.0f / _241;
    }
    else
    {
        invW = 1.0f;
    }
    float3 sceneWorld = _240.xyz * invW;
    float4 _260 = mul(parameters_inverseModel, float4(sceneWorld, 1.0f));
    float _262 = _260.x;
    float _263 = _262 + 0.5f;
    float _265 = _260.y;
    float2 rawUV = float2(_263, 0.5f - _265);
    float3 _2131 = float3(rawUV, 1.0f);
    float _2135 = dot(draw_uvU.xyz, _2131);
    float _2139 = dot(draw_uvV.xyz, _2131);
    float2 _2128;
    if (draw_options.y > 0.0f)
    {
        _2128 = float2(_2135, 1.0f - _2139);
    }
    else
    {
        _2128 = float2(_2135, _2139);
    }
    float3 _2153 = ddx(sceneWorld);
    float3 _2160 = ddy(sceneWorld);
    float2 _2163 = ddx(rawUV);
    float2 _2170 = ddy(rawUV);
    float2 _2167 = -_2170;
    float2 _2173 = ddx(_2128);
    float2 _2180 = ddy(_2128);
    if (_2113 >= 0.999998986721038818359375f)
    {
        discard;
    }
    if ((dot(draw_clipPlane.xyz, sceneWorld) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float _362 = abs(_262);
    bool shadowed;
    if (_362 > 0.5f)
    {
        shadowed = true;
    }
    else
    {
        shadowed = abs(_265) > 0.5f;
    }
    if (shadowed)
    {
        shadowed = true;
    }
    else
    {
        shadowed = abs(_260.z) > 0.5f;
    }
    if (shadowed)
    {
        discard;
    }
    float3 _384 = cross(_2153, -_2160);
    float3 decalFwd;
    if (length(parameters_decalForward) > 9.9999997473787516355514526367188e-05f)
    {
        decalFwd = normalize(parameters_decalForward);
    }
    else
    {
        decalFwd = float3(0.0f, 0.0f, 1.0f);
    }
    float3 surfaceN;
    if (dot(_384, _384) > 9.9999999600419720025001879548654e-13f)
    {
        surfaceN = normalize(_384);
    }
    else
    {
        surfaceN = decalFwd;
    }
    float _411 = dot(surfaceN, decalFwd);
    float _416 = clamp(parameters_angleCutoff, 0.0f, 0.999000012874603271484375f);
    if (_411 <= _416)
    {
        discard;
    }
    float depthFade;
    if (parameters_depthFade > 0.0005000000237487256526947021484375f)
    {
        depthFade = 1.0f - smoothstep(0.5f - parameters_depthFade, 0.5f, abs(_260.z));
    }
    else
    {
        depthFade = 1.0f;
    }
    float edgeFade;
    if (parameters_edgeFade > 0.0005000000237487256526947021484375f)
    {
        edgeFade = 1.0f - smoothstep(0.5f - parameters_edgeFade, 0.5f, max(_362, abs(_265)));
    }
    else
    {
        edgeFade = 1.0f;
    }
    float4 texel = base.SampleGrad(_base_sampler, _2128, _2173, -_2180);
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
        float4 _478 = texel;
        float3 _483 = _478.xyz / _478.w.xxx;
        float4 _3427 = _478;
        _3427.x = _483.x;
        _3427.y = _483.y;
        _3427.z = _483.z;
        texel = _3427;
    }
    float alpha = ((((texel.w * draw_tint.w) * clamp(parameters_opacity, 0.0f, 1.0f)) * smoothstep(_416, min(_416 + max(parameters_angleFade, 0.001000000047497451305389404296875f), 1.0f), _411)) * depthFade) * edgeFade;
    if (alpha <= 0.001000000047497451305389404296875f)
    {
        discard;
    }
    float3 albedo = texel.xyz * draw_tint.xyz;
    float metallic;
    if (draw_physical.x > 0.5f)
    {
        metallic = draw_physical.y;
    }
    else
    {
        metallic = 0.0f;
    }
    float roughness;
    if (draw_physical.x > 0.5f)
    {
        roughness = draw_physical.z;
    }
    else
    {
        roughness = 0.75f;
    }
    float normalScale;
    if (draw_physical.x > 0.5f)
    {
        normalScale = draw_physical.w;
    }
    else
    {
        normalScale = 1.0f;
    }
    float occlusionStrength;
    if (draw_physical.x > 0.5f)
    {
        occlusionStrength = draw_emission.w;
    }
    else
    {
        occlusionStrength = 1.0f;
    }
    float3 emission;
    if (draw_physical.x > 0.5f)
    {
        emission = draw_emission.xyz;
    }
    else
    {
        emission = 0.0f.xxx;
    }
    float occlusion;
    if (abs(draw_mapFlags.x) > 0.5f)
    {
        float2 _2191;
        if (draw_mapFlags.x < 0.0f)
        {
            _2191 = float2(_263, _265 + 0.5f);
        }
        else
        {
            _2191 = rawUV;
        }
        float4 _sampled = metallicRoughnessMap.SampleGrad(_metallicRoughnessMap_sampler, _2191, _2163, _2167);
        if (parameters_ormPacked != 0)
        {
            occlusion = lerp(1.0f, _sampled.x, occlusionStrength);
        }
        else
        {
            occlusion = 1.0f;
        }
        metallic *= _sampled.z;
        roughness *= _sampled.y;
    }
    else
    {
        occlusion = 1.0f;
    }
    if (abs(draw_mapFlags.z) > 0.5f)
    {
        float2 _2203;
        if (draw_mapFlags.z < 0.0f)
        {
            _2203 = float2(_263, _265 + 0.5f);
        }
        else
        {
            _2203 = rawUV;
        }
        occlusion *= lerp(1.0f, occlusionMap.SampleGrad(_occlusionMap_sampler, _2203, _2163, _2167).x, occlusionStrength);
    }
    if (abs(draw_mapFlags.w) > 0.5f)
    {
        float2 _2215;
        if (draw_mapFlags.w < 0.0f)
        {
            _2215 = float2(_263, _265 + 0.5f);
        }
        else
        {
            _2215 = rawUV;
        }
        emission *= emissiveMap.SampleGrad(_emissiveMap_sampler, _2215, _2163, _2167).xyz;
    }
    float3 rightHint;
    float3 N;
    if (abs(draw_mapFlags.y) > 0.5f)
    {
        if (length(parameters_decalRight) > 9.9999997473787516355514526367188e-05f)
        {
            rightHint = normalize(parameters_decalRight);
        }
        else
        {
            rightHint = float3(1.0f, 0.0f, 0.0f);
        }
        float3 tangent = rightHint - (surfaceN * dot(rightHint, surfaceN));
        float _691 = dot(tangent, tangent);
        if (_691 > 9.9999999747524270787835121154785e-07f)
        {
            float3 tangent_1 = tangent * rsqrt(_691);
            float2 _2227;
            if (draw_mapFlags.y < 0.0f)
            {
                _2227 = float2(_263, _265 + 0.5f);
            }
            else
            {
                _2227 = rawUV;
            }
            float3 nSample = (normalMap.SampleGrad(_normalMap_sampler, _2227, _2163, _2167).xyz * 2.0f) - 1.0f.xxx;
            float3 perturbed = ((tangent_1 * (nSample.x * normalScale)) + (normalize(cross(surfaceN, tangent_1)) * (nSample.y * normalScale))) + (surfaceN * max(nSample.z, 0.0500000007450580596923828125f));
            if (dot(perturbed, perturbed) > 1.0000000133514319600180897396058e-10f)
            {
                N = normalize(perturbed);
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
    if (draw_material.z > 0.5f)
    {
        rightHint = albedo + emission;
    }
    else
    {
        float3 _765 = normalize(draw_environment.data[2].xyz - sceneWorld);
        int _2253 = int(draw_environment.data[0].w);
        shadowed = false;
        int i = 0;
        rightHint = 0.0f.xxx;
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
            bool _2264 = draw_environment.data[_2259].w > 0.0f;
            if (_2264)
            {
                _2254 = draw_environment.data[_2259].xyz - sceneWorld;
            }
            else
            {
                _2254 = draw_environment.data[_2259].xyz;
            }
            float _2273 = max(length(_2254), 9.9999999747524270787835121154785e-07f);
            float3 L = _2254 / _2273.xxx;
            if (_2264)
            {
                _2255 = max(1.0f - (_2273 / draw_environment.data[_2259].w), 0.0f);
            }
            else
            {
                _2255 = 1.0f;
            }
            if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
            {
                _2255 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _2258].w, dot(-L, draw_spotCones.data[i].xyz));
            }
            float3 rad = (draw_environment.data[5 + _2258].xyz * _2255) * _2255;
            if (!shadowed)
            {
                _36 = draw_environment.data[4 + (2 * i)].w == 0.0f;
            }
            else
            {
                _36 = false;
            }
            if (_36)
            {
                do
                {
                    float _2338 = clamp(dot(surfaceN, L), 0.0f, 1.0f);
                    float _2340 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                    if (draw_shadow.w == 4.0f)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = draw_shadow.w == 5.0f;
                    }
                    if (_2323)
                    {
                        int _2358 = int(draw_cascadeShadow.data[13].x);
                        if (_2358 < 2)
                        {
                            _2322 = 1.0f;
                            break;
                        }
                        float4x4 _2719 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                        float4x4 _2723 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                        float4x4 _2727 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                        float _2389 = 1.0f - _2338;
                        float3 _2393 = sceneWorld + (surfaceN * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _2389)));
                        _2324 = 0;
                        for (;;)
                        {
                            if (!(_2324 < 3))
                            {
                                _2325 = -1;
                                _2326 = 0.0f;
                                break;
                            }
                            if (_2324 >= _2358)
                            {
                                _2325 = -1;
                                _2326 = 0.0f;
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
                            float4 _2418 = mul(_2328, float4(_2393, 1.0f));
                            float _2420 = _2418.w;
                            float3 _2422 = _2418.xyz / _2420.xxx;
                            if (_2420 > 0.0f)
                            {
                                _2323 = abs(_2422.x) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _2323 = false;
                            }
                            if (_2323)
                            {
                                _2329 = abs(_2422.y) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _2329 = false;
                            }
                            if (_2329)
                            {
                                _2330 = _2422.z >= 0.0f;
                            }
                            else
                            {
                                _2330 = false;
                            }
                            if (_2330)
                            {
                                _2331 = _2422.z <= 1.0f;
                            }
                            else
                            {
                                _2331 = false;
                            }
                            if (_2331)
                            {
                                _2325 = _2324;
                                _2326 = max(abs(_2422.x), abs(_2422.y));
                                break;
                            }
                            _2324++;
                            continue;
                        }
                        if (_2325 < 0)
                        {
                            _2322 = 1.0f;
                            break;
                        }
                        float _2472 = draw_cascadeShadow.data[14].z / float(_2358);
                        float _2477 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _2389));
                        bool _2481 = _2325 == 0;
                        if (_2481)
                        {
                            _2327 = 1.0f;
                        }
                        else
                        {
                            if (_2325 == 1)
                            {
                                _2327 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _2327 = 3.0f;
                            }
                        }
                        float _2491 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _2389);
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
                        float4 _2511 = float4(draw_cascadeShadow.data[14].x + (float(_2325) * _2472), draw_cascadeShadow.data[14].y, _2472, draw_cascadeShadow.data[14].w);
                        float _2513 = _2477 * _2327;
                        do
                        {
                            float4 _2741 = mul(_2328, float4(sceneWorld + (surfaceN * (_2491 * _2327)), 1.0f));
                            float _2743 = _2741.w;
                            float3 _2745 = _2741.xyz / _2743.xxx;
                            if (_2743 <= 0.0f)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                float2 _2749 = abs(_2745.xy);
                                _2730 = any(bool2(_2749.x > 0.99500000476837158203125f.xx.x, _2749.y > 0.99500000476837158203125f.xx.y));
                            }
                            if (_2730)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                _2730 = _2745.z < 0.0f;
                            }
                            if (_2730)
                            {
                                _2730 = true;
                            }
                            else
                            {
                                _2730 = _2745.z > 1.0f;
                            }
                            if (_2730)
                            {
                                _2729 = 1.0f;
                                break;
                            }
                            uint _2891_dummy_parameter;
                            uint2 _2891 = spvTextureSize(shadowImage, uint(0), _2891_dummy_parameter);
                            float2 _2898 = float2(float(_2891.x), float(_2891.y));
                            float2 _2771 = _2511.zw * _2898;
                            float2 _2776 = ((_2745.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2771;
                            int _2731 = 0;
                            float _2733 = 0.0f;
                            int _2732 = 0;
                            for (;;)
                            {
                                if (!(_2731 < 8))
                                {
                                    break;
                                }
                                float _2901 = float(_2731);
                                float _2907 = (_2901 * 2.3999631404876708984375f) + _2340;
                                float2 _2797 = _2511.xy + (clamp(_2776 + ((float2(cos(_2907), sin(_2907)) * sqrt((_2901 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2771 - 0.5f.xx) / _2898);
                                float _2799 = _2797.y;
                                _2797.y = lerp(_2799, 1.0f - _2799, draw_options.z);
                                float _2914 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2797, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                _2729 = 1.0f;
                                break;
                            }
                            float _2831 = _2745.z;
                            float _2836 = clamp(1.14999997615814208984375f + (max(_2831 - (_2733 / float(_2732)), 0.0f) * (130.0f / _2327)), 1.14999997615814208984375f, 7.5f);
                            _2731 = 0;
                            float _2735 = 0.0f;
                            for (;;)
                            {
                                if (!(_2731 < 16))
                                {
                                    break;
                                }
                                float _2917 = float(_2731);
                                float _2923 = (_2917 * 2.3999631404876708984375f) + _2340;
                                float2 _2854 = _2511.xy + (clamp(_2776 + ((float2(cos(_2923), sin(_2923)) * sqrt((_2917 + 0.5f) * 0.0625f)) * _2836), 0.5f.xx, _2771 - 0.5f.xx) / _2898);
                                float _2856 = _2854.y;
                                _2854.y = lerp(_2856, 1.0f - _2856, draw_options.z);
                                if ((_2831 - _2513) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2854, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _2733 = 1.0f;
                                }
                                else
                                {
                                    _2733 = 0.0f;
                                }
                                _2731++;
                                _2735 += _2733;
                                continue;
                            }
                            _2729 = 1.0f - (draw_cascadeShadow.data[13].z * (_2735 * 0.0625f));
                            break;
                        } while(false);
                        if (draw_cascadeShadow.data[12].w > 0.0f)
                        {
                            _2323 = (_2325 + 1) < _2358;
                        }
                        else
                        {
                            _2323 = false;
                        }
                        if (_2323)
                        {
                            float _2532 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _2326);
                            if (_2532 > 0.0f)
                            {
                                int _2536 = _2325 + 1;
                                bool _2537 = _2536 == 1;
                                if (_2537)
                                {
                                    _2332 = 1.85000002384185791015625f;
                                }
                                else
                                {
                                    _2332 = 3.0f;
                                }
                                if (_2537)
                                {
                                    _2333 = _2723;
                                }
                                else
                                {
                                    _2333 = _2727;
                                }
                                float4 _2551 = float4(draw_cascadeShadow.data[14].x + (float(_2536) * _2472), draw_cascadeShadow.data[14].y, _2472, draw_cascadeShadow.data[14].w);
                                float _2553 = _2477 * _2332;
                                do
                                {
                                    float4 _2944 = mul(_2333, float4(sceneWorld + (surfaceN * (_2491 * _2332)), 1.0f));
                                    float _2946 = _2944.w;
                                    float3 _2948 = _2944.xyz / _2946.xxx;
                                    if (_2946 <= 0.0f)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        float2 _2952 = abs(_2948.xy);
                                        _2933 = any(bool2(_2952.x > 0.99500000476837158203125f.xx.x, _2952.y > 0.99500000476837158203125f.xx.y));
                                    }
                                    if (_2933)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        _2933 = _2948.z < 0.0f;
                                    }
                                    if (_2933)
                                    {
                                        _2933 = true;
                                    }
                                    else
                                    {
                                        _2933 = _2948.z > 1.0f;
                                    }
                                    if (_2933)
                                    {
                                        _2932 = 1.0f;
                                        break;
                                    }
                                    uint _3094_dummy_parameter;
                                    uint2 _3094 = spvTextureSize(shadowImage, uint(0), _3094_dummy_parameter);
                                    float2 _3101 = float2(float(_3094.x), float(_3094.y));
                                    float2 _2974 = _2551.zw * _3101;
                                    float2 _2979 = ((_2948.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2974;
                                    int _2934 = 0;
                                    float _2936 = 0.0f;
                                    int _2935 = 0;
                                    for (;;)
                                    {
                                        if (!(_2934 < 8))
                                        {
                                            break;
                                        }
                                        float _3104 = float(_2934);
                                        float _3110 = (_3104 * 2.3999631404876708984375f) + _2340;
                                        float2 _3000 = _2551.xy + (clamp(_2979 + ((float2(cos(_3110), sin(_3110)) * sqrt((_3104 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2974 - 0.5f.xx) / _3101);
                                        float _3002 = _3000.y;
                                        _3000.y = lerp(_3002, 1.0f - _3002, draw_options.z);
                                        float _3117 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3000, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                        _2932 = 1.0f;
                                        break;
                                    }
                                    float _3034 = _2948.z;
                                    float _3039 = clamp(1.14999997615814208984375f + (max(_3034 - (_2936 / float(_2935)), 0.0f) * (130.0f / _2332)), 1.14999997615814208984375f, 7.5f);
                                    _2934 = 0;
                                    float _2938 = 0.0f;
                                    for (;;)
                                    {
                                        if (!(_2934 < 16))
                                        {
                                            break;
                                        }
                                        float _3120 = float(_2934);
                                        float _3126 = (_3120 * 2.3999631404876708984375f) + _2340;
                                        float2 _3057 = _2551.xy + (clamp(_2979 + ((float2(cos(_3126), sin(_3126)) * sqrt((_3120 + 0.5f) * 0.0625f)) * _3039), 0.5f.xx, _2974 - 0.5f.xx) / _3101);
                                        float _3059 = _3057.y;
                                        _3057.y = lerp(_3059, 1.0f - _3059, draw_options.z);
                                        if ((_3034 - _2553) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3057, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _2936 = 1.0f;
                                        }
                                        else
                                        {
                                            _2936 = 0.0f;
                                        }
                                        _2934++;
                                        _2938 += _2936;
                                        continue;
                                    }
                                    _2932 = 1.0f - (draw_cascadeShadow.data[13].z * (_2938 * 0.0625f));
                                    break;
                                } while(false);
                                _2322 = lerp(_2729, _2932, _2532);
                                break;
                            }
                        }
                        _2322 = _2729;
                        break;
                    }
                    if (draw_shadow.w == 1.0f)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = draw_shadow.w == 3.0f;
                    }
                    if (!_2323)
                    {
                        _2322 = 1.0f;
                        break;
                    }
                    float _2575 = 1.0f - _2338;
                    float _2584 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2575));
                    float4 _2588 = mul(draw_shadowView, float4(sceneWorld + (surfaceN * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2575))), 1.0f));
                    float _2590 = _2588.w;
                    float3 _2592 = _2588.xyz / _2590.xxx;
                    if (_2590 <= 0.0f)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        float2 _2596 = abs(_2592.xy);
                        _2323 = any(bool2(_2596.x > 0.99500000476837158203125f.xx.x, _2596.y > 0.99500000476837158203125f.xx.y));
                    }
                    if (_2323)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = _2592.z < 0.0f;
                    }
                    if (_2323)
                    {
                        _2323 = true;
                    }
                    else
                    {
                        _2323 = _2592.z > 1.0f;
                    }
                    if (_2323)
                    {
                        _2322 = 1.0f;
                        break;
                    }
                    float2 _3139 = (_2592.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                    if (draw_options.z > 0.0f)
                    {
                        _3134 = float2(_3139.x, 1.0f - _3139.y);
                    }
                    else
                    {
                        _3134 = _3139;
                    }
                    uint _3158_dummy_parameter;
                    uint2 _3158 = spvTextureSize(shadowImage, uint(0), _3158_dummy_parameter);
                    float2 _2620 = 1.0f.xx / float2(float(_3158.x), float(_3158.y));
                    _2324 = 0;
                    _2326 = 0.0f;
                    _2325 = 0;
                    for (;;)
                    {
                        if (!(_2324 < 8))
                        {
                            break;
                        }
                        float _3168 = float(_2324);
                        float _3174 = (_3168 * 2.3999631404876708984375f) + _2340;
                        float _3181 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3134 + (((float2(cos(_3174), sin(_3174)) * sqrt((_3168 + 0.5f) * 0.125f)) * 6.5f) * _2620), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                        _2322 = 1.0f;
                        break;
                    }
                    float _2659 = _2592.z;
                    float _2668 = clamp(1.25f + (max(_2659 - (_2326 / float(_2325)), 0.0f) * 140.0f), 1.25f, 8.5f);
                    _2324 = 0;
                    _2327 = 0.0f;
                    for (;;)
                    {
                        if (!(_2324 < 16))
                        {
                            break;
                        }
                        float _3184 = float(_2324);
                        float _3190 = (_3184 * 2.3999631404876708984375f) + _2340;
                        if ((_2659 - _2584) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3134 + (((float2(cos(_3190), sin(_3190)) * sqrt((_3184 + 0.5f) * 0.0625f)) * _2668) * _2620), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                        {
                            _2326 = 1.0f;
                        }
                        else
                        {
                            _2326 = 0.0f;
                        }
                        _2324++;
                        _2327 += _2326;
                        continue;
                    }
                    _2322 = 1.0f - (draw_shadow.y * (_2327 * 0.0625f));
                    break;
                } while(false);
                vis = _2322;
                shadowed = true;
            }
            else
            {
                vis = 1.0f;
            }
            do
            {
                float _3204 = max(dot(N, L), 0.0f);
                if (_3204 <= 0.0f)
                {
                    _3199 = 0.0f.xxx;
                    break;
                }
                float _3209 = max(dot(N, _765), 0.001000000047497451305389404296875f);
                float3 _3210 = _765 + L;
                float3 _3214 = _3210 * rsqrt(max(dot(_3210, _3210), 9.9999999747524270787835121154785e-07f));
                float _3216 = max(dot(N, _3214), 0.0f);
                float _3219 = max(roughness, 0.0900000035762786865234375f);
                float _3222 = ((_3219 * _3219) * _3219) * _3219;
                float _3226 = ((_3216 * _3216) * (_3222 - 1.0f)) + 1.0f;
                float _3231 = 1.0f - _3222;
                float3 _3245 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                float3 _3250 = _3245 + ((1.0f.xxx - _3245) * pow(1.0f - clamp(dot(_765, _3214), 0.0f, 1.0f), 5.0f));
                _3199 = (((((1.0f.xxx - _3250) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_3250 * (_3222 / ((3.1415927410125732421875f * _3226) * _3226))) * (0.5f / max((_3204 * sqrt(((_3209 * _3209) * _3231) + _3222)) + (_3209 * sqrt(((_3204 * _3204) * _3231) + _3222)), 9.9999997473787516355514526367188e-06f)))) * _3204;
                break;
            } while(false);
            i++;
            rightHint += ((rad * _3199) * vis);
            continue;
        }
        rightHint = ((((draw_environment.data[0].xyz * albedo) * (1.0f - metallic)) * occlusion) + rightHint) + emission;
    }
    float _3272 = sceneWorld.y;
    float3 _3282 = sceneWorld - draw_environment.data[2].xyz;
    float _3286 = length(_3282);
    float _3294 = (draw_environment.data[1].w * _3286) * exp(clamp((-(_3272 - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _3297 = _3282 / max(_3286, 9.9999999747524270787835121154785e-07f).xxx;
    _3332 = false;
    float3 _3333;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _3332 = true;
            _3333 = draw_environment.data[1].xyz;
            break;
        }
        int _3334 = 0;
        float3 _3335;
        for (;;)
        {
            bool _3352_ladder_break = false;
            do
            {
                if (!(_3334 < int(draw_environment.data[0].w)))
                {
                    _3352_ladder_break = true;
                    break;
                }
                int _3363 = 2 * _3334;
                int _3364 = 4 + _3363;
                if (draw_environment.data[_3364].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _3335 = draw_environment.data[22].xyz;
                }
                else
                {
                    _3335 = draw_environment.data[_3364].xyz;
                }
                float _3387 = draw_environment.data[3].z * draw_environment.data[3].z;
                _3332 = true;
                _3333 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3363].xyz * draw_environment.data[3].y) * ((1.0f - _3387) / pow(max((1.0f + _3387) - ((2.0f * draw_environment.data[3].z) * dot(_3297, normalize(_3335))), 9.9999997473787516355514526367188e-05f), 1.5f)));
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
        _3333 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _3323 = (draw_environment.data[20].w * length(sceneWorld - draw_environment.data[2].xyz)) * exp(clamp((-(_3272 - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_projectedDecalFragment = float4(lerp(lerp(rightHint, _3333, (1.0f - exp((-_3294) * _3294)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_3323) * _3323)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_projectedDecalFragment = entryPointParam_projectedDecalFragment;
    return stage_output;
}
