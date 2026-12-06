#version 330

struct _Array_std140_matrix_float_4_4_32
{
    mat4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    vec4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    mat4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    vec4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    vec4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    vec4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    vec4 data[2];
};

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 viewProjection;
    layout(row_major) _Array_std140_matrix_float_4_4_32 models;
    vec4 tint;
    vec4 material;
    vec4 attributes;
    vec4 uvU;
    vec4 uvV;
    _Array_std140_vector_float_4_23 environment;
    vec4 options;
    layout(row_major) mat4 shadowView;
    vec4 shadow;
    layout(row_major) _Array_std140_matrix_float_4_4_128 joints;
    vec4 physical;
    vec4 emission;
    vec4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    vec4 outline;
    vec4 clipPlane;
    layout(row_major) mat4 inverseViewProjection;
    vec4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    vec4 lightmap;
    vec4 lightmapRect;
    layout(row_major) mat4 previousViewProjection;
    layout(row_major) mat4 previousModel;
    vec4 probeBoundsMin;
    vec4 probeBoundsMax;
    vec4 probeGrid;
    vec4 clusterParams;
    vec4 reflectionBoundsMin;
    vec4 reflectionBoundsMax;
    vec4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    vec4 morphParams;
    vec4 clusterGridParams;
    vec4 clusterDepthParams;
    vec4 clusterViewZ;
    vec4 instanceParams;
} draw;

layout(std140) uniform garnet_block9
{
    layout(row_major) mat4 inverseModel;
    vec3 decalForward;
    float opacity;
    vec3 decalRight;
    float angleCutoff;
    float angleFade;
    float depthFade;
    float edgeFade;
    int ormPacked;
} parameters;

uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler1;

