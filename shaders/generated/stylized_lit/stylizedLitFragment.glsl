#version 330
#if defined(GL_EXT_control_flow_attributes)
#extension GL_EXT_control_flow_attributes : require
#define SPIRV_CROSS_FLATTEN [[flatten]]
#define SPIRV_CROSS_BRANCH [[dont_flatten]]
#define SPIRV_CROSS_UNROLL [[unroll]]
#define SPIRV_CROSS_LOOP [[dont_unroll]]
#else
#define SPIRV_CROSS_FLATTEN
#define SPIRV_CROSS_BRANCH
#define SPIRV_CROSS_UNROLL
#define SPIRV_CROSS_LOOP
#endif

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
    float waterY;
    int wetLine;
    float specularStrength;
    float worldVariation;
} parameters;

uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
uniform sampler2D garnet_sampler7;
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
    bool _5595 = false;
    vec3 _2960 = vec3(garnet_varying2, 1.0);
    float _2964 = dot(draw.uvU.xyz, _2960);
    float _2968 = dot(draw.uvV.xyz, _2960);
    vec2 _2957;
    if (draw.options.y > 0.0)
    {
        _2957 = vec2(_2964, 1.0 - _2968);
    }
    else
    {
        _2957 = vec2(_2964, _2968);
    }
    vec3 _2982 = dFdx(garnet_varying0);
    vec3 _2988 = dFdy(garnet_varying0);
    vec2 _2991 = dFdx(_2957);
    vec2 _2997 = dFdy(_2957);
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
        geomN = normalize(cross(_2982, _2988));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    vec3 _325 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    bool hasNormal_1 = abs(draw.mapFlags.y) > 0.5;
    bool hasOcclusion = abs(draw.mapFlags.z) > 0.5;
    float nScale;
    if (draw.physical.x > 0.5)
    {
        nScale = draw.physical.w;
    }
    else
    {
        nScale = 1.0;
    }
    bool hasNormal;
    if (!hasOcclusion)
    {
        hasNormal = draw.physical.x > 0.5;
    }
    else
    {
        hasNormal = false;
    }
    float pomScale;
    if (hasNormal)
    {
        pomScale = clamp(draw.emission.w, 0.0, 2.0);
    }
    else
    {
        if (hasOcclusion)
        {
            pomScale = 0.0;
        }
        else
        {
            pomScale = 0.699999988079071044921875;
        }
    }
    vec3 N;
    vec3 T;
    vec3 B;
    float mapDepth;
    float curLayer;
    int i;
    vec2 curUV;
    if (hasNormal_1)
    {
        vec3 _378 = cross(_2988, geomN);
        vec3 _380 = cross(geomN, _2982);
        vec3 T_1 = (_378 * _2991.x) + (_380 * _2997.x);
        vec3 B_1 = (_378 * _2991.y) + (_380 * _2997.y);
        float _393 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_393 > 1.0000000133514319600180897396058e-10)
        {
            float _397 = inversesqrt(_393);
            vec3 T_2 = T_1 * _397;
            vec3 B_2 = B_1 * _397;
            float pomDepth = pomScale * 0.01400000043213367462158203125;
            if (pomDepth > 0.0005000000237487256526947021484375)
            {
                vec2 deltaUV = ((vec2(dot(T_2, _325), dot(B_2, _325)) / vec2(max(abs(dot(geomN, _325)), 0.449999988079071044921875))) * pomDepth) * vec2(0.16666667163372039794921875);
                vec2 _3015;
                if (draw.mapFlags.y < 0.0)
                {
                    _3015 = vec2(_2957.x, 1.0 - _2957.y);
                }
                else
                {
                    _3015 = _2957;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _3015, _2991, _2997).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2957;
                vec2 _3027;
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
                        _3027 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _3027 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _3027, _2991, _2997).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _3039;
                if (draw.mapFlags.y < 0.0)
                {
                    _3039 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _3039 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _3039, _2991, _2997).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2957;
            }
            vec2 _3051;
            if (draw.mapFlags.y < 0.0)
            {
                _3051 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _3051 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _3051, _2991, _2997);
            float curH = _sampled.w;
            vec2 _523 = ((_sampled.xy * 2.0) - vec2(1.0)) * (nScale * 1.5499999523162841796875);
            mapDepth = mix(0.839999973773956298828125, 1.03999996185302734375, curH);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _523.x) + (B_2 * _523.y)) + (geomN * max((_sampled.z * 2.0) - 1.0, 0.25)));
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2957;
            mapDepth = 1.0;
            hasNormal = false;
            N = geomN;
            curLayer = 0.5;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2957;
        mapDepth = 1.0;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2991, _2997);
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
        vec4 _592 = texel;
        vec3 _597 = _592.xyz / vec3(_592.w);
        vec4 _5706 = _592;
        _5706.x = _597.x;
        _5706.y = _597.y;
        _5706.z = _597.z;
        texel = _5706;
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
        vec2 _657 = (garnet_varying0.xz * 0.0900000035762786865234375) + vec2(garnet_varying0.y * 0.14000000059604644775390625, 3.099999904632568359375);
        vec2 _3065 = floor(_657);
        vec2 _3066 = fract(_657);
        vec2 _3071 = (_3066 * _3066) * (vec2(3.0) - (_3066 * 2.0));
        vec2 _3087 = fract(_3065 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3092 = _3087 + vec2(dot(_3087, _3087 + vec2(45.31999969482421875)));
        vec2 _3100 = fract((_3065 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3105 = _3100 + vec2(dot(_3100, _3100 + vec2(45.31999969482421875)));
        vec2 _3113 = fract((_3065 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3118 = _3113 + vec2(dot(_3113, _3113 + vec2(45.31999969482421875)));
        vec2 _3126 = fract((_3065 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3131 = _3126 + vec2(dot(_3126, _3126 + vec2(45.31999969482421875)));
        float _3079 = _3071.x;
        vec2 _713 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _3138 = floor(_713);
        vec2 _3139 = fract(_713);
        vec2 _3144 = (_3139 * _3139) * (vec2(3.0) - (_3139 * 2.0));
        vec2 _3160 = fract(_3138 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3165 = _3160 + vec2(dot(_3160, _3160 + vec2(45.31999969482421875)));
        vec2 _3173 = fract((_3138 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3178 = _3173 + vec2(dot(_3173, _3173 + vec2(45.31999969482421875)));
        vec2 _3186 = fract((_3138 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3191 = _3186 + vec2(dot(_3186, _3186 + vec2(45.31999969482421875)));
        vec2 _3199 = fract((_3138 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3204 = _3199 + vec2(dot(_3199, _3199 + vec2(45.31999969482421875)));
        float _3152 = _3144.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_3092.x * _3092.y), fract(_3105.x * _3105.y), _3079), mix(fract(_3118.x * _3118.y), fract(_3131.x * _3131.y), _3079), _3071.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_3165.x * _3165.y), fract(_3178.x * _3178.y), _3152), mix(fract(_3191.x * _3191.y), fract(_3204.x * _3204.y), _3152), _3144.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float metallic;
    if (draw.physical.x > 0.5)
    {
        metallic = draw.physical.y;
    }
    else
    {
        metallic = 0.0;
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
    if (abs(draw.mapFlags.x) > 0.5)
    {
        vec2 _3209;
        if (draw.mapFlags.x < 0.0)
        {
            _3209 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3209 = curUV;
        }
        vec4 _sampled_1 = textureGrad(garnet_sampler3, _3209, _2991, _2997);
        rough = clamp(rough * _sampled_1.y, 0.07999999821186065673828125, 1.0);
        metallic = clamp(metallic * _sampled_1.z, 0.0, 1.0);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        vec2 _3221;
        if (draw.mapFlags.z < 0.0)
        {
            _3221 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3221 = curUV;
        }
        ambientOcclusion = mapDepth * mix(1.0, textureGrad(garnet_sampler5, _3221, _2991, _2997).x, clamp(draw.emission.w, 0.0, 1.0));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    vec3 mappedEmission;
    if (abs(draw.mapFlags.w) > 0.5)
    {
        vec2 _3233;
        if (draw.mapFlags.w < 0.0)
        {
            _3233 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3233 = curUV;
        }
        mappedEmission = draw.emission.xyz * textureGrad(garnet_sampler6, _3233, _2991, _2997).xyz;
    }
    else
    {
        mappedEmission = draw.emission.xyz;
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
    vec3 _5679 = garnet_varying0;
    vec3 _5680 = garnet_varying1;
    vec2 _5681 = garnet_varying2;
    vec2 _5683 = garnet_varying5;
    vec2 _5684 = garnet_varying6;
    vec2 _5685 = garnet_varying7;
    vec3 _3246;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3333 = abs(draw.lightmap.x) - 1.0;
            vec2 _3335;
            do
            {
                if (_3333 > 2.5)
                {
                    _3335 = _5685;
                    break;
                }
                if (_3333 > 1.5)
                {
                    _3335 = _5684;
                    break;
                }
                if (_3333 > 0.5)
                {
                    _3335 = _5683;
                    break;
                }
                _3335 = _5681;
                break;
            } while(false);
            vec2 _3319 = (_3335 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _3358;
            if (draw.lightmap.x < 0.0)
            {
                _3358 = vec2(_3319.x, 1.0 - _3319.y);
            }
            else
            {
                _3358 = _3319;
            }
            _3246 = texture(garnet_sampler10, _3358).xyz * draw.lightmap.y;
            break;
        }
        vec3 _3247;
        if (dot(_5680, _5680) > 0.0)
        {
            _3247 = normalize(_5680);
        }
        else
        {
            _3247 = vec3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3394 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3398 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3407 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3409 = _3394 - 1;
            int _3411 = _3398 - 1;
            vec3 _3414 = clamp((_5679 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_3407), float(_3409), float(_3411));
            int _3418 = clamp(int(floor(_3414.x)), 0, _3407);
            int _3422 = clamp(int(floor(_3414.y)), 0, _3409);
            int _3426 = clamp(int(floor(_3414.z)), 0, _3411);
            int _3428 = min((_3418 + 1), _3407);
            int _3430 = min((_3422 + 1), _3409);
            int _3432 = min((_3426 + 1), _3411);
            vec3 _3437 = _3414 - vec3(float(_3418), float(_3422), float(_3426));
            int _3463 = (_3426 * _3394) + _3422;
            int _3459;
            if (draw.probeGrid.z > 0.5)
            {
                _3459 = ((_3394 * _3398) - 1) - _3463;
            }
            else
            {
                _3459 = _3463;
            }
            int _3471 = _3418 * 7;
            vec4 _3476 = texelFetch(garnet_sampler11, ivec2(_3471, _3459), 0);
            vec4 _3483 = texelFetch(garnet_sampler11, ivec2(_3471 + 1, _3459), 0);
            vec4 _3490 = texelFetch(garnet_sampler11, ivec2(_3471 + 2, _3459), 0);
            vec4 _3497 = texelFetch(garnet_sampler11, ivec2(_3471 + 3, _3459), 0);
            vec4 _3504 = texelFetch(garnet_sampler11, ivec2(_3471 + 4, _3459), 0);
            vec4 _3511 = texelFetch(garnet_sampler11, ivec2(_3471 + 5, _3459), 0);
            float _3547 = 1.09254801273345947265625 * _3247.x;
            vec3 _3577 = max(((((((((_3476.xyz * 0.2820949852466583251953125) + (vec3(_3476.w, _3483.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_3483.zw, _3490.x) * (0.48860299587249755859375 * _3247.z))) + (_3490.yzw * (0.48860299587249755859375 * _3247.x))) + (_3497.xyz * (_3547 * _3247.y))) + (vec3(_3497.w, _3504.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_3504.zw, _3511.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_3511.yzw * (_3547 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_3471 + 6, _3459), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _3582 = (_3426 * _3394) + _3422;
            int _3578;
            if (draw.probeGrid.z > 0.5)
            {
                _3578 = ((_3394 * _3398) - 1) - _3582;
            }
            else
            {
                _3578 = _3582;
            }
            int _3590 = _3428 * 7;
            vec4 _3595 = texelFetch(garnet_sampler11, ivec2(_3590, _3578), 0);
            vec4 _3602 = texelFetch(garnet_sampler11, ivec2(_3590 + 1, _3578), 0);
            vec4 _3609 = texelFetch(garnet_sampler11, ivec2(_3590 + 2, _3578), 0);
            vec4 _3616 = texelFetch(garnet_sampler11, ivec2(_3590 + 3, _3578), 0);
            vec4 _3623 = texelFetch(garnet_sampler11, ivec2(_3590 + 4, _3578), 0);
            vec4 _3630 = texelFetch(garnet_sampler11, ivec2(_3590 + 5, _3578), 0);
            float _3666 = 1.09254801273345947265625 * _3247.x;
            vec3 _3696 = max(((((((((_3595.xyz * 0.2820949852466583251953125) + (vec3(_3595.w, _3602.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_3602.zw, _3609.x) * (0.48860299587249755859375 * _3247.z))) + (_3609.yzw * (0.48860299587249755859375 * _3247.x))) + (_3616.xyz * (_3666 * _3247.y))) + (vec3(_3616.w, _3623.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_3623.zw, _3630.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_3630.yzw * (_3666 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_3590 + 6, _3578), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _3701 = (_3426 * _3394) + _3430;
            int _3697;
            if (draw.probeGrid.z > 0.5)
            {
                _3697 = ((_3394 * _3398) - 1) - _3701;
            }
            else
            {
                _3697 = _3701;
            }
            int _3709 = _3418 * 7;
            vec4 _3714 = texelFetch(garnet_sampler11, ivec2(_3709, _3697), 0);
            vec4 _3721 = texelFetch(garnet_sampler11, ivec2(_3709 + 1, _3697), 0);
            vec4 _3728 = texelFetch(garnet_sampler11, ivec2(_3709 + 2, _3697), 0);
            vec4 _3735 = texelFetch(garnet_sampler11, ivec2(_3709 + 3, _3697), 0);
            vec4 _3742 = texelFetch(garnet_sampler11, ivec2(_3709 + 4, _3697), 0);
            vec4 _3749 = texelFetch(garnet_sampler11, ivec2(_3709 + 5, _3697), 0);
            float _3785 = 1.09254801273345947265625 * _3247.x;
            vec3 _3815 = max(((((((((_3714.xyz * 0.2820949852466583251953125) + (vec3(_3714.w, _3721.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_3721.zw, _3728.x) * (0.48860299587249755859375 * _3247.z))) + (_3728.yzw * (0.48860299587249755859375 * _3247.x))) + (_3735.xyz * (_3785 * _3247.y))) + (vec3(_3735.w, _3742.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_3742.zw, _3749.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_3749.yzw * (_3785 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_3709 + 6, _3697), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _3820 = (_3426 * _3394) + _3430;
            int _3816;
            if (draw.probeGrid.z > 0.5)
            {
                _3816 = ((_3394 * _3398) - 1) - _3820;
            }
            else
            {
                _3816 = _3820;
            }
            int _3828 = _3428 * 7;
            vec4 _3833 = texelFetch(garnet_sampler11, ivec2(_3828, _3816), 0);
            vec4 _3840 = texelFetch(garnet_sampler11, ivec2(_3828 + 1, _3816), 0);
            vec4 _3847 = texelFetch(garnet_sampler11, ivec2(_3828 + 2, _3816), 0);
            vec4 _3854 = texelFetch(garnet_sampler11, ivec2(_3828 + 3, _3816), 0);
            vec4 _3861 = texelFetch(garnet_sampler11, ivec2(_3828 + 4, _3816), 0);
            vec4 _3868 = texelFetch(garnet_sampler11, ivec2(_3828 + 5, _3816), 0);
            float _3904 = 1.09254801273345947265625 * _3247.x;
            vec3 _3934 = max(((((((((_3833.xyz * 0.2820949852466583251953125) + (vec3(_3833.w, _3840.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_3840.zw, _3847.x) * (0.48860299587249755859375 * _3247.z))) + (_3847.yzw * (0.48860299587249755859375 * _3247.x))) + (_3854.xyz * (_3904 * _3247.y))) + (vec3(_3854.w, _3861.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_3861.zw, _3868.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_3868.yzw * (_3904 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_3828 + 6, _3816), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _3939 = (_3432 * _3394) + _3422;
            int _3935;
            if (draw.probeGrid.z > 0.5)
            {
                _3935 = ((_3394 * _3398) - 1) - _3939;
            }
            else
            {
                _3935 = _3939;
            }
            int _3947 = _3418 * 7;
            vec4 _3952 = texelFetch(garnet_sampler11, ivec2(_3947, _3935), 0);
            vec4 _3959 = texelFetch(garnet_sampler11, ivec2(_3947 + 1, _3935), 0);
            vec4 _3966 = texelFetch(garnet_sampler11, ivec2(_3947 + 2, _3935), 0);
            vec4 _3973 = texelFetch(garnet_sampler11, ivec2(_3947 + 3, _3935), 0);
            vec4 _3980 = texelFetch(garnet_sampler11, ivec2(_3947 + 4, _3935), 0);
            vec4 _3987 = texelFetch(garnet_sampler11, ivec2(_3947 + 5, _3935), 0);
            float _4023 = 1.09254801273345947265625 * _3247.x;
            vec3 _4053 = max(((((((((_3952.xyz * 0.2820949852466583251953125) + (vec3(_3952.w, _3959.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_3959.zw, _3966.x) * (0.48860299587249755859375 * _3247.z))) + (_3966.yzw * (0.48860299587249755859375 * _3247.x))) + (_3973.xyz * (_4023 * _3247.y))) + (vec3(_3973.w, _3980.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_3980.zw, _3987.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_3987.yzw * (_4023 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_3947 + 6, _3935), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _4058 = (_3432 * _3394) + _3422;
            int _4054;
            if (draw.probeGrid.z > 0.5)
            {
                _4054 = ((_3394 * _3398) - 1) - _4058;
            }
            else
            {
                _4054 = _4058;
            }
            int _4066 = _3428 * 7;
            vec4 _4071 = texelFetch(garnet_sampler11, ivec2(_4066, _4054), 0);
            vec4 _4078 = texelFetch(garnet_sampler11, ivec2(_4066 + 1, _4054), 0);
            vec4 _4085 = texelFetch(garnet_sampler11, ivec2(_4066 + 2, _4054), 0);
            vec4 _4092 = texelFetch(garnet_sampler11, ivec2(_4066 + 3, _4054), 0);
            vec4 _4099 = texelFetch(garnet_sampler11, ivec2(_4066 + 4, _4054), 0);
            vec4 _4106 = texelFetch(garnet_sampler11, ivec2(_4066 + 5, _4054), 0);
            float _4142 = 1.09254801273345947265625 * _3247.x;
            vec3 _4172 = max(((((((((_4071.xyz * 0.2820949852466583251953125) + (vec3(_4071.w, _4078.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_4078.zw, _4085.x) * (0.48860299587249755859375 * _3247.z))) + (_4085.yzw * (0.48860299587249755859375 * _3247.x))) + (_4092.xyz * (_4142 * _3247.y))) + (vec3(_4092.w, _4099.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_4099.zw, _4106.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_4106.yzw * (_4142 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_4066 + 6, _4054), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _4177 = (_3432 * _3394) + _3430;
            int _4173;
            if (draw.probeGrid.z > 0.5)
            {
                _4173 = ((_3394 * _3398) - 1) - _4177;
            }
            else
            {
                _4173 = _4177;
            }
            int _4185 = _3418 * 7;
            vec4 _4190 = texelFetch(garnet_sampler11, ivec2(_4185, _4173), 0);
            vec4 _4197 = texelFetch(garnet_sampler11, ivec2(_4185 + 1, _4173), 0);
            vec4 _4204 = texelFetch(garnet_sampler11, ivec2(_4185 + 2, _4173), 0);
            vec4 _4211 = texelFetch(garnet_sampler11, ivec2(_4185 + 3, _4173), 0);
            vec4 _4218 = texelFetch(garnet_sampler11, ivec2(_4185 + 4, _4173), 0);
            vec4 _4225 = texelFetch(garnet_sampler11, ivec2(_4185 + 5, _4173), 0);
            float _4261 = 1.09254801273345947265625 * _3247.x;
            vec3 _4291 = max(((((((((_4190.xyz * 0.2820949852466583251953125) + (vec3(_4190.w, _4197.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_4197.zw, _4204.x) * (0.48860299587249755859375 * _3247.z))) + (_4204.yzw * (0.48860299587249755859375 * _3247.x))) + (_4211.xyz * (_4261 * _3247.y))) + (vec3(_4211.w, _4218.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_4218.zw, _4225.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_4225.yzw * (_4261 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_4185 + 6, _4173), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            int _4296 = (_3432 * _3394) + _3430;
            int _4292;
            if (draw.probeGrid.z > 0.5)
            {
                _4292 = ((_3394 * _3398) - 1) - _4296;
            }
            else
            {
                _4292 = _4296;
            }
            int _4304 = _3428 * 7;
            vec4 _4309 = texelFetch(garnet_sampler11, ivec2(_4304, _4292), 0);
            vec4 _4316 = texelFetch(garnet_sampler11, ivec2(_4304 + 1, _4292), 0);
            vec4 _4323 = texelFetch(garnet_sampler11, ivec2(_4304 + 2, _4292), 0);
            vec4 _4330 = texelFetch(garnet_sampler11, ivec2(_4304 + 3, _4292), 0);
            vec4 _4337 = texelFetch(garnet_sampler11, ivec2(_4304 + 4, _4292), 0);
            vec4 _4344 = texelFetch(garnet_sampler11, ivec2(_4304 + 5, _4292), 0);
            float _4380 = 1.09254801273345947265625 * _3247.x;
            vec3 _4410 = max(((((((((_4309.xyz * 0.2820949852466583251953125) + (vec3(_4309.w, _4316.xy) * (0.48860299587249755859375 * _3247.y))) + (vec3(_4316.zw, _4323.x) * (0.48860299587249755859375 * _3247.z))) + (_4323.yzw * (0.48860299587249755859375 * _3247.x))) + (_4330.xyz * (_4380 * _3247.y))) + (vec3(_4330.w, _4337.xy) * ((1.09254801273345947265625 * _3247.y) * _3247.z))) + (vec3(_4337.zw, _4344.x) * (0.3153919875621795654296875 * (((3.0 * _3247.z) * _3247.z) - 1.0)))) + (_4344.yzw * (_4380 * _3247.z))) + (texelFetch(garnet_sampler11, ivec2(_4304 + 6, _4292), 0).xyz * (0.546274006366729736328125 * ((_3247.x * _3247.x) - (_3247.y * _3247.y)))), vec3(0.0));
            vec3 _3447 = vec3(_3437.x);
            vec3 _3453 = vec3(_3437.y);
            _3246 = mix(mix(mix(_3577, _3696, _3447), mix(_3815, _3934, _3447), _3453), mix(mix(_4053, _4172, _3447), mix(_4291, _4410, _3447), _3453), vec3(_3437.z));
            break;
        }
        vec3 _4414 = _3247 * _3247;
        vec3 _4411;
        if (_3247.x >= 0.0)
        {
            _4411 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4411 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4421 = _4411;
        if (_3247.y >= 0.0)
        {
            _4411 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4411 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4429 = _4411;
        if (_3247.z >= 0.0)
        {
            _4411 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4411 = draw.diffuseProbe.data[5].xyz;
        }
        _3246 = draw.environment.data[0].xyz + (((_4421 * _4414.x) + (_4429 * _4414.y)) + (_4411 * _4414.z));
        break;
    } while(false);
    vec3 _1352 = mix(vec3(1.0), albedo, vec3(metallic));
    vec3 specTotal;
    if (draw.environment.data[21].z > 0.0)
    {
        vec3 _4441;
        if (dot(_325, _325) > 0.0)
        {
            _4441 = normalize(reflect(-_325, N));
        }
        else
        {
            _4441 = N;
        }
        vec3 _4442;
        if (abs(_4441.y) < 0.89999997615814208984375)
        {
            _4442 = vec3(0.0, 1.0, 0.0);
        }
        else
        {
            _4442 = vec3(1.0, 0.0, 0.0);
        }
        vec3 _4467 = normalize(cross(_4442, _4441));
        vec3 _4469 = cross(_4441, _4467);
        float _4470 = rough * rough;
        float _4471 = _4470 * 5.0;
        float _4551 = acos(clamp(_4441.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        int _4444 = 0;
        vec3 _4443 = vec3(0.0);
        vec3 _4445;
        float _4446;
        SPIRV_CROSS_LOOP
        for (;;)
        {
            if (!(_4444 < 4))
            {
                break;
            }
            if (_4444 < 2)
            {
                _4445 = _4467;
            }
            else
            {
                _4445 = _4469;
            }
            if ((_4444 & 1) == 0)
            {
                _4446 = _4470;
            }
            else
            {
                _4446 = -_4470;
            }
            vec3 _4503 = normalize(_4441 + (_4445 * _4446));
            float _4565 = acos(clamp(_4503.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            _4444++;
            _4443 += textureLod(garnet_sampler7, vec2(fract(atan(_4503.z, _4503.x) * 0.15915493667125701904296875), mix(_4565, 1.0 - _4565, draw.environment.data[21].w)), _4471).xyz;
            continue;
        }
        vec3 _4520 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
        specTotal = (((mix(textureLod(garnet_sampler7, vec2(fract(atan(_4441.z, _4441.x) * 0.15915493667125701904296875), mix(_4551, 1.0 - _4551, draw.environment.data[21].w)), _4471).xyz, _4443 * 0.25, vec3(_4470 * 0.800000011920928955078125)) * (_4520 + ((max(vec3(1.0 - rough), _4520) - _4520) * pow(1.0 - clamp(dot(N, _325), 0.0, 1.0), 5.0)))) * (vec3(1.0) + (_4520 * ((_4470 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = vec3(0.0);
    }
    int _4576 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    i = 0;
    vec3 direct = vec3(0.0);
    bool _44;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    vec3 _48;
    bool _49;
    float wrap;
    vec3 _4577;
    float _4578;
    float _4645;
    bool _4646;
    int _4647;
    int _4648;
    float _4649;
    float _4650;
    mat4 _4651;
    bool _4652;
    bool _4653;
    bool _4654;
    float _4655;
    mat4 _4656;
    float _5052;
    bool _5053;
    float _5255;
    bool _5256;
    vec2 _5457;
    vec2 _5521;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4576)
        {
            break;
        }
        int _4581 = 2 * i;
        int _4582 = 4 + _4581;
        bool _4587 = draw.environment.data[_4582].w > 0.0;
        if (_4587)
        {
            _4577 = draw.environment.data[_4582].xyz - garnet_varying0;
        }
        else
        {
            _4577 = draw.environment.data[_4582].xyz;
        }
        float _4596 = max(length(_4577), 9.9999999747524270787835121154785e-07);
        vec3 L = _4577 / vec3(_4596);
        if (_4587)
        {
            _4578 = max(1.0 - (_4596 / draw.environment.data[_4582].w), 0.0);
        }
        else
        {
            _4578 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4578 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4581].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _4581].xyz * _4578) * _4578;
        if (!shadowed)
        {
            _44 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _44 = false;
        }
        if (_44)
        {
            if (isFoliageCard)
            {
                _48 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _48 = geomN;
            }
            do
            {
                float _4661 = clamp(dot(_48, L), 0.0, 1.0);
                float _4663 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4646 = true;
                }
                else
                {
                    _4646 = draw.shadow.w == 5.0;
                }
                if (_4646)
                {
                    int _4681 = int(draw.cascadeShadow.data[13].x);
                    if (_4681 < 2)
                    {
                        _4645 = 1.0;
                        break;
                    }
                    mat4 _5042 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _5046 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _5050 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4712 = 1.0 - _4661;
                    vec3 _4716 = garnet_varying0 + (_48 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4712)));
                    _4647 = 0;
                    for (;;)
                    {
                        if (!(_4647 < 3))
                        {
                            _4648 = -1;
                            _4649 = 0.0;
                            break;
                        }
                        if (_4647 >= _4681)
                        {
                            _4648 = -1;
                            _4649 = 0.0;
                            break;
                        }
                        if (_4647 == 0)
                        {
                            _4651 = _5042;
                        }
                        else
                        {
                            if (_4647 == 1)
                            {
                                _4651 = _5046;
                            }
                            else
                            {
                                _4651 = _5050;
                            }
                        }
                        vec4 _4741 = vec4(_4716, 1.0) * _4651;
                        float _4743 = _4741.w;
                        vec3 _4745 = _4741.xyz / vec3(_4743);
                        if (_4743 > 0.0)
                        {
                            _4646 = abs(_4745.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4646 = false;
                        }
                        if (_4646)
                        {
                            _4652 = abs(_4745.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4652 = false;
                        }
                        if (_4652)
                        {
                            _4653 = _4745.z >= 0.0;
                        }
                        else
                        {
                            _4653 = false;
                        }
                        if (_4653)
                        {
                            _4654 = _4745.z <= 1.0;
                        }
                        else
                        {
                            _4654 = false;
                        }
                        if (_4654)
                        {
                            _4648 = _4647;
                            _4649 = max(abs(_4745.x), abs(_4745.y));
                            break;
                        }
                        _4647++;
                        continue;
                    }
                    if (_4648 < 0)
                    {
                        _4645 = 1.0;
                        break;
                    }
                    float _4795 = draw.cascadeShadow.data[14].z / float(_4681);
                    float _4800 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4712));
                    bool _4804 = _4648 == 0;
                    if (_4804)
                    {
                        _4650 = 1.0;
                    }
                    else
                    {
                        if (_4648 == 1)
                        {
                            _4650 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4650 = 3.0;
                        }
                    }
                    float _4814 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4712);
                    if (_4804)
                    {
                        _4651 = _5042;
                    }
                    else
                    {
                        if (_4648 == 1)
                        {
                            _4651 = _5046;
                        }
                        else
                        {
                            _4651 = _5050;
                        }
                    }
                    vec4 _4834 = vec4(draw.cascadeShadow.data[14].x + (float(_4648) * _4795), draw.cascadeShadow.data[14].y, _4795, draw.cascadeShadow.data[14].w);
                    float _4836 = _4800 * _4650;
                    do
                    {
                        vec4 _5064 = vec4(garnet_varying0 + (_48 * (_4814 * _4650)), 1.0) * _4651;
                        float _5066 = _5064.w;
                        vec3 _5068 = _5064.xyz / vec3(_5066);
                        if (_5066 <= 0.0)
                        {
                            _5053 = true;
                        }
                        else
                        {
                            _5053 = any(greaterThan(abs(_5068.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_5053)
                        {
                            _5053 = true;
                        }
                        else
                        {
                            _5053 = _5068.z < 0.0;
                        }
                        if (_5053)
                        {
                            _5053 = true;
                        }
                        else
                        {
                            _5053 = _5068.z > 1.0;
                        }
                        if (_5053)
                        {
                            _5052 = 1.0;
                            break;
                        }
                        uvec2 _5214 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _5221 = vec2(float(_5214.x), float(_5214.y));
                        vec2 _5094 = _4834.zw * _5221;
                        vec2 _5099 = ((_5068.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5094;
                        int _5054 = 0;
                        float _5056 = 0.0;
                        int _5055 = 0;
                        for (;;)
                        {
                            if (!(_5054 < 8))
                            {
                                break;
                            }
                            float _5224 = float(_5054);
                            float _5230 = (_5224 * 2.3999631404876708984375) + _4663;
                            vec2 _5120 = _4834.xy + (clamp(_5099 + ((vec2(cos(_5230), sin(_5230)) * sqrt((_5224 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5094 - vec2(0.5)) / _5221);
                            float _5122 = _5120.y;
                            _5120.y = mix(_5122, 1.0 - _5122, draw.options.z);
                            float _5237 = dot(textureLod(garnet_sampler1, _5120, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_5237 < (_5068.z - _4836))
                            {
                                _5056 += _5237;
                                _5055++;
                            }
                            _5054++;
                            continue;
                        }
                        if (_5055 == 0)
                        {
                            _5052 = 1.0;
                            break;
                        }
                        float _5154 = _5068.z;
                        float _5159 = clamp(1.14999997615814208984375 + (max(_5154 - (_5056 / float(_5055)), 0.0) * (130.0 / _4650)), 1.14999997615814208984375, 7.5);
                        _5054 = 0;
                        float _5058 = 0.0;
                        for (;;)
                        {
                            if (!(_5054 < 16))
                            {
                                break;
                            }
                            float _5240 = float(_5054);
                            float _5246 = (_5240 * 2.3999631404876708984375) + _4663;
                            vec2 _5177 = _4834.xy + (clamp(_5099 + ((vec2(cos(_5246), sin(_5246)) * sqrt((_5240 + 0.5) * 0.0625)) * _5159), vec2(0.5), _5094 - vec2(0.5)) / _5221);
                            float _5179 = _5177.y;
                            _5177.y = mix(_5179, 1.0 - _5179, draw.options.z);
                            if ((_5154 - _4836) > dot(textureLod(garnet_sampler1, _5177, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _5056 = 1.0;
                            }
                            else
                            {
                                _5056 = 0.0;
                            }
                            _5054++;
                            _5058 += _5056;
                            continue;
                        }
                        _5052 = 1.0 - (draw.cascadeShadow.data[13].z * (_5058 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4646 = (_4648 + 1) < _4681;
                    }
                    else
                    {
                        _4646 = false;
                    }
                    if (_4646)
                    {
                        float _4855 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4649);
                        if (_4855 > 0.0)
                        {
                            int _4859 = _4648 + 1;
                            bool _4860 = _4859 == 1;
                            if (_4860)
                            {
                                _4655 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4655 = 3.0;
                            }
                            if (_4860)
                            {
                                _4656 = _5046;
                            }
                            else
                            {
                                _4656 = _5050;
                            }
                            vec4 _4874 = vec4(draw.cascadeShadow.data[14].x + (float(_4859) * _4795), draw.cascadeShadow.data[14].y, _4795, draw.cascadeShadow.data[14].w);
                            float _4876 = _4800 * _4655;
                            do
                            {
                                vec4 _5267 = vec4(garnet_varying0 + (_48 * (_4814 * _4655)), 1.0) * _4656;
                                float _5269 = _5267.w;
                                vec3 _5271 = _5267.xyz / vec3(_5269);
                                if (_5269 <= 0.0)
                                {
                                    _5256 = true;
                                }
                                else
                                {
                                    _5256 = any(greaterThan(abs(_5271.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_5256)
                                {
                                    _5256 = true;
                                }
                                else
                                {
                                    _5256 = _5271.z < 0.0;
                                }
                                if (_5256)
                                {
                                    _5256 = true;
                                }
                                else
                                {
                                    _5256 = _5271.z > 1.0;
                                }
                                if (_5256)
                                {
                                    _5255 = 1.0;
                                    break;
                                }
                                uvec2 _5417 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _5424 = vec2(float(_5417.x), float(_5417.y));
                                vec2 _5297 = _4874.zw * _5424;
                                vec2 _5302 = ((_5271.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5297;
                                int _5257 = 0;
                                float _5259 = 0.0;
                                int _5258 = 0;
                                for (;;)
                                {
                                    if (!(_5257 < 8))
                                    {
                                        break;
                                    }
                                    float _5427 = float(_5257);
                                    float _5433 = (_5427 * 2.3999631404876708984375) + _4663;
                                    vec2 _5323 = _4874.xy + (clamp(_5302 + ((vec2(cos(_5433), sin(_5433)) * sqrt((_5427 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5297 - vec2(0.5)) / _5424);
                                    float _5325 = _5323.y;
                                    _5323.y = mix(_5325, 1.0 - _5325, draw.options.z);
                                    float _5440 = dot(textureLod(garnet_sampler1, _5323, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_5440 < (_5271.z - _4876))
                                    {
                                        _5259 += _5440;
                                        _5258++;
                                    }
                                    _5257++;
                                    continue;
                                }
                                if (_5258 == 0)
                                {
                                    _5255 = 1.0;
                                    break;
                                }
                                float _5357 = _5271.z;
                                float _5362 = clamp(1.14999997615814208984375 + (max(_5357 - (_5259 / float(_5258)), 0.0) * (130.0 / _4655)), 1.14999997615814208984375, 7.5);
                                _5257 = 0;
                                float _5261 = 0.0;
                                for (;;)
                                {
                                    if (!(_5257 < 16))
                                    {
                                        break;
                                    }
                                    float _5443 = float(_5257);
                                    float _5449 = (_5443 * 2.3999631404876708984375) + _4663;
                                    vec2 _5380 = _4874.xy + (clamp(_5302 + ((vec2(cos(_5449), sin(_5449)) * sqrt((_5443 + 0.5) * 0.0625)) * _5362), vec2(0.5), _5297 - vec2(0.5)) / _5424);
                                    float _5382 = _5380.y;
                                    _5380.y = mix(_5382, 1.0 - _5382, draw.options.z);
                                    if ((_5357 - _4876) > dot(textureLod(garnet_sampler1, _5380, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5259 = 1.0;
                                    }
                                    else
                                    {
                                        _5259 = 0.0;
                                    }
                                    _5257++;
                                    _5261 += _5259;
                                    continue;
                                }
                                _5255 = 1.0 - (draw.cascadeShadow.data[13].z * (_5261 * 0.0625));
                                break;
                            } while(false);
                            _4645 = mix(_5052, _5255, _4855);
                            break;
                        }
                    }
                    _4645 = _5052;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4646 = true;
                }
                else
                {
                    _4646 = draw.shadow.w == 3.0;
                }
                if (!_4646)
                {
                    _4645 = 1.0;
                    break;
                }
                float _4898 = 1.0 - _4661;
                float _4907 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4898));
                vec4 _4911 = vec4(garnet_varying0 + (_48 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4898))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4913 = _4911.w;
                vec3 _4915 = _4911.xyz / vec3(_4913);
                if (_4913 <= 0.0)
                {
                    _4646 = true;
                }
                else
                {
                    _4646 = any(greaterThan(abs(_4915.xy), vec2(0.99500000476837158203125)));
                }
                if (_4646)
                {
                    _4646 = true;
                }
                else
                {
                    _4646 = _4915.z < 0.0;
                }
                if (_4646)
                {
                    _4646 = true;
                }
                else
                {
                    _4646 = _4915.z > 1.0;
                }
                if (_4646)
                {
                    _4645 = 1.0;
                    break;
                }
                vec2 _5462 = (_4915.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5457 = vec2(_5462.x, 1.0 - _5462.y);
                }
                else
                {
                    _5457 = _5462;
                }
                uvec2 _5481 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4943 = vec2(1.0) / vec2(float(_5481.x), float(_5481.y));
                _4647 = 0;
                _4649 = 0.0;
                _4648 = 0;
                for (;;)
                {
                    if (!(_4647 < 8))
                    {
                        break;
                    }
                    float _5491 = float(_4647);
                    float _5497 = (_5491 * 2.3999631404876708984375) + _4663;
                    float _5504 = dot(textureLod(garnet_sampler1, clamp(_5457 + (((vec2(cos(_5497), sin(_5497)) * sqrt((_5491 + 0.5) * 0.125)) * 6.5) * _4943), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5504 < (_4915.z - _4907))
                    {
                        _4649 += _5504;
                        _4648++;
                    }
                    _4647++;
                    continue;
                }
                if (_4648 == 0)
                {
                    _4645 = 1.0;
                    break;
                }
                float _4982 = _4915.z;
                float _4991 = clamp(1.25 + (max(_4982 - (_4649 / float(_4648)), 0.0) * 140.0), 1.25, 8.5);
                _4647 = 0;
                _4650 = 0.0;
                for (;;)
                {
                    if (!(_4647 < 16))
                    {
                        break;
                    }
                    float _5507 = float(_4647);
                    float _5513 = (_5507 * 2.3999631404876708984375) + _4663;
                    if ((_4982 - _4907) > dot(textureLod(garnet_sampler1, clamp(_5457 + (((vec2(cos(_5513), sin(_5513)) * sqrt((_5507 + 0.5) * 0.0625)) * _4991) * _4943), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4649 = 1.0;
                    }
                    else
                    {
                        _4649 = 0.0;
                    }
                    _4647++;
                    _4650 += _4649;
                    continue;
                }
                _4645 = 1.0 - (draw.shadow.y * (_4650 * 0.0625));
                break;
            } while(false);
            if (hasNormal)
            {
                _49 = pomScale > 0.001000000047497451305389404296875;
            }
            else
            {
                _49 = false;
            }
            if (_49)
            {
                vec2 shUV = curUV + (vec2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375 + (pomScale * 0.007000000216066837310791015625)));
                if (draw.mapFlags.y < 0.0)
                {
                    _5521 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5521 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _5521, _2991, _2997).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2637 = ndlSun;
            float _2639 = microShadow;
            microShadow = _4645;
            ndlSun = _2639;
            shadowed = true;
            mainSunMask_1 = clamp((_2637 * _4645) * _2639, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2656 = max(dot(N, L), 0.0);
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
            nScale = (_2656 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * mix(1.0, ambientOcclusion, 0.449999988079071044921875));
        specTotal += (((((rad * _1352) * ((pow(max(dot(N, normalize(L + _325)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2656));
        continue;
    }
    vec3 diffuseBase = albedo * (1.0 - metallic);
    vec3 _5545 = garnet_varying0 - draw.environment.data[2].xyz;
    float _5549 = length(_5545);
    float _5557 = (draw.environment.data[1].w * _5549) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _5560 = _5545 / vec3(max(_5549, 9.9999999747524270787835121154785e-07));
    _5595 = false;
    vec3 _5596;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5595 = true;
            _5596 = draw.environment.data[1].xyz;
            break;
        }
        int _5597 = 0;
        vec3 _5598;
        for (;;)
        {
            bool _5615_ladder_break = false;
            do
            {
                if (!(_5597 < int(draw.environment.data[0].w)))
                {
                    _5615_ladder_break = true;
                    break;
                }
                int _5626 = 2 * _5597;
                int _5627 = 4 + _5626;
                if (draw.environment.data[_5627].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5598 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5598 = draw.environment.data[_5627].xyz;
                }
                float _5650 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5595 = true;
                _5596 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5626].xyz * draw.environment.data[3].y) * ((1.0 - _5650) / pow(max((1.0 + _5650) - ((2.0 * draw.environment.data[3].z) * dot(_5560, normalize(_5598))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5615_ladder_break = true;
                break;
            } while(false);
            if (_5615_ladder_break)
            {
                break;
            }
            _5597++;
            continue;
        }
        if (_5595)
        {
            break;
        }
        _5595 = true;
        _5596 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5586 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(diffuseBase * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), diffuseBase, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3246 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3246 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5596, vec3(1.0 - exp((-_5557) * _5557))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_5586) * _5586))) * alpha, alpha);
}

