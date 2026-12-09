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
    bool _5603 = false;
    vec3 _2933 = vec3(garnet_varying2, 1.0);
    float _2937 = dot(draw.uvU.xyz, _2933);
    float _2941 = dot(draw.uvV.xyz, _2933);
    vec2 _2930;
    if (draw.options.y > 0.0)
    {
        _2930 = vec2(_2937, 1.0 - _2941);
    }
    else
    {
        _2930 = vec2(_2937, _2941);
    }
    vec3 _2955 = dFdx(garnet_varying0);
    vec3 _2961 = dFdy(garnet_varying0);
    vec2 _2964 = dFdx(_2930);
    vec2 _2970 = dFdy(_2930);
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
        geomN = normalize(cross(_2955, _2961));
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
        vec3 _378 = cross(_2961, geomN);
        vec3 _380 = cross(geomN, _2955);
        vec3 T_1 = (_378 * _2964.x) + (_380 * _2970.x);
        vec3 B_1 = (_378 * _2964.y) + (_380 * _2970.y);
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
                vec2 _2988;
                if (draw.mapFlags.y < 0.0)
                {
                    _2988 = vec2(_2930.x, 1.0 - _2930.y);
                }
                else
                {
                    _2988 = _2930;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _2988, _2964, _2970).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2930;
                vec2 _3000;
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
                        _3000 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _3000 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _3000, _2964, _2970).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _3012;
                if (draw.mapFlags.y < 0.0)
                {
                    _3012 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _3012 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _3012, _2964, _2970).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2930;
            }
            vec2 _3024;
            if (draw.mapFlags.y < 0.0)
            {
                _3024 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _3024 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _3024, _2964, _2970);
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
            curUV = _2930;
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
        curUV = _2930;
        mapDepth = 1.0;
        hasNormal = hasNormal_1;
        N = geomN;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2964, _2970);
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
        vec4 _5714 = _592;
        _5714.x = _597.x;
        _5714.y = _597.y;
        _5714.z = _597.z;
        texel = _5714;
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
        vec2 _3038 = floor(_657);
        vec2 _3039 = fract(_657);
        vec2 _3044 = (_3039 * _3039) * (vec2(3.0) - (_3039 * 2.0));
        vec2 _3060 = fract(_3038 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3065 = _3060 + vec2(dot(_3060, _3060 + vec2(45.31999969482421875)));
        vec2 _3073 = fract((_3038 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3078 = _3073 + vec2(dot(_3073, _3073 + vec2(45.31999969482421875)));
        vec2 _3086 = fract((_3038 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3091 = _3086 + vec2(dot(_3086, _3086 + vec2(45.31999969482421875)));
        vec2 _3099 = fract((_3038 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3104 = _3099 + vec2(dot(_3099, _3099 + vec2(45.31999969482421875)));
        float _3052 = _3044.x;
        vec2 _713 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _3111 = floor(_713);
        vec2 _3112 = fract(_713);
        vec2 _3117 = (_3112 * _3112) * (vec2(3.0) - (_3112 * 2.0));
        vec2 _3133 = fract(_3111 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3138 = _3133 + vec2(dot(_3133, _3133 + vec2(45.31999969482421875)));
        vec2 _3146 = fract((_3111 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3151 = _3146 + vec2(dot(_3146, _3146 + vec2(45.31999969482421875)));
        vec2 _3159 = fract((_3111 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3164 = _3159 + vec2(dot(_3159, _3159 + vec2(45.31999969482421875)));
        vec2 _3172 = fract((_3111 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3177 = _3172 + vec2(dot(_3172, _3172 + vec2(45.31999969482421875)));
        float _3125 = _3117.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_3065.x * _3065.y), fract(_3078.x * _3078.y), _3052), mix(fract(_3091.x * _3091.y), fract(_3104.x * _3104.y), _3052), _3044.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_3138.x * _3138.y), fract(_3151.x * _3151.y), _3125), mix(fract(_3164.x * _3164.y), fract(_3177.x * _3177.y), _3125), _3117.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
        vec2 _3182;
        if (draw.mapFlags.x < 0.0)
        {
            _3182 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3182 = curUV;
        }
        vec4 _sampled_1 = textureGrad(garnet_sampler3, _3182, _2964, _2970);
        rough = clamp(rough * _sampled_1.y, 0.07999999821186065673828125, 1.0);
        metallic = clamp(metallic * _sampled_1.z, 0.0, 1.0);
    }
    float ambientOcclusion;
    if (hasOcclusion)
    {
        vec2 _3194;
        if (draw.mapFlags.z < 0.0)
        {
            _3194 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3194 = curUV;
        }
        ambientOcclusion = mapDepth * mix(1.0, textureGrad(garnet_sampler5, _3194, _2964, _2970).x, clamp(draw.emission.w, 0.0, 1.0));
    }
    else
    {
        ambientOcclusion = mapDepth;
    }
    vec3 mappedEmission;
    if (abs(draw.mapFlags.w) > 0.5)
    {
        vec2 _3206;
        if (draw.mapFlags.w < 0.0)
        {
            _3206 = vec2(curUV.x, 1.0 - curUV.y);
        }
        else
        {
            _3206 = curUV;
        }
        mappedEmission = draw.emission.xyz * textureGrad(garnet_sampler6, _3206, _2964, _2970).xyz;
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
    vec3 _5687 = garnet_varying0;
    vec3 _5688 = garnet_varying1;
    vec2 _5689 = garnet_varying2;
    vec2 _5691 = garnet_varying5;
    vec2 _5692 = garnet_varying6;
    vec2 _5693 = garnet_varying7;
    vec3 _3219;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3306 = abs(draw.lightmap.x) - 1.0;
            vec2 _3308;
            do
            {
                if (_3306 > 2.5)
                {
                    _3308 = _5693;
                    break;
                }
                if (_3306 > 1.5)
                {
                    _3308 = _5692;
                    break;
                }
                if (_3306 > 0.5)
                {
                    _3308 = _5691;
                    break;
                }
                _3308 = _5689;
                break;
            } while(false);
            vec2 _3292 = (_3308 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _3331;
            if (draw.lightmap.x < 0.0)
            {
                _3331 = vec2(_3292.x, 1.0 - _3292.y);
            }
            else
            {
                _3331 = _3292;
            }
            _3219 = texture(garnet_sampler10, _3331).xyz * draw.lightmap.y;
            break;
        }
        vec3 _3220;
        if (dot(_5688, _5688) > 0.0)
        {
            _3220 = normalize(_5688);
        }
        else
        {
            _3220 = vec3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3367 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3371 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3380 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3382 = _3367 - 1;
            int _3384 = _3371 - 1;
            vec3 _3387 = clamp((_5687 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_3380), float(_3382), float(_3384));
            int _3391 = clamp(int(floor(_3387.x)), 0, _3380);
            int _3395 = clamp(int(floor(_3387.y)), 0, _3382);
            int _3399 = clamp(int(floor(_3387.z)), 0, _3384);
            int _3401 = min((_3391 + 1), _3380);
            int _3403 = min((_3395 + 1), _3382);
            int _3405 = min((_3399 + 1), _3384);
            vec3 _3410 = _3387 - vec3(float(_3391), float(_3395), float(_3399));
            int _3436 = (_3399 * _3367) + _3395;
            int _3432;
            if (draw.probeGrid.z > 0.5)
            {
                _3432 = ((_3367 * _3371) - 1) - _3436;
            }
            else
            {
                _3432 = _3436;
            }
            int _3444 = _3391 * 7;
            vec4 _3449 = texelFetch(garnet_sampler11, ivec2(_3444, _3432), 0);
            vec4 _3456 = texelFetch(garnet_sampler11, ivec2(_3444 + 1, _3432), 0);
            vec4 _3463 = texelFetch(garnet_sampler11, ivec2(_3444 + 2, _3432), 0);
            vec4 _3470 = texelFetch(garnet_sampler11, ivec2(_3444 + 3, _3432), 0);
            vec4 _3477 = texelFetch(garnet_sampler11, ivec2(_3444 + 4, _3432), 0);
            vec4 _3484 = texelFetch(garnet_sampler11, ivec2(_3444 + 5, _3432), 0);
            float _3520 = 1.09254801273345947265625 * _3220.x;
            vec3 _3550 = max(((((((((_3449.xyz * 0.2820949852466583251953125) + (vec3(_3449.w, _3456.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_3456.zw, _3463.x) * (0.48860299587249755859375 * _3220.z))) + (_3463.yzw * (0.48860299587249755859375 * _3220.x))) + (_3470.xyz * (_3520 * _3220.y))) + (vec3(_3470.w, _3477.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_3477.zw, _3484.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_3484.yzw * (_3520 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_3444 + 6, _3432), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _3555 = (_3399 * _3367) + _3395;
            int _3551;
            if (draw.probeGrid.z > 0.5)
            {
                _3551 = ((_3367 * _3371) - 1) - _3555;
            }
            else
            {
                _3551 = _3555;
            }
            int _3563 = _3401 * 7;
            vec4 _3568 = texelFetch(garnet_sampler11, ivec2(_3563, _3551), 0);
            vec4 _3575 = texelFetch(garnet_sampler11, ivec2(_3563 + 1, _3551), 0);
            vec4 _3582 = texelFetch(garnet_sampler11, ivec2(_3563 + 2, _3551), 0);
            vec4 _3589 = texelFetch(garnet_sampler11, ivec2(_3563 + 3, _3551), 0);
            vec4 _3596 = texelFetch(garnet_sampler11, ivec2(_3563 + 4, _3551), 0);
            vec4 _3603 = texelFetch(garnet_sampler11, ivec2(_3563 + 5, _3551), 0);
            float _3639 = 1.09254801273345947265625 * _3220.x;
            vec3 _3669 = max(((((((((_3568.xyz * 0.2820949852466583251953125) + (vec3(_3568.w, _3575.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_3575.zw, _3582.x) * (0.48860299587249755859375 * _3220.z))) + (_3582.yzw * (0.48860299587249755859375 * _3220.x))) + (_3589.xyz * (_3639 * _3220.y))) + (vec3(_3589.w, _3596.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_3596.zw, _3603.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_3603.yzw * (_3639 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_3563 + 6, _3551), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _3674 = (_3399 * _3367) + _3403;
            int _3670;
            if (draw.probeGrid.z > 0.5)
            {
                _3670 = ((_3367 * _3371) - 1) - _3674;
            }
            else
            {
                _3670 = _3674;
            }
            int _3682 = _3391 * 7;
            vec4 _3687 = texelFetch(garnet_sampler11, ivec2(_3682, _3670), 0);
            vec4 _3694 = texelFetch(garnet_sampler11, ivec2(_3682 + 1, _3670), 0);
            vec4 _3701 = texelFetch(garnet_sampler11, ivec2(_3682 + 2, _3670), 0);
            vec4 _3708 = texelFetch(garnet_sampler11, ivec2(_3682 + 3, _3670), 0);
            vec4 _3715 = texelFetch(garnet_sampler11, ivec2(_3682 + 4, _3670), 0);
            vec4 _3722 = texelFetch(garnet_sampler11, ivec2(_3682 + 5, _3670), 0);
            float _3758 = 1.09254801273345947265625 * _3220.x;
            vec3 _3788 = max(((((((((_3687.xyz * 0.2820949852466583251953125) + (vec3(_3687.w, _3694.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_3694.zw, _3701.x) * (0.48860299587249755859375 * _3220.z))) + (_3701.yzw * (0.48860299587249755859375 * _3220.x))) + (_3708.xyz * (_3758 * _3220.y))) + (vec3(_3708.w, _3715.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_3715.zw, _3722.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_3722.yzw * (_3758 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_3682 + 6, _3670), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _3793 = (_3399 * _3367) + _3403;
            int _3789;
            if (draw.probeGrid.z > 0.5)
            {
                _3789 = ((_3367 * _3371) - 1) - _3793;
            }
            else
            {
                _3789 = _3793;
            }
            int _3801 = _3401 * 7;
            vec4 _3806 = texelFetch(garnet_sampler11, ivec2(_3801, _3789), 0);
            vec4 _3813 = texelFetch(garnet_sampler11, ivec2(_3801 + 1, _3789), 0);
            vec4 _3820 = texelFetch(garnet_sampler11, ivec2(_3801 + 2, _3789), 0);
            vec4 _3827 = texelFetch(garnet_sampler11, ivec2(_3801 + 3, _3789), 0);
            vec4 _3834 = texelFetch(garnet_sampler11, ivec2(_3801 + 4, _3789), 0);
            vec4 _3841 = texelFetch(garnet_sampler11, ivec2(_3801 + 5, _3789), 0);
            float _3877 = 1.09254801273345947265625 * _3220.x;
            vec3 _3907 = max(((((((((_3806.xyz * 0.2820949852466583251953125) + (vec3(_3806.w, _3813.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_3813.zw, _3820.x) * (0.48860299587249755859375 * _3220.z))) + (_3820.yzw * (0.48860299587249755859375 * _3220.x))) + (_3827.xyz * (_3877 * _3220.y))) + (vec3(_3827.w, _3834.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_3834.zw, _3841.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_3841.yzw * (_3877 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_3801 + 6, _3789), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _3912 = (_3405 * _3367) + _3395;
            int _3908;
            if (draw.probeGrid.z > 0.5)
            {
                _3908 = ((_3367 * _3371) - 1) - _3912;
            }
            else
            {
                _3908 = _3912;
            }
            int _3920 = _3391 * 7;
            vec4 _3925 = texelFetch(garnet_sampler11, ivec2(_3920, _3908), 0);
            vec4 _3932 = texelFetch(garnet_sampler11, ivec2(_3920 + 1, _3908), 0);
            vec4 _3939 = texelFetch(garnet_sampler11, ivec2(_3920 + 2, _3908), 0);
            vec4 _3946 = texelFetch(garnet_sampler11, ivec2(_3920 + 3, _3908), 0);
            vec4 _3953 = texelFetch(garnet_sampler11, ivec2(_3920 + 4, _3908), 0);
            vec4 _3960 = texelFetch(garnet_sampler11, ivec2(_3920 + 5, _3908), 0);
            float _3996 = 1.09254801273345947265625 * _3220.x;
            vec3 _4026 = max(((((((((_3925.xyz * 0.2820949852466583251953125) + (vec3(_3925.w, _3932.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_3932.zw, _3939.x) * (0.48860299587249755859375 * _3220.z))) + (_3939.yzw * (0.48860299587249755859375 * _3220.x))) + (_3946.xyz * (_3996 * _3220.y))) + (vec3(_3946.w, _3953.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_3953.zw, _3960.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_3960.yzw * (_3996 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_3920 + 6, _3908), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _4031 = (_3405 * _3367) + _3395;
            int _4027;
            if (draw.probeGrid.z > 0.5)
            {
                _4027 = ((_3367 * _3371) - 1) - _4031;
            }
            else
            {
                _4027 = _4031;
            }
            int _4039 = _3401 * 7;
            vec4 _4044 = texelFetch(garnet_sampler11, ivec2(_4039, _4027), 0);
            vec4 _4051 = texelFetch(garnet_sampler11, ivec2(_4039 + 1, _4027), 0);
            vec4 _4058 = texelFetch(garnet_sampler11, ivec2(_4039 + 2, _4027), 0);
            vec4 _4065 = texelFetch(garnet_sampler11, ivec2(_4039 + 3, _4027), 0);
            vec4 _4072 = texelFetch(garnet_sampler11, ivec2(_4039 + 4, _4027), 0);
            vec4 _4079 = texelFetch(garnet_sampler11, ivec2(_4039 + 5, _4027), 0);
            float _4115 = 1.09254801273345947265625 * _3220.x;
            vec3 _4145 = max(((((((((_4044.xyz * 0.2820949852466583251953125) + (vec3(_4044.w, _4051.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_4051.zw, _4058.x) * (0.48860299587249755859375 * _3220.z))) + (_4058.yzw * (0.48860299587249755859375 * _3220.x))) + (_4065.xyz * (_4115 * _3220.y))) + (vec3(_4065.w, _4072.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_4072.zw, _4079.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_4079.yzw * (_4115 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_4039 + 6, _4027), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _4150 = (_3405 * _3367) + _3403;
            int _4146;
            if (draw.probeGrid.z > 0.5)
            {
                _4146 = ((_3367 * _3371) - 1) - _4150;
            }
            else
            {
                _4146 = _4150;
            }
            int _4158 = _3391 * 7;
            vec4 _4163 = texelFetch(garnet_sampler11, ivec2(_4158, _4146), 0);
            vec4 _4170 = texelFetch(garnet_sampler11, ivec2(_4158 + 1, _4146), 0);
            vec4 _4177 = texelFetch(garnet_sampler11, ivec2(_4158 + 2, _4146), 0);
            vec4 _4184 = texelFetch(garnet_sampler11, ivec2(_4158 + 3, _4146), 0);
            vec4 _4191 = texelFetch(garnet_sampler11, ivec2(_4158 + 4, _4146), 0);
            vec4 _4198 = texelFetch(garnet_sampler11, ivec2(_4158 + 5, _4146), 0);
            float _4234 = 1.09254801273345947265625 * _3220.x;
            vec3 _4264 = max(((((((((_4163.xyz * 0.2820949852466583251953125) + (vec3(_4163.w, _4170.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_4170.zw, _4177.x) * (0.48860299587249755859375 * _3220.z))) + (_4177.yzw * (0.48860299587249755859375 * _3220.x))) + (_4184.xyz * (_4234 * _3220.y))) + (vec3(_4184.w, _4191.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_4191.zw, _4198.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_4198.yzw * (_4234 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_4158 + 6, _4146), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            int _4269 = (_3405 * _3367) + _3403;
            int _4265;
            if (draw.probeGrid.z > 0.5)
            {
                _4265 = ((_3367 * _3371) - 1) - _4269;
            }
            else
            {
                _4265 = _4269;
            }
            int _4277 = _3401 * 7;
            vec4 _4282 = texelFetch(garnet_sampler11, ivec2(_4277, _4265), 0);
            vec4 _4289 = texelFetch(garnet_sampler11, ivec2(_4277 + 1, _4265), 0);
            vec4 _4296 = texelFetch(garnet_sampler11, ivec2(_4277 + 2, _4265), 0);
            vec4 _4303 = texelFetch(garnet_sampler11, ivec2(_4277 + 3, _4265), 0);
            vec4 _4310 = texelFetch(garnet_sampler11, ivec2(_4277 + 4, _4265), 0);
            vec4 _4317 = texelFetch(garnet_sampler11, ivec2(_4277 + 5, _4265), 0);
            float _4353 = 1.09254801273345947265625 * _3220.x;
            vec3 _4383 = max(((((((((_4282.xyz * 0.2820949852466583251953125) + (vec3(_4282.w, _4289.xy) * (0.48860299587249755859375 * _3220.y))) + (vec3(_4289.zw, _4296.x) * (0.48860299587249755859375 * _3220.z))) + (_4296.yzw * (0.48860299587249755859375 * _3220.x))) + (_4303.xyz * (_4353 * _3220.y))) + (vec3(_4303.w, _4310.xy) * ((1.09254801273345947265625 * _3220.y) * _3220.z))) + (vec3(_4310.zw, _4317.x) * (0.3153919875621795654296875 * (((3.0 * _3220.z) * _3220.z) - 1.0)))) + (_4317.yzw * (_4353 * _3220.z))) + (texelFetch(garnet_sampler11, ivec2(_4277 + 6, _4265), 0).xyz * (0.546274006366729736328125 * ((_3220.x * _3220.x) - (_3220.y * _3220.y)))), vec3(0.0));
            vec3 _3420 = vec3(_3410.x);
            vec3 _3426 = vec3(_3410.y);
            _3219 = mix(mix(mix(_3550, _3669, _3420), mix(_3788, _3907, _3420), _3426), mix(mix(_4026, _4145, _3420), mix(_4264, _4383, _3420), _3426), vec3(_3410.z));
            break;
        }
        vec3 _4387 = _3220 * _3220;
        vec3 _4384;
        if (_3220.x >= 0.0)
        {
            _4384 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4384 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4394 = _4384;
        if (_3220.y >= 0.0)
        {
            _4384 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4384 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4402 = _4384;
        if (_3220.z >= 0.0)
        {
            _4384 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4384 = draw.diffuseProbe.data[5].xyz;
        }
        _3219 = draw.environment.data[0].xyz + (((_4394 * _4387.x) + (_4402 * _4387.y)) + (_4384 * _4387.z));
        break;
    } while(false);
    vec3 _1352 = mix(vec3(1.0), albedo, vec3(metallic));
    vec3 specTotal;
    if (draw.environment.data[21].z > 0.0)
    {
        vec3 _4414;
        if (dot(_325, _325) > 0.0)
        {
            _4414 = normalize(reflect(-_325, N));
        }
        else
        {
            _4414 = N;
        }
        vec3 _4415;
        if (abs(_4414.y) < 0.89999997615814208984375)
        {
            _4415 = vec3(0.0, 1.0, 0.0);
        }
        else
        {
            _4415 = vec3(1.0, 0.0, 0.0);
        }
        vec3 _4436 = normalize(cross(_4415, _4414));
        float _4439 = rough * rough;
        float _4440 = _4439 * 5.0;
        float _4517 = acos(clamp(_4414.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        vec3 _4447 = _4436 * _4439;
        vec3 _4450 = normalize(_4414 + _4447);
        float _4531 = acos(clamp(_4450.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        vec3 _4458 = normalize(_4414 - _4447);
        float _4545 = acos(clamp(_4458.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        vec3 _4465 = cross(_4414, _4436) * _4439;
        vec3 _4468 = normalize(_4414 + _4465);
        float _4559 = acos(clamp(_4468.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        vec3 _4477 = normalize(_4414 - _4465);
        float _4573 = acos(clamp(_4477.y, -1.0, 1.0)) * 0.3183098733425140380859375;
        vec3 _4487 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
        vec3 _4504 = mix(textureLod(garnet_sampler7, vec2(fract(atan(_4414.z, _4414.x) * 0.15915493667125701904296875), mix(_4517, 1.0 - _4517, draw.environment.data[21].w)), _4440).xyz, (((textureLod(garnet_sampler7, vec2(fract(atan(_4450.z, _4450.x) * 0.15915493667125701904296875), mix(_4531, 1.0 - _4531, draw.environment.data[21].w)), _4440).xyz + textureLod(garnet_sampler7, vec2(fract(atan(_4458.z, _4458.x) * 0.15915493667125701904296875), mix(_4545, 1.0 - _4545, draw.environment.data[21].w)), _4440).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_4468.z, _4468.x) * 0.15915493667125701904296875), mix(_4559, 1.0 - _4559, draw.environment.data[21].w)), _4440).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_4477.z, _4477.x) * 0.15915493667125701904296875), mix(_4573, 1.0 - _4573, draw.environment.data[21].w)), _4440).xyz) * 0.25, vec3(_4439 * 0.800000011920928955078125)) * (_4487 + ((max(vec3(1.0 - rough), _4487) - _4487) * pow(1.0 - clamp(dot(N, _325), 0.0, 1.0), 5.0)));
        specTotal = ((_4504 * (vec3(1.0) + (_4487 * ((_4439 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion;
    }
    else
    {
        specTotal = vec3(0.0);
    }
    int _4584 = int(draw.environment.data[0].w);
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
    vec3 _4585;
    float _4586;
    float _4653;
    bool _4654;
    int _4655;
    int _4656;
    float _4657;
    float _4658;
    mat4 _4659;
    bool _4660;
    bool _4661;
    bool _4662;
    float _4663;
    mat4 _4664;
    float _5060;
    bool _5061;
    float _5263;
    bool _5264;
    vec2 _5465;
    vec2 _5529;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4584)
        {
            break;
        }
        int _4589 = 2 * i;
        int _4590 = 4 + _4589;
        bool _4595 = draw.environment.data[_4590].w > 0.0;
        if (_4595)
        {
            _4585 = draw.environment.data[_4590].xyz - garnet_varying0;
        }
        else
        {
            _4585 = draw.environment.data[_4590].xyz;
        }
        float _4604 = max(length(_4585), 9.9999999747524270787835121154785e-07);
        vec3 L = _4585 / vec3(_4604);
        if (_4595)
        {
            _4586 = max(1.0 - (_4604 / draw.environment.data[_4590].w), 0.0);
        }
        else
        {
            _4586 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4586 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4589].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _4589].xyz * _4586) * _4586;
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
                float _4669 = clamp(dot(_48, L), 0.0, 1.0);
                float _4671 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4654 = true;
                }
                else
                {
                    _4654 = draw.shadow.w == 5.0;
                }
                if (_4654)
                {
                    int _4689 = int(draw.cascadeShadow.data[13].x);
                    if (_4689 < 2)
                    {
                        _4653 = 1.0;
                        break;
                    }
                    mat4 _5050 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _5054 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _5058 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4720 = 1.0 - _4669;
                    vec3 _4724 = garnet_varying0 + (_48 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4720)));
                    _4655 = 0;
                    for (;;)
                    {
                        if (!(_4655 < 3))
                        {
                            _4656 = -1;
                            _4657 = 0.0;
                            break;
                        }
                        if (_4655 >= _4689)
                        {
                            _4656 = -1;
                            _4657 = 0.0;
                            break;
                        }
                        if (_4655 == 0)
                        {
                            _4659 = _5050;
                        }
                        else
                        {
                            if (_4655 == 1)
                            {
                                _4659 = _5054;
                            }
                            else
                            {
                                _4659 = _5058;
                            }
                        }
                        vec4 _4749 = vec4(_4724, 1.0) * _4659;
                        float _4751 = _4749.w;
                        vec3 _4753 = _4749.xyz / vec3(_4751);
                        if (_4751 > 0.0)
                        {
                            _4654 = abs(_4753.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4654 = false;
                        }
                        if (_4654)
                        {
                            _4660 = abs(_4753.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4660 = false;
                        }
                        if (_4660)
                        {
                            _4661 = _4753.z >= 0.0;
                        }
                        else
                        {
                            _4661 = false;
                        }
                        if (_4661)
                        {
                            _4662 = _4753.z <= 1.0;
                        }
                        else
                        {
                            _4662 = false;
                        }
                        if (_4662)
                        {
                            _4656 = _4655;
                            _4657 = max(abs(_4753.x), abs(_4753.y));
                            break;
                        }
                        _4655++;
                        continue;
                    }
                    if (_4656 < 0)
                    {
                        _4653 = 1.0;
                        break;
                    }
                    float _4803 = draw.cascadeShadow.data[14].z / float(_4689);
                    float _4808 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4720));
                    bool _4812 = _4656 == 0;
                    if (_4812)
                    {
                        _4658 = 1.0;
                    }
                    else
                    {
                        if (_4656 == 1)
                        {
                            _4658 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4658 = 3.0;
                        }
                    }
                    float _4822 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4720);
                    if (_4812)
                    {
                        _4659 = _5050;
                    }
                    else
                    {
                        if (_4656 == 1)
                        {
                            _4659 = _5054;
                        }
                        else
                        {
                            _4659 = _5058;
                        }
                    }
                    vec4 _4842 = vec4(draw.cascadeShadow.data[14].x + (float(_4656) * _4803), draw.cascadeShadow.data[14].y, _4803, draw.cascadeShadow.data[14].w);
                    float _4844 = _4808 * _4658;
                    do
                    {
                        vec4 _5072 = vec4(garnet_varying0 + (_48 * (_4822 * _4658)), 1.0) * _4659;
                        float _5074 = _5072.w;
                        vec3 _5076 = _5072.xyz / vec3(_5074);
                        if (_5074 <= 0.0)
                        {
                            _5061 = true;
                        }
                        else
                        {
                            _5061 = any(greaterThan(abs(_5076.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_5061)
                        {
                            _5061 = true;
                        }
                        else
                        {
                            _5061 = _5076.z < 0.0;
                        }
                        if (_5061)
                        {
                            _5061 = true;
                        }
                        else
                        {
                            _5061 = _5076.z > 1.0;
                        }
                        if (_5061)
                        {
                            _5060 = 1.0;
                            break;
                        }
                        uvec2 _5222 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _5229 = vec2(float(_5222.x), float(_5222.y));
                        vec2 _5102 = _4842.zw * _5229;
                        vec2 _5107 = ((_5076.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5102;
                        int _5062 = 0;
                        float _5064 = 0.0;
                        int _5063 = 0;
                        for (;;)
                        {
                            if (!(_5062 < 8))
                            {
                                break;
                            }
                            float _5232 = float(_5062);
                            float _5238 = (_5232 * 2.3999631404876708984375) + _4671;
                            vec2 _5128 = _4842.xy + (clamp(_5107 + ((vec2(cos(_5238), sin(_5238)) * sqrt((_5232 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5102 - vec2(0.5)) / _5229);
                            float _5130 = _5128.y;
                            _5128.y = mix(_5130, 1.0 - _5130, draw.options.z);
                            float _5245 = dot(textureLod(garnet_sampler1, _5128, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_5245 < (_5076.z - _4844))
                            {
                                _5064 += _5245;
                                _5063++;
                            }
                            _5062++;
                            continue;
                        }
                        if (_5063 == 0)
                        {
                            _5060 = 1.0;
                            break;
                        }
                        float _5162 = _5076.z;
                        float _5167 = clamp(1.14999997615814208984375 + (max(_5162 - (_5064 / float(_5063)), 0.0) * (130.0 / _4658)), 1.14999997615814208984375, 7.5);
                        _5062 = 0;
                        float _5066 = 0.0;
                        for (;;)
                        {
                            if (!(_5062 < 16))
                            {
                                break;
                            }
                            float _5248 = float(_5062);
                            float _5254 = (_5248 * 2.3999631404876708984375) + _4671;
                            vec2 _5185 = _4842.xy + (clamp(_5107 + ((vec2(cos(_5254), sin(_5254)) * sqrt((_5248 + 0.5) * 0.0625)) * _5167), vec2(0.5), _5102 - vec2(0.5)) / _5229);
                            float _5187 = _5185.y;
                            _5185.y = mix(_5187, 1.0 - _5187, draw.options.z);
                            if ((_5162 - _4844) > dot(textureLod(garnet_sampler1, _5185, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _5064 = 1.0;
                            }
                            else
                            {
                                _5064 = 0.0;
                            }
                            _5062++;
                            _5066 += _5064;
                            continue;
                        }
                        _5060 = 1.0 - (draw.cascadeShadow.data[13].z * (_5066 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4654 = (_4656 + 1) < _4689;
                    }
                    else
                    {
                        _4654 = false;
                    }
                    if (_4654)
                    {
                        float _4863 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4657);
                        if (_4863 > 0.0)
                        {
                            int _4867 = _4656 + 1;
                            bool _4868 = _4867 == 1;
                            if (_4868)
                            {
                                _4663 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4663 = 3.0;
                            }
                            if (_4868)
                            {
                                _4664 = _5054;
                            }
                            else
                            {
                                _4664 = _5058;
                            }
                            vec4 _4882 = vec4(draw.cascadeShadow.data[14].x + (float(_4867) * _4803), draw.cascadeShadow.data[14].y, _4803, draw.cascadeShadow.data[14].w);
                            float _4884 = _4808 * _4663;
                            do
                            {
                                vec4 _5275 = vec4(garnet_varying0 + (_48 * (_4822 * _4663)), 1.0) * _4664;
                                float _5277 = _5275.w;
                                vec3 _5279 = _5275.xyz / vec3(_5277);
                                if (_5277 <= 0.0)
                                {
                                    _5264 = true;
                                }
                                else
                                {
                                    _5264 = any(greaterThan(abs(_5279.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_5264)
                                {
                                    _5264 = true;
                                }
                                else
                                {
                                    _5264 = _5279.z < 0.0;
                                }
                                if (_5264)
                                {
                                    _5264 = true;
                                }
                                else
                                {
                                    _5264 = _5279.z > 1.0;
                                }
                                if (_5264)
                                {
                                    _5263 = 1.0;
                                    break;
                                }
                                uvec2 _5425 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _5432 = vec2(float(_5425.x), float(_5425.y));
                                vec2 _5305 = _4882.zw * _5432;
                                vec2 _5310 = ((_5279.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5305;
                                int _5265 = 0;
                                float _5267 = 0.0;
                                int _5266 = 0;
                                for (;;)
                                {
                                    if (!(_5265 < 8))
                                    {
                                        break;
                                    }
                                    float _5435 = float(_5265);
                                    float _5441 = (_5435 * 2.3999631404876708984375) + _4671;
                                    vec2 _5331 = _4882.xy + (clamp(_5310 + ((vec2(cos(_5441), sin(_5441)) * sqrt((_5435 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5305 - vec2(0.5)) / _5432);
                                    float _5333 = _5331.y;
                                    _5331.y = mix(_5333, 1.0 - _5333, draw.options.z);
                                    float _5448 = dot(textureLod(garnet_sampler1, _5331, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_5448 < (_5279.z - _4884))
                                    {
                                        _5267 += _5448;
                                        _5266++;
                                    }
                                    _5265++;
                                    continue;
                                }
                                if (_5266 == 0)
                                {
                                    _5263 = 1.0;
                                    break;
                                }
                                float _5365 = _5279.z;
                                float _5370 = clamp(1.14999997615814208984375 + (max(_5365 - (_5267 / float(_5266)), 0.0) * (130.0 / _4663)), 1.14999997615814208984375, 7.5);
                                _5265 = 0;
                                float _5269 = 0.0;
                                for (;;)
                                {
                                    if (!(_5265 < 16))
                                    {
                                        break;
                                    }
                                    float _5451 = float(_5265);
                                    float _5457 = (_5451 * 2.3999631404876708984375) + _4671;
                                    vec2 _5388 = _4882.xy + (clamp(_5310 + ((vec2(cos(_5457), sin(_5457)) * sqrt((_5451 + 0.5) * 0.0625)) * _5370), vec2(0.5), _5305 - vec2(0.5)) / _5432);
                                    float _5390 = _5388.y;
                                    _5388.y = mix(_5390, 1.0 - _5390, draw.options.z);
                                    if ((_5365 - _4884) > dot(textureLod(garnet_sampler1, _5388, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5267 = 1.0;
                                    }
                                    else
                                    {
                                        _5267 = 0.0;
                                    }
                                    _5265++;
                                    _5269 += _5267;
                                    continue;
                                }
                                _5263 = 1.0 - (draw.cascadeShadow.data[13].z * (_5269 * 0.0625));
                                break;
                            } while(false);
                            _4653 = mix(_5060, _5263, _4863);
                            break;
                        }
                    }
                    _4653 = _5060;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4654 = true;
                }
                else
                {
                    _4654 = draw.shadow.w == 3.0;
                }
                if (!_4654)
                {
                    _4653 = 1.0;
                    break;
                }
                float _4906 = 1.0 - _4669;
                float _4915 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4906));
                vec4 _4919 = vec4(garnet_varying0 + (_48 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4906))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4921 = _4919.w;
                vec3 _4923 = _4919.xyz / vec3(_4921);
                if (_4921 <= 0.0)
                {
                    _4654 = true;
                }
                else
                {
                    _4654 = any(greaterThan(abs(_4923.xy), vec2(0.99500000476837158203125)));
                }
                if (_4654)
                {
                    _4654 = true;
                }
                else
                {
                    _4654 = _4923.z < 0.0;
                }
                if (_4654)
                {
                    _4654 = true;
                }
                else
                {
                    _4654 = _4923.z > 1.0;
                }
                if (_4654)
                {
                    _4653 = 1.0;
                    break;
                }
                vec2 _5470 = (_4923.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5465 = vec2(_5470.x, 1.0 - _5470.y);
                }
                else
                {
                    _5465 = _5470;
                }
                uvec2 _5489 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4951 = vec2(1.0) / vec2(float(_5489.x), float(_5489.y));
                _4655 = 0;
                _4657 = 0.0;
                _4656 = 0;
                for (;;)
                {
                    if (!(_4655 < 8))
                    {
                        break;
                    }
                    float _5499 = float(_4655);
                    float _5505 = (_5499 * 2.3999631404876708984375) + _4671;
                    float _5512 = dot(textureLod(garnet_sampler1, clamp(_5465 + (((vec2(cos(_5505), sin(_5505)) * sqrt((_5499 + 0.5) * 0.125)) * 6.5) * _4951), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5512 < (_4923.z - _4915))
                    {
                        _4657 += _5512;
                        _4656++;
                    }
                    _4655++;
                    continue;
                }
                if (_4656 == 0)
                {
                    _4653 = 1.0;
                    break;
                }
                float _4990 = _4923.z;
                float _4999 = clamp(1.25 + (max(_4990 - (_4657 / float(_4656)), 0.0) * 140.0), 1.25, 8.5);
                _4655 = 0;
                _4658 = 0.0;
                for (;;)
                {
                    if (!(_4655 < 16))
                    {
                        break;
                    }
                    float _5515 = float(_4655);
                    float _5521 = (_5515 * 2.3999631404876708984375) + _4671;
                    if ((_4990 - _4915) > dot(textureLod(garnet_sampler1, clamp(_5465 + (((vec2(cos(_5521), sin(_5521)) * sqrt((_5515 + 0.5) * 0.0625)) * _4999) * _4951), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4657 = 1.0;
                    }
                    else
                    {
                        _4657 = 0.0;
                    }
                    _4655++;
                    _4658 += _4657;
                    continue;
                }
                _4653 = 1.0 - (draw.shadow.y * (_4658 * 0.0625));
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
                    _5529 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5529 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _5529, _2964, _2970).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2610 = ndlSun;
            float _2612 = microShadow;
            microShadow = _4653;
            ndlSun = _2612;
            shadowed = true;
            mainSunMask_1 = clamp((_2610 * _4653) * _2612, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2629 = max(dot(N, L), 0.0);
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
            nScale = (_2629 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += ((((rad * nScale) * microShadow) * ndlSun) * mix(1.0, ambientOcclusion, 0.449999988079071044921875));
        specTotal += (((((rad * _1352) * ((pow(max(dot(N, normalize(L + _325)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2629));
        continue;
    }
    vec3 diffuseBase = albedo * (1.0 - metallic);
    vec3 _5553 = garnet_varying0 - draw.environment.data[2].xyz;
    float _5557 = length(_5553);
    float _5565 = (draw.environment.data[1].w * _5557) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _5568 = _5553 / vec3(max(_5557, 9.9999999747524270787835121154785e-07));
    _5603 = false;
    vec3 _5604;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5603 = true;
            _5604 = draw.environment.data[1].xyz;
            break;
        }
        int _5605 = 0;
        vec3 _5606;
        for (;;)
        {
            bool _5623_ladder_break = false;
            do
            {
                if (!(_5605 < int(draw.environment.data[0].w)))
                {
                    _5623_ladder_break = true;
                    break;
                }
                int _5634 = 2 * _5605;
                int _5635 = 4 + _5634;
                if (draw.environment.data[_5635].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5606 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5606 = draw.environment.data[_5635].xyz;
                }
                float _5658 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5603 = true;
                _5604 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5634].xyz * draw.environment.data[3].y) * ((1.0 - _5658) / pow(max((1.0 + _5658) - ((2.0 * draw.environment.data[3].z) * dot(_5568, normalize(_5606))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5623_ladder_break = true;
                break;
            } while(false);
            if (_5623_ladder_break)
            {
                break;
            }
            _5605++;
            continue;
        }
        if (_5603)
        {
            break;
        }
        _5603 = true;
        _5604 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5594 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(diffuseBase * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), diffuseBase, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3219 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3219 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * ambientOcclusion) + direct)) + specTotal) + mappedEmission, _5604, vec3(1.0 - exp((-_5565) * _5565))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_5594) * _5594))) * alpha, alpha);
}