layout(location = 0) out vec4 entryPointParam_projectedDecalFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3327 = false;
    uvec2 _2118 = uvec2(textureSize(garnet_sampler8, 0));
    vec4 _2109 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_2118.x), float(_2118.y))) - ivec2(1)), 0).xy, 0);
    float _2111 = _2109.x;
    vec2 _226 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
    _226.y = _226.y * draw.sceneDepthParams.w;
    vec4 _240 = vec4(_226, _2111, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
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
    vec3 sceneWorld = _240.xyz * invW;
    vec4 _260 = vec4(sceneWorld, 1.0) * spvWorkaroundRowMajor(parameters.inverseModel);
    float _262 = _260.x;
    float _263 = _262 + 0.5;
    float _265 = _260.y;
    vec2 rawUV = vec2(_263, 0.5 - _265);
    vec3 _2129 = vec3(rawUV, 1.0);
    float _2133 = dot(draw.uvU.xyz, _2129);
    float _2137 = dot(draw.uvV.xyz, _2129);
    vec2 _2126;
    if (draw.options.y > 0.0)
    {
        _2126 = vec2(_2133, 1.0 - _2137);
    }
    else
    {
        _2126 = vec2(_2133, _2137);
    }
    vec3 _2151 = dFdx(sceneWorld);
    vec3 _2157 = dFdy(sceneWorld);
    vec2 _2160 = dFdx(rawUV);
    vec2 _2166 = dFdy(rawUV);
    vec2 _2169 = dFdx(_2126);
    vec2 _2175 = dFdy(_2126);
    if (_2111 >= 0.999998986721038818359375)
    {
        discard;
    }
    if ((dot(draw.clipPlane.xyz, sceneWorld) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    float _360 = abs(_262);
    bool shadowed;
    if (_360 > 0.5)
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
        discard;
    }
    vec3 _382 = cross(_2151, _2157);
    vec3 decalFwd;
    if (length(parameters.decalForward) > 9.9999997473787516355514526367188e-05)
    {
        decalFwd = normalize(parameters.decalForward);
    }
    else
    {
        decalFwd = vec3(0.0, 0.0, 1.0);
    }
    vec3 surfaceN;
    if (dot(_382, _382) > 9.9999999600419720025001879548654e-13)
    {
        surfaceN = normalize(_382);
    }
    else
    {
        surfaceN = decalFwd;
    }
    float _409 = dot(surfaceN, decalFwd);
    float _414 = clamp(parameters.angleCutoff, 0.0, 0.999000012874603271484375);
    if (_409 <= _414)
    {
        discard;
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
        edgeFade = 1.0 - smoothstep(0.5 - parameters.edgeFade, 0.5, max(_360, abs(_265)));
    }
    else
    {
        edgeFade = 1.0;
    }
    vec4 texel = textureGrad(garnet_sampler0, _2126, _2169, _2175);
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
        vec4 _476 = texel;
        vec3 _481 = _476.xyz / vec3(_476.w);
        vec4 _3422 = _476;
        _3422.x = _481.x;
        _3422.y = _481.y;
        _3422.z = _481.z;
        texel = _3422;
    }
    float alpha = ((((texel.w * draw.tint.w) * clamp(parameters.opacity, 0.0, 1.0)) * smoothstep(_414, min(_414 + max(parameters.angleFade, 0.001000000047497451305389404296875), 1.0), _409)) * depthFade) * edgeFade;
    if (alpha <= 0.001000000047497451305389404296875)
    {
        discard;
    }
    vec3 albedo = texel.xyz * draw.tint.xyz;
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
    vec3 emission;
    if (draw.physical.x > 0.5)
    {
        emission = draw.emission.xyz;
    }
    else
    {
        emission = vec3(0.0);
    }
    float occlusion;
    if (abs(draw.mapFlags.x) > 0.5)
    {
        vec2 _2186;
        if (draw.mapFlags.x < 0.0)
        {
            _2186 = vec2(_263, _265 + 0.5);
        }
        else
        {
            _2186 = rawUV;
        }
        vec4 _sampled = textureGrad(garnet_sampler3, _2186, _2160, _2166);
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
        vec2 _2198;
        if (draw.mapFlags.z < 0.0)
        {
            _2198 = vec2(_263, _265 + 0.5);
        }
        else
        {
            _2198 = rawUV;
        }
        occlusion *= mix(1.0, textureGrad(garnet_sampler5, _2198, _2160, _2166).x, occlusionStrength);
    }
    if (abs(draw.mapFlags.w) > 0.5)
    {
        vec2 _2210;
        if (draw.mapFlags.w < 0.0)
        {
            _2210 = vec2(_263, _265 + 0.5);
        }
        else
        {
            _2210 = rawUV;
        }
        emission *= textureGrad(garnet_sampler6, _2210, _2160, _2166).xyz;
    }
    vec3 rightHint;
    vec3 N;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        if (length(parameters.decalRight) > 9.9999997473787516355514526367188e-05)
        {
            rightHint = normalize(parameters.decalRight);
        }
        else
        {
            rightHint = vec3(1.0, 0.0, 0.0);
        }
        vec3 tangent = rightHint - (surfaceN * dot(rightHint, surfaceN));
        float _689 = dot(tangent, tangent);
        if (_689 > 9.9999999747524270787835121154785e-07)
        {
            vec3 tangent_1 = tangent * inversesqrt(_689);
            vec2 _2222;
            if (draw.mapFlags.y < 0.0)
            {
                _2222 = vec2(_263, _265 + 0.5);
            }
            else
            {
                _2222 = rawUV;
            }
            vec3 nSample = (textureGrad(garnet_sampler4, _2222, _2160, _2166).xyz * 2.0) - vec3(1.0);
            vec3 perturbed = ((tangent_1 * (nSample.x * normalScale)) + (normalize(cross(surfaceN, tangent_1)) * (nSample.y * normalScale))) + (surfaceN * max(nSample.z, 0.0500000007450580596923828125));
            if (dot(perturbed, perturbed) > 1.0000000133514319600180897396058e-10)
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
    if (draw.material.z > 0.5)
    {
        rightHint = albedo + emission;
    }
    else
    {
        vec3 _763 = normalize(draw.environment.data[2].xyz - sceneWorld);
        int _2248 = int(draw.environment.data[0].w);
        shadowed = false;
        int i = 0;
        rightHint = vec3(0.0);
        bool _36;
        float vis;
        vec3 _2249;
        float _2250;
        float _2317;
        bool _2318;
        int _2319;
        int _2320;
        float _2321;
        float _2322;
        mat4 _2323;
        bool _2324;
        bool _2325;
        bool _2326;
        float _2327;
        mat4 _2328;
        float _2724;
        bool _2725;
        float _2927;
        bool _2928;
        vec2 _3129;
        vec3 _3194;
        for (;;)
        {
            if (!(i < 8))
            {
                break;
            }
            if (i >= _2248)
            {
                break;
            }
            int _2253 = 2 * i;
            int _2254 = 4 + _2253;
            bool _2259 = draw.environment.data[_2254].w > 0.0;
            if (_2259)
            {
                _2249 = draw.environment.data[_2254].xyz - sceneWorld;
            }
            else
            {
                _2249 = draw.environment.data[_2254].xyz;
            }
            float _2268 = max(length(_2249), 9.9999999747524270787835121154785e-07);
            vec3 L = _2249 / vec3(_2268);
            if (_2259)
            {
                _2250 = max(1.0 - (_2268 / draw.environment.data[_2254].w), 0.0);
            }
            else
            {
                _2250 = 1.0;
            }
            if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
            {
                _2250 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2253].w, dot(-L, draw.spotCones.data[i].xyz));
            }
            vec3 rad = (draw.environment.data[5 + _2253].xyz * _2250) * _2250;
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
                    float _2333 = clamp(dot(surfaceN, L), 0.0, 1.0);
                    float _2335 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    if (draw.shadow.w == 4.0)
                    {
                        _2318 = true;
                    }
                    else
                    {
                        _2318 = draw.shadow.w == 5.0;
                    }
                    if (_2318)
                    {
                        int _2353 = int(draw.cascadeShadow.data[13].x);
                        if (_2353 < 2)
                        {
                            _2317 = 1.0;
                            break;
                        }
                        mat4 _2714 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        mat4 _2718 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        mat4 _2722 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _2384 = 1.0 - _2333;
                        vec3 _2388 = sceneWorld + (surfaceN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2384)));
                        _2319 = 0;
                        for (;;)
                        {
                            if (!(_2319 < 3))
                            {
                                _2320 = -1;
                                _2321 = 0.0;
                                break;
                            }
                            if (_2319 >= _2353)
                            {
                                _2320 = -1;
                                _2321 = 0.0;
                                break;
                            }
                            if (_2319 == 0)
                            {
                                _2323 = _2714;
                            }
                            else
                            {
                                if (_2319 == 1)
                                {
                                    _2323 = _2718;
                                }
                                else
                                {
                                    _2323 = _2722;
                                }
                            }
                            vec4 _2413 = vec4(_2388, 1.0) * _2323;
                            float _2415 = _2413.w;
                            vec3 _2417 = _2413.xyz / vec3(_2415);
                            if (_2415 > 0.0)
                            {
                                _2318 = abs(_2417.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _2318 = false;
                            }
                            if (_2318)
                            {
                                _2324 = abs(_2417.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _2324 = false;
                            }
                            if (_2324)
                            {
                                _2325 = _2417.z >= 0.0;
                            }
                            else
                            {
                                _2325 = false;
                            }
                            if (_2325)
                            {
                                _2326 = _2417.z <= 1.0;
                            }
                            else
                            {
                                _2326 = false;
                            }
                            if (_2326)
                            {
                                _2320 = _2319;
                                _2321 = max(abs(_2417.x), abs(_2417.y));
                                break;
                            }
                            _2319++;
                            continue;
                        }
                        if (_2320 < 0)
                        {
                            _2317 = 1.0;
                            break;
                        }
                        float _2467 = draw.cascadeShadow.data[14].z / float(_2353);
                        float _2472 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2384));
                        bool _2476 = _2320 == 0;
                        if (_2476)
                        {
                            _2322 = 1.0;
                        }
                        else
                        {
                            if (_2320 == 1)
                            {
                                _2322 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2322 = 3.0;
                            }
                        }
                        float _2486 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2384);
                        if (_2476)
                        {
                            _2323 = _2714;
                        }
                        else
                        {
                            if (_2320 == 1)
                            {
                                _2323 = _2718;
                            }
                            else
                            {
                                _2323 = _2722;
                            }
                        }
                        vec4 _2506 = vec4(draw.cascadeShadow.data[14].x + (float(_2320) * _2467), draw.cascadeShadow.data[14].y, _2467, draw.cascadeShadow.data[14].w);
                        float _2508 = _2472 * _2322;
                        do
                        {
                            vec4 _2736 = vec4(sceneWorld + (surfaceN * (_2486 * _2322)), 1.0) * _2323;
                            float _2738 = _2736.w;
                            vec3 _2740 = _2736.xyz / vec3(_2738);
                            if (_2738 <= 0.0)
                            {
                                _2725 = true;
                            }
                            else
                            {
                                _2725 = any(greaterThan(abs(_2740.xy), vec2(0.99500000476837158203125)));
                            }
                            if (_2725)
                            {
                                _2725 = true;
                            }
                            else
                            {
                                _2725 = _2740.z < 0.0;
                            }
                            if (_2725)
                            {
                                _2725 = true;
                            }
                            else
                            {
                                _2725 = _2740.z > 1.0;
                            }
                            if (_2725)
                            {
                                _2724 = 1.0;
                                break;
                            }
                            uvec2 _2886 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _2893 = vec2(float(_2886.x), float(_2886.y));
                            vec2 _2766 = _2506.zw * _2893;
                            vec2 _2771 = ((_2740.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2766;
                            int _2726 = 0;
                            float _2728 = 0.0;
                            int _2727 = 0;
                            for (;;)
                            {
                                if (!(_2726 < 8))
                                {
                                    break;
                                }
                                float _2896 = float(_2726);
                                float _2902 = (_2896 * 2.3999631404876708984375) + _2335;
                                vec2 _2792 = _2506.xy + (clamp(_2771 + ((vec2(cos(_2902), sin(_2902)) * sqrt((_2896 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2766 - vec2(0.5)) / _2893);
                                float _2794 = _2792.y;
                                _2792.y = mix(_2794, 1.0 - _2794, draw.options.z);
                                float _2909 = dot(textureLod(garnet_sampler1, _2792, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_2909 < (_2740.z - _2508))
                                {
                                    _2728 += _2909;
                                    _2727++;
                                }
                                _2726++;
                                continue;
                            }
                            if (_2727 == 0)
                            {
                                _2724 = 1.0;
                                break;
                            }
                            float _2826 = _2740.z;
                            float _2831 = clamp(1.14999997615814208984375 + (max(_2826 - (_2728 / float(_2727)), 0.0) * (130.0 / _2322)), 1.14999997615814208984375, 7.5);
                            _2726 = 0;
                            float _2730 = 0.0;
                            for (;;)
                            {
                                if (!(_2726 < 16))
                                {
                                    break;
                                }
                                float _2912 = float(_2726);
                                float _2918 = (_2912 * 2.3999631404876708984375) + _2335;
                                vec2 _2849 = _2506.xy + (clamp(_2771 + ((vec2(cos(_2918), sin(_2918)) * sqrt((_2912 + 0.5) * 0.0625)) * _2831), vec2(0.5), _2766 - vec2(0.5)) / _2893);
                                float _2851 = _2849.y;
                                _2849.y = mix(_2851, 1.0 - _2851, draw.options.z);
                                if ((_2826 - _2508) > dot(textureLod(garnet_sampler1, _2849, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _2728 = 1.0;
                                }
                                else
                                {
                                    _2728 = 0.0;
                                }
                                _2726++;
                                _2730 += _2728;
                                continue;
                            }
                            _2724 = 1.0 - (draw.cascadeShadow.data[13].z * (_2730 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _2318 = (_2320 + 1) < _2353;
                        }
                        else
                        {
                            _2318 = false;
                        }
                        if (_2318)
                        {
                            float _2527 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2321);
                            if (_2527 > 0.0)
                            {
                                int _2531 = _2320 + 1;
                                bool _2532 = _2531 == 1;
                                if (_2532)
                                {
                                    _2327 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _2327 = 3.0;
                                }
                                if (_2532)
                                {
                                    _2328 = _2718;
                                }
                                else
                                {
                                    _2328 = _2722;
                                }
                                vec4 _2546 = vec4(draw.cascadeShadow.data[14].x + (float(_2531) * _2467), draw.cascadeShadow.data[14].y, _2467, draw.cascadeShadow.data[14].w);
                                float _2548 = _2472 * _2327;
                                do
                                {
                                    vec4 _2939 = vec4(sceneWorld + (surfaceN * (_2486 * _2327)), 1.0) * _2328;
                                    float _2941 = _2939.w;
                                    vec3 _2943 = _2939.xyz / vec3(_2941);
                                    if (_2941 <= 0.0)
                                    {
                                        _2928 = true;
                                    }
                                    else
                                    {
                                        _2928 = any(greaterThan(abs(_2943.xy), vec2(0.99500000476837158203125)));
                                    }
                                    if (_2928)
                                    {
                                        _2928 = true;
                                    }
                                    else
                                    {
                                        _2928 = _2943.z < 0.0;
                                    }
                                    if (_2928)
                                    {
                                        _2928 = true;
                                    }
                                    else
                                    {
                                        _2928 = _2943.z > 1.0;
                                    }
                                    if (_2928)
                                    {
                                        _2927 = 1.0;
                                        break;
                                    }
                                    uvec2 _3089 = uvec2(textureSize(garnet_sampler1, 0));
                                    vec2 _3096 = vec2(float(_3089.x), float(_3089.y));
                                    vec2 _2969 = _2546.zw * _3096;
                                    vec2 _2974 = ((_2943.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2969;
                                    int _2929 = 0;
                                    float _2931 = 0.0;
                                    int _2930 = 0;
                                    for (;;)
                                    {
                                        if (!(_2929 < 8))
                                        {
                                            break;
                                        }
                                        float _3099 = float(_2929);
                                        float _3105 = (_3099 * 2.3999631404876708984375) + _2335;
                                        vec2 _2995 = _2546.xy + (clamp(_2974 + ((vec2(cos(_3105), sin(_3105)) * sqrt((_3099 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2969 - vec2(0.5)) / _3096);
                                        float _2997 = _2995.y;
                                        _2995.y = mix(_2997, 1.0 - _2997, draw.options.z);
                                        float _3112 = dot(textureLod(garnet_sampler1, _2995, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_3112 < (_2943.z - _2548))
                                        {
                                            _2931 += _3112;
                                            _2930++;
                                        }
                                        _2929++;
                                        continue;
                                    }
                                    if (_2930 == 0)
                                    {
                                        _2927 = 1.0;
                                        break;
                                    }
                                    float _3029 = _2943.z;
                                    float _3034 = clamp(1.14999997615814208984375 + (max(_3029 - (_2931 / float(_2930)), 0.0) * (130.0 / _2327)), 1.14999997615814208984375, 7.5);
                                    _2929 = 0;
                                    float _2933 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_2929 < 16))
                                        {
                                            break;
                                        }
                                        float _3115 = float(_2929);
                                        float _3121 = (_3115 * 2.3999631404876708984375) + _2335;
                                        vec2 _3052 = _2546.xy + (clamp(_2974 + ((vec2(cos(_3121), sin(_3121)) * sqrt((_3115 + 0.5) * 0.0625)) * _3034), vec2(0.5), _2969 - vec2(0.5)) / _3096);
                                        float _3054 = _3052.y;
                                        _3052.y = mix(_3054, 1.0 - _3054, draw.options.z);
                                        if ((_3029 - _2548) > dot(textureLod(garnet_sampler1, _3052, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _2931 = 1.0;
                                        }
                                        else
                                        {
                                            _2931 = 0.0;
                                        }
                                        _2929++;
                                        _2933 += _2931;
                                        continue;
                                    }
                                    _2927 = 1.0 - (draw.cascadeShadow.data[13].z * (_2933 * 0.0625));
                                    break;
                                } while(false);
                                _2317 = mix(_2724, _2927, _2527);
                                break;
                            }
                        }
                        _2317 = _2724;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _2318 = true;
                    }
                    else
                    {
                        _2318 = draw.shadow.w == 3.0;
                    }
                    if (!_2318)
                    {
                        _2317 = 1.0;
                        break;
                    }
                    float _2570 = 1.0 - _2333;
                    float _2579 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2570));
                    vec4 _2583 = vec4(sceneWorld + (surfaceN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2570))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2585 = _2583.w;
                    vec3 _2587 = _2583.xyz / vec3(_2585);
                    if (_2585 <= 0.0)
                    {
                        _2318 = true;
                    }
                    else
                    {
                        _2318 = any(greaterThan(abs(_2587.xy), vec2(0.99500000476837158203125)));
                    }
                    if (_2318)
                    {
                        _2318 = true;
                    }
                    else
                    {
                        _2318 = _2587.z < 0.0;
                    }
                    if (_2318)
                    {
                        _2318 = true;
                    }
                    else
                    {
                        _2318 = _2587.z > 1.0;
                    }
                    if (_2318)
                    {
                        _2317 = 1.0;
                        break;
                    }
                    vec2 _3134 = (_2587.xy * vec2(0.5, -0.5)) + vec2(0.5);
                    if (draw.options.z > 0.0)
                    {
                        _3129 = vec2(_3134.x, 1.0 - _3134.y);
                    }
                    else
                    {
                        _3129 = _3134;
                    }
                    uvec2 _3153 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _2615 = vec2(1.0) / vec2(float(_3153.x), float(_3153.y));
                    _2319 = 0;
                    _2321 = 0.0;
                    _2320 = 0;
                    for (;;)
                    {
                        if (!(_2319 < 8))
                        {
                            break;
                        }
                        float _3163 = float(_2319);
                        float _3169 = (_3163 * 2.3999631404876708984375) + _2335;
                        float _3176 = dot(textureLod(garnet_sampler1, clamp(_3129 + (((vec2(cos(_3169), sin(_3169)) * sqrt((_3163 + 0.5) * 0.125)) * 6.5) * _2615), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_3176 < (_2587.z - _2579))
                        {
                            _2321 += _3176;
                            _2320++;
                        }
                        _2319++;
                        continue;
                    }
                    if (_2320 == 0)
                    {
                        _2317 = 1.0;
                        break;
                    }
                    float _2654 = _2587.z;
                    float _2663 = clamp(1.25 + (max(_2654 - (_2321 / float(_2320)), 0.0) * 140.0), 1.25, 8.5);
                    _2319 = 0;
                    _2322 = 0.0;
                    for (;;)
                    {
                        if (!(_2319 < 16))
                        {
                            break;
                        }
                        float _3179 = float(_2319);
                        float _3185 = (_3179 * 2.3999631404876708984375) + _2335;
                        if ((_2654 - _2579) > dot(textureLod(garnet_sampler1, clamp(_3129 + (((vec2(cos(_3185), sin(_3185)) * sqrt((_3179 + 0.5) * 0.0625)) * _2663) * _2615), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _2321 = 1.0;
                        }
                        else
                        {
                            _2321 = 0.0;
                        }
                        _2319++;
                        _2322 += _2321;
                        continue;
                    }
                    _2317 = 1.0 - (draw.shadow.y * (_2322 * 0.0625));
                    break;
                } while(false);
                vis = _2317;
                shadowed = true;
            }
            else
            {
                vis = 1.0;
            }
            do
            {
                float _3199 = max(dot(N, L), 0.0);
                if (_3199 <= 0.0)
                {
                    _3194 = vec3(0.0);
                    break;
                }
                float _3204 = max(dot(N, _763), 0.001000000047497451305389404296875);
                vec3 _3205 = _763 + L;
                vec3 _3209 = _3205 * inversesqrt(max(dot(_3205, _3205), 9.9999999747524270787835121154785e-07));
                float _3211 = max(dot(N, _3209), 0.0);
                float _3214 = max(roughness, 0.0900000035762786865234375);
                float _3217 = ((_3214 * _3214) * _3214) * _3214;
                float _3221 = ((_3211 * _3211) * (_3217 - 1.0)) + 1.0;
                float _3226 = 1.0 - _3217;
                vec3 _3240 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                vec3 _3245 = _3240 + ((vec3(1.0) - _3240) * pow(1.0 - clamp(dot(_763, _3209), 0.0, 1.0), 5.0));
                _3194 = (((((vec3(1.0) - _3245) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_3245 * (_3217 / ((3.1415927410125732421875 * _3221) * _3221))) * (0.5 / max((_3199 * sqrt(((_3204 * _3204) * _3226) + _3217)) + (_3204 * sqrt(((_3199 * _3199) * _3226) + _3217)), 9.9999997473787516355514526367188e-06)))) * _3199;
                break;
            } while(false);
            i++;
            rightHint += ((rad * _3194) * vis);
            continue;
        }
        rightHint = ((((draw.environment.data[0].xyz * albedo) * (1.0 - metallic)) * occlusion) + rightHint) + emission;
    }
    float _3267 = sceneWorld.y;
    vec3 _3277 = sceneWorld - draw.environment.data[2].xyz;
    float _3281 = length(_3277);
    float _3289 = (draw.environment.data[1].w * _3281) * exp(clamp((-(_3267 - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _3292 = _3277 / vec3(max(_3281, 9.9999999747524270787835121154785e-07));
    _3327 = false;
    vec3 _3328;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3327 = true;
            _3328 = draw.environment.data[1].xyz;
            break;
        }
        int _3329 = 0;
        vec3 _3330;
        for (;;)
        {
            bool _3347_ladder_break = false;
            do
            {
                if (!(_3329 < int(draw.environment.data[0].w)))
                {
                    _3347_ladder_break = true;
                    break;
                }
                int _3358 = 2 * _3329;
                int _3359 = 4 + _3358;
                if (draw.environment.data[_3359].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3330 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3330 = draw.environment.data[_3359].xyz;
                }
                float _3382 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3327 = true;
                _3328 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3358].xyz * draw.environment.data[3].y) * ((1.0 - _3382) / pow(max((1.0 + _3382) - ((2.0 * draw.environment.data[3].z) * dot(_3292, normalize(_3330))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3347_ladder_break = true;
                break;
            } while(false);
            if (_3347_ladder_break)
            {
                break;
            }
            _3329++;
            continue;
        }
        if (_3327)
        {
            break;
        }
        _3327 = true;
        _3328 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3318 = (draw.environment.data[20].w * length(sceneWorld - draw.environment.data[2].xyz)) * exp(clamp((-(_3267 - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_projectedDecalFragment = vec4(mix(mix(rightHint, _3328, vec3(1.0 - exp((-_3289) * _3289))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_3318) * _3318))) * alpha, alpha);
}

