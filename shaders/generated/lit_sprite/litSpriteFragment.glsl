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
} draw;

layout(std140) uniform garnet_block9
{
    float wrapAmount;
    float rimStrength;
    float shadowStrength;
} parameters;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
layout(location = 0) out vec4 entryPointParam_litSpriteFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _2611 = false;
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    vec3 _1563 = vec3(garnet_varying2, 1.0);
    float _1567 = dot(draw.uvU.xyz, _1563);
    float _1571 = dot(draw.uvV.xyz, _1563);
    vec2 _1560;
    if (draw.options.y > 0.0)
    {
        _1560 = vec2(_1567, 1.0 - _1571);
    }
    else
    {
        _1560 = vec2(_1567, _1571);
    }
    vec4 texel = texture(garnet_sampler0, _1560);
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
        vec4 _166 = texel;
        vec3 _171 = _166.xyz / vec3(_166.w);
        vec4 _2699 = _166;
        _2699.x = _171.x;
        _2699.y = _171.y;
        _2699.z = _171.z;
        texel = _2699;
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
    float _222 = smoothstep(0.014999999664723873138427734375, 0.07999999821186065673828125, dot(albedo, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)));
    vec3 _240 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    float _247 = clamp((garnet_varying2.x - 0.5) * 1.60000002384185791015625, -0.85000002384185791015625, 0.85000002384185791015625);
    vec3 _264 = normalize(((_240 * sqrt(max(1.0 - (_247 * _247), 0.1500000059604644775390625))) + (normalize(cross(vec3(0.0, 1.0, 0.0), _240)) * _247)) + vec3(0.0, 0.25, 0.0));
    float _271 = max(parameters.wrapAmount, 0.3499999940395355224609375);
    int _1604 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    vec3 lit = albedo * (draw.environment.data[0].xyz * 1.14999997615814208984375);
    bool _20;
    float vis;
    vec3 _1605;
    float _1606;
    float _1673;
    bool _1674;
    int _1675;
    int _1676;
    float _1677;
    float _1678;
    mat4 _1679;
    bool _1680;
    bool _1681;
    bool _1682;
    float _1683;
    mat4 _1684;
    float _2080;
    bool _2081;
    float _2283;
    bool _2284;
    vec2 _2485;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1604)
        {
            break;
        }
        int _1609 = 2 * i;
        int _1610 = 4 + _1609;
        bool _1615 = draw.environment.data[_1610].w > 0.0;
        if (_1615)
        {
            _1605 = draw.environment.data[_1610].xyz - garnet_varying0;
        }
        else
        {
            _1605 = draw.environment.data[_1610].xyz;
        }
        float _1624 = max(length(_1605), 9.9999999747524270787835121154785e-07);
        vec3 L = _1605 / vec3(_1624);
        if (_1615)
        {
            _1606 = max(1.0 - (_1624 / draw.environment.data[_1610].w), 0.0);
        }
        else
        {
            _1606 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _1606 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _1609].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _1609].xyz * _1606) * _1606;
        if (!shadowed)
        {
            _20 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _20 = false;
        }
        if (_20)
        {
            do
            {
                float _1689 = clamp(L.y, 0.0, 1.0);
                float _1691 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = draw.shadow.w == 5.0;
                }
                if (_1674)
                {
                    int _1709 = int(draw.cascadeShadow.data[13].x);
                    if (_1709 < 2)
                    {
                        _1673 = 1.0;
                        break;
                    }
                    mat4 _2070 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _2074 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _2078 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _1740 = 1.0 - _1689;
                    vec3 _1744 = garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _1740)));
                    _1675 = 0;
                    for (;;)
                    {
                        if (!(_1675 < 3))
                        {
                            _1676 = -1;
                            _1677 = 0.0;
                            break;
                        }
                        if (_1675 >= _1709)
                        {
                            _1676 = -1;
                            _1677 = 0.0;
                            break;
                        }
                        if (_1675 == 0)
                        {
                            _1679 = _2070;
                        }
                        else
                        {
                            if (_1675 == 1)
                            {
                                _1679 = _2074;
                            }
                            else
                            {
                                _1679 = _2078;
                            }
                        }
                        vec4 _1769 = vec4(_1744, 1.0) * _1679;
                        float _1771 = _1769.w;
                        vec3 _1773 = _1769.xyz / vec3(_1771);
                        if (_1771 > 0.0)
                        {
                            _1674 = abs(_1773.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1674 = false;
                        }
                        if (_1674)
                        {
                            _1680 = abs(_1773.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _1680 = false;
                        }
                        if (_1680)
                        {
                            _1681 = _1773.z >= 0.0;
                        }
                        else
                        {
                            _1681 = false;
                        }
                        if (_1681)
                        {
                            _1682 = _1773.z <= 1.0;
                        }
                        else
                        {
                            _1682 = false;
                        }
                        if (_1682)
                        {
                            _1676 = _1675;
                            _1677 = max(abs(_1773.x), abs(_1773.y));
                            break;
                        }
                        _1675++;
                        continue;
                    }
                    if (_1676 < 0)
                    {
                        _1673 = 1.0;
                        break;
                    }
                    float _1823 = draw.cascadeShadow.data[14].z / float(_1709);
                    float _1828 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _1740));
                    bool _1832 = _1676 == 0;
                    if (_1832)
                    {
                        _1678 = 1.0;
                    }
                    else
                    {
                        if (_1676 == 1)
                        {
                            _1678 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _1678 = 3.0;
                        }
                    }
                    float _1842 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _1740);
                    if (_1832)
                    {
                        _1679 = _2070;
                    }
                    else
                    {
                        if (_1676 == 1)
                        {
                            _1679 = _2074;
                        }
                        else
                        {
                            _1679 = _2078;
                        }
                    }
                    vec4 _1862 = vec4(draw.cascadeShadow.data[14].x + (float(_1676) * _1823), draw.cascadeShadow.data[14].y, _1823, draw.cascadeShadow.data[14].w);
                    float _1864 = _1828 * _1678;
                    do
                    {
                        vec4 _2092 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_1842 * _1678)), 1.0) * _1679;
                        float _2094 = _2092.w;
                        vec3 _2096 = _2092.xyz / vec3(_2094);
                        if (_2094 <= 0.0)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            _2081 = any(greaterThan(abs(_2096.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_2081)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            _2081 = _2096.z < 0.0;
                        }
                        if (_2081)
                        {
                            _2081 = true;
                        }
                        else
                        {
                            _2081 = _2096.z > 1.0;
                        }
                        if (_2081)
                        {
                            _2080 = 1.0;
                            break;
                        }
                        uvec2 _2242 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2249 = vec2(float(_2242.x), float(_2242.y));
                        vec2 _2122 = _1862.zw * _2249;
                        vec2 _2127 = ((_2096.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2122;
                        int _2082 = 0;
                        float _2084 = 0.0;
                        int _2083 = 0;
                        for (;;)
                        {
                            if (!(_2082 < 8))
                            {
                                break;
                            }
                            float _2252 = float(_2082);
                            float _2258 = (_2252 * 2.3999631404876708984375) + _1691;
                            vec2 _2148 = _1862.xy + (clamp(_2127 + ((vec2(cos(_2258), sin(_2258)) * sqrt((_2252 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2122 - vec2(0.5)) / _2249);
                            float _2150 = _2148.y;
                            _2148.y = mix(_2150, 1.0 - _2150, draw.options.z);
                            vec4 _2155 = texture(garnet_sampler1, _2148);
                            float _2265 = dot(_2155.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_2265 < (_2096.z - _1864))
                            {
                                _2084 += _2265;
                                _2083++;
                            }
                            _2082++;
                            continue;
                        }
                        if (_2083 == 0)
                        {
                            _2080 = 1.0;
                            break;
                        }
                        float _2182 = _2096.z;
                        float _2187 = clamp(1.14999997615814208984375 + (max(_2182 - (_2084 / float(_2083)), 0.0) * (130.0 / _1678)), 1.14999997615814208984375, 7.5);
                        _2082 = 0;
                        float _2086 = 0.0;
                        for (;;)
                        {
                            if (!(_2082 < 16))
                            {
                                break;
                            }
                            float _2268 = float(_2082);
                            float _2274 = (_2268 * 2.3999631404876708984375) + _1691;
                            vec2 _2205 = _1862.xy + (clamp(_2127 + ((vec2(cos(_2274), sin(_2274)) * sqrt((_2268 + 0.5) * 0.0625)) * _2187), vec2(0.5), _2122 - vec2(0.5)) / _2249);
                            float _2207 = _2205.y;
                            _2205.y = mix(_2207, 1.0 - _2207, draw.options.z);
                            if ((_2182 - _1864) > dot(texture(garnet_sampler1, _2205).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2084 = 1.0;
                            }
                            else
                            {
                                _2084 = 0.0;
                            }
                            _2082++;
                            _2086 += _2084;
                            continue;
                        }
                        _2080 = 1.0 - (draw.cascadeShadow.data[13].z * (_2086 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _1674 = (_1676 + 1) < _1709;
                    }
                    else
                    {
                        _1674 = false;
                    }
                    if (_1674)
                    {
                        float _1883 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _1677);
                        if (_1883 > 0.0)
                        {
                            int _1887 = _1676 + 1;
                            bool _1888 = _1887 == 1;
                            if (_1888)
                            {
                                _1683 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _1683 = 3.0;
                            }
                            if (_1888)
                            {
                                _1684 = _2074;
                            }
                            else
                            {
                                _1684 = _2078;
                            }
                            vec4 _1902 = vec4(draw.cascadeShadow.data[14].x + (float(_1887) * _1823), draw.cascadeShadow.data[14].y, _1823, draw.cascadeShadow.data[14].w);
                            float _1904 = _1828 * _1683;
                            do
                            {
                                vec4 _2295 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (_1842 * _1683)), 1.0) * _1684;
                                float _2297 = _2295.w;
                                vec3 _2299 = _2295.xyz / vec3(_2297);
                                if (_2297 <= 0.0)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    _2284 = any(greaterThan(abs(_2299.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_2284)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    _2284 = _2299.z < 0.0;
                                }
                                if (_2284)
                                {
                                    _2284 = true;
                                }
                                else
                                {
                                    _2284 = _2299.z > 1.0;
                                }
                                if (_2284)
                                {
                                    _2283 = 1.0;
                                    break;
                                }
                                uvec2 _2445 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _2452 = vec2(float(_2445.x), float(_2445.y));
                                vec2 _2325 = _1902.zw * _2452;
                                vec2 _2330 = ((_2299.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2325;
                                int _2285 = 0;
                                float _2287 = 0.0;
                                int _2286 = 0;
                                for (;;)
                                {
                                    if (!(_2285 < 8))
                                    {
                                        break;
                                    }
                                    float _2455 = float(_2285);
                                    float _2461 = (_2455 * 2.3999631404876708984375) + _1691;
                                    vec2 _2351 = _1902.xy + (clamp(_2330 + ((vec2(cos(_2461), sin(_2461)) * sqrt((_2455 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2325 - vec2(0.5)) / _2452);
                                    float _2353 = _2351.y;
                                    _2351.y = mix(_2353, 1.0 - _2353, draw.options.z);
                                    vec4 _2358 = texture(garnet_sampler1, _2351);
                                    float _2468 = dot(_2358.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_2468 < (_2299.z - _1904))
                                    {
                                        _2287 += _2468;
                                        _2286++;
                                    }
                                    _2285++;
                                    continue;
                                }
                                if (_2286 == 0)
                                {
                                    _2283 = 1.0;
                                    break;
                                }
                                float _2385 = _2299.z;
                                float _2390 = clamp(1.14999997615814208984375 + (max(_2385 - (_2287 / float(_2286)), 0.0) * (130.0 / _1683)), 1.14999997615814208984375, 7.5);
                                _2285 = 0;
                                float _2289 = 0.0;
                                for (;;)
                                {
                                    if (!(_2285 < 16))
                                    {
                                        break;
                                    }
                                    float _2471 = float(_2285);
                                    float _2477 = (_2471 * 2.3999631404876708984375) + _1691;
                                    vec2 _2408 = _1902.xy + (clamp(_2330 + ((vec2(cos(_2477), sin(_2477)) * sqrt((_2471 + 0.5) * 0.0625)) * _2390), vec2(0.5), _2325 - vec2(0.5)) / _2452);
                                    float _2410 = _2408.y;
                                    _2408.y = mix(_2410, 1.0 - _2410, draw.options.z);
                                    if ((_2385 - _1904) > dot(texture(garnet_sampler1, _2408).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _2287 = 1.0;
                                    }
                                    else
                                    {
                                        _2287 = 0.0;
                                    }
                                    _2285++;
                                    _2289 += _2287;
                                    continue;
                                }
                                _2283 = 1.0 - (draw.cascadeShadow.data[13].z * (_2289 * 0.0625));
                                break;
                            } while(false);
                            _1673 = mix(_2080, _2283, _1883);
                            break;
                        }
                    }
                    _1673 = _2080;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = draw.shadow.w == 3.0;
                }
                if (!_1674)
                {
                    _1673 = 1.0;
                    break;
                }
                float _1926 = 1.0 - _1689;
                float _1935 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _1926));
                vec4 _1939 = vec4(garnet_varying0 + (vec3(0.0, 1.0, 0.0) * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _1926))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _1941 = _1939.w;
                vec3 _1943 = _1939.xyz / vec3(_1941);
                if (_1941 <= 0.0)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = any(greaterThan(abs(_1943.xy), vec2(0.99500000476837158203125)));
                }
                if (_1674)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = _1943.z < 0.0;
                }
                if (_1674)
                {
                    _1674 = true;
                }
                else
                {
                    _1674 = _1943.z > 1.0;
                }
                if (_1674)
                {
                    _1673 = 1.0;
                    break;
                }
                vec2 _2490 = (_1943.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _2485 = vec2(_2490.x, 1.0 - _2490.y);
                }
                else
                {
                    _2485 = _2490;
                }
                uvec2 _2509 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _1971 = vec2(1.0) / vec2(float(_2509.x), float(_2509.y));
                _1675 = 0;
                _1677 = 0.0;
                _1676 = 0;
                for (;;)
                {
                    if (!(_1675 < 8))
                    {
                        break;
                    }
                    float _2519 = float(_1675);
                    float _2525 = (_2519 * 2.3999631404876708984375) + _1691;
                    vec4 _1987 = texture(garnet_sampler1, clamp(_2485 + (((vec2(cos(_2525), sin(_2525)) * sqrt((_2519 + 0.5) * 0.125)) * 6.5) * _1971), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)));
                    float _2532 = dot(_1987.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_2532 < (_1943.z - _1935))
                    {
                        _1677 += _2532;
                        _1676++;
                    }
                    _1675++;
                    continue;
                }
                if (_1676 == 0)
                {
                    _1673 = 1.0;
                    break;
                }
                float _2010 = _1943.z;
                float _2019 = clamp(1.25 + (max(_2010 - (_1677 / float(_1676)), 0.0) * 140.0), 1.25, 8.5);
                _1675 = 0;
                _1678 = 0.0;
                for (;;)
                {
                    if (!(_1675 < 16))
                    {
                        break;
                    }
                    float _2535 = float(_1675);
                    float _2541 = (_2535 * 2.3999631404876708984375) + _1691;
                    if ((_2010 - _1935) > dot(texture(garnet_sampler1, clamp(_2485 + (((vec2(cos(_2541), sin(_2541)) * sqrt((_2535 + 0.5) * 0.0625)) * _2019) * _1971), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375))).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _1677 = 1.0;
                    }
                    else
                    {
                        _1677 = 0.0;
                    }
                    _1675++;
                    _1678 += _1677;
                    continue;
                }
                _1673 = 1.0 - (draw.shadow.y * (_1678 * 0.0625));
                break;
            } while(false);
            vis = mix(1.0, _1673, clamp(parameters.shadowStrength, 0.0, 1.0));
            shadowed = true;
        }
        else
        {
            vis = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_264, L) + _271) / (1.0 + _271), 0.0) + ((pow(1.0 - max(dot(_264, _240), 0.0), 2.5) * parameters.rimStrength) * _222))) * vis);
        continue;
    }
    vec3 _2561 = garnet_varying0 - draw.environment.data[2].xyz;
    float _2565 = length(_2561);
    float _2573 = (draw.environment.data[1].w * _2565) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _2576 = _2561 / vec3(max(_2565, 9.9999999747524270787835121154785e-07));
    _2611 = false;
    vec3 _2612;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _2611 = true;
            _2612 = draw.environment.data[1].xyz;
            break;
        }
        int _2613 = 0;
        vec3 _2614;
        for (;;)
        {
            bool _2631_ladder_break = false;
            do
            {
                if (!(_2613 < int(draw.environment.data[0].w)))
                {
                    _2631_ladder_break = true;
                    break;
                }
                int _2642 = 2 * _2613;
                int _2643 = 4 + _2642;
                if (draw.environment.data[_2643].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _2614 = draw.environment.data[22].xyz;
                }
                else
                {
                    _2614 = draw.environment.data[_2643].xyz;
                }
                float _2666 = draw.environment.data[3].z * draw.environment.data[3].z;
                _2611 = true;
                _2612 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _2642].xyz * draw.environment.data[3].y) * ((1.0 - _2666) / pow(max((1.0 + _2666) - ((2.0 * draw.environment.data[3].z) * dot(_2576, normalize(_2614))), 9.9999997473787516355514526367188e-05), 1.5)));
                _2631_ladder_break = true;
                break;
            } while(false);
            if (_2631_ladder_break)
            {
                break;
            }
            _2613++;
            continue;
        }
        if (_2611)
        {
            break;
        }
        _2611 = true;
        _2612 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _2602 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_litSpriteFragment = vec4(mix(mix(mix(albedo * 0.550000011920928955078125, lit, vec3(_222)), _2612, vec3(1.0 - exp((-_2573) * _2573))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_2602) * _2602))) * alpha, alpha);
}

