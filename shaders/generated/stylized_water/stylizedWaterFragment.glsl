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
    float waveScale;
    float foamDistance;
    float reflectionStrength;
    float clarity;
} parameters;

uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler1;
uniform sampler2D garnet_sampler0;

in vec3 garnet_varying0;
layout(location = 0) out vec4 entryPointParam_stylizedWaterFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3159 = false;
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    float _112 = max(parameters.waveScale, 0.20000000298023223876953125);
    float _127 = sin((_112 * ((garnet_varying0.x * 0.4799999892711639404296875) + (garnet_varying0.z * 0.310000002384185791015625))) + (draw.sceneEnv.data[0].x * 1.4500000476837158203125));
    float _138 = cos((_112 * ((garnet_varying0.x * 0.829999983310699462890625) - (garnet_varying0.z * 0.670000016689300537109375))) - (draw.sceneEnv.data[0].x * 1.85000002384185791015625));
    float _142 = draw.sceneEnv.data[0].x * 0.2800000011920928955078125;
    vec2 _148 = ((garnet_varying0.xz * 0.4199999868869781494140625) * _112) + vec2(_142, draw.sceneEnv.data[0].x * (-0.20999999344348907470703125));
    vec2 _1776 = floor(_148);
    vec2 _1777 = fract(_148);
    vec2 _1782 = (_1777 * _1777) * (vec2(3.0) - (_1777 * 2.0));
    vec2 _1798 = fract(_1776 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1803 = _1798 + vec2(dot(_1798, _1798 + vec2(45.31999969482421875)));
    vec2 _1811 = fract((_1776 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1816 = _1811 + vec2(dot(_1811, _1811 + vec2(45.31999969482421875)));
    vec2 _1824 = fract((_1776 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1829 = _1824 + vec2(dot(_1824, _1824 + vec2(45.31999969482421875)));
    vec2 _1837 = fract((_1776 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1842 = _1837 + vec2(dot(_1837, _1837 + vec2(45.31999969482421875)));
    float _1790 = _1782.x;
    float w3 = (mix(mix(fract(_1803.x * _1803.y), fract(_1816.x * _1816.y), _1790), mix(fract(_1829.x * _1829.y), fract(_1842.x * _1842.y), _1790), _1782.y) * 2.0) - 1.0;
    vec3 _213 = normalize(vec3(((_127 * 0.04500000178813934326171875) + (w3 * 0.039999999105930328369140625)) * _112, 1.0, ((_138 * 0.04500000178813934326171875) - (w3 * 0.0350000001490116119384765625)) * _112));
    vec3 _228 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    float _1855;
    do
    {
        uvec2 _1911 = uvec2(textureSize(garnet_sampler8, 0));
        vec4 _1902 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_1911.x), float(_1911.y))) - ivec2(1)), 0).xy, 0);
        float _1904 = _1902.x;
        if (_1904 >= 1.0)
        {
            _1855 = 1000000.0;
            break;
        }
        vec2 _1870 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
        _1870.y = _1870.y * draw.sceneDepthParams.w;
        vec4 _1880 = vec4(_1870, _1904, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
        _1855 = length((_1880.xyz / vec3(_1880.w)) - garnet_varying0);
        break;
    } while(false);
    float _330 = exp((-_1855) / max(parameters.clarity, 0.25));
    float absorb = 1.0 - _330;
    vec3 deepCol;
    if (length(draw.emission.xyz) > 0.001000000047497451305389404296875)
    {
        deepCol = draw.emission.xyz;
    }
    else
    {
        deepCol = draw.tint.xyz * 0.2199999988079071044921875;
    }
    vec2 _362 = (garnet_varying0.xz * 0.949999988079071044921875) + vec2(draw.sceneEnv.data[0].x * 0.3499999940395355224609375, draw.sceneEnv.data[0].x * 0.2199999988079071044921875);
    vec2 _1921 = floor(_362);
    vec2 _1922 = fract(_362);
    vec2 _1927 = (_1922 * _1922) * (vec2(3.0) - (_1922 * 2.0));
    vec2 _1943 = fract(_1921 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1948 = _1943 + vec2(dot(_1943, _1943 + vec2(45.31999969482421875)));
    vec2 _1956 = fract((_1921 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1961 = _1956 + vec2(dot(_1956, _1956 + vec2(45.31999969482421875)));
    vec2 _1969 = fract((_1921 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1974 = _1969 + vec2(dot(_1969, _1969 + vec2(45.31999969482421875)));
    vec2 _1982 = fract((_1921 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1987 = _1982 + vec2(dot(_1982, _1982 + vec2(45.31999969482421875)));
    float _1935 = _1927.x;
    vec2 _368 = (garnet_varying0.xz * 1.2999999523162841796875) - vec2(_142, draw.sceneEnv.data[0].x * (-0.310000002384185791015625));
    vec2 _1994 = floor(_368);
    vec2 _1995 = fract(_368);
    vec2 _2000 = (_1995 * _1995) * (vec2(3.0) - (_1995 * 2.0));
    vec2 _2016 = fract(_1994 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2021 = _2016 + vec2(dot(_2016, _2016 + vec2(45.31999969482421875)));
    vec2 _2029 = fract((_1994 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2034 = _2029 + vec2(dot(_2029, _2029 + vec2(45.31999969482421875)));
    vec2 _2042 = fract((_1994 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2047 = _2042 + vec2(dot(_2042, _2042 + vec2(45.31999969482421875)));
    vec2 _2055 = fract((_1994 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2060 = _2055 + vec2(dot(_2055, _2055 + vec2(45.31999969482421875)));
    float _2008 = _2000.x;
    vec3 sunDir = normalize(vec3(0.4000000059604644775390625, 0.800000011920928955078125, 0.4000000059604644775390625));
    vec3 sunRad = vec3(1.0);
    int _2072 = int(draw.environment.data[0].w);
    int i = 0;
    float vis;
    vec3 _2083;
    float _2084;
    float _2141;
    bool _2142;
    int _2143;
    int _2144;
    float _2145;
    float _2146;
    mat4 _2147;
    bool _2148;
    bool _2149;
    bool _2150;
    float _2151;
    mat4 _2152;
    float _2548;
    bool _2549;
    float _2751;
    bool _2752;
    vec2 _2953;
    for (;;)
    {
        if (!(i < 8))
        {
            vis = 1.0;
            break;
        }
        if (i >= _2072)
        {
            vis = 1.0;
            break;
        }
        if (draw.environment.data[4 + (2 * i)].w == 0.0)
        {
            int _2087 = 2 * i;
            int _2088 = 4 + _2087;
            bool _2093 = draw.environment.data[_2088].w > 0.0;
            if (_2093)
            {
                _2083 = draw.environment.data[_2088].xyz - garnet_varying0;
            }
            else
            {
                _2083 = draw.environment.data[_2088].xyz;
            }
            float _2102 = max(length(_2083), 9.9999999747524270787835121154785e-07);
            sunDir = _2083 / vec3(_2102);
            if (_2093)
            {
                _2084 = max(1.0 - (_2102 / draw.environment.data[_2088].w), 0.0);
            }
            else
            {
                _2084 = 1.0;
            }
            if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
            {
                _2084 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2087].w, dot(-sunDir, draw.spotCones.data[i].xyz));
            }
            sunRad = (draw.environment.data[5 + _2087].xyz * _2084) * _2084;
            do
            {
                float _2157 = clamp(sunDir.y, 0.0, 1.0);
                float _2159 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = draw.shadow.w == 5.0;
                }
                if (_2142)
                {
                    int _2177 = int(draw.cascadeShadow.data[13].x);
                    if (_2177 < 2)
                    {
                        _2141 = 1.0;
                        break;
                    }
                    mat4 _2538 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _2542 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _2546 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2208 = 1.0 - _2157;
                    vec3 _2212 = garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2208)));
                    _2143 = 0;
                    for (;;)
                    {
                        if (!(_2143 < 3))
                        {
                            _2144 = -1;
                            _2145 = 0.0;
                            break;
                        }
                        if (_2143 >= _2177)
                        {
                            _2144 = -1;
                            _2145 = 0.0;
                            break;
                        }
                        if (_2143 == 0)
                        {
                            _2147 = _2538;
                        }
                        else
                        {
                            if (_2143 == 1)
                            {
                                _2147 = _2542;
                            }
                            else
                            {
                                _2147 = _2546;
                            }
                        }
                        vec4 _2237 = vec4(_2212, 1.0) * _2147;
                        float _2239 = _2237.w;
                        vec3 _2241 = _2237.xyz / vec3(_2239);
                        if (_2239 > 0.0)
                        {
                            _2142 = abs(_2241.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2142 = false;
                        }
                        if (_2142)
                        {
                            _2148 = abs(_2241.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2148 = false;
                        }
                        if (_2148)
                        {
                            _2149 = _2241.z >= 0.0;
                        }
                        else
                        {
                            _2149 = false;
                        }
                        if (_2149)
                        {
                            _2150 = _2241.z <= 1.0;
                        }
                        else
                        {
                            _2150 = false;
                        }
                        if (_2150)
                        {
                            _2144 = _2143;
                            _2145 = max(abs(_2241.x), abs(_2241.y));
                            break;
                        }
                        _2143++;
                        continue;
                    }
                    if (_2144 < 0)
                    {
                        _2141 = 1.0;
                        break;
                    }
                    float _2291 = draw.cascadeShadow.data[14].z / float(_2177);
                    float _2296 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2208));
                    bool _2300 = _2144 == 0;
                    if (_2300)
                    {
                        _2146 = 1.0;
                    }
                    else
                    {
                        if (_2144 == 1)
                        {
                            _2146 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2146 = 3.0;
                        }
                    }
                    float _2310 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2208);
                    if (_2300)
                    {
                        _2147 = _2538;
                    }
                    else
                    {
                        if (_2144 == 1)
                        {
                            _2147 = _2542;
                        }
                        else
                        {
                            _2147 = _2546;
                        }
                    }
                    vec4 _2330 = vec4(draw.cascadeShadow.data[14].x + (float(_2144) * _2291), draw.cascadeShadow.data[14].y, _2291, draw.cascadeShadow.data[14].w);
                    float _2332 = _2296 * _2146;
                    do
                    {
                        vec4 _2560 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_2310 * _2146)), 1.0) * _2147;
                        float _2562 = _2560.w;
                        vec3 _2564 = _2560.xyz / vec3(_2562);
                        if (_2562 <= 0.0)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            _2549 = any(greaterThan(abs(_2564.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_2549)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            _2549 = _2564.z < 0.0;
                        }
                        if (_2549)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            _2549 = _2564.z > 1.0;
                        }
                        if (_2549)
                        {
                            _2548 = 1.0;
                            break;
                        }
                        uvec2 _2710 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2717 = vec2(float(_2710.x), float(_2710.y));
                        vec2 _2590 = _2330.zw * _2717;
                        vec2 _2595 = ((_2564.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2590;
                        int _2550 = 0;
                        float _2552 = 0.0;
                        int _2551 = 0;
                        for (;;)
                        {
                            if (!(_2550 < 8))
                            {
                                break;
                            }
                            float _2720 = float(_2550);
                            float _2726 = (_2720 * 2.3999631404876708984375) + _2159;
                            vec2 _2616 = _2330.xy + (clamp(_2595 + ((vec2(cos(_2726), sin(_2726)) * sqrt((_2720 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2590 - vec2(0.5)) / _2717);
                            float _2618 = _2616.y;
                            _2616.y = mix(_2618, 1.0 - _2618, draw.options.z);
                            float _2733 = dot(textureLod(garnet_sampler1, _2616, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_2733 < (_2564.z - _2332))
                            {
                                _2552 += _2733;
                                _2551++;
                            }
                            _2550++;
                            continue;
                        }
                        if (_2551 == 0)
                        {
                            _2548 = 1.0;
                            break;
                        }
                        float _2650 = _2564.z;
                        float _2655 = clamp(1.14999997615814208984375 + (max(_2650 - (_2552 / float(_2551)), 0.0) * (130.0 / _2146)), 1.14999997615814208984375, 7.5);
                        _2550 = 0;
                        float _2554 = 0.0;
                        for (;;)
                        {
                            if (!(_2550 < 16))
                            {
                                break;
                            }
                            float _2736 = float(_2550);
                            float _2742 = (_2736 * 2.3999631404876708984375) + _2159;
                            vec2 _2673 = _2330.xy + (clamp(_2595 + ((vec2(cos(_2742), sin(_2742)) * sqrt((_2736 + 0.5) * 0.0625)) * _2655), vec2(0.5), _2590 - vec2(0.5)) / _2717);
                            float _2675 = _2673.y;
                            _2673.y = mix(_2675, 1.0 - _2675, draw.options.z);
                            if ((_2650 - _2332) > dot(textureLod(garnet_sampler1, _2673, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2552 = 1.0;
                            }
                            else
                            {
                                _2552 = 0.0;
                            }
                            _2550++;
                            _2554 += _2552;
                            continue;
                        }
                        _2548 = 1.0 - (draw.cascadeShadow.data[13].z * (_2554 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2142 = (_2144 + 1) < _2177;
                    }
                    else
                    {
                        _2142 = false;
                    }
                    if (_2142)
                    {
                        float _2351 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2145);
                        if (_2351 > 0.0)
                        {
                            int _2355 = _2144 + 1;
                            bool _2356 = _2355 == 1;
                            if (_2356)
                            {
                                _2151 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2151 = 3.0;
                            }
                            if (_2356)
                            {
                                _2152 = _2542;
                            }
                            else
                            {
                                _2152 = _2546;
                            }
                            vec4 _2370 = vec4(draw.cascadeShadow.data[14].x + (float(_2355) * _2291), draw.cascadeShadow.data[14].y, _2291, draw.cascadeShadow.data[14].w);
                            float _2372 = _2296 * _2151;
                            do
                            {
                                vec4 _2763 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_2310 * _2151)), 1.0) * _2152;
                                float _2765 = _2763.w;
                                vec3 _2767 = _2763.xyz / vec3(_2765);
                                if (_2765 <= 0.0)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    _2752 = any(greaterThan(abs(_2767.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_2752)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    _2752 = _2767.z < 0.0;
                                }
                                if (_2752)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    _2752 = _2767.z > 1.0;
                                }
                                if (_2752)
                                {
                                    _2751 = 1.0;
                                    break;
                                }
                                uvec2 _2913 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _2920 = vec2(float(_2913.x), float(_2913.y));
                                vec2 _2793 = _2370.zw * _2920;
                                vec2 _2798 = ((_2767.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2793;
                                int _2753 = 0;
                                float _2755 = 0.0;
                                int _2754 = 0;
                                for (;;)
                                {
                                    if (!(_2753 < 8))
                                    {
                                        break;
                                    }
                                    float _2923 = float(_2753);
                                    float _2929 = (_2923 * 2.3999631404876708984375) + _2159;
                                    vec2 _2819 = _2370.xy + (clamp(_2798 + ((vec2(cos(_2929), sin(_2929)) * sqrt((_2923 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2793 - vec2(0.5)) / _2920);
                                    float _2821 = _2819.y;
                                    _2819.y = mix(_2821, 1.0 - _2821, draw.options.z);
                                    float _2936 = dot(textureLod(garnet_sampler1, _2819, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_2936 < (_2767.z - _2372))
                                    {
                                        _2755 += _2936;
                                        _2754++;
                                    }
                                    _2753++;
                                    continue;
                                }
                                if (_2754 == 0)
                                {
                                    _2751 = 1.0;
                                    break;
                                }
                                float _2853 = _2767.z;
                                float _2858 = clamp(1.14999997615814208984375 + (max(_2853 - (_2755 / float(_2754)), 0.0) * (130.0 / _2151)), 1.14999997615814208984375, 7.5);
                                _2753 = 0;
                                float _2757 = 0.0;
                                for (;;)
                                {
                                    if (!(_2753 < 16))
                                    {
                                        break;
                                    }
                                    float _2939 = float(_2753);
                                    float _2945 = (_2939 * 2.3999631404876708984375) + _2159;
                                    vec2 _2876 = _2370.xy + (clamp(_2798 + ((vec2(cos(_2945), sin(_2945)) * sqrt((_2939 + 0.5) * 0.0625)) * _2858), vec2(0.5), _2793 - vec2(0.5)) / _2920);
                                    float _2878 = _2876.y;
                                    _2876.y = mix(_2878, 1.0 - _2878, draw.options.z);
                                    if ((_2853 - _2372) > dot(textureLod(garnet_sampler1, _2876, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _2755 = 1.0;
                                    }
                                    else
                                    {
                                        _2755 = 0.0;
                                    }
                                    _2753++;
                                    _2757 += _2755;
                                    continue;
                                }
                                _2751 = 1.0 - (draw.cascadeShadow.data[13].z * (_2757 * 0.0625));
                                break;
                            } while(false);
                            _2141 = mix(_2548, _2751, _2351);
                            break;
                        }
                    }
                    _2141 = _2548;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = draw.shadow.w == 3.0;
                }
                if (!_2142)
                {
                    _2141 = 1.0;
                    break;
                }
                float _2394 = 1.0 - _2157;
                float _2403 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2394));
                vec4 _2407 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2394))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _2409 = _2407.w;
                vec3 _2411 = _2407.xyz / vec3(_2409);
                if (_2409 <= 0.0)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = any(greaterThan(abs(_2411.xy), vec2(0.99500000476837158203125)));
                }
                if (_2142)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = _2411.z < 0.0;
                }
                if (_2142)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = _2411.z > 1.0;
                }
                if (_2142)
                {
                    _2141 = 1.0;
                    break;
                }
                vec2 _2958 = (_2411.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _2953 = vec2(_2958.x, 1.0 - _2958.y);
                }
                else
                {
                    _2953 = _2958;
                }
                uvec2 _2977 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _2439 = vec2(1.0) / vec2(float(_2977.x), float(_2977.y));
                _2143 = 0;
                _2145 = 0.0;
                _2144 = 0;
                for (;;)
                {
                    if (!(_2143 < 8))
                    {
                        break;
                    }
                    float _2987 = float(_2143);
                    float _2993 = (_2987 * 2.3999631404876708984375) + _2159;
                    float _3000 = dot(textureLod(garnet_sampler1, clamp(_2953 + (((vec2(cos(_2993), sin(_2993)) * sqrt((_2987 + 0.5) * 0.125)) * 6.5) * _2439), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3000 < (_2411.z - _2403))
                    {
                        _2145 += _3000;
                        _2144++;
                    }
                    _2143++;
                    continue;
                }
                if (_2144 == 0)
                {
                    _2141 = 1.0;
                    break;
                }
                float _2478 = _2411.z;
                float _2487 = clamp(1.25 + (max(_2478 - (_2145 / float(_2144)), 0.0) * 140.0), 1.25, 8.5);
                _2143 = 0;
                _2146 = 0.0;
                for (;;)
                {
                    if (!(_2143 < 16))
                    {
                        break;
                    }
                    float _3003 = float(_2143);
                    float _3009 = (_3003 * 2.3999631404876708984375) + _2159;
                    if ((_2478 - _2403) > dot(textureLod(garnet_sampler1, clamp(_2953 + (((vec2(cos(_3009), sin(_3009)) * sqrt((_3003 + 0.5) * 0.0625)) * _2487) * _2439), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2145 = 1.0;
                    }
                    else
                    {
                        _2145 = 0.0;
                    }
                    _2143++;
                    _2146 += _2145;
                    continue;
                }
                _2141 = 1.0 - (draw.shadow.y * (_2146 * 0.0625));
                break;
            } while(false);
            vis = _2141;
            break;
        }
        i++;
        continue;
    }
    vec3 waterCol = (mix(draw.tint.xyz, deepCol, vec3(absorb)) + (((draw.tint.xyz * pow(mix(mix(fract(_1948.x * _1948.y), fract(_1961.x * _1961.y), _1935), mix(fract(_1974.x * _1974.y), fract(_1987.x * _1987.y), _1935), _1927.y) * mix(mix(fract(_2021.x * _2021.y), fract(_2034.x * _2034.y), _2008), mix(fract(_2047.x * _2047.y), fract(_2060.x * _2060.y), _2008), _2000.y), 1.5)) * _330) * 1.25)) * (draw.environment.data[0].xyz + ((sunRad * (0.449999988079071044921875 + (0.550000011920928955078125 * max(dot(_213, sunDir), 0.0)))) * vis));
    float fresnel = 0.039999999105930328369140625 + (0.959999978542327880859375 * pow(1.0 - max(dot(_213, _228), 0.0), 4.19999980926513671875));
    vec4 _sampled = texture(garnet_sampler0, clamp((gl_FragCoord.xy * draw.sceneDepthParams.xy) + (_213.xz * 0.0350000001490116119384765625), vec2(0.00200000009499490261077880859375), vec2(0.99800002574920654296875)));
    float _1478 = clamp(_sampled.w, 0.0, 1.0);
    vec3 _1484 = mix(draw.environment.data[0].xyz * 1.85000002384185791015625, (draw.tint.xyz * 0.949999988079071044921875) + (sunRad * 0.3499999940395355224609375), vec3(0.550000011920928955078125));
    vec3 reflRgb;
    if (_1478 > 0.004999999888241291046142578125)
    {
        reflRgb = _sampled.xyz / vec3(_1478);
    }
    else
    {
        reflRgb = _1484;
    }
    float _1526 = max(parameters.foamDistance, 0.0500000007450580596923828125);
    vec2 _1534 = (garnet_varying0.xz * 1.89999997615814208984375) + vec2(draw.sceneEnv.data[0].x * 0.4000000059604644775390625, draw.sceneEnv.data[0].x * (-0.300000011920928955078125));
    vec2 _3026 = floor(_1534);
    vec2 _3027 = fract(_1534);
    vec2 _3032 = (_3027 * _3027) * (vec2(3.0) - (_3027 * 2.0));
    vec2 _3048 = fract(_3026 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _3053 = _3048 + vec2(dot(_3048, _3048 + vec2(45.31999969482421875)));
    vec2 _3061 = fract((_3026 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _3066 = _3061 + vec2(dot(_3061, _3061 + vec2(45.31999969482421875)));
    vec2 _3074 = fract((_3026 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _3079 = _3074 + vec2(dot(_3074, _3074 + vec2(45.31999969482421875)));
    vec2 _3087 = fract((_3026 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _3092 = _3087 + vec2(dot(_3087, _3087 + vec2(45.31999969482421875)));
    float _3040 = _3032.x;
    float foam = (1.0 - smoothstep(0.0, _1526, _1855)) * smoothstep(0.2800000011920928955078125, 0.64999997615814208984375, mix(mix(fract(_3053.x * _3053.y), fract(_3066.x * _3066.y), _3040), mix(fract(_3079.x * _3079.y), fract(_3092.x * _3092.y), _3040), _3032.y) + ((1.0 - (_1855 / _1526)) * 0.550000011920928955078125));
    float _1562 = clamp((mix(0.319999992847442626953125, 0.959999978542327880859375, absorb) + (foam * 0.64999997615814208984375)) + (fresnel * 0.25), 0.0, 1.0);
    vec3 _3109 = garnet_varying0 - draw.environment.data[2].xyz;
    float _3113 = length(_3109);
    float _3121 = (draw.environment.data[1].w * _3113) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _3124 = _3109 / vec3(max(_3113, 9.9999999747524270787835121154785e-07));
    _3159 = false;
    vec3 _3160;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3159 = true;
            _3160 = draw.environment.data[1].xyz;
            break;
        }
        int _3161 = 0;
        vec3 _3162;
        for (;;)
        {
            bool _3179_ladder_break = false;
            do
            {
                if (!(_3161 < int(draw.environment.data[0].w)))
                {
                    _3179_ladder_break = true;
                    break;
                }
                int _3190 = 2 * _3161;
                int _3191 = 4 + _3190;
                if (draw.environment.data[_3191].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3162 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3162 = draw.environment.data[_3191].xyz;
                }
                float _3214 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3159 = true;
                _3160 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3190].xyz * draw.environment.data[3].y) * ((1.0 - _3214) / pow(max((1.0 + _3214) - ((2.0 * draw.environment.data[3].z) * dot(_3124, normalize(_3162))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3179_ladder_break = true;
                break;
            } while(false);
            if (_3179_ladder_break)
            {
                break;
            }
            _3161++;
            continue;
        }
        if (_3159)
        {
            break;
        }
        _3159 = true;
        _3160 = draw.environment.data[1].xyz;
        break;
    } while(false);
    vec3 _3131 = mix(mix(mix(waterCol + (((draw.tint.xyz * sunRad) * ((pow(clamp(dot(_228, (_213 * 0.449999988079071044921875) - sunDir), 0.0, 1.0), 3.0) * clamp(((_127 + _138) * 0.3499999940395355224609375) + 0.3499999940395355224609375, 0.0, 1.0)) * vis)) * 0.449999988079071044921875), mix(_1484, reflRgb, vec3(_1478)), vec3(clamp((mix(0.0599999986588954925537109375, 0.2800000011920928955078125, _1478) + (fresnel * parameters.reflectionStrength)) * smoothstep(0.039999999105930328369140625, 0.3499999940395355224609375, _1855), 0.0, 0.7799999713897705078125))) + (sunRad * ((pow(max(dot(_213, normalize(sunDir + _228)), 0.0), 180.0) * vis) * 2.400000095367431640625)), vec3(0.959999978542327880859375, 0.980000019073486328125, 1.0) * (draw.environment.data[0].xyz + (sunRad * 0.699999988079071044921875)), vec3(clamp(foam, 0.0, 0.920000016689300537109375))), _3160, vec3(1.0 - exp((-_3121) * _3121)));
    float _3150 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedWaterFragment = vec4(mix(_3131, draw.environment.data[20].xyz, vec3(1.0 - exp((-_3150) * _3150))) * _1562, _1562);
}

