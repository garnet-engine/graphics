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
    float tileScale;
    float heightBlend;
    float worldVariation;
    float specularStrength;
    float waterY;
    int wetLine;
} parameters;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler3;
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
layout(location = 0) out vec4 entryPointParam_buildingSplatFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _5044 = false;
    vec3 _2545 = vec3(garnet_varying2, 1.0);
    float _2549 = dot(draw.uvU.xyz, _2545);
    float _2553 = dot(draw.uvV.xyz, _2545);
    vec2 _2542;
    if (draw.options.y > 0.0)
    {
        _2542 = vec2(_2549, 1.0 - _2553);
    }
    else
    {
        _2542 = vec2(_2549, _2553);
    }
    vec3 _2567 = dFdx(garnet_varying0);
    vec3 _2573 = dFdy(garnet_varying0);
    vec2 _2576 = dFdx(_2542);
    vec2 _2582 = dFdy(_2542);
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
        geomN = normalize(cross(_2567, _2573));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _254 = max(parameters.tileScale, 0.0500000007450580596923828125);
    vec2 _2601 = (vec2(0.0199999995529651641845703125) + (fract(_2542 * _254) * 0.959999978542327880859375)) * 0.5;
    vec2 _2612 = vec2(0.5, 0.0) + ((vec2(0.0199999995529651641845703125) + (fract(_2542 * _254) * 0.959999978542327880859375)) * 0.5);
    vec2 _2622 = vec2(0.0, 0.5) + ((vec2(0.0199999995529651641845703125) + (fract(_2542 * _254) * 0.959999978542327880859375)) * 0.5);
    vec2 _2632 = vec2(0.5) + ((vec2(0.0199999995529651641845703125) + (fract(_2542 * _254) * 0.959999978542327880859375)) * 0.5);
    float _282 = _254 * 0.4799999892711639404296875;
    vec2 qduv1 = _2576 * _282;
    vec2 qduv2 = _2582 * _282;
    bool hasNormal = abs(draw.mapFlags.y) > 0.5;
    vec4 n0;
    vec4 n1;
    vec4 n2;
    vec4 n3;
    if (hasNormal)
    {
        vec2 _2633;
        if (draw.mapFlags.y < 0.0)
        {
            _2633 = vec2(_2601.x, 1.0 - _2601.y);
        }
        else
        {
            _2633 = _2601;
        }
        vec2 _2645;
        if (draw.mapFlags.y < 0.0)
        {
            _2645 = vec2(_2612.x, 1.0 - _2612.y);
        }
        else
        {
            _2645 = _2612;
        }
        vec2 _2657;
        if (draw.mapFlags.y < 0.0)
        {
            _2657 = vec2(_2622.x, 1.0 - _2622.y);
        }
        else
        {
            _2657 = _2622;
        }
        vec2 _2669;
        if (draw.mapFlags.y < 0.0)
        {
            _2669 = vec2(_2632.x, 1.0 - _2632.y);
        }
        else
        {
            _2669 = _2632;
        }
        n0 = textureGrad(garnet_sampler4, _2633, qduv1, qduv2);
        n1 = textureGrad(garnet_sampler4, _2645, qduv1, qduv2);
        n2 = textureGrad(garnet_sampler4, _2657, qduv1, qduv2);
        n3 = textureGrad(garnet_sampler4, _2669, qduv1, qduv2);
    }
    else
    {
        n0 = vec4(0.5, 0.5, 1.0, 0.5);
        n1 = vec4(0.5, 0.5, 1.0, 0.5);
        n2 = vec4(0.5, 0.5, 1.0, 0.5);
        n3 = vec4(0.5, 0.5, 1.0, 0.5);
    }
    vec4 _365 = max(garnet_varying3, vec4(0.0));
    float rawSum = ((_365.x + _365.y) + _365.z) + _365.w;
    vec4 w;
    if (rawSum > 9.9999997473787516355514526367188e-05)
    {
        w = _365 / vec4(rawSum);
    }
    else
    {
        w = vec4(1.0, 0.0, 0.0, 0.0);
    }
    float _386 = clamp(parameters.heightBlend, 0.0, 1.0);
    bool shadowed;
    if (_386 > 0.001000000047497451305389404296875)
    {
        shadowed = hasNormal;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        vec4 _407 = step(vec4(0.001000000047497451305389404296875), w);
        vec4 score = (w + (vec4(n0.w, n1.w, n2.w, n3.w) * (0.449999988079071044921875 * _386))) * _407;
        vec4 bw = max(score - vec4(max(max(score.x, score.y), max(score.z, score.w)) - mix(0.550000011920928955078125, 0.07999999821186065673828125, _386)), vec4(0.0)) * _407;
        float bsum = ((bw.x + bw.y) + bw.z) + bw.w;
        if (bsum > 9.9999997473787516355514526367188e-05)
        {
            w = bw / vec4(bsum);
        }
    }
    vec3 albedo_1 = ((((textureGrad(garnet_sampler0, _2601, qduv1, qduv2).xyz * w.x) + (textureGrad(garnet_sampler0, _2612, qduv1, qduv2).xyz * w.y)) + (textureGrad(garnet_sampler0, _2622, qduv1, qduv2).xyz * w.z)) + (textureGrad(garnet_sampler0, _2632, qduv1, qduv2).xyz * w.w)) * draw.tint.xyz;
    vec3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        vec2 _475 = (garnet_varying0.xz * 0.10999999940395355224609375) + vec2(garnet_varying0.y * 0.17000000178813934326171875, 2.2999999523162841796875);
        vec2 _2683 = floor(_475);
        vec2 _2684 = fract(_475);
        vec2 _2689 = (_2684 * _2684) * (vec2(3.0) - (_2684 * 2.0));
        vec2 _2705 = fract(_2683 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2710 = _2705 + vec2(dot(_2705, _2705 + vec2(45.31999969482421875)));
        vec2 _2718 = fract((_2683 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2723 = _2718 + vec2(dot(_2718, _2718 + vec2(45.31999969482421875)));
        vec2 _2731 = fract((_2683 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2736 = _2731 + vec2(dot(_2731, _2731 + vec2(45.31999969482421875)));
        vec2 _2744 = fract((_2683 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2749 = _2744 + vec2(dot(_2744, _2744 + vec2(45.31999969482421875)));
        float _2697 = _2689.x;
        vec2 _532 = (garnet_varying0.xz * 0.37000000476837158203125) - vec2(garnet_varying0.y * 0.310000002384185791015625, 6.69999980926513671875);
        vec2 _2756 = floor(_532);
        vec2 _2757 = fract(_532);
        vec2 _2762 = (_2757 * _2757) * (vec2(3.0) - (_2757 * 2.0));
        vec2 _2778 = fract(_2756 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2783 = _2778 + vec2(dot(_2778, _2778 + vec2(45.31999969482421875)));
        vec2 _2791 = fract((_2756 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2796 = _2791 + vec2(dot(_2791, _2791 + vec2(45.31999969482421875)));
        vec2 _2804 = fract((_2756 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2809 = _2804 + vec2(dot(_2804, _2804 + vec2(45.31999969482421875)));
        vec2 _2817 = fract((_2756 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2822 = _2817 + vec2(dot(_2817, _2817 + vec2(45.31999969482421875)));
        float _2770 = _2762.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2710.x * _2710.y), fract(_2723.x * _2723.y), _2697), mix(fract(_2736.x * _2736.y), fract(_2749.x * _2749.y), _2697), _2689.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2783.x * _2783.y), fract(_2796.x * _2796.y), _2770), mix(fract(_2809.x * _2809.y), fract(_2822.x * _2822.y), _2770), _2762.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.14999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    vec3 N;
    float nScale;
    if (hasNormal)
    {
        vec3 _552 = cross(_2573, geomN);
        vec3 _554 = cross(geomN, _2567);
        vec3 T = (_552 * _2576.x) + (_554 * _2582.x);
        vec3 B = (_552 * _2576.y) + (_554 * _2582.y);
        float _567 = max(dot(T, T), dot(B, B));
        if (_567 > 1.0000000133514319600180897396058e-10)
        {
            float _571 = inversesqrt(_567);
            vec4 nm = (((n0 * w.x) + (n1 * w.y)) + (n2 * w.z)) + (n3 * w.w);
            if (draw.physical.x > 0.5)
            {
                nScale = draw.physical.w;
            }
            else
            {
                nScale = 1.0;
            }
            vec2 _604 = ((nm.xy * 2.0) - vec2(1.0)) * (nScale * 1.4500000476837158203125);
            N = normalize((((T * _571) * _604.x) + ((B * _571) * _604.y)) + (geomN * max((nm.z * 2.0) - 1.0, 0.25)));
            nScale = mix(0.839999973773956298828125, 1.0299999713897705078125, nm.w);
        }
        else
        {
            N = geomN;
            nScale = 1.0;
        }
    }
    else
    {
        N = geomN;
        nScale = 1.0;
    }
    float rough;
    if (draw.physical.x > 0.5)
    {
        rough = draw.physical.z;
    }
    else
    {
        rough = 0.7799999713897705078125;
    }
    float metal;
    if (draw.physical.x > 0.5)
    {
        metal = draw.physical.y;
    }
    else
    {
        metal = 0.0;
    }
    if (abs(draw.mapFlags.x) > 0.5)
    {
        vec3 orm = (((textureGrad(garnet_sampler3, _2601, qduv1, qduv2).xyz * w.x) + (textureGrad(garnet_sampler3, _2612, qduv1, qduv2).xyz * w.y)) + (textureGrad(garnet_sampler3, _2622, qduv1, qduv2).xyz * w.z)) + (textureGrad(garnet_sampler3, _2632, qduv1, qduv2).xyz * w.w);
        rough = clamp(orm.y * rough, 0.119999997317790985107421875, 0.980000019073486328125);
        metal = clamp(orm.z, 0.0, 1.0);
        nScale *= mix(0.699999988079071044921875, 1.0, orm.x);
    }
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.4199999868869781494140625, garnet_varying0.y - parameters.waterY);
        rough = mix(rough, 0.1599999964237213134765625, wet);
        albedo *= mix(1.0, 0.62000000476837158203125, wet);
    }
    vec3 _743 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    vec3 _5128 = garnet_varying0;
    vec3 _5129 = garnet_varying1;
    vec2 _5130 = garnet_varying2;
    vec2 _5132 = garnet_varying5;
    vec2 _5133 = garnet_varying6;
    vec2 _5134 = garnet_varying7;
    vec3 _2835;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2922 = abs(draw.lightmap.x) - 1.0;
            vec2 _2924;
            do
            {
                if (_2922 > 2.5)
                {
                    _2924 = _5134;
                    break;
                }
                if (_2922 > 1.5)
                {
                    _2924 = _5133;
                    break;
                }
                if (_2922 > 0.5)
                {
                    _2924 = _5132;
                    break;
                }
                _2924 = _5130;
                break;
            } while(false);
            vec2 _2908 = (_2924 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _2947;
            if (draw.lightmap.x < 0.0)
            {
                _2947 = vec2(_2908.x, 1.0 - _2908.y);
            }
            else
            {
                _2947 = _2908;
            }
            _2835 = texture(garnet_sampler10, _2947).xyz * draw.lightmap.y;
            break;
        }
        vec3 _2836;
        if (dot(_5129, _5129) > 0.0)
        {
            _2836 = normalize(_5129);
        }
        else
        {
            _2836 = vec3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _2983 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2987 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2996 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2998 = _2983 - 1;
            int _3000 = _2987 - 1;
            vec3 _3003 = clamp((_5128 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_2996), float(_2998), float(_3000));
            int _3007 = clamp(int(floor(_3003.x)), 0, _2996);
            int _3011 = clamp(int(floor(_3003.y)), 0, _2998);
            int _3015 = clamp(int(floor(_3003.z)), 0, _3000);
            int _3017 = min((_3007 + 1), _2996);
            int _3019 = min((_3011 + 1), _2998);
            int _3021 = min((_3015 + 1), _3000);
            vec3 _3026 = _3003 - vec3(float(_3007), float(_3011), float(_3015));
            int _3052 = (_3015 * _2983) + _3011;
            int _3048;
            if (draw.probeGrid.z > 0.5)
            {
                _3048 = ((_2983 * _2987) - 1) - _3052;
            }
            else
            {
                _3048 = _3052;
            }
            int _3060 = _3007 * 7;
            vec4 _3065 = texelFetch(garnet_sampler11, ivec2(_3060, _3048), 0);
            vec4 _3072 = texelFetch(garnet_sampler11, ivec2(_3060 + 1, _3048), 0);
            vec4 _3079 = texelFetch(garnet_sampler11, ivec2(_3060 + 2, _3048), 0);
            vec4 _3086 = texelFetch(garnet_sampler11, ivec2(_3060 + 3, _3048), 0);
            vec4 _3093 = texelFetch(garnet_sampler11, ivec2(_3060 + 4, _3048), 0);
            vec4 _3100 = texelFetch(garnet_sampler11, ivec2(_3060 + 5, _3048), 0);
            float _3136 = 1.09254801273345947265625 * _2836.x;
            vec3 _3166 = max(((((((((_3065.xyz * 0.2820949852466583251953125) + (vec3(_3065.w, _3072.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3072.zw, _3079.x) * (0.48860299587249755859375 * _2836.z))) + (_3079.yzw * (0.48860299587249755859375 * _2836.x))) + (_3086.xyz * (_3136 * _2836.y))) + (vec3(_3086.w, _3093.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3093.zw, _3100.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3100.yzw * (_3136 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3060 + 6, _3048), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3171 = (_3015 * _2983) + _3011;
            int _3167;
            if (draw.probeGrid.z > 0.5)
            {
                _3167 = ((_2983 * _2987) - 1) - _3171;
            }
            else
            {
                _3167 = _3171;
            }
            int _3179 = _3017 * 7;
            vec4 _3184 = texelFetch(garnet_sampler11, ivec2(_3179, _3167), 0);
            vec4 _3191 = texelFetch(garnet_sampler11, ivec2(_3179 + 1, _3167), 0);
            vec4 _3198 = texelFetch(garnet_sampler11, ivec2(_3179 + 2, _3167), 0);
            vec4 _3205 = texelFetch(garnet_sampler11, ivec2(_3179 + 3, _3167), 0);
            vec4 _3212 = texelFetch(garnet_sampler11, ivec2(_3179 + 4, _3167), 0);
            vec4 _3219 = texelFetch(garnet_sampler11, ivec2(_3179 + 5, _3167), 0);
            float _3255 = 1.09254801273345947265625 * _2836.x;
            vec3 _3285 = max(((((((((_3184.xyz * 0.2820949852466583251953125) + (vec3(_3184.w, _3191.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3191.zw, _3198.x) * (0.48860299587249755859375 * _2836.z))) + (_3198.yzw * (0.48860299587249755859375 * _2836.x))) + (_3205.xyz * (_3255 * _2836.y))) + (vec3(_3205.w, _3212.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3212.zw, _3219.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3219.yzw * (_3255 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3179 + 6, _3167), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3290 = (_3015 * _2983) + _3019;
            int _3286;
            if (draw.probeGrid.z > 0.5)
            {
                _3286 = ((_2983 * _2987) - 1) - _3290;
            }
            else
            {
                _3286 = _3290;
            }
            int _3298 = _3007 * 7;
            vec4 _3303 = texelFetch(garnet_sampler11, ivec2(_3298, _3286), 0);
            vec4 _3310 = texelFetch(garnet_sampler11, ivec2(_3298 + 1, _3286), 0);
            vec4 _3317 = texelFetch(garnet_sampler11, ivec2(_3298 + 2, _3286), 0);
            vec4 _3324 = texelFetch(garnet_sampler11, ivec2(_3298 + 3, _3286), 0);
            vec4 _3331 = texelFetch(garnet_sampler11, ivec2(_3298 + 4, _3286), 0);
            vec4 _3338 = texelFetch(garnet_sampler11, ivec2(_3298 + 5, _3286), 0);
            float _3374 = 1.09254801273345947265625 * _2836.x;
            vec3 _3404 = max(((((((((_3303.xyz * 0.2820949852466583251953125) + (vec3(_3303.w, _3310.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3310.zw, _3317.x) * (0.48860299587249755859375 * _2836.z))) + (_3317.yzw * (0.48860299587249755859375 * _2836.x))) + (_3324.xyz * (_3374 * _2836.y))) + (vec3(_3324.w, _3331.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3331.zw, _3338.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3338.yzw * (_3374 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3298 + 6, _3286), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3409 = (_3015 * _2983) + _3019;
            int _3405;
            if (draw.probeGrid.z > 0.5)
            {
                _3405 = ((_2983 * _2987) - 1) - _3409;
            }
            else
            {
                _3405 = _3409;
            }
            int _3417 = _3017 * 7;
            vec4 _3422 = texelFetch(garnet_sampler11, ivec2(_3417, _3405), 0);
            vec4 _3429 = texelFetch(garnet_sampler11, ivec2(_3417 + 1, _3405), 0);
            vec4 _3436 = texelFetch(garnet_sampler11, ivec2(_3417 + 2, _3405), 0);
            vec4 _3443 = texelFetch(garnet_sampler11, ivec2(_3417 + 3, _3405), 0);
            vec4 _3450 = texelFetch(garnet_sampler11, ivec2(_3417 + 4, _3405), 0);
            vec4 _3457 = texelFetch(garnet_sampler11, ivec2(_3417 + 5, _3405), 0);
            float _3493 = 1.09254801273345947265625 * _2836.x;
            vec3 _3523 = max(((((((((_3422.xyz * 0.2820949852466583251953125) + (vec3(_3422.w, _3429.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3429.zw, _3436.x) * (0.48860299587249755859375 * _2836.z))) + (_3436.yzw * (0.48860299587249755859375 * _2836.x))) + (_3443.xyz * (_3493 * _2836.y))) + (vec3(_3443.w, _3450.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3450.zw, _3457.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3457.yzw * (_3493 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3417 + 6, _3405), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3528 = (_3021 * _2983) + _3011;
            int _3524;
            if (draw.probeGrid.z > 0.5)
            {
                _3524 = ((_2983 * _2987) - 1) - _3528;
            }
            else
            {
                _3524 = _3528;
            }
            int _3536 = _3007 * 7;
            vec4 _3541 = texelFetch(garnet_sampler11, ivec2(_3536, _3524), 0);
            vec4 _3548 = texelFetch(garnet_sampler11, ivec2(_3536 + 1, _3524), 0);
            vec4 _3555 = texelFetch(garnet_sampler11, ivec2(_3536 + 2, _3524), 0);
            vec4 _3562 = texelFetch(garnet_sampler11, ivec2(_3536 + 3, _3524), 0);
            vec4 _3569 = texelFetch(garnet_sampler11, ivec2(_3536 + 4, _3524), 0);
            vec4 _3576 = texelFetch(garnet_sampler11, ivec2(_3536 + 5, _3524), 0);
            float _3612 = 1.09254801273345947265625 * _2836.x;
            vec3 _3642 = max(((((((((_3541.xyz * 0.2820949852466583251953125) + (vec3(_3541.w, _3548.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3548.zw, _3555.x) * (0.48860299587249755859375 * _2836.z))) + (_3555.yzw * (0.48860299587249755859375 * _2836.x))) + (_3562.xyz * (_3612 * _2836.y))) + (vec3(_3562.w, _3569.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3569.zw, _3576.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3576.yzw * (_3612 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3536 + 6, _3524), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3647 = (_3021 * _2983) + _3011;
            int _3643;
            if (draw.probeGrid.z > 0.5)
            {
                _3643 = ((_2983 * _2987) - 1) - _3647;
            }
            else
            {
                _3643 = _3647;
            }
            int _3655 = _3017 * 7;
            vec4 _3660 = texelFetch(garnet_sampler11, ivec2(_3655, _3643), 0);
            vec4 _3667 = texelFetch(garnet_sampler11, ivec2(_3655 + 1, _3643), 0);
            vec4 _3674 = texelFetch(garnet_sampler11, ivec2(_3655 + 2, _3643), 0);
            vec4 _3681 = texelFetch(garnet_sampler11, ivec2(_3655 + 3, _3643), 0);
            vec4 _3688 = texelFetch(garnet_sampler11, ivec2(_3655 + 4, _3643), 0);
            vec4 _3695 = texelFetch(garnet_sampler11, ivec2(_3655 + 5, _3643), 0);
            float _3731 = 1.09254801273345947265625 * _2836.x;
            vec3 _3761 = max(((((((((_3660.xyz * 0.2820949852466583251953125) + (vec3(_3660.w, _3667.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3667.zw, _3674.x) * (0.48860299587249755859375 * _2836.z))) + (_3674.yzw * (0.48860299587249755859375 * _2836.x))) + (_3681.xyz * (_3731 * _2836.y))) + (vec3(_3681.w, _3688.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3688.zw, _3695.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3695.yzw * (_3731 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3655 + 6, _3643), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3766 = (_3021 * _2983) + _3019;
            int _3762;
            if (draw.probeGrid.z > 0.5)
            {
                _3762 = ((_2983 * _2987) - 1) - _3766;
            }
            else
            {
                _3762 = _3766;
            }
            int _3774 = _3007 * 7;
            vec4 _3779 = texelFetch(garnet_sampler11, ivec2(_3774, _3762), 0);
            vec4 _3786 = texelFetch(garnet_sampler11, ivec2(_3774 + 1, _3762), 0);
            vec4 _3793 = texelFetch(garnet_sampler11, ivec2(_3774 + 2, _3762), 0);
            vec4 _3800 = texelFetch(garnet_sampler11, ivec2(_3774 + 3, _3762), 0);
            vec4 _3807 = texelFetch(garnet_sampler11, ivec2(_3774 + 4, _3762), 0);
            vec4 _3814 = texelFetch(garnet_sampler11, ivec2(_3774 + 5, _3762), 0);
            float _3850 = 1.09254801273345947265625 * _2836.x;
            vec3 _3880 = max(((((((((_3779.xyz * 0.2820949852466583251953125) + (vec3(_3779.w, _3786.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3786.zw, _3793.x) * (0.48860299587249755859375 * _2836.z))) + (_3793.yzw * (0.48860299587249755859375 * _2836.x))) + (_3800.xyz * (_3850 * _2836.y))) + (vec3(_3800.w, _3807.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3807.zw, _3814.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3814.yzw * (_3850 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3774 + 6, _3762), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            int _3885 = (_3021 * _2983) + _3019;
            int _3881;
            if (draw.probeGrid.z > 0.5)
            {
                _3881 = ((_2983 * _2987) - 1) - _3885;
            }
            else
            {
                _3881 = _3885;
            }
            int _3893 = _3017 * 7;
            vec4 _3898 = texelFetch(garnet_sampler11, ivec2(_3893, _3881), 0);
            vec4 _3905 = texelFetch(garnet_sampler11, ivec2(_3893 + 1, _3881), 0);
            vec4 _3912 = texelFetch(garnet_sampler11, ivec2(_3893 + 2, _3881), 0);
            vec4 _3919 = texelFetch(garnet_sampler11, ivec2(_3893 + 3, _3881), 0);
            vec4 _3926 = texelFetch(garnet_sampler11, ivec2(_3893 + 4, _3881), 0);
            vec4 _3933 = texelFetch(garnet_sampler11, ivec2(_3893 + 5, _3881), 0);
            float _3969 = 1.09254801273345947265625 * _2836.x;
            vec3 _3999 = max(((((((((_3898.xyz * 0.2820949852466583251953125) + (vec3(_3898.w, _3905.xy) * (0.48860299587249755859375 * _2836.y))) + (vec3(_3905.zw, _3912.x) * (0.48860299587249755859375 * _2836.z))) + (_3912.yzw * (0.48860299587249755859375 * _2836.x))) + (_3919.xyz * (_3969 * _2836.y))) + (vec3(_3919.w, _3926.xy) * ((1.09254801273345947265625 * _2836.y) * _2836.z))) + (vec3(_3926.zw, _3933.x) * (0.3153919875621795654296875 * (((3.0 * _2836.z) * _2836.z) - 1.0)))) + (_3933.yzw * (_3969 * _2836.z))) + (texelFetch(garnet_sampler11, ivec2(_3893 + 6, _3881), 0).xyz * (0.546274006366729736328125 * ((_2836.x * _2836.x) - (_2836.y * _2836.y)))), vec3(0.0));
            vec3 _3036 = vec3(_3026.x);
            vec3 _3042 = vec3(_3026.y);
            _2835 = mix(mix(mix(_3166, _3285, _3036), mix(_3404, _3523, _3036), _3042), mix(mix(_3642, _3761, _3036), mix(_3880, _3999, _3036), _3042), vec3(_3026.z));
            break;
        }
        vec3 _4003 = _2836 * _2836;
        vec3 _4000;
        if (_2836.x >= 0.0)
        {
            _4000 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4000 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4010 = _4000;
        if (_2836.y >= 0.0)
        {
            _4000 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4000 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4018 = _4000;
        if (_2836.z >= 0.0)
        {
            _4000 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4000 = draw.diffuseProbe.data[5].xyz;
        }
        _2835 = draw.environment.data[0].xyz + (((_4010 * _4003.x) + (_4018 * _4003.y)) + (_4000 * _4003.z));
        break;
    } while(false);
    int _4037 = int(draw.environment.data[0].w);
    vec3 diffuseTint = albedo * (1.0 - (metal * 0.85000002384185791015625));
    vec3 _1248 = mix(vec3(1.0), albedo, vec3(metal));
    shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _37;
    float vis;
    float mainSunMask_1;
    vec3 _4038;
    float _4039;
    float _4106;
    bool _4107;
    int _4108;
    int _4109;
    float _4110;
    float _4111;
    mat4 _4112;
    bool _4113;
    bool _4114;
    bool _4115;
    float _4116;
    mat4 _4117;
    float _4513;
    bool _4514;
    float _4716;
    bool _4717;
    vec2 _4918;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4037)
        {
            break;
        }
        int _4042 = 2 * i;
        int _4043 = 4 + _4042;
        bool _4048 = draw.environment.data[_4043].w > 0.0;
        if (_4048)
        {
            _4038 = draw.environment.data[_4043].xyz - garnet_varying0;
        }
        else
        {
            _4038 = draw.environment.data[_4043].xyz;
        }
        float _4057 = max(length(_4038), 9.9999999747524270787835121154785e-07);
        vec3 L = _4038 / vec3(_4057);
        if (_4048)
        {
            _4039 = max(1.0 - (_4057 / draw.environment.data[_4043].w), 0.0);
        }
        else
        {
            _4039 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4039 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4042].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _4042].xyz * _4039) * _4039;
        if (!shadowed)
        {
            _37 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _37 = false;
        }
        if (_37)
        {
            do
            {
                float _4122 = clamp(dot(geomN, L), 0.0, 1.0);
                float _4124 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4107 = true;
                }
                else
                {
                    _4107 = draw.shadow.w == 5.0;
                }
                if (_4107)
                {
                    int _4142 = int(draw.cascadeShadow.data[13].x);
                    if (_4142 < 2)
                    {
                        _4106 = 1.0;
                        break;
                    }
                    mat4 _4503 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _4507 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _4511 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4173 = 1.0 - _4122;
                    vec3 _4177 = garnet_varying0 + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4173)));
                    _4108 = 0;
                    for (;;)
                    {
                        if (!(_4108 < 3))
                        {
                            _4109 = -1;
                            _4110 = 0.0;
                            break;
                        }
                        if (_4108 >= _4142)
                        {
                            _4109 = -1;
                            _4110 = 0.0;
                            break;
                        }
                        if (_4108 == 0)
                        {
                            _4112 = _4503;
                        }
                        else
                        {
                            if (_4108 == 1)
                            {
                                _4112 = _4507;
                            }
                            else
                            {
                                _4112 = _4511;
                            }
                        }
                        vec4 _4202 = vec4(_4177, 1.0) * _4112;
                        float _4204 = _4202.w;
                        vec3 _4206 = _4202.xyz / vec3(_4204);
                        if (_4204 > 0.0)
                        {
                            _4107 = abs(_4206.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4107 = false;
                        }
                        if (_4107)
                        {
                            _4113 = abs(_4206.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4113 = false;
                        }
                        if (_4113)
                        {
                            _4114 = _4206.z >= 0.0;
                        }
                        else
                        {
                            _4114 = false;
                        }
                        if (_4114)
                        {
                            _4115 = _4206.z <= 1.0;
                        }
                        else
                        {
                            _4115 = false;
                        }
                        if (_4115)
                        {
                            _4109 = _4108;
                            _4110 = max(abs(_4206.x), abs(_4206.y));
                            break;
                        }
                        _4108++;
                        continue;
                    }
                    if (_4109 < 0)
                    {
                        _4106 = 1.0;
                        break;
                    }
                    float _4256 = draw.cascadeShadow.data[14].z / float(_4142);
                    float _4261 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4173));
                    bool _4265 = _4109 == 0;
                    if (_4265)
                    {
                        _4111 = 1.0;
                    }
                    else
                    {
                        if (_4109 == 1)
                        {
                            _4111 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4111 = 3.0;
                        }
                    }
                    float _4275 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4173);
                    if (_4265)
                    {
                        _4112 = _4503;
                    }
                    else
                    {
                        if (_4109 == 1)
                        {
                            _4112 = _4507;
                        }
                        else
                        {
                            _4112 = _4511;
                        }
                    }
                    vec4 _4295 = vec4(draw.cascadeShadow.data[14].x + (float(_4109) * _4256), draw.cascadeShadow.data[14].y, _4256, draw.cascadeShadow.data[14].w);
                    float _4297 = _4261 * _4111;
                    do
                    {
                        vec4 _4525 = vec4(garnet_varying0 + (geomN * (_4275 * _4111)), 1.0) * _4112;
                        float _4527 = _4525.w;
                        vec3 _4529 = _4525.xyz / vec3(_4527);
                        if (_4527 <= 0.0)
                        {
                            _4514 = true;
                        }
                        else
                        {
                            _4514 = any(greaterThan(abs(_4529.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_4514)
                        {
                            _4514 = true;
                        }
                        else
                        {
                            _4514 = _4529.z < 0.0;
                        }
                        if (_4514)
                        {
                            _4514 = true;
                        }
                        else
                        {
                            _4514 = _4529.z > 1.0;
                        }
                        if (_4514)
                        {
                            _4513 = 1.0;
                            break;
                        }
                        uvec2 _4675 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _4682 = vec2(float(_4675.x), float(_4675.y));
                        vec2 _4555 = _4295.zw * _4682;
                        vec2 _4560 = ((_4529.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4555;
                        int _4515 = 0;
                        float _4517 = 0.0;
                        int _4516 = 0;
                        for (;;)
                        {
                            if (!(_4515 < 8))
                            {
                                break;
                            }
                            float _4685 = float(_4515);
                            float _4691 = (_4685 * 2.3999631404876708984375) + _4124;
                            vec2 _4581 = _4295.xy + (clamp(_4560 + ((vec2(cos(_4691), sin(_4691)) * sqrt((_4685 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4555 - vec2(0.5)) / _4682);
                            float _4583 = _4581.y;
                            _4581.y = mix(_4583, 1.0 - _4583, draw.options.z);
                            float _4698 = dot(textureLod(garnet_sampler1, _4581, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4698 < (_4529.z - _4297))
                            {
                                _4517 += _4698;
                                _4516++;
                            }
                            _4515++;
                            continue;
                        }
                        if (_4516 == 0)
                        {
                            _4513 = 1.0;
                            break;
                        }
                        float _4615 = _4529.z;
                        float _4620 = clamp(1.14999997615814208984375 + (max(_4615 - (_4517 / float(_4516)), 0.0) * (130.0 / _4111)), 1.14999997615814208984375, 7.5);
                        _4515 = 0;
                        float _4519 = 0.0;
                        for (;;)
                        {
                            if (!(_4515 < 16))
                            {
                                break;
                            }
                            float _4701 = float(_4515);
                            float _4707 = (_4701 * 2.3999631404876708984375) + _4124;
                            vec2 _4638 = _4295.xy + (clamp(_4560 + ((vec2(cos(_4707), sin(_4707)) * sqrt((_4701 + 0.5) * 0.0625)) * _4620), vec2(0.5), _4555 - vec2(0.5)) / _4682);
                            float _4640 = _4638.y;
                            _4638.y = mix(_4640, 1.0 - _4640, draw.options.z);
                            if ((_4615 - _4297) > dot(textureLod(garnet_sampler1, _4638, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4517 = 1.0;
                            }
                            else
                            {
                                _4517 = 0.0;
                            }
                            _4515++;
                            _4519 += _4517;
                            continue;
                        }
                        _4513 = 1.0 - (draw.cascadeShadow.data[13].z * (_4519 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4107 = (_4109 + 1) < _4142;
                    }
                    else
                    {
                        _4107 = false;
                    }
                    if (_4107)
                    {
                        float _4316 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4110);
                        if (_4316 > 0.0)
                        {
                            int _4320 = _4109 + 1;
                            bool _4321 = _4320 == 1;
                            if (_4321)
                            {
                                _4116 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4116 = 3.0;
                            }
                            if (_4321)
                            {
                                _4117 = _4507;
                            }
                            else
                            {
                                _4117 = _4511;
                            }
                            vec4 _4335 = vec4(draw.cascadeShadow.data[14].x + (float(_4320) * _4256), draw.cascadeShadow.data[14].y, _4256, draw.cascadeShadow.data[14].w);
                            float _4337 = _4261 * _4116;
                            do
                            {
                                vec4 _4728 = vec4(garnet_varying0 + (geomN * (_4275 * _4116)), 1.0) * _4117;
                                float _4730 = _4728.w;
                                vec3 _4732 = _4728.xyz / vec3(_4730);
                                if (_4730 <= 0.0)
                                {
                                    _4717 = true;
                                }
                                else
                                {
                                    _4717 = any(greaterThan(abs(_4732.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_4717)
                                {
                                    _4717 = true;
                                }
                                else
                                {
                                    _4717 = _4732.z < 0.0;
                                }
                                if (_4717)
                                {
                                    _4717 = true;
                                }
                                else
                                {
                                    _4717 = _4732.z > 1.0;
                                }
                                if (_4717)
                                {
                                    _4716 = 1.0;
                                    break;
                                }
                                uvec2 _4878 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _4885 = vec2(float(_4878.x), float(_4878.y));
                                vec2 _4758 = _4335.zw * _4885;
                                vec2 _4763 = ((_4732.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4758;
                                int _4718 = 0;
                                float _4720 = 0.0;
                                int _4719 = 0;
                                for (;;)
                                {
                                    if (!(_4718 < 8))
                                    {
                                        break;
                                    }
                                    float _4888 = float(_4718);
                                    float _4894 = (_4888 * 2.3999631404876708984375) + _4124;
                                    vec2 _4784 = _4335.xy + (clamp(_4763 + ((vec2(cos(_4894), sin(_4894)) * sqrt((_4888 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4758 - vec2(0.5)) / _4885);
                                    float _4786 = _4784.y;
                                    _4784.y = mix(_4786, 1.0 - _4786, draw.options.z);
                                    float _4901 = dot(textureLod(garnet_sampler1, _4784, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4901 < (_4732.z - _4337))
                                    {
                                        _4720 += _4901;
                                        _4719++;
                                    }
                                    _4718++;
                                    continue;
                                }
                                if (_4719 == 0)
                                {
                                    _4716 = 1.0;
                                    break;
                                }
                                float _4818 = _4732.z;
                                float _4823 = clamp(1.14999997615814208984375 + (max(_4818 - (_4720 / float(_4719)), 0.0) * (130.0 / _4116)), 1.14999997615814208984375, 7.5);
                                _4718 = 0;
                                float _4722 = 0.0;
                                for (;;)
                                {
                                    if (!(_4718 < 16))
                                    {
                                        break;
                                    }
                                    float _4904 = float(_4718);
                                    float _4910 = (_4904 * 2.3999631404876708984375) + _4124;
                                    vec2 _4841 = _4335.xy + (clamp(_4763 + ((vec2(cos(_4910), sin(_4910)) * sqrt((_4904 + 0.5) * 0.0625)) * _4823), vec2(0.5), _4758 - vec2(0.5)) / _4885);
                                    float _4843 = _4841.y;
                                    _4841.y = mix(_4843, 1.0 - _4843, draw.options.z);
                                    if ((_4818 - _4337) > dot(textureLod(garnet_sampler1, _4841, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4720 = 1.0;
                                    }
                                    else
                                    {
                                        _4720 = 0.0;
                                    }
                                    _4718++;
                                    _4722 += _4720;
                                    continue;
                                }
                                _4716 = 1.0 - (draw.cascadeShadow.data[13].z * (_4722 * 0.0625));
                                break;
                            } while(false);
                            _4106 = mix(_4513, _4716, _4316);
                            break;
                        }
                    }
                    _4106 = _4513;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4107 = true;
                }
                else
                {
                    _4107 = draw.shadow.w == 3.0;
                }
                if (!_4107)
                {
                    _4106 = 1.0;
                    break;
                }
                float _4359 = 1.0 - _4122;
                float _4368 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4359));
                vec4 _4372 = vec4(garnet_varying0 + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4359))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4374 = _4372.w;
                vec3 _4376 = _4372.xyz / vec3(_4374);
                if (_4374 <= 0.0)
                {
                    _4107 = true;
                }
                else
                {
                    _4107 = any(greaterThan(abs(_4376.xy), vec2(0.99500000476837158203125)));
                }
                if (_4107)
                {
                    _4107 = true;
                }
                else
                {
                    _4107 = _4376.z < 0.0;
                }
                if (_4107)
                {
                    _4107 = true;
                }
                else
                {
                    _4107 = _4376.z > 1.0;
                }
                if (_4107)
                {
                    _4106 = 1.0;
                    break;
                }
                vec2 _4923 = (_4376.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4918 = vec2(_4923.x, 1.0 - _4923.y);
                }
                else
                {
                    _4918 = _4923;
                }
                uvec2 _4942 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4404 = vec2(1.0) / vec2(float(_4942.x), float(_4942.y));
                _4108 = 0;
                _4110 = 0.0;
                _4109 = 0;
                for (;;)
                {
                    if (!(_4108 < 8))
                    {
                        break;
                    }
                    float _4952 = float(_4108);
                    float _4958 = (_4952 * 2.3999631404876708984375) + _4124;
                    float _4965 = dot(textureLod(garnet_sampler1, clamp(_4918 + (((vec2(cos(_4958), sin(_4958)) * sqrt((_4952 + 0.5) * 0.125)) * 6.5) * _4404), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4965 < (_4376.z - _4368))
                    {
                        _4110 += _4965;
                        _4109++;
                    }
                    _4108++;
                    continue;
                }
                if (_4109 == 0)
                {
                    _4106 = 1.0;
                    break;
                }
                float _4443 = _4376.z;
                float _4452 = clamp(1.25 + (max(_4443 - (_4110 / float(_4109)), 0.0) * 140.0), 1.25, 8.5);
                _4108 = 0;
                _4111 = 0.0;
                for (;;)
                {
                    if (!(_4108 < 16))
                    {
                        break;
                    }
                    float _4968 = float(_4108);
                    float _4974 = (_4968 * 2.3999631404876708984375) + _4124;
                    if ((_4443 - _4368) > dot(textureLod(garnet_sampler1, clamp(_4918 + (((vec2(cos(_4974), sin(_4974)) * sqrt((_4968 + 0.5) * 0.0625)) * _4452) * _4404), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4110 = 1.0;
                    }
                    else
                    {
                        _4110 = 0.0;
                    }
                    _4108++;
                    _4111 += _4110;
                    continue;
                }
                _4106 = 1.0 - (draw.shadow.y * (_4111 * 0.0625));
                break;
            } while(false);
            vis = _4106;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0) * _4106) * nScale, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2282 = max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2282) * vis) * nScale);
        specTotal += ((((rad * _1248) * (((pow(max(dot(N, normalize(L + _743)), 0.0), mix(72.0, 12.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * 0.3400000035762786865234375) * parameters.specularStrength)) * vis) * step(0.001000000047497451305389404296875, _2282));
        continue;
    }
    vec3 _4994 = garnet_varying0 - draw.environment.data[2].xyz;
    float _4998 = length(_4994);
    float _5006 = (draw.environment.data[1].w * _4998) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _5009 = _4994 / vec3(max(_4998, 9.9999999747524270787835121154785e-07));
    _5044 = false;
    vec3 _5045;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5044 = true;
            _5045 = draw.environment.data[1].xyz;
            break;
        }
        int _5046 = 0;
        vec3 _5047;
        for (;;)
        {
            bool _5064_ladder_break = false;
            do
            {
                if (!(_5046 < int(draw.environment.data[0].w)))
                {
                    _5064_ladder_break = true;
                    break;
                }
                int _5075 = 2 * _5046;
                int _5076 = 4 + _5075;
                if (draw.environment.data[_5076].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5047 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5047 = draw.environment.data[_5076].xyz;
                }
                float _5099 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5044 = true;
                _5045 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5075].xyz * draw.environment.data[3].y) * ((1.0 - _5099) / pow(max((1.0 + _5099) - ((2.0 * draw.environment.data[3].z) * dot(_5009, normalize(_5047))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5064_ladder_break = true;
                break;
            } while(false);
            if (_5064_ladder_break)
            {
                break;
            }
            _5046++;
            continue;
        }
        if (_5044)
        {
            break;
        }
        _5044 = true;
        _5045 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5035 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_buildingSplatFragment = vec4(mix(mix((mix(diffuseTint * vec3(0.819999992847442626953125, 0.910000026226043701171875, 1.10000002384185791015625), diffuseTint, vec3(smoothstep(0.0, 0.5, mainSunMask))) * ((mix((_2835 * vec3(1.03999996185302734375, 0.920000016689300537109375, 0.7599999904632568359375)) * 0.7799999713897705078125, _2835 * vec3(0.839999973773956298828125, 0.959999978542327880859375, 1.15999996662139892578125), vec3((N.y * 0.5) + 0.5)) * nScale) + direct)) + specTotal, _5045, vec3(1.0 - exp((-_5006) * _5006))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_5035) * _5035))), 1.0);
}

