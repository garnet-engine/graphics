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
} draw;

layout(std140) uniform garnet_block9
{
    float wrapAmount;
    float rimStrength;
    float shadowStrength;
} parameters;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
layout(location = 0) out vec4 entryPointParam_litSpriteFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _2820 = false;
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    vec3 _1695 = vec3(garnet_varying2, 1.0);
    float _1699 = dot(draw.uvU.xyz, _1695);
    float _1703 = dot(draw.uvV.xyz, _1695);
    vec2 _1692;
    if (draw.options.y > 0.0)
    {
        _1692 = vec2(_1699, 1.0 - _1703);
    }
    else
    {
        _1692 = vec2(_1699, _1703);
    }
    vec4 texel = texture(garnet_sampler0, _1692);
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
        vec4 _169 = texel;
        vec3 _174 = _169.xyz / vec3(_169.w);
        vec4 _2918 = _169;
        _2918.x = _174.x;
        _2918.y = _174.y;
        _2918.z = _174.z;
        texel = _2918;
    }
    float alpha = (draw.tint.w * texel.w) * garnet_varying3.w;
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
        discard;
    }
    vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
    float _225 = smoothstep(0.014999999664723873138427734375, 0.07999999821186065673828125, dot(albedo, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)));
    vec3 _243 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    float _250 = clamp((garnet_varying2.x - 0.5) * 1.60000002384185791015625, -0.85000002384185791015625, 0.85000002384185791015625);
    vec3 _267 = normalize(((_243 * sqrt(max(1.0 - (_250 * _250), 0.1500000059604644775390625))) + (normalize(cross(vec3(0.0, 1.0, 0.0), _243)) * _250)) + vec3(0.0, 0.25, 0.0));
    float _274 = max(parameters.wrapAmount, 0.3499999940395355224609375);
    vec2 _2905 = garnet_varying2;
    vec2 _2906 = garnet_varying5;
    vec2 _2907 = garnet_varying6;
    vec2 _2908 = garnet_varying7;
    vec3 _1722;
    if (draw.lightmap.x != 0.0)
    {
        float _1769 = abs(draw.lightmap.x) - 1.0;
        vec2 _1771;
        do
        {
            if (_1769 > 2.5)
            {
                _1771 = _2908;
                break;
            }
            if (_1769 > 1.5)
            {
                _1771 = _2907;
                break;
            }
            if (_1769 > 0.5)
            {
                _1771 = _2906;
                break;
            }
            _1771 = _2905;
            break;
        } while(false);
        vec2 _1755 = (_1771 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
        vec2 _1794;
        if (draw.lightmap.x < 0.0)
        {
            _1794 = vec2(_1755.x, 1.0 - _1755.y);
        }
        else
        {
            _1794 = _1755;
        }
        _1722 = texture(garnet_sampler10, _1794).xyz * draw.lightmap.y;
    }
    else
    {
        _1722 = draw.environment.data[0].xyz;
    }
    int _1813 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    vec3 lit = albedo * (_1722 * 1.14999997615814208984375);
    bool _24;
    float vis;
    vec3 _1814;
    float _1815;
    float _1882;
    bool _1883;
    int _1884;
    int _1885;
    float _1886;
    float _1887;
    mat4 _1888;
    bool _1889;
    bool _1890;
    bool _1891;
    float _1892;
    mat4 _1893;
    float _2289;
    bool _2290;
    float _2492;
    bool _2493;
    vec2 _2694;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1813)
        {
            break;
        }
        int _1818 = 2 * i;
        int _1819 = 4 + _1818;
        bool _1824 = draw.environment.data[_1819].w > 0.0;
        if (_1824)
        {
            _1814 = draw.environment.data[_1819].xyz - garnet_varying0;
        }
        else
        {
            _1814 = draw.environment.data[_1819].xyz;
        }
        float _1833 = max(length(_1814), 9.9999999747524270787835121154785e-07);
        vec3 L = _1814 / vec3(_1833);
        if (_1824)
        {
            _1815 = max(1.0 - (_1833 / draw.environment.data[_1819].w), 0.0);
        }
        else
        {
            _1815 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _1815 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _1818].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _1818].xyz * _1815) * _1815;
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
                float _1898 = clamp(L.y, 0.0, 1.0);
                float _1900 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = draw.shadow.w == 5.0;
                }
                if (_1883)
                {
                    int _1918 = int(draw.cascadeShadow.data[13].x);
                    if (_1918 < 2)
                    {
                        _1882 = 1.0;
                        break;
                    }
                    mat4 _2279 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _2283 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _2287 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _1949 = 1.0 - _1898;
                    vec3 _1953 = garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _1949)));
                    _1884 = 0;
                    for (;;)
                    {
                        if (!(_1884 < 3))
                        {
                            _1885 = -1;
                            _1886 = 0.0;
                            break;
                        }
                        if (_1884 >= _1918)
                        {
                            _1885 = -1;
                            _1886 = 0.0;
                            break;
                        }
                        if (_1884 == 0)
                        {
                            _1888 = _2279;
                        }
                        else
                        {
                            if (_1884 == 1)
                            {
                                _1888 = _2283;
                            }
                            else
                            {
                                _1888 = _2287;
                            }
                        }
                        vec4 _1978 = vec4(_1953, 1.0) * _1888;
                        float _1980 = _1978.w;
                        vec3 _1982 = _1978.xyz / vec3(_1980);
                        if (_1980 > 0.0)
                        {
                            _1883 = abs(_1982.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1883 = false;
                        }
                        if (_1883)
                        {
                            _1889 = abs(_1982.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1889 = false;
                        }
                        if (_1889)
                        {
                            _1890 = _1982.z >= 0.0;
                        }
                        else
                        {
                            _1890 = false;
                        }
                        if (_1890)
                        {
                            _1891 = _1982.z <= 1.0;
                        }
                        else
                        {
                            _1891 = false;
                        }
                        if (_1891)
                        {
                            _1885 = _1884;
                            _1886 = max(abs(_1982.x), abs(_1982.y));
                            break;
                        }
                        _1884++;
                        continue;
                    }
                    if (_1885 < 0)
                    {
                        _1882 = 1.0;
                        break;
                    }
                    float _2032 = draw.cascadeShadow.data[14].z / float(_1918);
                    float _2037 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _1949));
                    bool _2041 = _1885 == 0;
                    if (_2041)
                    {
                        _1887 = 1.0;
                    }
                    else
                    {
                        if (_1885 == 1)
                        {
                            _1887 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _1887 = 3.0;
                        }
                    }
                    float _2051 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _1949);
                    if (_2041)
                    {
                        _1888 = _2279;
                    }
                    else
                    {
                        if (_1885 == 1)
                        {
                            _1888 = _2283;
                        }
                        else
                        {
                            _1888 = _2287;
                        }
                    }
                    vec4 _2071 = vec4(draw.cascadeShadow.data[14].x + (float(_1885) * _2032), draw.cascadeShadow.data[14].y, _2032, draw.cascadeShadow.data[14].w);
                    float _2073 = _2037 * _1887;
                    do
                    {
                        vec4 _2301 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_2051 * _1887)), 1.0) * _1888;
                        float _2303 = _2301.w;
                        vec3 _2305 = _2301.xyz / vec3(_2303);
                        if (_2303 <= 0.0)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            _2290 = any(greaterThan(abs(_2305.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_2290)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            _2290 = _2305.z < 0.0;
                        }
                        if (_2290)
                        {
                            _2290 = true;
                        }
                        else
                        {
                            _2290 = _2305.z > 1.0;
                        }
                        if (_2290)
                        {
                            _2289 = 1.0;
                            break;
                        }
                        uvec2 _2451 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2458 = vec2(float(_2451.x), float(_2451.y));
                        vec2 _2331 = _2071.zw * _2458;
                        vec2 _2336 = ((_2305.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2331;
                        int _2291 = 0;
                        float _2293 = 0.0;
                        int _2292 = 0;
                        for (;;)
                        {
                            if (!(_2291 < 8))
                            {
                                break;
                            }
                            float _2461 = float(_2291);
                            float _2467 = (_2461 * 2.3999631404876708984375) + _1900;
                            vec2 _2357 = _2071.xy + (clamp(_2336 + ((vec2(cos(_2467), sin(_2467)) * sqrt((_2461 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2331 - vec2(0.5)) / _2458);
                            float _2359 = _2357.y;
                            _2357.y = mix(_2359, 1.0 - _2359, draw.options.z);
                            float _2474 = dot(textureLod(garnet_sampler1, _2357, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_2474 < (_2305.z - _2073))
                            {
                                _2293 += _2474;
                                _2292++;
                            }
                            _2291++;
                            continue;
                        }
                        if (_2292 == 0)
                        {
                            _2289 = 1.0;
                            break;
                        }
                        float _2391 = _2305.z;
                        float _2396 = clamp(1.14999997615814208984375 + (max(_2391 - (_2293 / float(_2292)), 0.0) * (130.0 / _1887)), 1.14999997615814208984375, 7.5);
                        _2291 = 0;
                        float _2295 = 0.0;
                        for (;;)
                        {
                            if (!(_2291 < 16))
                            {
                                break;
                            }
                            float _2477 = float(_2291);
                            float _2483 = (_2477 * 2.3999631404876708984375) + _1900;
                            vec2 _2414 = _2071.xy + (clamp(_2336 + ((vec2(cos(_2483), sin(_2483)) * sqrt((_2477 + 0.5) * 0.0625)) * _2396), vec2(0.5), _2331 - vec2(0.5)) / _2458);
                            float _2416 = _2414.y;
                            _2414.y = mix(_2416, 1.0 - _2416, draw.options.z);
                            if ((_2391 - _2073) > dot(textureLod(garnet_sampler1, _2414, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2293 = 1.0;
                            }
                            else
                            {
                                _2293 = 0.0;
                            }
                            _2291++;
                            _2295 += _2293;
                            continue;
                        }
                        _2289 = 1.0 - (draw.cascadeShadow.data[13].z * (_2295 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _1883 = (_1885 + 1) < _1918;
                    }
                    else
                    {
                        _1883 = false;
                    }
                    if (_1883)
                    {
                        float _2092 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _1886);
                        if (_2092 > 0.0)
                        {
                            int _2096 = _1885 + 1;
                            bool _2097 = _2096 == 1;
                            if (_2097)
                            {
                                _1892 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _1892 = 3.0;
                            }
                            if (_2097)
                            {
                                _1893 = _2283;
                            }
                            else
                            {
                                _1893 = _2287;
                            }
                            vec4 _2111 = vec4(draw.cascadeShadow.data[14].x + (float(_2096) * _2032), draw.cascadeShadow.data[14].y, _2032, draw.cascadeShadow.data[14].w);
                            float _2113 = _2037 * _1892;
                            do
                            {
                                vec4 _2504 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_2051 * _1892)), 1.0) * _1893;
                                float _2506 = _2504.w;
                                vec3 _2508 = _2504.xyz / vec3(_2506);
                                if (_2506 <= 0.0)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    _2493 = any(greaterThan(abs(_2508.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_2493)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    _2493 = _2508.z < 0.0;
                                }
                                if (_2493)
                                {
                                    _2493 = true;
                                }
                                else
                                {
                                    _2493 = _2508.z > 1.0;
                                }
                                if (_2493)
                                {
                                    _2492 = 1.0;
                                    break;
                                }
                                uvec2 _2654 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _2661 = vec2(float(_2654.x), float(_2654.y));
                                vec2 _2534 = _2111.zw * _2661;
                                vec2 _2539 = ((_2508.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2534;
                                int _2494 = 0;
                                float _2496 = 0.0;
                                int _2495 = 0;
                                for (;;)
                                {
                                    if (!(_2494 < 8))
                                    {
                                        break;
                                    }
                                    float _2664 = float(_2494);
                                    float _2670 = (_2664 * 2.3999631404876708984375) + _1900;
                                    vec2 _2560 = _2111.xy + (clamp(_2539 + ((vec2(cos(_2670), sin(_2670)) * sqrt((_2664 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2534 - vec2(0.5)) / _2661);
                                    float _2562 = _2560.y;
                                    _2560.y = mix(_2562, 1.0 - _2562, draw.options.z);
                                    float _2677 = dot(textureLod(garnet_sampler1, _2560, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_2677 < (_2508.z - _2113))
                                    {
                                        _2496 += _2677;
                                        _2495++;
                                    }
                                    _2494++;
                                    continue;
                                }
                                if (_2495 == 0)
                                {
                                    _2492 = 1.0;
                                    break;
                                }
                                float _2594 = _2508.z;
                                float _2599 = clamp(1.14999997615814208984375 + (max(_2594 - (_2496 / float(_2495)), 0.0) * (130.0 / _1892)), 1.14999997615814208984375, 7.5);
                                _2494 = 0;
                                float _2498 = 0.0;
                                for (;;)
                                {
                                    if (!(_2494 < 16))
                                    {
                                        break;
                                    }
                                    float _2680 = float(_2494);
                                    float _2686 = (_2680 * 2.3999631404876708984375) + _1900;
                                    vec2 _2617 = _2111.xy + (clamp(_2539 + ((vec2(cos(_2686), sin(_2686)) * sqrt((_2680 + 0.5) * 0.0625)) * _2599), vec2(0.5), _2534 - vec2(0.5)) / _2661);
                                    float _2619 = _2617.y;
                                    _2617.y = mix(_2619, 1.0 - _2619, draw.options.z);
                                    if ((_2594 - _2113) > dot(textureLod(garnet_sampler1, _2617, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _2496 = 1.0;
                                    }
                                    else
                                    {
                                        _2496 = 0.0;
                                    }
                                    _2494++;
                                    _2498 += _2496;
                                    continue;
                                }
                                _2492 = 1.0 - (draw.cascadeShadow.data[13].z * (_2498 * 0.0625));
                                break;
                            } while(false);
                            _1882 = mix(_2289, _2492, _2092);
                            break;
                        }
                    }
                    _1882 = _2289;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = draw.shadow.w == 3.0;
                }
                if (!_1883)
                {
                    _1882 = 1.0;
                    break;
                }
                float _2135 = 1.0 - _1898;
                float _2144 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2135));
                vec4 _2148 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2135))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _2150 = _2148.w;
                vec3 _2152 = _2148.xyz / vec3(_2150);
                if (_2150 <= 0.0)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = any(greaterThan(abs(_2152.xy), vec2(0.99500000476837158203125)));
                }
                if (_1883)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = _2152.z < 0.0;
                }
                if (_1883)
                {
                    _1883 = true;
                }
                else
                {
                    _1883 = _2152.z > 1.0;
                }
                if (_1883)
                {
                    _1882 = 1.0;
                    break;
                }
                vec2 _2699 = (_2152.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _2694 = vec2(_2699.x, 1.0 - _2699.y);
                }
                else
                {
                    _2694 = _2699;
                }
                uvec2 _2718 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _2180 = vec2(1.0) / vec2(float(_2718.x), float(_2718.y));
                _1884 = 0;
                _1886 = 0.0;
                _1885 = 0;
                for (;;)
                {
                    if (!(_1884 < 8))
                    {
                        break;
                    }
                    float _2728 = float(_1884);
                    float _2734 = (_2728 * 2.3999631404876708984375) + _1900;
                    float _2741 = dot(textureLod(garnet_sampler1, clamp(_2694 + (((vec2(cos(_2734), sin(_2734)) * sqrt((_2728 + 0.5) * 0.125)) * 6.5) * _2180), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_2741 < (_2152.z - _2144))
                    {
                        _1886 += _2741;
                        _1885++;
                    }
                    _1884++;
                    continue;
                }
                if (_1885 == 0)
                {
                    _1882 = 1.0;
                    break;
                }
                float _2219 = _2152.z;
                float _2228 = clamp(1.25 + (max(_2219 - (_1886 / float(_1885)), 0.0) * 140.0), 1.25, 8.5);
                _1884 = 0;
                _1887 = 0.0;
                for (;;)
                {
                    if (!(_1884 < 16))
                    {
                        break;
                    }
                    float _2744 = float(_1884);
                    float _2750 = (_2744 * 2.3999631404876708984375) + _1900;
                    if ((_2219 - _2144) > dot(textureLod(garnet_sampler1, clamp(_2694 + (((vec2(cos(_2750), sin(_2750)) * sqrt((_2744 + 0.5) * 0.0625)) * _2228) * _2180), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _1886 = 1.0;
                    }
                    else
                    {
                        _1886 = 0.0;
                    }
                    _1884++;
                    _1887 += _1886;
                    continue;
                }
                _1882 = 1.0 - (draw.shadow.y * (_1887 * 0.0625));
                break;
            } while(false);
            vis = mix(1.0, _1882, clamp(parameters.shadowStrength, 0.0, 1.0));
            shadowed = true;
        }
        else
        {
            vis = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_267, L) + _274) / (1.0 + _274), 0.0) + ((pow(1.0 - max(dot(_267, _243), 0.0), 2.5) * parameters.rimStrength) * _225))) * vis);
        continue;
    }
    vec3 _2770 = garnet_varying0 - draw.environment.data[2].xyz;
    float _2774 = length(_2770);
    float _2782 = (draw.environment.data[1].w * _2774) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _2785 = _2770 / vec3(max(_2774, 9.9999999747524270787835121154785e-07));
    _2820 = false;
    vec3 _2821;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _2820 = true;
            _2821 = draw.environment.data[1].xyz;
            break;
        }
        int _2822 = 0;
        vec3 _2823;
        for (;;)
        {
            bool _2840_ladder_break = false;
            do
            {
                if (!(_2822 < int(draw.environment.data[0].w)))
                {
                    _2840_ladder_break = true;
                    break;
                }
                int _2851 = 2 * _2822;
                int _2852 = 4 + _2851;
                if (draw.environment.data[_2852].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _2823 = draw.environment.data[22].xyz;
                }
                else
                {
                    _2823 = draw.environment.data[_2852].xyz;
                }
                float _2875 = draw.environment.data[3].z * draw.environment.data[3].z;
                _2820 = true;
                _2821 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _2851].xyz * draw.environment.data[3].y) * ((1.0 - _2875) / pow(max((1.0 + _2875) - ((2.0 * draw.environment.data[3].z) * dot(_2785, normalize(_2823))), 9.9999997473787516355514526367188e-05), 1.5)));
                _2840_ladder_break = true;
                break;
            } while(false);
            if (_2840_ladder_break)
            {
                break;
            }
            _2822++;
            continue;
        }
        if (_2820)
        {
            break;
        }
        _2820 = true;
        _2821 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _2811 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_litSpriteFragment = vec4(mix(mix(mix(albedo * 0.550000011920928955078125, lit, vec3(_225)), _2821, vec3(1.0 - exp((-_2782) * _2782))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_2811) * _2811))) * alpha, alpha);
}

