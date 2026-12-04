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
    float waterY;
    int wetLine;
    float specularStrength;
    float worldVariation;
} parameters;

uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec3 garnet_varying1;
in vec4 garnet_varying3;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
layout(location = 0) out vec4 entryPointParam_stylizedLitFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3649 = false;
    vec3 _2290 = vec3(garnet_varying2, 1.0);
    float _2294 = dot(draw.uvU.xyz, _2290);
    float _2298 = dot(draw.uvV.xyz, _2290);
    vec2 _2287;
    if (draw.options.y > 0.0)
    {
        _2287 = vec2(_2294, 1.0 - _2298);
    }
    else
    {
        _2287 = vec2(_2294, _2298);
    }
    vec3 _2312 = dFdx(garnet_varying0);
    vec3 _2318 = dFdy(garnet_varying0);
    vec2 _2321 = dFdx(_2287);
    vec2 _2327 = dFdy(_2287);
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
        geomN = normalize(cross(_2312, _2318));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    vec3 _302 = normalize(draw.environment.data[2].xyz - garnet_varying0);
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
        vec3 _339 = cross(_2318, geomN);
        vec3 _341 = cross(geomN, _2312);
        vec3 T_1 = (_339 * _2321.x) + (_341 * _2327.x);
        vec3 B_1 = (_339 * _2321.y) + (_341 * _2327.y);
        float _354 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_354 > 1.0000000133514319600180897396058e-10)
        {
            float _358 = inversesqrt(_354);
            vec3 T_2 = T_1 * _358;
            vec3 B_2 = B_1 * _358;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                vec2 deltaUV = ((vec2(dot(T_2, _302), dot(B_2, _302)) / vec2(max(abs(dot(geomN, _302)), 0.449999988079071044921875))) * pomDepth) * vec2(0.16666667163372039794921875);
                vec2 _2345;
                if (draw.mapFlags.y < 0.0)
                {
                    _2345 = vec2(_2287.x, 1.0 - _2287.y);
                }
                else
                {
                    _2345 = _2287;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _2345, _2321, _2327).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2287;
                vec2 _2357;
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
                        _2357 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2357 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _2357, _2321, _2327).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _2369;
                if (draw.mapFlags.y < 0.0)
                {
                    _2369 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2369 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _2369, _2321, _2327).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2287;
            }
            vec2 _2381;
            if (draw.mapFlags.y < 0.0)
            {
                _2381 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2381 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _2381, _2321, _2327);
            float curH = _sampled.w;
            vec2 _484 = ((_sampled.xy * 2.0) - vec2(1.0)) * (nScale * 1.5499999523162841796875);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _484.x) + (B_2 * _484.y)) + (geomN * max((_sampled.z * 2.0) - 1.0, 0.25)));
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2287;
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
        curUV = _2287;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2321, _2327);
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
        vec4 _554 = texel;
        vec3 _559 = _554.xyz / vec3(_554.w);
        vec4 _3754 = _554;
        _3754.x = _559.x;
        _3754.y = _559.y;
        _3754.z = _559.z;
        texel = _3754;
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
        vec2 _619 = (garnet_varying0.xz * 0.0900000035762786865234375) + vec2(garnet_varying0.y * 0.14000000059604644775390625, 3.099999904632568359375);
        vec2 _2395 = floor(_619);
        vec2 _2396 = fract(_619);
        vec2 _2401 = (_2396 * _2396) * (vec2(3.0) - (_2396 * 2.0));
        vec2 _2417 = fract(_2395 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2422 = _2417 + vec2(dot(_2417, _2417 + vec2(45.31999969482421875)));
        vec2 _2430 = fract((_2395 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2435 = _2430 + vec2(dot(_2430, _2430 + vec2(45.31999969482421875)));
        vec2 _2443 = fract((_2395 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2448 = _2443 + vec2(dot(_2443, _2443 + vec2(45.31999969482421875)));
        vec2 _2456 = fract((_2395 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2461 = _2456 + vec2(dot(_2456, _2456 + vec2(45.31999969482421875)));
        float _2409 = _2401.x;
        vec2 _675 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _2468 = floor(_675);
        vec2 _2469 = fract(_675);
        vec2 _2474 = (_2469 * _2469) * (vec2(3.0) - (_2469 * 2.0));
        vec2 _2490 = fract(_2468 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2495 = _2490 + vec2(dot(_2490, _2490 + vec2(45.31999969482421875)));
        vec2 _2503 = fract((_2468 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2508 = _2503 + vec2(dot(_2503, _2503 + vec2(45.31999969482421875)));
        vec2 _2516 = fract((_2468 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2521 = _2516 + vec2(dot(_2516, _2516 + vec2(45.31999969482421875)));
        vec2 _2529 = fract((_2468 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2534 = _2529 + vec2(dot(_2529, _2529 + vec2(45.31999969482421875)));
        float _2482 = _2474.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2422.x * _2422.y), fract(_2435.x * _2435.y), _2409), mix(fract(_2448.x * _2448.y), fract(_2461.x * _2461.y), _2409), _2401.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2495.x * _2495.y), fract(_2508.x * _2508.y), _2482), mix(fract(_2521.x * _2521.y), fract(_2534.x * _2534.y), _2482), _2474.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
    vec2 _3734 = garnet_varying2;
    vec2 _3735 = garnet_varying5;
    vec2 _3736 = garnet_varying6;
    vec2 _3737 = garnet_varying7;
    vec3 _2539;
    if (draw.lightmap.x != 0.0)
    {
        float _2586 = abs(draw.lightmap.x) - 1.0;
        vec2 _2588;
        do
        {
            if (_2586 > 2.5)
            {
                _2588 = _3737;
                break;
            }
            if (_2586 > 1.5)
            {
                _2588 = _3736;
                break;
            }
            if (_2586 > 0.5)
            {
                _2588 = _3735;
                break;
            }
            _2588 = _3734;
            break;
        } while(false);
        vec2 _2572 = (_2588 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
        vec2 _2611;
        if (draw.lightmap.x < 0.0)
        {
            _2611 = vec2(_2572.x, 1.0 - _2572.y);
        }
        else
        {
            _2611 = _2572;
        }
        _2539 = texture(garnet_sampler10, _2611).xyz * draw.lightmap.y;
    }
    else
    {
        _2539 = draw.environment.data[0].xyz;
    }
    int _2630 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _41;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    vec3 _45;
    bool _46;
    float wrap;
    vec3 _2631;
    float _2632;
    float _2699;
    bool _2700;
    int _2701;
    int _2702;
    float _2703;
    float _2704;
    mat4 _2705;
    bool _2706;
    bool _2707;
    bool _2708;
    float _2709;
    mat4 _2710;
    float _3106;
    bool _3107;
    float _3309;
    bool _3310;
    vec2 _3511;
    vec2 _3575;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2630)
        {
            break;
        }
        int _2635 = 2 * i;
        int _2636 = 4 + _2635;
        bool _2641 = draw.environment.data[_2636].w > 0.0;
        if (_2641)
        {
            _2631 = draw.environment.data[_2636].xyz - garnet_varying0;
        }
        else
        {
            _2631 = draw.environment.data[_2636].xyz;
        }
        float _2650 = max(length(_2631), 9.9999999747524270787835121154785e-07);
        vec3 L = _2631 / vec3(_2650);
        if (_2641)
        {
            _2632 = max(1.0 - (_2650 / draw.environment.data[_2636].w), 0.0);
        }
        else
        {
            _2632 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2632 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2635].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _2635].xyz * _2632) * _2632;
        if (!shadowed)
        {
            _41 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _41 = false;
        }
        if (_41)
        {
            if (isFoliageCard)
            {
                _45 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _45 = geomN;
            }
            do
            {
                float _2715 = clamp(dot(_45, L), 0.0, 1.0);
                float _2717 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _2700 = true;
                }
                else
                {
                    _2700 = draw.shadow.w == 5.0;
                }
                if (_2700)
                {
                    int _2735 = int(draw.cascadeShadow.data[13].x);
                    if (_2735 < 2)
                    {
                        _2699 = 1.0;
                        break;
                    }
                    mat4 _3096 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _3100 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _3104 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _2766 = 1.0 - _2715;
                    vec3 _2770 = garnet_varying0 + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _2766)));
                    _2701 = 0;
                    for (;;)
                    {
                        if (!(_2701 < 3))
                        {
                            _2702 = -1;
                            _2703 = 0.0;
                            break;
                        }
                        if (_2701 >= _2735)
                        {
                            _2702 = -1;
                            _2703 = 0.0;
                            break;
                        }
                        if (_2701 == 0)
                        {
                            _2705 = _3096;
                        }
                        else
                        {
                            if (_2701 == 1)
                            {
                                _2705 = _3100;
                            }
                            else
                            {
                                _2705 = _3104;
                            }
                        }
                        vec4 _2795 = vec4(_2770, 1.0) * _2705;
                        float _2797 = _2795.w;
                        vec3 _2799 = _2795.xyz / vec3(_2797);
                        if (_2797 > 0.0)
                        {
                            _2700 = abs(_2799.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2700 = false;
                        }
                        if (_2700)
                        {
                            _2706 = abs(_2799.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _2706 = false;
                        }
                        if (_2706)
                        {
                            _2707 = _2799.z >= 0.0;
                        }
                        else
                        {
                            _2707 = false;
                        }
                        if (_2707)
                        {
                            _2708 = _2799.z <= 1.0;
                        }
                        else
                        {
                            _2708 = false;
                        }
                        if (_2708)
                        {
                            _2702 = _2701;
                            _2703 = max(abs(_2799.x), abs(_2799.y));
                            break;
                        }
                        _2701++;
                        continue;
                    }
                    if (_2702 < 0)
                    {
                        _2699 = 1.0;
                        break;
                    }
                    float _2849 = draw.cascadeShadow.data[14].z / float(_2735);
                    float _2854 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _2766));
                    bool _2858 = _2702 == 0;
                    if (_2858)
                    {
                        _2704 = 1.0;
                    }
                    else
                    {
                        if (_2702 == 1)
                        {
                            _2704 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _2704 = 3.0;
                        }
                    }
                    float _2868 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _2766);
                    if (_2858)
                    {
                        _2705 = _3096;
                    }
                    else
                    {
                        if (_2702 == 1)
                        {
                            _2705 = _3100;
                        }
                        else
                        {
                            _2705 = _3104;
                        }
                    }
                    vec4 _2888 = vec4(draw.cascadeShadow.data[14].x + (float(_2702) * _2849), draw.cascadeShadow.data[14].y, _2849, draw.cascadeShadow.data[14].w);
                    float _2890 = _2854 * _2704;
                    do
                    {
                        vec4 _3118 = vec4(garnet_varying0 + (_45 * (_2868 * _2704)), 1.0) * _2705;
                        float _3120 = _3118.w;
                        vec3 _3122 = _3118.xyz / vec3(_3120);
                        if (_3120 <= 0.0)
                        {
                            _3107 = true;
                        }
                        else
                        {
                            _3107 = any(greaterThan(abs(_3122.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_3107)
                        {
                            _3107 = true;
                        }
                        else
                        {
                            _3107 = _3122.z < 0.0;
                        }
                        if (_3107)
                        {
                            _3107 = true;
                        }
                        else
                        {
                            _3107 = _3122.z > 1.0;
                        }
                        if (_3107)
                        {
                            _3106 = 1.0;
                            break;
                        }
                        uvec2 _3268 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3275 = vec2(float(_3268.x), float(_3268.y));
                        vec2 _3148 = _2888.zw * _3275;
                        vec2 _3153 = ((_3122.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3148;
                        int _3108 = 0;
                        float _3110 = 0.0;
                        int _3109 = 0;
                        for (;;)
                        {
                            if (!(_3108 < 8))
                            {
                                break;
                            }
                            float _3278 = float(_3108);
                            float _3284 = (_3278 * 2.3999631404876708984375) + _2717;
                            vec2 _3174 = _2888.xy + (clamp(_3153 + ((vec2(cos(_3284), sin(_3284)) * sqrt((_3278 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3148 - vec2(0.5)) / _3275);
                            float _3176 = _3174.y;
                            _3174.y = mix(_3176, 1.0 - _3176, draw.options.z);
                            float _3291 = dot(textureLod(garnet_sampler1, _3174, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3291 < (_3122.z - _2890))
                            {
                                _3110 += _3291;
                                _3109++;
                            }
                            _3108++;
                            continue;
                        }
                        if (_3109 == 0)
                        {
                            _3106 = 1.0;
                            break;
                        }
                        float _3208 = _3122.z;
                        float _3213 = clamp(1.14999997615814208984375 + (max(_3208 - (_3110 / float(_3109)), 0.0) * (130.0 / _2704)), 1.14999997615814208984375, 7.5);
                        _3108 = 0;
                        float _3112 = 0.0;
                        for (;;)
                        {
                            if (!(_3108 < 16))
                            {
                                break;
                            }
                            float _3294 = float(_3108);
                            float _3300 = (_3294 * 2.3999631404876708984375) + _2717;
                            vec2 _3231 = _2888.xy + (clamp(_3153 + ((vec2(cos(_3300), sin(_3300)) * sqrt((_3294 + 0.5) * 0.0625)) * _3213), vec2(0.5), _3148 - vec2(0.5)) / _3275);
                            float _3233 = _3231.y;
                            _3231.y = mix(_3233, 1.0 - _3233, draw.options.z);
                            if ((_3208 - _2890) > dot(textureLod(garnet_sampler1, _3231, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3110 = 1.0;
                            }
                            else
                            {
                                _3110 = 0.0;
                            }
                            _3108++;
                            _3112 += _3110;
                            continue;
                        }
                        _3106 = 1.0 - (draw.cascadeShadow.data[13].z * (_3112 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _2700 = (_2702 + 1) < _2735;
                    }
                    else
                    {
                        _2700 = false;
                    }
                    if (_2700)
                    {
                        float _2909 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _2703);
                        if (_2909 > 0.0)
                        {
                            int _2913 = _2702 + 1;
                            bool _2914 = _2913 == 1;
                            if (_2914)
                            {
                                _2709 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _2709 = 3.0;
                            }
                            if (_2914)
                            {
                                _2710 = _3100;
                            }
                            else
                            {
                                _2710 = _3104;
                            }
                            vec4 _2928 = vec4(draw.cascadeShadow.data[14].x + (float(_2913) * _2849), draw.cascadeShadow.data[14].y, _2849, draw.cascadeShadow.data[14].w);
                            float _2930 = _2854 * _2709;
                            do
                            {
                                vec4 _3321 = vec4(garnet_varying0 + (_45 * (_2868 * _2709)), 1.0) * _2710;
                                float _3323 = _3321.w;
                                vec3 _3325 = _3321.xyz / vec3(_3323);
                                if (_3323 <= 0.0)
                                {
                                    _3310 = true;
                                }
                                else
                                {
                                    _3310 = any(greaterThan(abs(_3325.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_3310)
                                {
                                    _3310 = true;
                                }
                                else
                                {
                                    _3310 = _3325.z < 0.0;
                                }
                                if (_3310)
                                {
                                    _3310 = true;
                                }
                                else
                                {
                                    _3310 = _3325.z > 1.0;
                                }
                                if (_3310)
                                {
                                    _3309 = 1.0;
                                    break;
                                }
                                uvec2 _3471 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _3478 = vec2(float(_3471.x), float(_3471.y));
                                vec2 _3351 = _2928.zw * _3478;
                                vec2 _3356 = ((_3325.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3351;
                                int _3311 = 0;
                                float _3313 = 0.0;
                                int _3312 = 0;
                                for (;;)
                                {
                                    if (!(_3311 < 8))
                                    {
                                        break;
                                    }
                                    float _3481 = float(_3311);
                                    float _3487 = (_3481 * 2.3999631404876708984375) + _2717;
                                    vec2 _3377 = _2928.xy + (clamp(_3356 + ((vec2(cos(_3487), sin(_3487)) * sqrt((_3481 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3351 - vec2(0.5)) / _3478);
                                    float _3379 = _3377.y;
                                    _3377.y = mix(_3379, 1.0 - _3379, draw.options.z);
                                    float _3494 = dot(textureLod(garnet_sampler1, _3377, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3494 < (_3325.z - _2930))
                                    {
                                        _3313 += _3494;
                                        _3312++;
                                    }
                                    _3311++;
                                    continue;
                                }
                                if (_3312 == 0)
                                {
                                    _3309 = 1.0;
                                    break;
                                }
                                float _3411 = _3325.z;
                                float _3416 = clamp(1.14999997615814208984375 + (max(_3411 - (_3313 / float(_3312)), 0.0) * (130.0 / _2709)), 1.14999997615814208984375, 7.5);
                                _3311 = 0;
                                float _3315 = 0.0;
                                for (;;)
                                {
                                    if (!(_3311 < 16))
                                    {
                                        break;
                                    }
                                    float _3497 = float(_3311);
                                    float _3503 = (_3497 * 2.3999631404876708984375) + _2717;
                                    vec2 _3434 = _2928.xy + (clamp(_3356 + ((vec2(cos(_3503), sin(_3503)) * sqrt((_3497 + 0.5) * 0.0625)) * _3416), vec2(0.5), _3351 - vec2(0.5)) / _3478);
                                    float _3436 = _3434.y;
                                    _3434.y = mix(_3436, 1.0 - _3436, draw.options.z);
                                    if ((_3411 - _2930) > dot(textureLod(garnet_sampler1, _3434, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3313 = 1.0;
                                    }
                                    else
                                    {
                                        _3313 = 0.0;
                                    }
                                    _3311++;
                                    _3315 += _3313;
                                    continue;
                                }
                                _3309 = 1.0 - (draw.cascadeShadow.data[13].z * (_3315 * 0.0625));
                                break;
                            } while(false);
                            _2699 = mix(_3106, _3309, _2909);
                            break;
                        }
                    }
                    _2699 = _3106;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _2700 = true;
                }
                else
                {
                    _2700 = draw.shadow.w == 3.0;
                }
                if (!_2700)
                {
                    _2699 = 1.0;
                    break;
                }
                float _2952 = 1.0 - _2715;
                float _2961 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _2952));
                vec4 _2965 = vec4(garnet_varying0 + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _2952))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _2967 = _2965.w;
                vec3 _2969 = _2965.xyz / vec3(_2967);
                if (_2967 <= 0.0)
                {
                    _2700 = true;
                }
                else
                {
                    _2700 = any(greaterThan(abs(_2969.xy), vec2(0.99500000476837158203125)));
                }
                if (_2700)
                {
                    _2700 = true;
                }
                else
                {
                    _2700 = _2969.z < 0.0;
                }
                if (_2700)
                {
                    _2700 = true;
                }
                else
                {
                    _2700 = _2969.z > 1.0;
                }
                if (_2700)
                {
                    _2699 = 1.0;
                    break;
                }
                vec2 _3516 = (_2969.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3511 = vec2(_3516.x, 1.0 - _3516.y);
                }
                else
                {
                    _3511 = _3516;
                }
                uvec2 _3535 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _2997 = vec2(1.0) / vec2(float(_3535.x), float(_3535.y));
                _2701 = 0;
                _2703 = 0.0;
                _2702 = 0;
                for (;;)
                {
                    if (!(_2701 < 8))
                    {
                        break;
                    }
                    float _3545 = float(_2701);
                    float _3551 = (_3545 * 2.3999631404876708984375) + _2717;
                    float _3558 = dot(textureLod(garnet_sampler1, clamp(_3511 + (((vec2(cos(_3551), sin(_3551)) * sqrt((_3545 + 0.5) * 0.125)) * 6.5) * _2997), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3558 < (_2969.z - _2961))
                    {
                        _2703 += _3558;
                        _2702++;
                    }
                    _2701++;
                    continue;
                }
                if (_2702 == 0)
                {
                    _2699 = 1.0;
                    break;
                }
                float _3036 = _2969.z;
                float _3045 = clamp(1.25 + (max(_3036 - (_2703 / float(_2702)), 0.0) * 140.0), 1.25, 8.5);
                _2701 = 0;
                _2704 = 0.0;
                for (;;)
                {
                    if (!(_2701 < 16))
                    {
                        break;
                    }
                    float _3561 = float(_2701);
                    float _3567 = (_3561 * 2.3999631404876708984375) + _2717;
                    if ((_3036 - _2961) > dot(textureLod(garnet_sampler1, clamp(_3511 + (((vec2(cos(_3567), sin(_3567)) * sqrt((_3561 + 0.5) * 0.0625)) * _3045) * _2997), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _2703 = 1.0;
                    }
                    else
                    {
                        _2703 = 0.0;
                    }
                    _2701++;
                    _2704 += _2703;
                    continue;
                }
                _2699 = 1.0 - (draw.shadow.y * (_2704 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _46 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _46 = false;
            }
            if (_46)
            {
                vec2 shUV = curUV + (vec2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _3575 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _3575 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _3575, _2321, _2327).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _1974 = ndlSun;
            float _1976 = microShadow;
            microShadow = _2699;
            ndlSun = _1976;
            shadowed = true;
            mainSunMask_1 = clamp((_1974 * _2699) * _1976, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1993 = max(dot(N, L), 0.0);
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
            nScale = (_1993 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _302)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _1993));
        continue;
    }
    vec3 _3599 = garnet_varying0 - draw.environment.data[2].xyz;
    float _3603 = length(_3599);
    float _3611 = (draw.environment.data[1].w * _3603) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _3614 = _3599 / vec3(max(_3603, 9.9999999747524270787835121154785e-07));
    _3649 = false;
    vec3 _3650;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3649 = true;
            _3650 = draw.environment.data[1].xyz;
            break;
        }
        int _3651 = 0;
        vec3 _3652;
        for (;;)
        {
            bool _3669_ladder_break = false;
            do
            {
                if (!(_3651 < int(draw.environment.data[0].w)))
                {
                    _3669_ladder_break = true;
                    break;
                }
                int _3680 = 2 * _3651;
                int _3681 = 4 + _3680;
                if (draw.environment.data[_3681].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3652 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3652 = draw.environment.data[_3681].xyz;
                }
                float _3704 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3649 = true;
                _3650 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3680].xyz * draw.environment.data[3].y) * ((1.0 - _3704) / pow(max((1.0 + _3704) - ((2.0 * draw.environment.data[3].z) * dot(_3614, normalize(_3652))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3669_ladder_break = true;
                break;
            } while(false);
            if (_3669_ladder_break)
            {
                break;
            }
            _3651++;
            continue;
        }
        if (_3649)
        {
            break;
        }
        _3649 = true;
        _3650 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3640 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2539 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2539 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _3650, vec3(1.0 - exp((-_3611) * _3611))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_3640) * _3640))) * alpha, alpha);
}

