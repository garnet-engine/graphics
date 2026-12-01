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
    float waterY;
    int wetLine;
    float specularStrength;
    float worldVariation;
} parameters;

uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec3 garnet_varying1;
in vec4 garnet_varying3;
layout(location = 0) out vec4 entryPointParam_stylizedLitFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3461 = false;
    vec3 _2179 = vec3(garnet_varying2, 1.0);
    float _2183 = dot(draw.uvU.xyz, _2179);
    float _2187 = dot(draw.uvV.xyz, _2179);
    vec2 _2176;
    if (draw.options.y > 0.0)
    {
        _2176 = vec2(_2183, 1.0 - _2187);
    }
    else
    {
        _2176 = vec2(_2183, _2187);
    }
    vec3 _2201 = dFdx(garnet_varying0);
    vec3 _2207 = dFdy(garnet_varying0);
    vec2 _2210 = dFdx(_2176);
    vec2 _2216 = dFdy(_2176);
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    vec3 geomN;
    if (length(garnet_varying1) > 9.9999997473787516355514526367188e-05)
    {
        geomN = normalize(garnet_varying1);
    }
    else
    {
        geomN = normalize(cross(_2201, _2207));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    vec3 _299 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    bool hasNormal_1 = abs(draw.mapFlags.y) > 0.5;
    float nScale;
    if (draw.physical.x > 0.5)
    {
        nScale = draw.physical.w;
    }
    else
    {
        nScale = 1.0;
    }
    float pomScale;
    if (draw.physical.x > 0.5)
    {
        pomScale = clamp(draw.emission.w, 0.0, 2.0);
    }
    else
    {
        pomScale = 0.699999988079071044921875;
    }
    vec3 N;
    vec3 T;
    vec3 B;
    float mapDepth;
    float curLayer;
    int i;
    vec2 curUV;
    bool hasNormal;
    if (hasNormal_1)
    {
        vec3 _336 = cross(_2207, geomN);
        vec3 _338 = cross(geomN, _2201);
        vec3 T_1 = (_336 * _2210.x) + (_338 * _2216.x);
        vec3 B_1 = (_336 * _2210.y) + (_338 * _2216.y);
        float _351 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_351 > 1.0000000133514319600180897396058e-10)
        {
            float _355 = inversesqrt(_351);
            vec3 T_2 = T_1 * _355;
            vec3 B_2 = B_1 * _355;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                vec2 deltaUV = ((vec2(dot(T_2, _299), dot(B_2, _299)) / vec2(max(abs(dot(geomN, _299)), 0.449999988079071044921875))) * pomDepth) * vec2(0.16666667163372039794921875);
                vec2 _2234;
                if (draw.mapFlags.y < 0.0)
                {
                    _2234 = vec2(_2176.x, 1.0 - _2176.y);
                }
                else
                {
                    _2234 = _2176;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _2234, _2210, _2216).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2176;
                vec2 _2246;
                for (;;)
                {
                    if (!(i < 6))
                    {
                        break;
                    }
                    if (curLayer >= mapDepth)
                    {
                        break;
                    }
                    vec2 curUV_1 = curUV - deltaUV;
                    if (draw.mapFlags.y < 0.0)
                    {
                        _2246 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2246 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _2246, _2210, _2216).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _2258;
                if (draw.mapFlags.y < 0.0)
                {
                    _2258 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2258 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _2258, _2210, _2216).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2176;
            }
            vec2 _2270;
            if (draw.mapFlags.y < 0.0)
            {
                _2270 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2270 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _2270, _2210, _2216);
            float curH = _sampled.w;
            vec2 _481 = ((_sampled.xy * 2.0) - vec2(1.0)) * (nScale * 1.5499999523162841796875);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _481.x) + (B_2 * _481.y)) + (geomN * max((_sampled.z * 2.0) - 1.0, 0.25)));
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2176;
            hasNormal = false;
            N = geomN;
            mapDepth = 1.0;
            curLayer = 0.5;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2176;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2210, _2216);
    bool isFoliageCard;
    if (draw.attributes.z > 0.0)
    {
        isFoliageCard = texel.w > 0.0;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        vec4 _551 = texel;
        vec3 _556 = _551.xyz / vec3(_551.w);
        vec4 _3556 = _551;
        _3556.x = _556.x;
        _3556.y = _556.y;
        _3556.z = _556.z;
        texel = _3556;
    }
    float alpha = (draw.tint.w * texel.w) * garnet_varying3.w;
    if (draw.material.x == 1.0)
    {
        isFoliageCard = alpha < draw.material.y;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        discard;
    }
    vec3 albedo_1 = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
    vec3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        vec2 _616 = (garnet_varying0.xz * 0.0900000035762786865234375) + vec2(garnet_varying0.y * 0.14000000059604644775390625, 3.099999904632568359375);
        vec2 _2284 = floor(_616);
        vec2 _2285 = fract(_616);
        vec2 _2290 = (_2285 * _2285) * (vec2(3.0) - (_2285 * 2.0));
        vec2 _2306 = fract(_2284 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2311 = _2306 + vec2(dot(_2306, _2306 + vec2(45.31999969482421875)));
        vec2 _2319 = fract((_2284 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2324 = _2319 + vec2(dot(_2319, _2319 + vec2(45.31999969482421875)));
        vec2 _2332 = fract((_2284 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2337 = _2332 + vec2(dot(_2332, _2332 + vec2(45.31999969482421875)));
        vec2 _2345 = fract((_2284 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2350 = _2345 + vec2(dot(_2345, _2345 + vec2(45.31999969482421875)));
        float _2298 = _2290.x;
        vec2 _672 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _2357 = floor(_672);
        vec2 _2358 = fract(_672);
        vec2 _2363 = (_2358 * _2358) * (vec2(3.0) - (_2358 * 2.0));
        vec2 _2379 = fract(_2357 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2384 = _2379 + vec2(dot(_2379, _2379 + vec2(45.31999969482421875)));
        vec2 _2392 = fract((_2357 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2397 = _2392 + vec2(dot(_2392, _2392 + vec2(45.31999969482421875)));
        vec2 _2405 = fract((_2357 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2410 = _2405 + vec2(dot(_2405, _2405 + vec2(45.31999969482421875)));
        vec2 _2418 = fract((_2357 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2423 = _2418 + vec2(dot(_2418, _2418 + vec2(45.31999969482421875)));
        float _2371 = _2363.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2311.x * _2311.y), fract(_2324.x * _2324.y), _2298), mix(fract(_2337.x * _2337.y), fract(_2350.x * _2350.y), _2298), _2290.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2384.x * _2384.y), fract(_2397.x * _2397.y), _2371), mix(fract(_2410.x * _2410.y), fract(_2423.x * _2423.y), _2371), _2363.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float rough;
    if (draw.physical.x > 0.5)
    {
        rough = draw.physical.z;
    }
    else
    {
        rough = 0.7200000286102294921875;
    }
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.36000001430511474609375, garnet_varying0.y - parameters.waterY);
        rough = mix(rough, 0.14000000059604644775390625, wet);
        albedo *= mix(1.0, 0.62000000476837158203125, wet);
    }
    if (draw.material.x == 1.0)
    {
        isFoliageCard = !hasNormal;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        N = normalize(mix(N, vec3(0.0, 1.0, 0.0), vec3(0.64999997615814208984375)));
    }
    int _2442 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _38;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    vec3 _42;
    bool _43;
    float wrap;
    vec3 _2443;
    float _2444;
    float _2511;
    bool _2512;
    int _2513;
    int _2514;
    float _2515;
    float _2516;
    mat4 _2517;
    bool _2518;
    bool _2519;
    bool _2520;
    float _2521;
    mat4 _2522;
    float _2918;
    bool _2919;
    float _3121;
    bool _3122;
    vec2 _3323;
    vec2 _3387;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2442)
        {
            break;
        }
        int _2447 = 2 * i;
        int _2448 = 4 + _2447;
        bool _2453 = draw.environment.data[_2448].w > 0.0;
        if (_2453)
        {
            _2443 = draw.environment.data[_2448].xyz - garnet_varying0;
        }
        else
        {
            _2443 = draw.environment.data[_2448].xyz;
        }
        float _2462 = max(length(_2443), 9.9999999747524270787835121154785e-07);
        vec3 L = _2443 / vec3(_2462);
        if (_2453)
        {
            _2444 = max(1.0 - (_2462 / draw.environment.data[_2448].w), 0.0);
        }
        else
        {
            _2444 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2444 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2447].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _2447].xyz * _2444) * _2444;
        if (!shadowed)
        {
            _38 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _38 = false;
        }
        if (_38)
        {
            if (isFoliageCard)
            {
                _42 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _42 = geomN;
            }
            do
            {
                float _2527 = clamp(dot(_42, L), 0.0, 1.0);
                float _2529 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2512 = true;
                }
                else
                {
                    _2512 = draw.shadow.w == 5.0;
                }
                if (_2512)
                {
                    int _2547 = int(draw.cascadeShadow.data[13].x);
                    if (_2547 < 2)
                    {
                        _2511 = 1.0;
                        break;
                    }
                    mat4 _2908 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _2912 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _2916 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2578 = 1.0 - _2527;
                    vec3 _2582 = garnet_varying0 + (_42 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2578)));
                    _2513 = 0;
                    for (;;)
                    {
                        if (!(_2513 < 3))
                        {
                            _2514 = -1;
                            _2515 = 0.0;
                            break;
                        }
                        if (_2513 >= _2547)
                        {
                            _2514 = -1;
                            _2515 = 0.0;
                            break;
                        }
                        if (_2513 == 0)
                        {
                            _2517 = _2908;
                        }
                        else
                        {
                            if (_2513 == 1)
                            {
                                _2517 = _2912;
                            }
                            else
                            {
                                _2517 = _2916;
                            }
                        }
                        vec4 _2607 = vec4(_2582, 1.0) * _2517;
                        float _2609 = _2607.w;
                        vec3 _2611 = _2607.xyz / vec3(_2609);
                        if (_2609 > 0.0)
                        {
                            _2512 = abs(_2611.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2512 = false;
                        }
                        if (_2512)
                        {
                            _2518 = abs(_2611.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2518 = false;
                        }
                        if (_2518)
                        {
                            _2519 = _2611.z >= 0.0;
                        }
                        else
                        {
                            _2519 = false;
                        }
                        if (_2519)
                        {
                            _2520 = _2611.z <= 1.0;
                        }
                        else
                        {
                            _2520 = false;
                        }
                        if (_2520)
                        {
                            _2514 = _2513;
                            _2515 = max(abs(_2611.x), abs(_2611.y));
                            break;
                        }
                        _2513++;
                        continue;
                    }
                    if (_2514 < 0)
                    {
                        _2511 = 1.0;
                        break;
                    }
                    float _2661 = draw.cascadeShadow.data[14].z / float(_2547);
                    float _2666 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2578));
                    bool _2670 = _2514 == 0;
                    if (_2670)
                    {
                        _2516 = 1.0;
                    }
                    else
                    {
                        if (_2514 == 1)
                        {
                            _2516 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2516 = 3.0;
                        }
                    }
                    float _2680 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2578);
                    if (_2670)
                    {
                        _2517 = _2908;
                    }
                    else
                    {
                        if (_2514 == 1)
                        {
                            _2517 = _2912;
                        }
                        else
                        {
                            _2517 = _2916;
                        }
                    }
                    vec4 _2700 = vec4(draw.cascadeShadow.data[14].x + (float(_2514) * _2661), draw.cascadeShadow.data[14].y, _2661, draw.cascadeShadow.data[14].w);
                    float _2702 = _2666 * _2516;
                    do
                    {
                        vec4 _2930 = vec4(garnet_varying0 + (_42 * (_2680 * _2516)), 1.0) * _2517;
                        float _2932 = _2930.w;
                        vec3 _2934 = _2930.xyz / vec3(_2932);
                        if (_2932 <= 0.0)
                        {
                            _2919 = true;
                        }
                        else
                        {
                            _2919 = any(greaterThan(abs(_2934.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_2919)
                        {
                            _2919 = true;
                        }
                        else
                        {
                            _2919 = _2934.z < 0.0;
                        }
                        if (_2919)
                        {
                            _2919 = true;
                        }
                        else
                        {
                            _2919 = _2934.z > 1.0;
                        }
                        if (_2919)
                        {
                            _2918 = 1.0;
                            break;
                        }
                        uvec2 _3080 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3087 = vec2(float(_3080.x), float(_3080.y));
                        vec2 _2960 = _2700.zw * _3087;
                        vec2 _2965 = ((_2934.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _2960;
                        int _2920 = 0;
                        float _2922 = 0.0;
                        int _2921 = 0;
                        for (;;)
                        {
                            if (!(_2920 < 8))
                            {
                                break;
                            }
                            float _3090 = float(_2920);
                            float _3096 = (_3090 * 2.3999631404876708984375) + _2529;
                            vec2 _2986 = _2700.xy + (clamp(_2965 + ((vec2(cos(_3096), sin(_3096)) * sqrt((_3090 + 0.5) * 0.125)) * 5.5), vec2(0.5), _2960 - vec2(0.5)) / _3087);
                            float _2988 = _2986.y;
                            _2986.y = mix(_2988, 1.0 - _2988, draw.options.z);
                            vec4 _2993 = texture(garnet_sampler1, _2986);
                            float _3103 = dot(_2993.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3103 < (_2934.z - _2702))
                            {
                                _2922 += _3103;
                                _2921++;
                            }
                            _2920++;
                            continue;
                        }
                        if (_2921 == 0)
                        {
                            _2918 = 1.0;
                            break;
                        }
                        float _3020 = _2934.z;
                        float _3025 = clamp(1.14999997615814208984375 + (max(_3020 - (_2922 / float(_2921)), 0.0) * (130.0 / _2516)), 1.14999997615814208984375, 7.5);
                        _2920 = 0;
                        float _2924 = 0.0;
                        for (;;)
                        {
                            if (!(_2920 < 16))
                            {
                                break;
                            }
                            float _3106 = float(_2920);
                            float _3112 = (_3106 * 2.3999631404876708984375) + _2529;
                            vec2 _3043 = _2700.xy + (clamp(_2965 + ((vec2(cos(_3112), sin(_3112)) * sqrt((_3106 + 0.5) * 0.0625)) * _3025), vec2(0.5), _2960 - vec2(0.5)) / _3087);
                            float _3045 = _3043.y;
                            _3043.y = mix(_3045, 1.0 - _3045, draw.options.z);
                            if ((_3020 - _2702) > dot(texture(garnet_sampler1, _3043).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _2922 = 1.0;
                            }
                            else
                            {
                                _2922 = 0.0;
                            }
                            _2920++;
                            _2924 += _2922;
                            continue;
                        }
                        _2918 = 1.0 - (draw.cascadeShadow.data[13].z * (_2924 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2512 = (_2514 + 1) < _2547;
                    }
                    else
                    {
                        _2512 = false;
                    }
                    if (_2512)
                    {
                        float _2721 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2515);
                        if (_2721 > 0.0)
                        {
                            int _2725 = _2514 + 1;
                            bool _2726 = _2725 == 1;
                            if (_2726)
                            {
                                _2521 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2521 = 3.0;
                            }
                            if (_2726)
                            {
                                _2522 = _2912;
                            }
                            else
                            {
                                _2522 = _2916;
                            }
                            vec4 _2740 = vec4(draw.cascadeShadow.data[14].x + (float(_2725) * _2661), draw.cascadeShadow.data[14].y, _2661, draw.cascadeShadow.data[14].w);
                            float _2742 = _2666 * _2521;
                            do
                            {
                                vec4 _3133 = vec4(garnet_varying0 + (_42 * (_2680 * _2521)), 1.0) * _2522;
                                float _3135 = _3133.w;
                                vec3 _3137 = _3133.xyz / vec3(_3135);
                                if (_3135 <= 0.0)
                                {
                                    _3122 = true;
                                }
                                else
                                {
                                    _3122 = any(greaterThan(abs(_3137.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_3122)
                                {
                                    _3122 = true;
                                }
                                else
                                {
                                    _3122 = _3137.z < 0.0;
                                }
                                if (_3122)
                                {
                                    _3122 = true;
                                }
                                else
                                {
                                    _3122 = _3137.z > 1.0;
                                }
                                if (_3122)
                                {
                                    _3121 = 1.0;
                                    break;
                                }
                                uvec2 _3283 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _3290 = vec2(float(_3283.x), float(_3283.y));
                                vec2 _3163 = _2740.zw * _3290;
                                vec2 _3168 = ((_3137.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3163;
                                int _3123 = 0;
                                float _3125 = 0.0;
                                int _3124 = 0;
                                for (;;)
                                {
                                    if (!(_3123 < 8))
                                    {
                                        break;
                                    }
                                    float _3293 = float(_3123);
                                    float _3299 = (_3293 * 2.3999631404876708984375) + _2529;
                                    vec2 _3189 = _2740.xy + (clamp(_3168 + ((vec2(cos(_3299), sin(_3299)) * sqrt((_3293 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3163 - vec2(0.5)) / _3290);
                                    float _3191 = _3189.y;
                                    _3189.y = mix(_3191, 1.0 - _3191, draw.options.z);
                                    vec4 _3196 = texture(garnet_sampler1, _3189);
                                    float _3306 = dot(_3196.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3306 < (_3137.z - _2742))
                                    {
                                        _3125 += _3306;
                                        _3124++;
                                    }
                                    _3123++;
                                    continue;
                                }
                                if (_3124 == 0)
                                {
                                    _3121 = 1.0;
                                    break;
                                }
                                float _3223 = _3137.z;
                                float _3228 = clamp(1.14999997615814208984375 + (max(_3223 - (_3125 / float(_3124)), 0.0) * (130.0 / _2521)), 1.14999997615814208984375, 7.5);
                                _3123 = 0;
                                float _3127 = 0.0;
                                for (;;)
                                {
                                    if (!(_3123 < 16))
                                    {
                                        break;
                                    }
                                    float _3309 = float(_3123);
                                    float _3315 = (_3309 * 2.3999631404876708984375) + _2529;
                                    vec2 _3246 = _2740.xy + (clamp(_3168 + ((vec2(cos(_3315), sin(_3315)) * sqrt((_3309 + 0.5) * 0.0625)) * _3228), vec2(0.5), _3163 - vec2(0.5)) / _3290);
                                    float _3248 = _3246.y;
                                    _3246.y = mix(_3248, 1.0 - _3248, draw.options.z);
                                    if ((_3223 - _2742) > dot(texture(garnet_sampler1, _3246).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3125 = 1.0;
                                    }
                                    else
                                    {
                                        _3125 = 0.0;
                                    }
                                    _3123++;
                                    _3127 += _3125;
                                    continue;
                                }
                                _3121 = 1.0 - (draw.cascadeShadow.data[13].z * (_3127 * 0.0625));
                                break;
                            } while(false);
                            _2511 = mix(_2918, _3121, _2721);
                            break;
                        }
                    }
                    _2511 = _2918;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2512 = true;
                }
                else
                {
                    _2512 = draw.shadow.w == 3.0;
                }
                if (!_2512)
                {
                    _2511 = 1.0;
                    break;
                }
                float _2764 = 1.0 - _2527;
                float _2773 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2764));
                vec4 _2777 = vec4(garnet_varying0 + (_42 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2764))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _2779 = _2777.w;
                vec3 _2781 = _2777.xyz / vec3(_2779);
                if (_2779 <= 0.0)
                {
                    _2512 = true;
                }
                else
                {
                    _2512 = any(greaterThan(abs(_2781.xy), vec2(0.99500000476837158203125)));
                }
                if (_2512)
                {
                    _2512 = true;
                }
                else
                {
                    _2512 = _2781.z < 0.0;
                }
                if (_2512)
                {
                    _2512 = true;
                }
                else
                {
                    _2512 = _2781.z > 1.0;
                }
                if (_2512)
                {
                    _2511 = 1.0;
                    break;
                }
                vec2 _3328 = (_2781.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3323 = vec2(_3328.x, 1.0 - _3328.y);
                }
                else
                {
                    _3323 = _3328;
                }
                uvec2 _3347 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _2809 = vec2(1.0) / vec2(float(_3347.x), float(_3347.y));
                _2513 = 0;
                _2515 = 0.0;
                _2514 = 0;
                for (;;)
                {
                    if (!(_2513 < 8))
                    {
                        break;
                    }
                    float _3357 = float(_2513);
                    float _3363 = (_3357 * 2.3999631404876708984375) + _2529;
                    vec4 _2825 = texture(garnet_sampler1, clamp(_3323 + (((vec2(cos(_3363), sin(_3363)) * sqrt((_3357 + 0.5) * 0.125)) * 6.5) * _2809), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)));
                    float _3370 = dot(_2825.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3370 < (_2781.z - _2773))
                    {
                        _2515 += _3370;
                        _2514++;
                    }
                    _2513++;
                    continue;
                }
                if (_2514 == 0)
                {
                    _2511 = 1.0;
                    break;
                }
                float _2848 = _2781.z;
                float _2857 = clamp(1.25 + (max(_2848 - (_2515 / float(_2514)), 0.0) * 140.0), 1.25, 8.5);
                _2513 = 0;
                _2516 = 0.0;
                for (;;)
                {
                    if (!(_2513 < 16))
                    {
                        break;
                    }
                    float _3373 = float(_2513);
                    float _3379 = (_3373 * 2.3999631404876708984375) + _2529;
                    if ((_2848 - _2773) > dot(texture(garnet_sampler1, clamp(_3323 + (((vec2(cos(_3379), sin(_3379)) * sqrt((_3373 + 0.5) * 0.0625)) * _2857) * _2809), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375))).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2515 = 1.0;
                    }
                    else
                    {
                        _2515 = 0.0;
                    }
                    _2513++;
                    _2516 += _2515;
                    continue;
                }
                _2511 = 1.0 - (draw.shadow.y * (_2516 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _43 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _43 = false;
            }
            if (_43)
            {
                vec2 shUV = curUV + (vec2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _3387 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _3387 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _3387, _2210, _2216).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
            }
            else
            {
                microShadow = 1.0;
            }
            if (isFoliageCard)
            {
                ndlSun = max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
            }
            else
            {
                ndlSun = max(dot(N, L), 0.0);
            }
            float _1867 = ndlSun;
            float _1869 = microShadow;
            microShadow = _2511;
            ndlSun = _1869;
            shadowed = true;
            mainSunMask_1 = clamp((_1867 * _2511) * _1869, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1886 = max(dot(N, L), 0.0);
        if (isFoliageCard)
        {
            wrap = max((dot(N, L) + 0.449999988079071044921875) * 0.689655125141143798828125, 0.0);
        }
        else
        {
            wrap = max((dot(N, L) + 0.100000001490116119384765625) * 0.90909087657928466796875, 0.0);
        }
        if (isFoliageCard)
        {
            nScale = wrap;
        }
        else
        {
            nScale = (_1886 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _299)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _1886));
        continue;
    }
    vec3 _3411 = garnet_varying0 - draw.environment.data[2].xyz;
    float _3415 = length(_3411);
    float _3423 = (draw.environment.data[1].w * _3415) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _3426 = _3411 / vec3(max(_3415, 9.9999999747524270787835121154785e-07));
    _3461 = false;
    vec3 _3462;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3461 = true;
            _3462 = draw.environment.data[1].xyz;
            break;
        }
        int _3463 = 0;
        vec3 _3464;
        for (;;)
        {
            bool _3481_ladder_break = false;
            do
            {
                if (!(_3463 < int(draw.environment.data[0].w)))
                {
                    _3481_ladder_break = true;
                    break;
                }
                int _3492 = 2 * _3463;
                int _3493 = 4 + _3492;
                if (draw.environment.data[_3493].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3464 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3464 = draw.environment.data[_3493].xyz;
                }
                float _3516 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3461 = true;
                _3462 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3492].xyz * draw.environment.data[3].y) * ((1.0 - _3516) / pow(max((1.0 + _3516) - ((2.0 * draw.environment.data[3].z) * dot(_3426, normalize(_3464))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3481_ladder_break = true;
                break;
            } while(false);
            if (_3481_ladder_break)
            {
                break;
            }
            _3463++;
            continue;
        }
        if (_3461)
        {
            break;
        }
        _3461 = true;
        _3462 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3452 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((draw.environment.data[0].xyz * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, draw.environment.data[0].xyz * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _3462, vec3(1.0 - exp((-_3423) * _3423))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_3452) * _3452))) * alpha, alpha);
}

