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
    bool _5117 = false;
    vec3 _2646 = vec3(garnet_varying2, 1.0);
    float _2650 = dot(draw.uvU.xyz, _2646);
    float _2654 = dot(draw.uvV.xyz, _2646);
    vec2 _2643;
    if (draw.options.y > 0.0)
    {
        _2643 = vec2(_2650, 1.0 - _2654);
    }
    else
    {
        _2643 = vec2(_2650, _2654);
    }
    vec3 _2668 = dFdx(garnet_varying0);
    vec3 _2674 = dFdy(garnet_varying0);
    vec2 _2677 = dFdx(_2643);
    vec2 _2683 = dFdy(_2643);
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
        geomN = normalize(cross(_2668, _2674));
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
        vec3 _339 = cross(_2674, geomN);
        vec3 _341 = cross(geomN, _2668);
        vec3 T_1 = (_339 * _2677.x) + (_341 * _2683.x);
        vec3 B_1 = (_339 * _2677.y) + (_341 * _2683.y);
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
                vec2 _2701;
                if (draw.mapFlags.y < 0.0)
                {
                    _2701 = vec2(_2643.x, 1.0 - _2643.y);
                }
                else
                {
                    _2701 = _2643;
                }
                mapDepth = 1.0 - textureGrad(garnet_sampler4, _2701, _2677, _2683).w;
                i = 0;
                curLayer = 0.0;
                curUV = _2643;
                vec2 _2713;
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
                        _2713 = vec2(curUV_1.x, 1.0 - curUV_1.y);
                    }
                    else
                    {
                        _2713 = curUV_1;
                    }
                    mapDepth = 1.0 - textureGrad(garnet_sampler4, _2713, _2677, _2683).w;
                    i++;
                    curLayer += 0.16666667163372039794921875;
                    curUV = curUV_1;
                    continue;
                }
                vec2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                vec2 _2725;
                if (draw.mapFlags.y < 0.0)
                {
                    _2725 = vec2(prevUV.x, 1.0 - prevUV.y);
                }
                else
                {
                    _2725 = prevUV;
                }
                curUV = mix(curUV, prevUV, vec2(clamp(afterD / max(afterD - (1.16666662693023681640625 - (textureGrad(garnet_sampler4, _2725, _2677, _2683).w + curLayer)), 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
            }
            else
            {
                curUV = _2643;
            }
            vec2 _2737;
            if (draw.mapFlags.y < 0.0)
            {
                _2737 = vec2(curUV.x, 1.0 - curUV.y);
            }
            else
            {
                _2737 = curUV;
            }
            vec4 _sampled = textureGrad(garnet_sampler4, _2737, _2677, _2683);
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
            curUV = _2643;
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
        curUV = _2643;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0;
        curLayer = 0.5;
        T = vec3(1.0, 0.0, 0.0);
        B = vec3(0.0, 0.0, 1.0);
    }
    vec4 texel = textureGrad(garnet_sampler0, curUV, _2677, _2683);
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
        vec4 _5226 = _554;
        _5226.x = _559.x;
        _5226.y = _559.y;
        _5226.z = _559.z;
        texel = _5226;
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
        vec2 _2751 = floor(_619);
        vec2 _2752 = fract(_619);
        vec2 _2757 = (_2752 * _2752) * (vec2(3.0) - (_2752 * 2.0));
        vec2 _2773 = fract(_2751 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2778 = _2773 + vec2(dot(_2773, _2773 + vec2(45.31999969482421875)));
        vec2 _2786 = fract((_2751 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2791 = _2786 + vec2(dot(_2786, _2786 + vec2(45.31999969482421875)));
        vec2 _2799 = fract((_2751 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2804 = _2799 + vec2(dot(_2799, _2799 + vec2(45.31999969482421875)));
        vec2 _2812 = fract((_2751 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2817 = _2812 + vec2(dot(_2812, _2812 + vec2(45.31999969482421875)));
        float _2765 = _2757.x;
        vec2 _675 = (garnet_varying0.xz * 0.3400000035762786865234375) - vec2(garnet_varying0.y * 0.2800000011920928955078125, 7.30000019073486328125);
        vec2 _2824 = floor(_675);
        vec2 _2825 = fract(_675);
        vec2 _2830 = (_2825 * _2825) * (vec2(3.0) - (_2825 * 2.0));
        vec2 _2846 = fract(_2824 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2851 = _2846 + vec2(dot(_2846, _2846 + vec2(45.31999969482421875)));
        vec2 _2859 = fract((_2824 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2864 = _2859 + vec2(dot(_2859, _2859 + vec2(45.31999969482421875)));
        vec2 _2872 = fract((_2824 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2877 = _2872 + vec2(dot(_2872, _2872 + vec2(45.31999969482421875)));
        vec2 _2885 = fract((_2824 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2890 = _2885 + vec2(dot(_2885, _2885 + vec2(45.31999969482421875)));
        float _2838 = _2830.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2778.x * _2778.y), fract(_2791.x * _2791.y), _2765), mix(fract(_2804.x * _2804.y), fract(_2817.x * _2817.y), _2765), _2757.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2851.x * _2851.y), fract(_2864.x * _2864.y), _2838), mix(fract(_2877.x * _2877.y), fract(_2890.x * _2890.y), _2838), _2830.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.39999997615814208984375));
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
    vec3 _5201 = garnet_varying0;
    vec3 _5202 = garnet_varying1;
    vec2 _5203 = garnet_varying2;
    vec2 _5205 = garnet_varying5;
    vec2 _5206 = garnet_varying6;
    vec2 _5207 = garnet_varying7;
    vec3 _2896;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2983 = abs(draw.lightmap.x) - 1.0;
            vec2 _2985;
            do
            {
                if (_2983 > 2.5)
                {
                    _2985 = _5207;
                    break;
                }
                if (_2983 > 1.5)
                {
                    _2985 = _5206;
                    break;
                }
                if (_2983 > 0.5)
                {
                    _2985 = _5205;
                    break;
                }
                _2985 = _5203;
                break;
            } while(false);
            vec2 _2969 = (_2985 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _3008;
            if (draw.lightmap.x < 0.0)
            {
                _3008 = vec2(_2969.x, 1.0 - _2969.y);
            }
            else
            {
                _3008 = _2969;
            }
            _2896 = texture(garnet_sampler10, _3008).xyz * draw.lightmap.y;
            break;
        }
        vec3 _2897;
        if (dot(_5202, _5202) > 0.0)
        {
            _2897 = normalize(_5202);
        }
        else
        {
            _2897 = vec3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _3044 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3048 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3057 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3059 = _3044 - 1;
            int _3061 = _3048 - 1;
            vec3 _3064 = clamp((_5201 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_3057), float(_3059), float(_3061));
            int _3068 = clamp(int(floor(_3064.x)), 0, _3057);
            int _3072 = clamp(int(floor(_3064.y)), 0, _3059);
            int _3076 = clamp(int(floor(_3064.z)), 0, _3061);
            int _3078 = min((_3068 + 1), _3057);
            int _3080 = min((_3072 + 1), _3059);
            int _3082 = min((_3076 + 1), _3061);
            vec3 _3087 = _3064 - vec3(float(_3068), float(_3072), float(_3076));
            int _3113 = (_3076 * _3044) + _3072;
            int _3109;
            if (draw.probeGrid.z > 0.5)
            {
                _3109 = ((_3044 * _3048) - 1) - _3113;
            }
            else
            {
                _3109 = _3113;
            }
            int _3121 = _3068 * 7;
            vec4 _3126 = texelFetch(garnet_sampler11, ivec2(_3121, _3109), 0);
            vec4 _3133 = texelFetch(garnet_sampler11, ivec2(_3121 + 1, _3109), 0);
            vec4 _3140 = texelFetch(garnet_sampler11, ivec2(_3121 + 2, _3109), 0);
            vec4 _3147 = texelFetch(garnet_sampler11, ivec2(_3121 + 3, _3109), 0);
            vec4 _3154 = texelFetch(garnet_sampler11, ivec2(_3121 + 4, _3109), 0);
            vec4 _3161 = texelFetch(garnet_sampler11, ivec2(_3121 + 5, _3109), 0);
            float _3197 = 1.09254801273345947265625 * _2897.x;
            vec3 _3227 = max(((((((((_3126.xyz * 0.2820949852466583251953125) + (vec3(_3126.w, _3133.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3133.zw, _3140.x) * (0.48860299587249755859375 * _2897.z))) + (_3140.yzw * (0.48860299587249755859375 * _2897.x))) + (_3147.xyz * (_3197 * _2897.y))) + (vec3(_3147.w, _3154.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3154.zw, _3161.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3161.yzw * (_3197 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3121 + 6, _3109), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3232 = (_3076 * _3044) + _3072;
            int _3228;
            if (draw.probeGrid.z > 0.5)
            {
                _3228 = ((_3044 * _3048) - 1) - _3232;
            }
            else
            {
                _3228 = _3232;
            }
            int _3240 = _3078 * 7;
            vec4 _3245 = texelFetch(garnet_sampler11, ivec2(_3240, _3228), 0);
            vec4 _3252 = texelFetch(garnet_sampler11, ivec2(_3240 + 1, _3228), 0);
            vec4 _3259 = texelFetch(garnet_sampler11, ivec2(_3240 + 2, _3228), 0);
            vec4 _3266 = texelFetch(garnet_sampler11, ivec2(_3240 + 3, _3228), 0);
            vec4 _3273 = texelFetch(garnet_sampler11, ivec2(_3240 + 4, _3228), 0);
            vec4 _3280 = texelFetch(garnet_sampler11, ivec2(_3240 + 5, _3228), 0);
            float _3316 = 1.09254801273345947265625 * _2897.x;
            vec3 _3346 = max(((((((((_3245.xyz * 0.2820949852466583251953125) + (vec3(_3245.w, _3252.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3252.zw, _3259.x) * (0.48860299587249755859375 * _2897.z))) + (_3259.yzw * (0.48860299587249755859375 * _2897.x))) + (_3266.xyz * (_3316 * _2897.y))) + (vec3(_3266.w, _3273.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3273.zw, _3280.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3280.yzw * (_3316 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3240 + 6, _3228), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3351 = (_3076 * _3044) + _3080;
            int _3347;
            if (draw.probeGrid.z > 0.5)
            {
                _3347 = ((_3044 * _3048) - 1) - _3351;
            }
            else
            {
                _3347 = _3351;
            }
            int _3359 = _3068 * 7;
            vec4 _3364 = texelFetch(garnet_sampler11, ivec2(_3359, _3347), 0);
            vec4 _3371 = texelFetch(garnet_sampler11, ivec2(_3359 + 1, _3347), 0);
            vec4 _3378 = texelFetch(garnet_sampler11, ivec2(_3359 + 2, _3347), 0);
            vec4 _3385 = texelFetch(garnet_sampler11, ivec2(_3359 + 3, _3347), 0);
            vec4 _3392 = texelFetch(garnet_sampler11, ivec2(_3359 + 4, _3347), 0);
            vec4 _3399 = texelFetch(garnet_sampler11, ivec2(_3359 + 5, _3347), 0);
            float _3435 = 1.09254801273345947265625 * _2897.x;
            vec3 _3465 = max(((((((((_3364.xyz * 0.2820949852466583251953125) + (vec3(_3364.w, _3371.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3371.zw, _3378.x) * (0.48860299587249755859375 * _2897.z))) + (_3378.yzw * (0.48860299587249755859375 * _2897.x))) + (_3385.xyz * (_3435 * _2897.y))) + (vec3(_3385.w, _3392.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3392.zw, _3399.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3399.yzw * (_3435 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3359 + 6, _3347), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3470 = (_3076 * _3044) + _3080;
            int _3466;
            if (draw.probeGrid.z > 0.5)
            {
                _3466 = ((_3044 * _3048) - 1) - _3470;
            }
            else
            {
                _3466 = _3470;
            }
            int _3478 = _3078 * 7;
            vec4 _3483 = texelFetch(garnet_sampler11, ivec2(_3478, _3466), 0);
            vec4 _3490 = texelFetch(garnet_sampler11, ivec2(_3478 + 1, _3466), 0);
            vec4 _3497 = texelFetch(garnet_sampler11, ivec2(_3478 + 2, _3466), 0);
            vec4 _3504 = texelFetch(garnet_sampler11, ivec2(_3478 + 3, _3466), 0);
            vec4 _3511 = texelFetch(garnet_sampler11, ivec2(_3478 + 4, _3466), 0);
            vec4 _3518 = texelFetch(garnet_sampler11, ivec2(_3478 + 5, _3466), 0);
            float _3554 = 1.09254801273345947265625 * _2897.x;
            vec3 _3584 = max(((((((((_3483.xyz * 0.2820949852466583251953125) + (vec3(_3483.w, _3490.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3490.zw, _3497.x) * (0.48860299587249755859375 * _2897.z))) + (_3497.yzw * (0.48860299587249755859375 * _2897.x))) + (_3504.xyz * (_3554 * _2897.y))) + (vec3(_3504.w, _3511.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3511.zw, _3518.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3518.yzw * (_3554 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3478 + 6, _3466), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3589 = (_3082 * _3044) + _3072;
            int _3585;
            if (draw.probeGrid.z > 0.5)
            {
                _3585 = ((_3044 * _3048) - 1) - _3589;
            }
            else
            {
                _3585 = _3589;
            }
            int _3597 = _3068 * 7;
            vec4 _3602 = texelFetch(garnet_sampler11, ivec2(_3597, _3585), 0);
            vec4 _3609 = texelFetch(garnet_sampler11, ivec2(_3597 + 1, _3585), 0);
            vec4 _3616 = texelFetch(garnet_sampler11, ivec2(_3597 + 2, _3585), 0);
            vec4 _3623 = texelFetch(garnet_sampler11, ivec2(_3597 + 3, _3585), 0);
            vec4 _3630 = texelFetch(garnet_sampler11, ivec2(_3597 + 4, _3585), 0);
            vec4 _3637 = texelFetch(garnet_sampler11, ivec2(_3597 + 5, _3585), 0);
            float _3673 = 1.09254801273345947265625 * _2897.x;
            vec3 _3703 = max(((((((((_3602.xyz * 0.2820949852466583251953125) + (vec3(_3602.w, _3609.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3609.zw, _3616.x) * (0.48860299587249755859375 * _2897.z))) + (_3616.yzw * (0.48860299587249755859375 * _2897.x))) + (_3623.xyz * (_3673 * _2897.y))) + (vec3(_3623.w, _3630.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3630.zw, _3637.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3637.yzw * (_3673 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3597 + 6, _3585), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3708 = (_3082 * _3044) + _3072;
            int _3704;
            if (draw.probeGrid.z > 0.5)
            {
                _3704 = ((_3044 * _3048) - 1) - _3708;
            }
            else
            {
                _3704 = _3708;
            }
            int _3716 = _3078 * 7;
            vec4 _3721 = texelFetch(garnet_sampler11, ivec2(_3716, _3704), 0);
            vec4 _3728 = texelFetch(garnet_sampler11, ivec2(_3716 + 1, _3704), 0);
            vec4 _3735 = texelFetch(garnet_sampler11, ivec2(_3716 + 2, _3704), 0);
            vec4 _3742 = texelFetch(garnet_sampler11, ivec2(_3716 + 3, _3704), 0);
            vec4 _3749 = texelFetch(garnet_sampler11, ivec2(_3716 + 4, _3704), 0);
            vec4 _3756 = texelFetch(garnet_sampler11, ivec2(_3716 + 5, _3704), 0);
            float _3792 = 1.09254801273345947265625 * _2897.x;
            vec3 _3822 = max(((((((((_3721.xyz * 0.2820949852466583251953125) + (vec3(_3721.w, _3728.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3728.zw, _3735.x) * (0.48860299587249755859375 * _2897.z))) + (_3735.yzw * (0.48860299587249755859375 * _2897.x))) + (_3742.xyz * (_3792 * _2897.y))) + (vec3(_3742.w, _3749.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3749.zw, _3756.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3756.yzw * (_3792 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3716 + 6, _3704), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3827 = (_3082 * _3044) + _3080;
            int _3823;
            if (draw.probeGrid.z > 0.5)
            {
                _3823 = ((_3044 * _3048) - 1) - _3827;
            }
            else
            {
                _3823 = _3827;
            }
            int _3835 = _3068 * 7;
            vec4 _3840 = texelFetch(garnet_sampler11, ivec2(_3835, _3823), 0);
            vec4 _3847 = texelFetch(garnet_sampler11, ivec2(_3835 + 1, _3823), 0);
            vec4 _3854 = texelFetch(garnet_sampler11, ivec2(_3835 + 2, _3823), 0);
            vec4 _3861 = texelFetch(garnet_sampler11, ivec2(_3835 + 3, _3823), 0);
            vec4 _3868 = texelFetch(garnet_sampler11, ivec2(_3835 + 4, _3823), 0);
            vec4 _3875 = texelFetch(garnet_sampler11, ivec2(_3835 + 5, _3823), 0);
            float _3911 = 1.09254801273345947265625 * _2897.x;
            vec3 _3941 = max(((((((((_3840.xyz * 0.2820949852466583251953125) + (vec3(_3840.w, _3847.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3847.zw, _3854.x) * (0.48860299587249755859375 * _2897.z))) + (_3854.yzw * (0.48860299587249755859375 * _2897.x))) + (_3861.xyz * (_3911 * _2897.y))) + (vec3(_3861.w, _3868.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3868.zw, _3875.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3875.yzw * (_3911 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3835 + 6, _3823), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            int _3946 = (_3082 * _3044) + _3080;
            int _3942;
            if (draw.probeGrid.z > 0.5)
            {
                _3942 = ((_3044 * _3048) - 1) - _3946;
            }
            else
            {
                _3942 = _3946;
            }
            int _3954 = _3078 * 7;
            vec4 _3959 = texelFetch(garnet_sampler11, ivec2(_3954, _3942), 0);
            vec4 _3966 = texelFetch(garnet_sampler11, ivec2(_3954 + 1, _3942), 0);
            vec4 _3973 = texelFetch(garnet_sampler11, ivec2(_3954 + 2, _3942), 0);
            vec4 _3980 = texelFetch(garnet_sampler11, ivec2(_3954 + 3, _3942), 0);
            vec4 _3987 = texelFetch(garnet_sampler11, ivec2(_3954 + 4, _3942), 0);
            vec4 _3994 = texelFetch(garnet_sampler11, ivec2(_3954 + 5, _3942), 0);
            float _4030 = 1.09254801273345947265625 * _2897.x;
            vec3 _4060 = max(((((((((_3959.xyz * 0.2820949852466583251953125) + (vec3(_3959.w, _3966.xy) * (0.48860299587249755859375 * _2897.y))) + (vec3(_3966.zw, _3973.x) * (0.48860299587249755859375 * _2897.z))) + (_3973.yzw * (0.48860299587249755859375 * _2897.x))) + (_3980.xyz * (_4030 * _2897.y))) + (vec3(_3980.w, _3987.xy) * ((1.09254801273345947265625 * _2897.y) * _2897.z))) + (vec3(_3987.zw, _3994.x) * (0.3153919875621795654296875 * (((3.0 * _2897.z) * _2897.z) - 1.0)))) + (_3994.yzw * (_4030 * _2897.z))) + (texelFetch(garnet_sampler11, ivec2(_3954 + 6, _3942), 0).xyz * (0.546274006366729736328125 * ((_2897.x * _2897.x) - (_2897.y * _2897.y)))), vec3(0.0));
            vec3 _3097 = vec3(_3087.x);
            vec3 _3103 = vec3(_3087.y);
            _2896 = mix(mix(mix(_3227, _3346, _3097), mix(_3465, _3584, _3097), _3103), mix(mix(_3703, _3822, _3097), mix(_3941, _4060, _3097), _3103), vec3(_3087.z));
            break;
        }
        vec3 _4064 = _2897 * _2897;
        vec3 _4061;
        if (_2897.x >= 0.0)
        {
            _4061 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4061 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4071 = _4061;
        if (_2897.y >= 0.0)
        {
            _4061 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4061 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4079 = _4061;
        if (_2897.z >= 0.0)
        {
            _4061 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4061 = draw.diffuseProbe.data[5].xyz;
        }
        _2896 = draw.environment.data[0].xyz + (((_4071 * _4064.x) + (_4079 * _4064.y)) + (_4061 * _4064.z));
        break;
    } while(false);
    int _4098 = int(draw.environment.data[0].w);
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
    vec3 _4099;
    float _4100;
    float _4167;
    bool _4168;
    int _4169;
    int _4170;
    float _4171;
    float _4172;
    mat4 _4173;
    bool _4174;
    bool _4175;
    bool _4176;
    float _4177;
    mat4 _4178;
    float _4574;
    bool _4575;
    float _4777;
    bool _4778;
    vec2 _4979;
    vec2 _5043;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4098)
        {
            break;
        }
        int _4103 = 2 * i;
        int _4104 = 4 + _4103;
        bool _4109 = draw.environment.data[_4104].w > 0.0;
        if (_4109)
        {
            _4099 = draw.environment.data[_4104].xyz - garnet_varying0;
        }
        else
        {
            _4099 = draw.environment.data[_4104].xyz;
        }
        float _4118 = max(length(_4099), 9.9999999747524270787835121154785e-07);
        vec3 L = _4099 / vec3(_4118);
        if (_4109)
        {
            _4100 = max(1.0 - (_4118 / draw.environment.data[_4104].w), 0.0);
        }
        else
        {
            _4100 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4100 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4103].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _4103].xyz * _4100) * _4100;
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
                float _4183 = clamp(dot(_45, L), 0.0, 1.0);
                float _4185 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4168 = true;
                }
                else
                {
                    _4168 = draw.shadow.w == 5.0;
                }
                if (_4168)
                {
                    int _4203 = int(draw.cascadeShadow.data[13].x);
                    if (_4203 < 2)
                    {
                        _4167 = 1.0;
                        break;
                    }
                    mat4 _4564 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _4568 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _4572 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4234 = 1.0 - _4183;
                    vec3 _4238 = garnet_varying0 + (_45 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4234)));
                    _4169 = 0;
                    for (;;)
                    {
                        if (!(_4169 < 3))
                        {
                            _4170 = -1;
                            _4171 = 0.0;
                            break;
                        }
                        if (_4169 >= _4203)
                        {
                            _4170 = -1;
                            _4171 = 0.0;
                            break;
                        }
                        if (_4169 == 0)
                        {
                            _4173 = _4564;
                        }
                        else
                        {
                            if (_4169 == 1)
                            {
                                _4173 = _4568;
                            }
                            else
                            {
                                _4173 = _4572;
                            }
                        }
                        vec4 _4263 = vec4(_4238, 1.0) * _4173;
                        float _4265 = _4263.w;
                        vec3 _4267 = _4263.xyz / vec3(_4265);
                        if (_4265 > 0.0)
                        {
                            _4168 = abs(_4267.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4168 = false;
                        }
                        if (_4168)
                        {
                            _4174 = abs(_4267.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4174 = false;
                        }
                        if (_4174)
                        {
                            _4175 = _4267.z >= 0.0;
                        }
                        else
                        {
                            _4175 = false;
                        }
                        if (_4175)
                        {
                            _4176 = _4267.z <= 1.0;
                        }
                        else
                        {
                            _4176 = false;
                        }
                        if (_4176)
                        {
                            _4170 = _4169;
                            _4171 = max(abs(_4267.x), abs(_4267.y));
                            break;
                        }
                        _4169++;
                        continue;
                    }
                    if (_4170 < 0)
                    {
                        _4167 = 1.0;
                        break;
                    }
                    float _4317 = draw.cascadeShadow.data[14].z / float(_4203);
                    float _4322 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4234));
                    bool _4326 = _4170 == 0;
                    if (_4326)
                    {
                        _4172 = 1.0;
                    }
                    else
                    {
                        if (_4170 == 1)
                        {
                            _4172 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4172 = 3.0;
                        }
                    }
                    float _4336 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4234);
                    if (_4326)
                    {
                        _4173 = _4564;
                    }
                    else
                    {
                        if (_4170 == 1)
                        {
                            _4173 = _4568;
                        }
                        else
                        {
                            _4173 = _4572;
                        }
                    }
                    vec4 _4356 = vec4(draw.cascadeShadow.data[14].x + (float(_4170) * _4317), draw.cascadeShadow.data[14].y, _4317, draw.cascadeShadow.data[14].w);
                    float _4358 = _4322 * _4172;
                    do
                    {
                        vec4 _4586 = vec4(garnet_varying0 + (_45 * (_4336 * _4172)), 1.0) * _4173;
                        float _4588 = _4586.w;
                        vec3 _4590 = _4586.xyz / vec3(_4588);
                        if (_4588 <= 0.0)
                        {
                            _4575 = true;
                        }
                        else
                        {
                            _4575 = any(greaterThan(abs(_4590.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_4575)
                        {
                            _4575 = true;
                        }
                        else
                        {
                            _4575 = _4590.z < 0.0;
                        }
                        if (_4575)
                        {
                            _4575 = true;
                        }
                        else
                        {
                            _4575 = _4590.z > 1.0;
                        }
                        if (_4575)
                        {
                            _4574 = 1.0;
                            break;
                        }
                        uvec2 _4736 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _4743 = vec2(float(_4736.x), float(_4736.y));
                        vec2 _4616 = _4356.zw * _4743;
                        vec2 _4621 = ((_4590.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4616;
                        int _4576 = 0;
                        float _4578 = 0.0;
                        int _4577 = 0;
                        for (;;)
                        {
                            if (!(_4576 < 8))
                            {
                                break;
                            }
                            float _4746 = float(_4576);
                            float _4752 = (_4746 * 2.3999631404876708984375) + _4185;
                            vec2 _4642 = _4356.xy + (clamp(_4621 + ((vec2(cos(_4752), sin(_4752)) * sqrt((_4746 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4616 - vec2(0.5)) / _4743);
                            float _4644 = _4642.y;
                            _4642.y = mix(_4644, 1.0 - _4644, draw.options.z);
                            float _4759 = dot(textureLod(garnet_sampler1, _4642, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4759 < (_4590.z - _4358))
                            {
                                _4578 += _4759;
                                _4577++;
                            }
                            _4576++;
                            continue;
                        }
                        if (_4577 == 0)
                        {
                            _4574 = 1.0;
                            break;
                        }
                        float _4676 = _4590.z;
                        float _4681 = clamp(1.14999997615814208984375 + (max(_4676 - (_4578 / float(_4577)), 0.0) * (130.0 / _4172)), 1.14999997615814208984375, 7.5);
                        _4576 = 0;
                        float _4580 = 0.0;
                        for (;;)
                        {
                            if (!(_4576 < 16))
                            {
                                break;
                            }
                            float _4762 = float(_4576);
                            float _4768 = (_4762 * 2.3999631404876708984375) + _4185;
                            vec2 _4699 = _4356.xy + (clamp(_4621 + ((vec2(cos(_4768), sin(_4768)) * sqrt((_4762 + 0.5) * 0.0625)) * _4681), vec2(0.5), _4616 - vec2(0.5)) / _4743);
                            float _4701 = _4699.y;
                            _4699.y = mix(_4701, 1.0 - _4701, draw.options.z);
                            if ((_4676 - _4358) > dot(textureLod(garnet_sampler1, _4699, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4578 = 1.0;
                            }
                            else
                            {
                                _4578 = 0.0;
                            }
                            _4576++;
                            _4580 += _4578;
                            continue;
                        }
                        _4574 = 1.0 - (draw.cascadeShadow.data[13].z * (_4580 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4168 = (_4170 + 1) < _4203;
                    }
                    else
                    {
                        _4168 = false;
                    }
                    if (_4168)
                    {
                        float _4377 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4171);
                        if (_4377 > 0.0)
                        {
                            int _4381 = _4170 + 1;
                            bool _4382 = _4381 == 1;
                            if (_4382)
                            {
                                _4177 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4177 = 3.0;
                            }
                            if (_4382)
                            {
                                _4178 = _4568;
                            }
                            else
                            {
                                _4178 = _4572;
                            }
                            vec4 _4396 = vec4(draw.cascadeShadow.data[14].x + (float(_4381) * _4317), draw.cascadeShadow.data[14].y, _4317, draw.cascadeShadow.data[14].w);
                            float _4398 = _4322 * _4177;
                            do
                            {
                                vec4 _4789 = vec4(garnet_varying0 + (_45 * (_4336 * _4177)), 1.0) * _4178;
                                float _4791 = _4789.w;
                                vec3 _4793 = _4789.xyz / vec3(_4791);
                                if (_4791 <= 0.0)
                                {
                                    _4778 = true;
                                }
                                else
                                {
                                    _4778 = any(greaterThan(abs(_4793.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_4778)
                                {
                                    _4778 = true;
                                }
                                else
                                {
                                    _4778 = _4793.z < 0.0;
                                }
                                if (_4778)
                                {
                                    _4778 = true;
                                }
                                else
                                {
                                    _4778 = _4793.z > 1.0;
                                }
                                if (_4778)
                                {
                                    _4777 = 1.0;
                                    break;
                                }
                                uvec2 _4939 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _4946 = vec2(float(_4939.x), float(_4939.y));
                                vec2 _4819 = _4396.zw * _4946;
                                vec2 _4824 = ((_4793.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4819;
                                int _4779 = 0;
                                float _4781 = 0.0;
                                int _4780 = 0;
                                for (;;)
                                {
                                    if (!(_4779 < 8))
                                    {
                                        break;
                                    }
                                    float _4949 = float(_4779);
                                    float _4955 = (_4949 * 2.3999631404876708984375) + _4185;
                                    vec2 _4845 = _4396.xy + (clamp(_4824 + ((vec2(cos(_4955), sin(_4955)) * sqrt((_4949 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4819 - vec2(0.5)) / _4946);
                                    float _4847 = _4845.y;
                                    _4845.y = mix(_4847, 1.0 - _4847, draw.options.z);
                                    float _4962 = dot(textureLod(garnet_sampler1, _4845, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4962 < (_4793.z - _4398))
                                    {
                                        _4781 += _4962;
                                        _4780++;
                                    }
                                    _4779++;
                                    continue;
                                }
                                if (_4780 == 0)
                                {
                                    _4777 = 1.0;
                                    break;
                                }
                                float _4879 = _4793.z;
                                float _4884 = clamp(1.14999997615814208984375 + (max(_4879 - (_4781 / float(_4780)), 0.0) * (130.0 / _4177)), 1.14999997615814208984375, 7.5);
                                _4779 = 0;
                                float _4783 = 0.0;
                                for (;;)
                                {
                                    if (!(_4779 < 16))
                                    {
                                        break;
                                    }
                                    float _4965 = float(_4779);
                                    float _4971 = (_4965 * 2.3999631404876708984375) + _4185;
                                    vec2 _4902 = _4396.xy + (clamp(_4824 + ((vec2(cos(_4971), sin(_4971)) * sqrt((_4965 + 0.5) * 0.0625)) * _4884), vec2(0.5), _4819 - vec2(0.5)) / _4946);
                                    float _4904 = _4902.y;
                                    _4902.y = mix(_4904, 1.0 - _4904, draw.options.z);
                                    if ((_4879 - _4398) > dot(textureLod(garnet_sampler1, _4902, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4781 = 1.0;
                                    }
                                    else
                                    {
                                        _4781 = 0.0;
                                    }
                                    _4779++;
                                    _4783 += _4781;
                                    continue;
                                }
                                _4777 = 1.0 - (draw.cascadeShadow.data[13].z * (_4783 * 0.0625));
                                break;
                            } while(false);
                            _4167 = mix(_4574, _4777, _4377);
                            break;
                        }
                    }
                    _4167 = _4574;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4168 = true;
                }
                else
                {
                    _4168 = draw.shadow.w == 3.0;
                }
                if (!_4168)
                {
                    _4167 = 1.0;
                    break;
                }
                float _4420 = 1.0 - _4183;
                float _4429 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4420));
                vec4 _4433 = vec4(garnet_varying0 + (_45 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4420))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4435 = _4433.w;
                vec3 _4437 = _4433.xyz / vec3(_4435);
                if (_4435 <= 0.0)
                {
                    _4168 = true;
                }
                else
                {
                    _4168 = any(greaterThan(abs(_4437.xy), vec2(0.99500000476837158203125)));
                }
                if (_4168)
                {
                    _4168 = true;
                }
                else
                {
                    _4168 = _4437.z < 0.0;
                }
                if (_4168)
                {
                    _4168 = true;
                }
                else
                {
                    _4168 = _4437.z > 1.0;
                }
                if (_4168)
                {
                    _4167 = 1.0;
                    break;
                }
                vec2 _4984 = (_4437.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4979 = vec2(_4984.x, 1.0 - _4984.y);
                }
                else
                {
                    _4979 = _4984;
                }
                uvec2 _5003 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4465 = vec2(1.0) / vec2(float(_5003.x), float(_5003.y));
                _4169 = 0;
                _4171 = 0.0;
                _4170 = 0;
                for (;;)
                {
                    if (!(_4169 < 8))
                    {
                        break;
                    }
                    float _5013 = float(_4169);
                    float _5019 = (_5013 * 2.3999631404876708984375) + _4185;
                    float _5026 = dot(textureLod(garnet_sampler1, clamp(_4979 + (((vec2(cos(_5019), sin(_5019)) * sqrt((_5013 + 0.5) * 0.125)) * 6.5) * _4465), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5026 < (_4437.z - _4429))
                    {
                        _4171 += _5026;
                        _4170++;
                    }
                    _4169++;
                    continue;
                }
                if (_4170 == 0)
                {
                    _4167 = 1.0;
                    break;
                }
                float _4504 = _4437.z;
                float _4513 = clamp(1.25 + (max(_4504 - (_4171 / float(_4170)), 0.0) * 140.0), 1.25, 8.5);
                _4169 = 0;
                _4172 = 0.0;
                for (;;)
                {
                    if (!(_4169 < 16))
                    {
                        break;
                    }
                    float _5029 = float(_4169);
                    float _5035 = (_5029 * 2.3999631404876708984375) + _4185;
                    if ((_4504 - _4429) > dot(textureLod(garnet_sampler1, clamp(_4979 + (((vec2(cos(_5035), sin(_5035)) * sqrt((_5029 + 0.5) * 0.0625)) * _4513) * _4465), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4171 = 1.0;
                    }
                    else
                    {
                        _4171 = 0.0;
                    }
                    _4169++;
                    _4172 += _4171;
                    continue;
                }
                _4167 = 1.0 - (draw.shadow.y * (_4172 * 0.0625));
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
                    _5043 = vec2(shUV.x, 1.0 - shUV.y);
                }
                else
                {
                    _5043 = shUV;
                }
                microShadow = clamp(1.0 - (max(0.0, (textureGrad(garnet_sampler4, _5043, _2677, _2683).w - curLayer) - 0.0500000007450580596923828125) * 0.550000011920928955078125), 0.7799999713897705078125, 1.0);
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
            float _2326 = ndlSun;
            float _2328 = microShadow;
            microShadow = _4167;
            ndlSun = _2328;
            shadowed = true;
            mainSunMask_1 = clamp((_2326 * _4167) * _2328, 0.0, 1.0);
        }
        else
        {
            microShadow = 1.0;
            ndlSun = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2345 = max(dot(N, L), 0.0);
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
            nScale = (_2345 * 0.87999999523162841796875) + (wrap * 0.119999997317790985107421875);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _302)), 0.0), mix(64.0, 10.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * parameters.specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875, _2345));
        continue;
    }
    vec3 _5067 = garnet_varying0 - draw.environment.data[2].xyz;
    float _5071 = length(_5067);
    float _5079 = (draw.environment.data[1].w * _5071) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _5082 = _5067 / vec3(max(_5071, 9.9999999747524270787835121154785e-07));
    _5117 = false;
    vec3 _5118;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5117 = true;
            _5118 = draw.environment.data[1].xyz;
            break;
        }
        int _5119 = 0;
        vec3 _5120;
        for (;;)
        {
            bool _5137_ladder_break = false;
            do
            {
                if (!(_5119 < int(draw.environment.data[0].w)))
                {
                    _5137_ladder_break = true;
                    break;
                }
                int _5148 = 2 * _5119;
                int _5149 = 4 + _5148;
                if (draw.environment.data[_5149].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5120 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5120 = draw.environment.data[_5149].xyz;
                }
                float _5172 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5117 = true;
                _5118 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5148].xyz * draw.environment.data[3].y) * ((1.0 - _5172) / pow(max((1.0 + _5172) - ((2.0 * draw.environment.data[3].z) * dot(_5082, normalize(_5120))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5137_ladder_break = true;
                break;
            } while(false);
            if (_5137_ladder_break)
            {
                break;
            }
            _5119++;
            continue;
        }
        if (_5117)
        {
            break;
        }
        _5117 = true;
        _5118 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5108 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_stylizedLitFragment = vec4(mix(mix(((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_2896 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _2896 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * mapDepth) + direct)) + specTotal) + draw.emission.xyz, _5118, vec3(1.0 - exp((-_5079) * _5079))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_5108) * _5108))) * alpha, alpha);
}

