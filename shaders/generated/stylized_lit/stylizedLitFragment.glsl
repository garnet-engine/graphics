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
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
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
    bool _4985 = false;
    vec3 _2567 = vec3(garnet_varying2, 1.0);
    float _2571 = dot(draw.uvU.xyz, _2567);
    float _2575 = dot(draw.uvV.xyz, _2567);
    vec2 _2564;
    if (draw.options.y > 0.0)
    {
        _2564 = vec2(_2571, 1.0 - _2575);
    }
    else
    {
        _2564 = vec2(_2571, _2575);
    }
    vec3 _2589 = dFdx(garnet_varying0);
    vec3 _2595 = dFdy(garnet_varying0);
    vec2 _2598 = dFdx(_2564);
    vec2 _2604 = dFdy(_2564);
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
        geomN = normalize(cross(_2589, _2595));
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
        vec3 _339 = cross(_2595, geomN);
        vec3 _341 = cross(geomN, _2589);
        vec3 T_1 = (_339 * _2598.x) + (_341 * _2604.x);
        vec3 B_1 = (_339 * _2598.y) + (_341 * _2604.y);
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
                vec2 _2622;
                if (draw.mapFlags.y < 0.0)
                {
                    _2622 = vec2(_2564.x, 1.0 - _2564.y);
                }
                else
                {
                    _2622 = _2564;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _2622, _2598, _2604).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2564;
                vec2 _2634;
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
                        _2634 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2634 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _2634, _2598, _2604).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _2646;
                if (draw.mapFlags.y < 0.0)
                {
                    _2646 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2646 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _2646, _2598, _2604).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2564;
            }
            vec2 _2658;
            if (draw.mapFlags.y < 0.0)
            {
                _2658 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2658 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _2658, _2598, _2604);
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
            curUV = _2564;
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
        curUV = _2564;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2598, _2604);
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
        vec4 _5094 = _554;
        _5094.x = _559.x;
        _5094.y = _559.y;
        _5094.z = _559.z;
        texel = _5094;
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
        vec2 _2672 = floor(_619);
        vec2 _2673 = fract(_619);
        vec2 _2678 = (_2673 * _2673) * (vec2(3.0) - (_2673 * 2.0));
        vec2 _2694 = fract(_2672 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2699 = _2694 + vec2(dot(_2694, _2694 + vec2(45.31999969482421875)));
        vec2 _2707 = fract((_2672 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2712 = _2707 + vec2(dot(_2707, _2707 + vec2(45.31999969482421875)));
        vec2 _2720 = fract((_2672 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2725 = _2720 + vec2(dot(_2720, _2720 + vec2(45.31999969482421875)));
        vec2 _2733 = fract((_2672 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2738 = _2733 + vec2(dot(_2733, _2733 + vec2(45.31999969482421875)));
        float _2686 = _2678.x;
        vec2 _675 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _2745 = floor(_675);
        vec2 _2746 = fract(_675);
        vec2 _2751 = (_2746 * _2746) * (vec2(3.0) - (_2746 * 2.0));
        vec2 _2767 = fract(_2745 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2772 = _2767 + vec2(dot(_2767, _2767 + vec2(45.31999969482421875)));
        vec2 _2780 = fract((_2745 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2785 = _2780 + vec2(dot(_2780, _2780 + vec2(45.31999969482421875)));
        vec2 _2793 = fract((_2745 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2798 = _2793 + vec2(dot(_2793, _2793 + vec2(45.31999969482421875)));
        vec2 _2806 = fract((_2745 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2811 = _2806 + vec2(dot(_2806, _2806 + vec2(45.31999969482421875)));
        float _2759 = _2751.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2699.x * _2699.y), fract(_2712.x * _2712.y), _2686), mix(fract(_2725.x * _2725.y), fract(_2738.x * _2738.y), _2686), _2678.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2772.x * _2772.y), fract(_2785.x * _2785.y), _2759), mix(fract(_2798.x * _2798.y), fract(_2811.x * _2811.y), _2759), _2751.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
    vec3 _5069 = garnet_varying0;
    vec3 _5070 = garnet_varying1;
    vec2 _5071 = garnet_varying2;
    vec2 _5073 = garnet_varying5;
    vec2 _5074 = garnet_varying6;
    vec2 _5075 = garnet_varying7;
    vec3 _2817;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2881 = abs(draw.lightmap.x) - 1.0;
            vec2 _2883;
            do
            {
                if (_2881 > 2.5)
                {
                    _2883 = _5075;
                    break;
                }
                if (_2881 > 1.5)
                {
                    _2883 = _5074;
                    break;
                }
                if (_2881 > 0.5)
                {
                    _2883 = _5073;
                    break;
                }
                _2883 = _5071;
                break;
            } while(false);
            vec2 _2867 = (_2883 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _2906;
            if (draw.lightmap.x < 0.0)
            {
                _2906 = vec2(_2867.x, 1.0 - _2867.y);
            }
            else
            {
                _2906 = _2867;
            }
            _2817 = texture(garnet_sampler10, _2906).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            vec3 _2818;
            if (dot(_5070, _5070) > 0.0)
            {
                _2818 = normalize(_5070);
            }
            else
            {
                _2818 = vec3(0.0, 1.0, 0.0);
            }
            int _2942 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2946 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2955 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2957 = _2942 - 1;
            int _2959 = _2946 - 1;
            vec3 _2962 = clamp((_5069 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_2955), float(_2957), float(_2959));
            int _2966 = clamp(int(floor(_2962.x)), 0, _2955);
            int _2970 = clamp(int(floor(_2962.y)), 0, _2957);
            int _2974 = clamp(int(floor(_2962.z)), 0, _2959);
            int _2976 = min((_2966 + 1), _2955);
            int _2978 = min((_2970 + 1), _2957);
            int _2980 = min((_2974 + 1), _2959);
            vec3 _2985 = _2962 - vec3(float(_2966), float(_2970), float(_2974));
            int _3011 = (_2974 * _2942) + _2970;
            int _3007;
            if (draw.probeGrid.z > 0.5)
            {
                _3007 = ((_2942 * _2946) - 1) - _3011;
            }
            else
            {
                _3007 = _3011;
            }
            int _3019 = _2966 * 7;
            vec4 _3024 = texelFetch(garnet_sampler11, ivec2(_3019, _3007), 0);
            vec4 _3031 = texelFetch(garnet_sampler11, ivec2(_3019 + 1, _3007), 0);
            vec4 _3038 = texelFetch(garnet_sampler11, ivec2(_3019 + 2, _3007), 0);
            vec4 _3045 = texelFetch(garnet_sampler11, ivec2(_3019 + 3, _3007), 0);
            vec4 _3052 = texelFetch(garnet_sampler11, ivec2(_3019 + 4, _3007), 0);
            vec4 _3059 = texelFetch(garnet_sampler11, ivec2(_3019 + 5, _3007), 0);
            float _3095 = 1.09254801273345947265625 * _2818.x;
            vec3 _3125 = max(((((((((_3024.xyz * 0.2820949852466583251953125) + (vec3(_3024.w, _3031.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3031.zw, _3038.x) * (0.48860299587249755859375 * _2818.z))) + (_3038.yzw * (0.48860299587249755859375 * _2818.x))) + (_3045.xyz * (_3095 * _2818.y))) + (vec3(_3045.w, _3052.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3052.zw, _3059.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3059.yzw * (_3095 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3019 + 6, _3007), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3130 = (_2974 * _2942) + _2970;
            int _3126;
            if (draw.probeGrid.z > 0.5)
            {
                _3126 = ((_2942 * _2946) - 1) - _3130;
            }
            else
            {
                _3126 = _3130;
            }
            int _3138 = _2976 * 7;
            vec4 _3143 = texelFetch(garnet_sampler11, ivec2(_3138, _3126), 0);
            vec4 _3150 = texelFetch(garnet_sampler11, ivec2(_3138 + 1, _3126), 0);
            vec4 _3157 = texelFetch(garnet_sampler11, ivec2(_3138 + 2, _3126), 0);
            vec4 _3164 = texelFetch(garnet_sampler11, ivec2(_3138 + 3, _3126), 0);
            vec4 _3171 = texelFetch(garnet_sampler11, ivec2(_3138 + 4, _3126), 0);
            vec4 _3178 = texelFetch(garnet_sampler11, ivec2(_3138 + 5, _3126), 0);
            float _3214 = 1.09254801273345947265625 * _2818.x;
            vec3 _3244 = max(((((((((_3143.xyz * 0.2820949852466583251953125) + (vec3(_3143.w, _3150.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3150.zw, _3157.x) * (0.48860299587249755859375 * _2818.z))) + (_3157.yzw * (0.48860299587249755859375 * _2818.x))) + (_3164.xyz * (_3214 * _2818.y))) + (vec3(_3164.w, _3171.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3171.zw, _3178.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3178.yzw * (_3214 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3138 + 6, _3126), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3249 = (_2974 * _2942) + _2978;
            int _3245;
            if (draw.probeGrid.z > 0.5)
            {
                _3245 = ((_2942 * _2946) - 1) - _3249;
            }
            else
            {
                _3245 = _3249;
            }
            int _3257 = _2966 * 7;
            vec4 _3262 = texelFetch(garnet_sampler11, ivec2(_3257, _3245), 0);
            vec4 _3269 = texelFetch(garnet_sampler11, ivec2(_3257 + 1, _3245), 0);
            vec4 _3276 = texelFetch(garnet_sampler11, ivec2(_3257 + 2, _3245), 0);
            vec4 _3283 = texelFetch(garnet_sampler11, ivec2(_3257 + 3, _3245), 0);
            vec4 _3290 = texelFetch(garnet_sampler11, ivec2(_3257 + 4, _3245), 0);
            vec4 _3297 = texelFetch(garnet_sampler11, ivec2(_3257 + 5, _3245), 0);
            float _3333 = 1.09254801273345947265625 * _2818.x;
            vec3 _3363 = max(((((((((_3262.xyz * 0.2820949852466583251953125) + (vec3(_3262.w, _3269.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3269.zw, _3276.x) * (0.48860299587249755859375 * _2818.z))) + (_3276.yzw * (0.48860299587249755859375 * _2818.x))) + (_3283.xyz * (_3333 * _2818.y))) + (vec3(_3283.w, _3290.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3290.zw, _3297.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3297.yzw * (_3333 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3257 + 6, _3245), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3368 = (_2974 * _2942) + _2978;
            int _3364;
            if (draw.probeGrid.z > 0.5)
            {
                _3364 = ((_2942 * _2946) - 1) - _3368;
            }
            else
            {
                _3364 = _3368;
            }
            int _3376 = _2976 * 7;
            vec4 _3381 = texelFetch(garnet_sampler11, ivec2(_3376, _3364), 0);
            vec4 _3388 = texelFetch(garnet_sampler11, ivec2(_3376 + 1, _3364), 0);
            vec4 _3395 = texelFetch(garnet_sampler11, ivec2(_3376 + 2, _3364), 0);
            vec4 _3402 = texelFetch(garnet_sampler11, ivec2(_3376 + 3, _3364), 0);
            vec4 _3409 = texelFetch(garnet_sampler11, ivec2(_3376 + 4, _3364), 0);
            vec4 _3416 = texelFetch(garnet_sampler11, ivec2(_3376 + 5, _3364), 0);
            float _3452 = 1.09254801273345947265625 * _2818.x;
            vec3 _3482 = max(((((((((_3381.xyz * 0.2820949852466583251953125) + (vec3(_3381.w, _3388.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3388.zw, _3395.x) * (0.48860299587249755859375 * _2818.z))) + (_3395.yzw * (0.48860299587249755859375 * _2818.x))) + (_3402.xyz * (_3452 * _2818.y))) + (vec3(_3402.w, _3409.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3409.zw, _3416.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3416.yzw * (_3452 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3376 + 6, _3364), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3487 = (_2980 * _2942) + _2970;
            int _3483;
            if (draw.probeGrid.z > 0.5)
            {
                _3483 = ((_2942 * _2946) - 1) - _3487;
            }
            else
            {
                _3483 = _3487;
            }
            int _3495 = _2966 * 7;
            vec4 _3500 = texelFetch(garnet_sampler11, ivec2(_3495, _3483), 0);
            vec4 _3507 = texelFetch(garnet_sampler11, ivec2(_3495 + 1, _3483), 0);
            vec4 _3514 = texelFetch(garnet_sampler11, ivec2(_3495 + 2, _3483), 0);
            vec4 _3521 = texelFetch(garnet_sampler11, ivec2(_3495 + 3, _3483), 0);
            vec4 _3528 = texelFetch(garnet_sampler11, ivec2(_3495 + 4, _3483), 0);
            vec4 _3535 = texelFetch(garnet_sampler11, ivec2(_3495 + 5, _3483), 0);
            float _3571 = 1.09254801273345947265625 * _2818.x;
            vec3 _3601 = max(((((((((_3500.xyz * 0.2820949852466583251953125) + (vec3(_3500.w, _3507.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3507.zw, _3514.x) * (0.48860299587249755859375 * _2818.z))) + (_3514.yzw * (0.48860299587249755859375 * _2818.x))) + (_3521.xyz * (_3571 * _2818.y))) + (vec3(_3521.w, _3528.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3528.zw, _3535.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3535.yzw * (_3571 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3495 + 6, _3483), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3606 = (_2980 * _2942) + _2970;
            int _3602;
            if (draw.probeGrid.z > 0.5)
            {
                _3602 = ((_2942 * _2946) - 1) - _3606;
            }
            else
            {
                _3602 = _3606;
            }
            int _3614 = _2976 * 7;
            vec4 _3619 = texelFetch(garnet_sampler11, ivec2(_3614, _3602), 0);
            vec4 _3626 = texelFetch(garnet_sampler11, ivec2(_3614 + 1, _3602), 0);
            vec4 _3633 = texelFetch(garnet_sampler11, ivec2(_3614 + 2, _3602), 0);
            vec4 _3640 = texelFetch(garnet_sampler11, ivec2(_3614 + 3, _3602), 0);
            vec4 _3647 = texelFetch(garnet_sampler11, ivec2(_3614 + 4, _3602), 0);
            vec4 _3654 = texelFetch(garnet_sampler11, ivec2(_3614 + 5, _3602), 0);
            float _3690 = 1.09254801273345947265625 * _2818.x;
            vec3 _3720 = max(((((((((_3619.xyz * 0.2820949852466583251953125) + (vec3(_3619.w, _3626.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3626.zw, _3633.x) * (0.48860299587249755859375 * _2818.z))) + (_3633.yzw * (0.48860299587249755859375 * _2818.x))) + (_3640.xyz * (_3690 * _2818.y))) + (vec3(_3640.w, _3647.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3647.zw, _3654.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3654.yzw * (_3690 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3614 + 6, _3602), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3725 = (_2980 * _2942) + _2978;
            int _3721;
            if (draw.probeGrid.z > 0.5)
            {
                _3721 = ((_2942 * _2946) - 1) - _3725;
            }
            else
            {
                _3721 = _3725;
            }
            int _3733 = _2966 * 7;
            vec4 _3738 = texelFetch(garnet_sampler11, ivec2(_3733, _3721), 0);
            vec4 _3745 = texelFetch(garnet_sampler11, ivec2(_3733 + 1, _3721), 0);
            vec4 _3752 = texelFetch(garnet_sampler11, ivec2(_3733 + 2, _3721), 0);
            vec4 _3759 = texelFetch(garnet_sampler11, ivec2(_3733 + 3, _3721), 0);
            vec4 _3766 = texelFetch(garnet_sampler11, ivec2(_3733 + 4, _3721), 0);
            vec4 _3773 = texelFetch(garnet_sampler11, ivec2(_3733 + 5, _3721), 0);
            float _3809 = 1.09254801273345947265625 * _2818.x;
            vec3 _3839 = max(((((((((_3738.xyz * 0.2820949852466583251953125) + (vec3(_3738.w, _3745.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3745.zw, _3752.x) * (0.48860299587249755859375 * _2818.z))) + (_3752.yzw * (0.48860299587249755859375 * _2818.x))) + (_3759.xyz * (_3809 * _2818.y))) + (vec3(_3759.w, _3766.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3766.zw, _3773.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3773.yzw * (_3809 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3733 + 6, _3721), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            int _3844 = (_2980 * _2942) + _2978;
            int _3840;
            if (draw.probeGrid.z > 0.5)
            {
                _3840 = ((_2942 * _2946) - 1) - _3844;
            }
            else
            {
                _3840 = _3844;
            }
            int _3852 = _2976 * 7;
            vec4 _3857 = texelFetch(garnet_sampler11, ivec2(_3852, _3840), 0);
            vec4 _3864 = texelFetch(garnet_sampler11, ivec2(_3852 + 1, _3840), 0);
            vec4 _3871 = texelFetch(garnet_sampler11, ivec2(_3852 + 2, _3840), 0);
            vec4 _3878 = texelFetch(garnet_sampler11, ivec2(_3852 + 3, _3840), 0);
            vec4 _3885 = texelFetch(garnet_sampler11, ivec2(_3852 + 4, _3840), 0);
            vec4 _3892 = texelFetch(garnet_sampler11, ivec2(_3852 + 5, _3840), 0);
            float _3928 = 1.09254801273345947265625 * _2818.x;
            vec3 _3958 = max(((((((((_3857.xyz * 0.2820949852466583251953125) + (vec3(_3857.w, _3864.xy) * (0.48860299587249755859375 * _2818.y))) + (vec3(_3864.zw, _3871.x) * (0.48860299587249755859375 * _2818.z))) + (_3871.yzw * (0.48860299587249755859375 * _2818.x))) + (_3878.xyz * (_3928 * _2818.y))) + (vec3(_3878.w, _3885.xy) * ((1.09254801273345947265625 * _2818.y) * _2818.z))) + (vec3(_3885.zw, _3892.x) * (0.3153919875621795654296875 * (((3.0 * _2818.z) * _2818.z) - 1.0)))) + (_3892.yzw * (_3928 * _2818.z))) + (texelFetch(garnet_sampler11, ivec2(_3852 + 6, _3840), 0).xyz * (0.546274006366729736328125 * ((_2818.x * _2818.x) - (_2818.y * _2818.y)))), vec3(0.0));
            vec3 _2995 = vec3(_2985.x);
            vec3 _3001 = vec3(_2985.y);
            _2817 = mix(mix(mix(_3125, _3244, _2995), mix(_3363, _3482, _2995), _3001), mix(mix(_3601, _3720, _2995), mix(_3839, _3958, _2995), _3001), vec3(_2985.z));
            break;
        }
        _2817 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3966 = int(draw.environment.data[0].w);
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
    vec3 _3967;
    float _3968;
    float _4035;
    bool _4036;
    int _4037;
    int _4038;
    float _4039;
    float _4040;
    mat4 _4041;
    bool _4042;
    bool _4043;
    bool _4044;
    float _4045;
    mat4 _4046;
    float _4442;
    bool _4443;
    float _4645;
    bool _4646;
    vec2 _4847;
    vec2 _4911;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3966)
        {
            break;
        }
        int _3971 = 2 * i;
        int _3972 = 4 + _3971;
        bool _3977 = draw.environment.data[_3972].w > 0.0;
        if (_3977)
        {
            _3967 = draw.environment.data[_3972].xyz - garnet_varying0;
        }
        else
        {
            _3967 = draw.environment.data[_3972].xyz;
        }
        float _3986 = max(length(_3967), 9.9999999747524270787835121154785e-07);
        vec3 L = _3967 / vec3(_3986);
        if (_3977)
        {
            _3968 = max(1.0 - (_3986 / draw.environment.data[_3972].w), 0.0);
        }
        else
        {
            _3968 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3968 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3971].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _3971].xyz * _3968) * _3968;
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
                float _4051 = clamp(dot(_45, L), 0.0, 1.0);
                float _4053 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4036 = true;
                }
                else
                {
                    _4036 = draw.shadow.w == 5.0;
                }
                if (_4036)
                {
                    int _4071 = int(draw.cascadeShadow.data[13].x);
                    if (_4071 < 2)
                    {
                        _4035 = 1.0;
                        break;
                    }
                    mat4 _4432 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _4436 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _4440 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4102 = 1.0 - _4051;
                    vec3 _4106 = garnet_varying0 + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4102)));
                    _4037 = 0;
                    for (;;)
                    {
                        if (!(_4037 < 3))
                        {
                            _4038 = -1;
                            _4039 = 0.0;
                            break;
                        }
                        if (_4037 >= _4071)
                        {
                            _4038 = -1;
                            _4039 = 0.0;
                            break;
                        }
                        if (_4037 == 0)
                        {
                            _4041 = _4432;
                        }
                        else
                        {
                            if (_4037 == 1)
                            {
                                _4041 = _4436;
                            }
                            else
                            {
                                _4041 = _4440;
                            }
                        }
                        vec4 _4131 = vec4(_4106, 1.0) * _4041;
                        float _4133 = _4131.w;
                        vec3 _4135 = _4131.xyz / vec3(_4133);
                        if (_4133 > 0.0)
                        {
                            _4036 = abs(_4135.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4036 = false;
                        }
                        if (_4036)
                        {
                            _4042 = abs(_4135.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4042 = false;
                        }
                        if (_4042)
                        {
                            _4043 = _4135.z >= 0.0;
                        }
                        else
                        {
                            _4043 = false;
                        }
                        if (_4043)
                        {
                            _4044 = _4135.z <= 1.0;
                        }
                        else
                        {
                            _4044 = false;
                        }
                        if (_4044)
                        {
                            _4038 = _4037;
                            _4039 = max(abs(_4135.x), abs(_4135.y));
                            break;
                        }
                        _4037++;
                        continue;
                    }
                    if (_4038 < 0)
                    {
                        _4035 = 1.0;
                        break;
                    }
                    float _4185 = draw.cascadeShadow.data[14].z / float(_4071);
                    float _4190 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4102));
                    bool _4194 = _4038 == 0;
                    if (_4194)
                    {
                        _4040 = 1.0;
                    }
                    else
                    {
                        if (_4038 == 1)
                        {
                            _4040 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4040 = 3.0;
                        }
                    }
                    float _4204 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4102);
                    if (_4194)
                    {
                        _4041 = _4432;
                    }
                    else
                    {
                        if (_4038 == 1)
                        {
                            _4041 = _4436;
                        }
                        else
                        {
                            _4041 = _4440;
                        }
                    }
                    vec4 _4224 = vec4(draw.cascadeShadow.data[14].x + (float(_4038) * _4185), draw.cascadeShadow.data[14].y, _4185, draw.cascadeShadow.data[14].w);
                    float _4226 = _4190 * _4040;
                    do
                    {
                        vec4 _4454 = vec4(garnet_varying0 + (_45 * (_4204 * _4040)), 1.0) * _4041;
                        float _4456 = _4454.w;
                        vec3 _4458 = _4454.xyz / vec3(_4456);
                        if (_4456 <= 0.0)
                        {
                            _4443 = true;
                        }
                        else
                        {
                            _4443 = any(greaterThan(abs(_4458.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_4443)
                        {
                            _4443 = true;
                        }
                        else
                        {
                            _4443 = _4458.z < 0.0;
                        }
                        if (_4443)
                        {
                            _4443 = true;
                        }
                        else
                        {
                            _4443 = _4458.z > 1.0;
                        }
                        if (_4443)
                        {
                            _4442 = 1.0;
                            break;
                        }
                        uvec2 _4604 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _4611 = vec2(float(_4604.x), float(_4604.y));
                        vec2 _4484 = _4224.zw * _4611;
                        vec2 _4489 = ((_4458.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4484;
                        int _4444 = 0;
                        float _4446 = 0.0;
                        int _4445 = 0;
                        for (;;)
                        {
                            if (!(_4444 < 8))
                            {
                                break;
                            }
                            float _4614 = float(_4444);
                            float _4620 = (_4614 * 2.3999631404876708984375) + _4053;
                            vec2 _4510 = _4224.xy + (clamp(_4489 + ((vec2(cos(_4620), sin(_4620)) * sqrt((_4614 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4484 - vec2(0.5)) / _4611);
                            float _4512 = _4510.y;
                            _4510.y = mix(_4512, 1.0 - _4512, draw.options.z);
                            float _4627 = dot(textureLod(garnet_sampler1, _4510, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4627 < (_4458.z - _4226))
                            {
                                _4446 += _4627;
                                _4445++;
                            }
                            _4444++;
                            continue;
                        }
                        if (_4445 == 0)
                        {
                            _4442 = 1.0;
                            break;
                        }
                        float _4544 = _4458.z;
                        float _4549 = clamp(1.14999997615814208984375 + (max(_4544 - (_4446 / float(_4445)), 0.0) * (130.0 / _4040)), 1.14999997615814208984375, 7.5);
                        _4444 = 0;
                        float _4448 = 0.0;
                        for (;;)
                        {
                            if (!(_4444 < 16))
                            {
                                break;
                            }
                            float _4630 = float(_4444);
                            float _4636 = (_4630 * 2.3999631404876708984375) + _4053;
                            vec2 _4567 = _4224.xy + (clamp(_4489 + ((vec2(cos(_4636), sin(_4636)) * sqrt((_4630 + 0.5) * 0.0625)) * _4549), vec2(0.5), _4484 - vec2(0.5)) / _4611);
                            float _4569 = _4567.y;
                            _4567.y = mix(_4569, 1.0 - _4569, draw.options.z);
                            if ((_4544 - _4226) > dot(textureLod(garnet_sampler1, _4567, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4446 = 1.0;
                            }
                            else
                            {
                                _4446 = 0.0;
                            }
                            _4444++;
                            _4448 += _4446;
                            continue;
                        }
                        _4442 = 1.0 - (draw.cascadeShadow.data[13].z * (_4448 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4036 = (_4038 + 1) < _4071;
                    }
                    else
                    {
                        _4036 = false;
                    }
                    if (_4036)
                    {
                        float _4245 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4039);
                        if (_4245 > 0.0)
                        {
                            int _4249 = _4038 + 1;
                            bool _4250 = _4249 == 1;
                            if (_4250)
                            {
                                _4045 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4045 = 3.0;
                            }
                            if (_4250)
                            {
                                _4046 = _4436;
                            }
                            else
                            {
                                _4046 = _4440;
                            }
                            vec4 _4264 = vec4(draw.cascadeShadow.data[14].x + (float(_4249) * _4185), draw.cascadeShadow.data[14].y, _4185, draw.cascadeShadow.data[14].w);
                            float _4266 = _4190 * _4045;
                            do
                            {
                                vec4 _4657 = vec4(garnet_varying0 + (_45 * (_4204 * _4045)), 1.0) * _4046;
                                float _4659 = _4657.w;
                                vec3 _4661 = _4657.xyz / vec3(_4659);
                                if (_4659 <= 0.0)
                                {
                                    _4646 = true;
                                }
                                else
                                {
                                    _4646 = any(greaterThan(abs(_4661.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_4646)
                                {
                                    _4646 = true;
                                }
                                else
                                {
                                    _4646 = _4661.z < 0.0;
                                }
                                if (_4646)
                                {
                                    _4646 = true;
                                }
                                else
                                {
                                    _4646 = _4661.z > 1.0;
                                }
                                if (_4646)
                                {
                                    _4645 = 1.0;
                                    break;
                                }
                                uvec2 _4807 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _4814 = vec2(float(_4807.x), float(_4807.y));
                                vec2 _4687 = _4264.zw * _4814;
                                vec2 _4692 = ((_4661.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4687;
                                int _4647 = 0;
                                float _4649 = 0.0;
                                int _4648 = 0;
                                for (;;)
                                {
                                    if (!(_4647 < 8))
                                    {
                                        break;
                                    }
                                    float _4817 = float(_4647);
                                    float _4823 = (_4817 * 2.3999631404876708984375) + _4053;
                                    vec2 _4713 = _4264.xy + (clamp(_4692 + ((vec2(cos(_4823), sin(_4823)) * sqrt((_4817 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4687 - vec2(0.5)) / _4814);
                                    float _4715 = _4713.y;
                                    _4713.y = mix(_4715, 1.0 - _4715, draw.options.z);
                                    float _4830 = dot(textureLod(garnet_sampler1, _4713, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4830 < (_4661.z - _4266))
                                    {
                                        _4649 += _4830;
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
                                float _4747 = _4661.z;
                                float _4752 = clamp(1.14999997615814208984375 + (max(_4747 - (_4649 / float(_4648)), 0.0) * (130.0 / _4045)), 1.14999997615814208984375, 7.5);
                                _4647 = 0;
                                float _4651 = 0.0;
                                for (;;)
                                {
                                    if (!(_4647 < 16))
                                    {
                                        break;
                                    }
                                    float _4833 = float(_4647);
                                    float _4839 = (_4833 * 2.3999631404876708984375) + _4053;
                                    vec2 _4770 = _4264.xy + (clamp(_4692 + ((vec2(cos(_4839), sin(_4839)) * sqrt((_4833 + 0.5) * 0.0625)) * _4752), vec2(0.5), _4687 - vec2(0.5)) / _4814);
                                    float _4772 = _4770.y;
                                    _4770.y = mix(_4772, 1.0 - _4772, draw.options.z);
                                    if ((_4747 - _4266) > dot(textureLod(garnet_sampler1, _4770, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4649 = 1.0;
                                    }
                                    else
                                    {
                                        _4649 = 0.0;
                                    }
                                    _4647++;
                                    _4651 += _4649;
                                    continue;
                                }
                                _4645 = 1.0 - (draw.cascadeShadow.data[13].z * (_4651 * 0.0625));
                                break;
                            } while(false);
                            _4035 = mix(_4442, _4645, _4245);
                            break;
                        }
                    }
                    _4035 = _4442;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4036 = true;
                }
                else
                {
                    _4036 = draw.shadow.w == 3.0;
                }
                if (!_4036)
                {
                    _4035 = 1.0;
                    break;
                }
                float _4288 = 1.0 - _4051;
                float _4297 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4288));
                vec4 _4301 = vec4(garnet_varying0 + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4288))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4303 = _4301.w;
                vec3 _4305 = _4301.xyz / vec3(_4303);
                if (_4303 <= 0.0)
                {
                    _4036 = true;
                }
                else
                {
                    _4036 = any(greaterThan(abs(_4305.xy), vec2(0.99500000476837158203125)));
                }
                if (_4036)
                {
                    _4036 = true;
                }
                else
                {
                    _4036 = _4305.z < 0.0;
                }
                if (_4036)
                {
                    _4036 = true;
                }
                else
                {
                    _4036 = _4305.z > 1.0;
                }
                if (_4036)
                {
                    _4035 = 1.0;
                    break;
                }
                vec2 _4852 = (_4305.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4847 = vec2(_4852.x, 1.0 - _4852.y);
                }
                else
                {
                    _4847 = _4852;
                }
                uvec2 _4871 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4333 = vec2(1.0) / vec2(float(_4871.x), float(_4871.y));
                _4037 = 0;
                _4039 = 0.0;
                _4038 = 0;
                for (;;)
                {
                    if (!(_4037 < 8))
                    {
                        break;
                    }
                    float _4881 = float(_4037);
                    float _4887 = (_4881 * 2.3999631404876708984375) + _4053;
                    float _4894 = dot(textureLod(garnet_sampler1, clamp(_4847 + (((vec2(cos(_4887), sin(_4887)) * sqrt((_4881 + 0.5) * 0.125)) * 6.5) * _4333), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4894 < (_4305.z - _4297))
                    {
                        _4039 += _4894;
                        _4038++;
                    }
                    _4037++;
                    continue;
                }
                if (_4038 == 0)
                {
                    _4035 = 1.0;
                    break;
                }
                float _4372 = _4305.z;
                float _4381 = clamp(1.25 + (max(_4372 - (_4039 / float(_4038)), 0.0) * 140.0), 1.25, 8.5);
                _4037 = 0;
                _4040 = 0.0;
                for (;;)
                {
                    if (!(_4037 < 16))
                    {
                        break;
                    }
                    float _4897 = float(_4037);
                    float _4903 = (_4897 * 2.3999631404876708984375) + _4053;
                    if ((_4372 - _4297) > dot(textureLod(garnet_sampler1, clamp(_4847 + (((vec2(cos(_4903), sin(_4903)) * sqrt((_4897 + 0.5) * 0.0625)) * _4381) * _4333), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4039 = 1.0;
                    }
                    else
                    {
                        _4039 = 0.0;
                    }
                    _4037++;
                    _4040 += _4039;
                    continue;
                }
                _4035 = 1.0 - (draw.shadow.y * (_4040 * 0.0625));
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
                    _4911 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _4911 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _4911, _2598, _2604).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2247 = ndlSun;
            float _2249 = microShadow;
            microShadow = _4035;
            ndlSun = _2249;
            shadowed = true;
            mainSunMask_1 = clamp((_2247 * _4035) * _2249, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2266 = max(dot(N, L), 0.0);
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
            nScale = (_2266 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _302)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2266));
        continue;
    }
    vec3 _4935 = garnet_varying0 - draw.environment.data[2].xyz;
    float _4939 = length(_4935);
    float _4947 = (draw.environment.data[1].w * _4939) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _4950 = _4935 / vec3(max(_4939, 9.9999999747524270787835121154785e-07));
    _4985 = false;
    vec3 _4986;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4985 = true;
            _4986 = draw.environment.data[1].xyz;
            break;
        }
        int _4987 = 0;
        vec3 _4988;
        for (;;)
        {
            bool _5005_ladder_break = false;
            do
            {
                if (!(_4987 < int(draw.environment.data[0].w)))
                {
                    _5005_ladder_break = true;
                    break;
                }
                int _5016 = 2 * _4987;
                int _5017 = 4 + _5016;
                if (draw.environment.data[_5017].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4988 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4988 = draw.environment.data[_5017].xyz;
                }
                float _5040 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4985 = true;
                _4986 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5016].xyz * draw.environment.data[3].y) * ((1.0 - _5040) / pow(max((1.0 + _5040) - ((2.0 * draw.environment.data[3].z) * dot(_4950, normalize(_4988))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5005_ladder_break = true;
                break;
            } while(false);
            if (_5005_ladder_break)
            {
                break;
            }
            _4987++;
            continue;
        }
        if (_4985)
        {
            break;
        }
        _4985 = true;
        _4986 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4976 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2817 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2817 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _4986, vec3(1.0 - exp((-_4947) * _4947))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_4976) * _4976))) * alpha, alpha);
}

