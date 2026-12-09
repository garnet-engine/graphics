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
    bool _4912 = false;
    vec3 _2466 = vec3(garnet_varying2, 1.0);
    float _2470 = dot(draw.uvU.xyz, _2466);
    float _2474 = dot(draw.uvV.xyz, _2466);
    vec2 _2463;
    if (draw.options.y > 0.0)
    {
        _2463 = vec2(_2470, 1.0 - _2474);
    }
    else
    {
        _2463 = vec2(_2470, _2474);
    }
    vec3 _2488 = dFdx(garnet_varying0);
    vec3 _2494 = dFdy(garnet_varying0);
    vec2 _2497 = dFdx(_2463);
    vec2 _2503 = dFdy(_2463);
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
        geomN = normalize(cross(_2488, _2494));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _254 = max(parameters.tileScale, 0.0500000007450580596923828125);
    vec2 _2522 = (vec2(0.0199999995529651641845703125) + (fract(_2463 * _254) * 0.959999978542327880859375)) * 0.5;
    vec2 _2533 = vec2(0.5, 0.0) + ((vec2(0.0199999995529651641845703125) + (fract(_2463 * _254) * 0.959999978542327880859375)) * 0.5);
    vec2 _2543 = vec2(0.0, 0.5) + ((vec2(0.0199999995529651641845703125) + (fract(_2463 * _254) * 0.959999978542327880859375)) * 0.5);
    vec2 _2553 = vec2(0.5) + ((vec2(0.0199999995529651641845703125) + (fract(_2463 * _254) * 0.959999978542327880859375)) * 0.5);
    float _282 = _254 * 0.4799999892711639404296875;
    vec2 qduv1 = _2497 * _282;
    vec2 qduv2 = _2503 * _282;
    bool hasNormal = abs(draw.mapFlags.y) > 0.5;
    vec4 n0;
    vec4 n1;
    vec4 n2;
    vec4 n3;
    if (hasNormal)
    {
        vec2 _2554;
        if (draw.mapFlags.y < 0.0)
        {
            _2554 = vec2(_2522.x, 1.0 - _2522.y);
        }
        else
        {
            _2554 = _2522;
        }
        vec2 _2566;
        if (draw.mapFlags.y < 0.0)
        {
            _2566 = vec2(_2533.x, 1.0 - _2533.y);
        }
        else
        {
            _2566 = _2533;
        }
        vec2 _2578;
        if (draw.mapFlags.y < 0.0)
        {
            _2578 = vec2(_2543.x, 1.0 - _2543.y);
        }
        else
        {
            _2578 = _2543;
        }
        vec2 _2590;
        if (draw.mapFlags.y < 0.0)
        {
            _2590 = vec2(_2553.x, 1.0 - _2553.y);
        }
        else
        {
            _2590 = _2553;
        }
        n0 = textureGrad(garnet_sampler4, _2554, qduv1, qduv2);
        n1 = textureGrad(garnet_sampler4, _2566, qduv1, qduv2);
        n2 = textureGrad(garnet_sampler4, _2578, qduv1, qduv2);
        n3 = textureGrad(garnet_sampler4, _2590, qduv1, qduv2);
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
    vec3 albedo_1 = ((((textureGrad(garnet_sampler0, _2522, qduv1, qduv2).xyz * w.x) + (textureGrad(garnet_sampler0, _2533, qduv1, qduv2).xyz * w.y)) + (textureGrad(garnet_sampler0, _2543, qduv1, qduv2).xyz * w.z)) + (textureGrad(garnet_sampler0, _2553, qduv1, qduv2).xyz * w.w)) * draw.tint.xyz;
    vec3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        vec2 _475 = (garnet_varying0.xz * 0.10999999940395355224609375) + vec2(garnet_varying0.y * 0.17000000178813934326171875, 2.2999999523162841796875);
        vec2 _2604 = floor(_475);
        vec2 _2605 = fract(_475);
        vec2 _2610 = (_2605 * _2605) * (vec2(3.0) - (_2605 * 2.0));
        vec2 _2626 = fract(_2604 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2631 = _2626 + vec2(dot(_2626, _2626 + vec2(45.31999969482421875)));
        vec2 _2639 = fract((_2604 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2644 = _2639 + vec2(dot(_2639, _2639 + vec2(45.31999969482421875)));
        vec2 _2652 = fract((_2604 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2657 = _2652 + vec2(dot(_2652, _2652 + vec2(45.31999969482421875)));
        vec2 _2665 = fract((_2604 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2670 = _2665 + vec2(dot(_2665, _2665 + vec2(45.31999969482421875)));
        float _2618 = _2610.x;
        vec2 _532 = (garnet_varying0.xz * 0.37000000476837158203125) - vec2(garnet_varying0.y * 0.310000002384185791015625, 6.69999980926513671875);
        vec2 _2677 = floor(_532);
        vec2 _2678 = fract(_532);
        vec2 _2683 = (_2678 * _2678) * (vec2(3.0) - (_2678 * 2.0));
        vec2 _2699 = fract(_2677 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2704 = _2699 + vec2(dot(_2699, _2699 + vec2(45.31999969482421875)));
        vec2 _2712 = fract((_2677 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2717 = _2712 + vec2(dot(_2712, _2712 + vec2(45.31999969482421875)));
        vec2 _2725 = fract((_2677 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2730 = _2725 + vec2(dot(_2725, _2725 + vec2(45.31999969482421875)));
        vec2 _2738 = fract((_2677 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2743 = _2738 + vec2(dot(_2738, _2738 + vec2(45.31999969482421875)));
        float _2691 = _2683.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2631.x * _2631.y), fract(_2644.x * _2644.y), _2618), mix(fract(_2657.x * _2657.y), fract(_2670.x * _2670.y), _2618), _2610.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2704.x * _2704.y), fract(_2717.x * _2717.y), _2691), mix(fract(_2730.x * _2730.y), fract(_2743.x * _2743.y), _2691), _2683.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.14999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    vec3 N;
    float nScale;
    if (hasNormal)
    {
        vec3 _552 = cross(_2494, geomN);
        vec3 _554 = cross(geomN, _2488);
        vec3 T = (_552 * _2497.x) + (_554 * _2503.x);
        vec3 B = (_552 * _2497.y) + (_554 * _2503.y);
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
        vec3 orm = (((textureGrad(garnet_sampler3, _2522, qduv1, qduv2).xyz * w.x) + (textureGrad(garnet_sampler3, _2533, qduv1, qduv2).xyz * w.y)) + (textureGrad(garnet_sampler3, _2543, qduv1, qduv2).xyz * w.z)) + (textureGrad(garnet_sampler3, _2553, qduv1, qduv2).xyz * w.w);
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
    vec3 _4996 = garnet_varying0;
    vec3 _4997 = garnet_varying1;
    vec2 _4998 = garnet_varying2;
    vec2 _5000 = garnet_varying5;
    vec2 _5001 = garnet_varying6;
    vec2 _5002 = garnet_varying7;
    vec3 _2756;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2820 = abs(draw.lightmap.x) - 1.0;
            vec2 _2822;
            do
            {
                if (_2820 > 2.5)
                {
                    _2822 = _5002;
                    break;
                }
                if (_2820 > 1.5)
                {
                    _2822 = _5001;
                    break;
                }
                if (_2820 > 0.5)
                {
                    _2822 = _5000;
                    break;
                }
                _2822 = _4998;
                break;
            } while(false);
            vec2 _2806 = (_2822 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _2845;
            if (draw.lightmap.x < 0.0)
            {
                _2845 = vec2(_2806.x, 1.0 - _2806.y);
            }
            else
            {
                _2845 = _2806;
            }
            _2756 = texture(garnet_sampler10, _2845).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            vec3 _2757;
            if (dot(_4997, _4997) > 0.0)
            {
                _2757 = normalize(_4997);
            }
            else
            {
                _2757 = vec3(0.0, 1.0, 0.0);
            }
            int _2881 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2885 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2894 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2896 = _2881 - 1;
            int _2898 = _2885 - 1;
            vec3 _2901 = clamp((_4996 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_2894), float(_2896), float(_2898));
            int _2905 = clamp(int(floor(_2901.x)), 0, _2894);
            int _2909 = clamp(int(floor(_2901.y)), 0, _2896);
            int _2913 = clamp(int(floor(_2901.z)), 0, _2898);
            int _2915 = min((_2905 + 1), _2894);
            int _2917 = min((_2909 + 1), _2896);
            int _2919 = min((_2913 + 1), _2898);
            vec3 _2924 = _2901 - vec3(float(_2905), float(_2909), float(_2913));
            int _2950 = (_2913 * _2881) + _2909;
            int _2946;
            if (draw.probeGrid.z > 0.5)
            {
                _2946 = ((_2881 * _2885) - 1) - _2950;
            }
            else
            {
                _2946 = _2950;
            }
            int _2958 = _2905 * 7;
            vec4 _2963 = texelFetch(garnet_sampler11, ivec2(_2958, _2946), 0);
            vec4 _2970 = texelFetch(garnet_sampler11, ivec2(_2958 + 1, _2946), 0);
            vec4 _2977 = texelFetch(garnet_sampler11, ivec2(_2958 + 2, _2946), 0);
            vec4 _2984 = texelFetch(garnet_sampler11, ivec2(_2958 + 3, _2946), 0);
            vec4 _2991 = texelFetch(garnet_sampler11, ivec2(_2958 + 4, _2946), 0);
            vec4 _2998 = texelFetch(garnet_sampler11, ivec2(_2958 + 5, _2946), 0);
            float _3034 = 1.09254801273345947265625 * _2757.x;
            vec3 _3064 = max(((((((((_2963.xyz * 0.2820949852466583251953125) + (vec3(_2963.w, _2970.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_2970.zw, _2977.x) * (0.48860299587249755859375 * _2757.z))) + (_2977.yzw * (0.48860299587249755859375 * _2757.x))) + (_2984.xyz * (_3034 * _2757.y))) + (vec3(_2984.w, _2991.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_2991.zw, _2998.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_2998.yzw * (_3034 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_2958 + 6, _2946), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3069 = (_2913 * _2881) + _2909;
            int _3065;
            if (draw.probeGrid.z > 0.5)
            {
                _3065 = ((_2881 * _2885) - 1) - _3069;
            }
            else
            {
                _3065 = _3069;
            }
            int _3077 = _2915 * 7;
            vec4 _3082 = texelFetch(garnet_sampler11, ivec2(_3077, _3065), 0);
            vec4 _3089 = texelFetch(garnet_sampler11, ivec2(_3077 + 1, _3065), 0);
            vec4 _3096 = texelFetch(garnet_sampler11, ivec2(_3077 + 2, _3065), 0);
            vec4 _3103 = texelFetch(garnet_sampler11, ivec2(_3077 + 3, _3065), 0);
            vec4 _3110 = texelFetch(garnet_sampler11, ivec2(_3077 + 4, _3065), 0);
            vec4 _3117 = texelFetch(garnet_sampler11, ivec2(_3077 + 5, _3065), 0);
            float _3153 = 1.09254801273345947265625 * _2757.x;
            vec3 _3183 = max(((((((((_3082.xyz * 0.2820949852466583251953125) + (vec3(_3082.w, _3089.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3089.zw, _3096.x) * (0.48860299587249755859375 * _2757.z))) + (_3096.yzw * (0.48860299587249755859375 * _2757.x))) + (_3103.xyz * (_3153 * _2757.y))) + (vec3(_3103.w, _3110.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3110.zw, _3117.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3117.yzw * (_3153 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3077 + 6, _3065), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3188 = (_2913 * _2881) + _2917;
            int _3184;
            if (draw.probeGrid.z > 0.5)
            {
                _3184 = ((_2881 * _2885) - 1) - _3188;
            }
            else
            {
                _3184 = _3188;
            }
            int _3196 = _2905 * 7;
            vec4 _3201 = texelFetch(garnet_sampler11, ivec2(_3196, _3184), 0);
            vec4 _3208 = texelFetch(garnet_sampler11, ivec2(_3196 + 1, _3184), 0);
            vec4 _3215 = texelFetch(garnet_sampler11, ivec2(_3196 + 2, _3184), 0);
            vec4 _3222 = texelFetch(garnet_sampler11, ivec2(_3196 + 3, _3184), 0);
            vec4 _3229 = texelFetch(garnet_sampler11, ivec2(_3196 + 4, _3184), 0);
            vec4 _3236 = texelFetch(garnet_sampler11, ivec2(_3196 + 5, _3184), 0);
            float _3272 = 1.09254801273345947265625 * _2757.x;
            vec3 _3302 = max(((((((((_3201.xyz * 0.2820949852466583251953125) + (vec3(_3201.w, _3208.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3208.zw, _3215.x) * (0.48860299587249755859375 * _2757.z))) + (_3215.yzw * (0.48860299587249755859375 * _2757.x))) + (_3222.xyz * (_3272 * _2757.y))) + (vec3(_3222.w, _3229.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3229.zw, _3236.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3236.yzw * (_3272 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3196 + 6, _3184), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3307 = (_2913 * _2881) + _2917;
            int _3303;
            if (draw.probeGrid.z > 0.5)
            {
                _3303 = ((_2881 * _2885) - 1) - _3307;
            }
            else
            {
                _3303 = _3307;
            }
            int _3315 = _2915 * 7;
            vec4 _3320 = texelFetch(garnet_sampler11, ivec2(_3315, _3303), 0);
            vec4 _3327 = texelFetch(garnet_sampler11, ivec2(_3315 + 1, _3303), 0);
            vec4 _3334 = texelFetch(garnet_sampler11, ivec2(_3315 + 2, _3303), 0);
            vec4 _3341 = texelFetch(garnet_sampler11, ivec2(_3315 + 3, _3303), 0);
            vec4 _3348 = texelFetch(garnet_sampler11, ivec2(_3315 + 4, _3303), 0);
            vec4 _3355 = texelFetch(garnet_sampler11, ivec2(_3315 + 5, _3303), 0);
            float _3391 = 1.09254801273345947265625 * _2757.x;
            vec3 _3421 = max(((((((((_3320.xyz * 0.2820949852466583251953125) + (vec3(_3320.w, _3327.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3327.zw, _3334.x) * (0.48860299587249755859375 * _2757.z))) + (_3334.yzw * (0.48860299587249755859375 * _2757.x))) + (_3341.xyz * (_3391 * _2757.y))) + (vec3(_3341.w, _3348.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3348.zw, _3355.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3355.yzw * (_3391 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3315 + 6, _3303), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3426 = (_2919 * _2881) + _2909;
            int _3422;
            if (draw.probeGrid.z > 0.5)
            {
                _3422 = ((_2881 * _2885) - 1) - _3426;
            }
            else
            {
                _3422 = _3426;
            }
            int _3434 = _2905 * 7;
            vec4 _3439 = texelFetch(garnet_sampler11, ivec2(_3434, _3422), 0);
            vec4 _3446 = texelFetch(garnet_sampler11, ivec2(_3434 + 1, _3422), 0);
            vec4 _3453 = texelFetch(garnet_sampler11, ivec2(_3434 + 2, _3422), 0);
            vec4 _3460 = texelFetch(garnet_sampler11, ivec2(_3434 + 3, _3422), 0);
            vec4 _3467 = texelFetch(garnet_sampler11, ivec2(_3434 + 4, _3422), 0);
            vec4 _3474 = texelFetch(garnet_sampler11, ivec2(_3434 + 5, _3422), 0);
            float _3510 = 1.09254801273345947265625 * _2757.x;
            vec3 _3540 = max(((((((((_3439.xyz * 0.2820949852466583251953125) + (vec3(_3439.w, _3446.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3446.zw, _3453.x) * (0.48860299587249755859375 * _2757.z))) + (_3453.yzw * (0.48860299587249755859375 * _2757.x))) + (_3460.xyz * (_3510 * _2757.y))) + (vec3(_3460.w, _3467.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3467.zw, _3474.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3474.yzw * (_3510 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3434 + 6, _3422), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3545 = (_2919 * _2881) + _2909;
            int _3541;
            if (draw.probeGrid.z > 0.5)
            {
                _3541 = ((_2881 * _2885) - 1) - _3545;
            }
            else
            {
                _3541 = _3545;
            }
            int _3553 = _2915 * 7;
            vec4 _3558 = texelFetch(garnet_sampler11, ivec2(_3553, _3541), 0);
            vec4 _3565 = texelFetch(garnet_sampler11, ivec2(_3553 + 1, _3541), 0);
            vec4 _3572 = texelFetch(garnet_sampler11, ivec2(_3553 + 2, _3541), 0);
            vec4 _3579 = texelFetch(garnet_sampler11, ivec2(_3553 + 3, _3541), 0);
            vec4 _3586 = texelFetch(garnet_sampler11, ivec2(_3553 + 4, _3541), 0);
            vec4 _3593 = texelFetch(garnet_sampler11, ivec2(_3553 + 5, _3541), 0);
            float _3629 = 1.09254801273345947265625 * _2757.x;
            vec3 _3659 = max(((((((((_3558.xyz * 0.2820949852466583251953125) + (vec3(_3558.w, _3565.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3565.zw, _3572.x) * (0.48860299587249755859375 * _2757.z))) + (_3572.yzw * (0.48860299587249755859375 * _2757.x))) + (_3579.xyz * (_3629 * _2757.y))) + (vec3(_3579.w, _3586.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3586.zw, _3593.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3593.yzw * (_3629 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3553 + 6, _3541), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3664 = (_2919 * _2881) + _2917;
            int _3660;
            if (draw.probeGrid.z > 0.5)
            {
                _3660 = ((_2881 * _2885) - 1) - _3664;
            }
            else
            {
                _3660 = _3664;
            }
            int _3672 = _2905 * 7;
            vec4 _3677 = texelFetch(garnet_sampler11, ivec2(_3672, _3660), 0);
            vec4 _3684 = texelFetch(garnet_sampler11, ivec2(_3672 + 1, _3660), 0);
            vec4 _3691 = texelFetch(garnet_sampler11, ivec2(_3672 + 2, _3660), 0);
            vec4 _3698 = texelFetch(garnet_sampler11, ivec2(_3672 + 3, _3660), 0);
            vec4 _3705 = texelFetch(garnet_sampler11, ivec2(_3672 + 4, _3660), 0);
            vec4 _3712 = texelFetch(garnet_sampler11, ivec2(_3672 + 5, _3660), 0);
            float _3748 = 1.09254801273345947265625 * _2757.x;
            vec3 _3778 = max(((((((((_3677.xyz * 0.2820949852466583251953125) + (vec3(_3677.w, _3684.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3684.zw, _3691.x) * (0.48860299587249755859375 * _2757.z))) + (_3691.yzw * (0.48860299587249755859375 * _2757.x))) + (_3698.xyz * (_3748 * _2757.y))) + (vec3(_3698.w, _3705.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3705.zw, _3712.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3712.yzw * (_3748 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3672 + 6, _3660), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            int _3783 = (_2919 * _2881) + _2917;
            int _3779;
            if (draw.probeGrid.z > 0.5)
            {
                _3779 = ((_2881 * _2885) - 1) - _3783;
            }
            else
            {
                _3779 = _3783;
            }
            int _3791 = _2915 * 7;
            vec4 _3796 = texelFetch(garnet_sampler11, ivec2(_3791, _3779), 0);
            vec4 _3803 = texelFetch(garnet_sampler11, ivec2(_3791 + 1, _3779), 0);
            vec4 _3810 = texelFetch(garnet_sampler11, ivec2(_3791 + 2, _3779), 0);
            vec4 _3817 = texelFetch(garnet_sampler11, ivec2(_3791 + 3, _3779), 0);
            vec4 _3824 = texelFetch(garnet_sampler11, ivec2(_3791 + 4, _3779), 0);
            vec4 _3831 = texelFetch(garnet_sampler11, ivec2(_3791 + 5, _3779), 0);
            float _3867 = 1.09254801273345947265625 * _2757.x;
            vec3 _3897 = max(((((((((_3796.xyz * 0.2820949852466583251953125) + (vec3(_3796.w, _3803.xy) * (0.48860299587249755859375 * _2757.y))) + (vec3(_3803.zw, _3810.x) * (0.48860299587249755859375 * _2757.z))) + (_3810.yzw * (0.48860299587249755859375 * _2757.x))) + (_3817.xyz * (_3867 * _2757.y))) + (vec3(_3817.w, _3824.xy) * ((1.09254801273345947265625 * _2757.y) * _2757.z))) + (vec3(_3824.zw, _3831.x) * (0.3153919875621795654296875 * (((3.0 * _2757.z) * _2757.z) - 1.0)))) + (_3831.yzw * (_3867 * _2757.z))) + (texelFetch(garnet_sampler11, ivec2(_3791 + 6, _3779), 0).xyz * (0.546274006366729736328125 * ((_2757.x * _2757.x) - (_2757.y * _2757.y)))), vec3(0.0));
            vec3 _2934 = vec3(_2924.x);
            vec3 _2940 = vec3(_2924.y);
            _2756 = mix(mix(mix(_3064, _3183, _2934), mix(_3302, _3421, _2934), _2940), mix(mix(_3540, _3659, _2934), mix(_3778, _3897, _2934), _2940), vec3(_2924.z));
            break;
        }
        _2756 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3905 = int(draw.environment.data[0].w);
    vec3 diffuseTint = albedo * (1.0 - (metal * 0.85000002384185791015625));
    vec3 _1169 = mix(vec3(1.0), albedo, vec3(metal));
    shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _37;
    float vis;
    float mainSunMask_1;
    vec3 _3906;
    float _3907;
    float _3974;
    bool _3975;
    int _3976;
    int _3977;
    float _3978;
    float _3979;
    mat4 _3980;
    bool _3981;
    bool _3982;
    bool _3983;
    float _3984;
    mat4 _3985;
    float _4381;
    bool _4382;
    float _4584;
    bool _4585;
    vec2 _4786;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3905)
        {
            break;
        }
        int _3910 = 2 * i;
        int _3911 = 4 + _3910;
        bool _3916 = draw.environment.data[_3911].w > 0.0;
        if (_3916)
        {
            _3906 = draw.environment.data[_3911].xyz - garnet_varying0;
        }
        else
        {
            _3906 = draw.environment.data[_3911].xyz;
        }
        float _3925 = max(length(_3906), 9.9999999747524270787835121154785e-07);
        vec3 L = _3906 / vec3(_3925);
        if (_3916)
        {
            _3907 = max(1.0 - (_3925 / draw.environment.data[_3911].w), 0.0);
        }
        else
        {
            _3907 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3907 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3910].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _3910].xyz * _3907) * _3907;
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
                float _3990 = clamp(dot(geomN, L), 0.0, 1.0);
                float _3992 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3975 = true;
                }
                else
                {
                    _3975 = draw.shadow.w == 5.0;
                }
                if (_3975)
                {
                    int _4010 = int(draw.cascadeShadow.data[13].x);
                    if (_4010 < 2)
                    {
                        _3974 = 1.0;
                        break;
                    }
                    mat4 _4371 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _4375 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _4379 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4041 = 1.0 - _3990;
                    vec3 _4045 = garnet_varying0 + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4041)));
                    _3976 = 0;
                    for (;;)
                    {
                        if (!(_3976 < 3))
                        {
                            _3977 = -1;
                            _3978 = 0.0;
                            break;
                        }
                        if (_3976 >= _4010)
                        {
                            _3977 = -1;
                            _3978 = 0.0;
                            break;
                        }
                        if (_3976 == 0)
                        {
                            _3980 = _4371;
                        }
                        else
                        {
                            if (_3976 == 1)
                            {
                                _3980 = _4375;
                            }
                            else
                            {
                                _3980 = _4379;
                            }
                        }
                        vec4 _4070 = vec4(_4045, 1.0) * _3980;
                        float _4072 = _4070.w;
                        vec3 _4074 = _4070.xyz / vec3(_4072);
                        if (_4072 > 0.0)
                        {
                            _3975 = abs(_4074.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3975 = false;
                        }
                        if (_3975)
                        {
                            _3981 = abs(_4074.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3981 = false;
                        }
                        if (_3981)
                        {
                            _3982 = _4074.z >= 0.0;
                        }
                        else
                        {
                            _3982 = false;
                        }
                        if (_3982)
                        {
                            _3983 = _4074.z <= 1.0;
                        }
                        else
                        {
                            _3983 = false;
                        }
                        if (_3983)
                        {
                            _3977 = _3976;
                            _3978 = max(abs(_4074.x), abs(_4074.y));
                            break;
                        }
                        _3976++;
                        continue;
                    }
                    if (_3977 < 0)
                    {
                        _3974 = 1.0;
                        break;
                    }
                    float _4124 = draw.cascadeShadow.data[14].z / float(_4010);
                    float _4129 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4041));
                    bool _4133 = _3977 == 0;
                    if (_4133)
                    {
                        _3979 = 1.0;
                    }
                    else
                    {
                        if (_3977 == 1)
                        {
                            _3979 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3979 = 3.0;
                        }
                    }
                    float _4143 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4041);
                    if (_4133)
                    {
                        _3980 = _4371;
                    }
                    else
                    {
                        if (_3977 == 1)
                        {
                            _3980 = _4375;
                        }
                        else
                        {
                            _3980 = _4379;
                        }
                    }
                    vec4 _4163 = vec4(draw.cascadeShadow.data[14].x + (float(_3977) * _4124), draw.cascadeShadow.data[14].y, _4124, draw.cascadeShadow.data[14].w);
                    float _4165 = _4129 * _3979;
                    do
                    {
                        vec4 _4393 = vec4(garnet_varying0 + (geomN * (_4143 * _3979)), 1.0) * _3980;
                        float _4395 = _4393.w;
                        vec3 _4397 = _4393.xyz / vec3(_4395);
                        if (_4395 <= 0.0)
                        {
                            _4382 = true;
                        }
                        else
                        {
                            _4382 = any(greaterThan(abs(_4397.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_4382)
                        {
                            _4382 = true;
                        }
                        else
                        {
                            _4382 = _4397.z < 0.0;
                        }
                        if (_4382)
                        {
                            _4382 = true;
                        }
                        else
                        {
                            _4382 = _4397.z > 1.0;
                        }
                        if (_4382)
                        {
                            _4381 = 1.0;
                            break;
                        }
                        uvec2 _4543 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _4550 = vec2(float(_4543.x), float(_4543.y));
                        vec2 _4423 = _4163.zw * _4550;
                        vec2 _4428 = ((_4397.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4423;
                        int _4383 = 0;
                        float _4385 = 0.0;
                        int _4384 = 0;
                        for (;;)
                        {
                            if (!(_4383 < 8))
                            {
                                break;
                            }
                            float _4553 = float(_4383);
                            float _4559 = (_4553 * 2.3999631404876708984375) + _3992;
                            vec2 _4449 = _4163.xy + (clamp(_4428 + ((vec2(cos(_4559), sin(_4559)) * sqrt((_4553 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4423 - vec2(0.5)) / _4550);
                            float _4451 = _4449.y;
                            _4449.y = mix(_4451, 1.0 - _4451, draw.options.z);
                            float _4566 = dot(textureLod(garnet_sampler1, _4449, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4566 < (_4397.z - _4165))
                            {
                                _4385 += _4566;
                                _4384++;
                            }
                            _4383++;
                            continue;
                        }
                        if (_4384 == 0)
                        {
                            _4381 = 1.0;
                            break;
                        }
                        float _4483 = _4397.z;
                        float _4488 = clamp(1.14999997615814208984375 + (max(_4483 - (_4385 / float(_4384)), 0.0) * (130.0 / _3979)), 1.14999997615814208984375, 7.5);
                        _4383 = 0;
                        float _4387 = 0.0;
                        for (;;)
                        {
                            if (!(_4383 < 16))
                            {
                                break;
                            }
                            float _4569 = float(_4383);
                            float _4575 = (_4569 * 2.3999631404876708984375) + _3992;
                            vec2 _4506 = _4163.xy + (clamp(_4428 + ((vec2(cos(_4575), sin(_4575)) * sqrt((_4569 + 0.5) * 0.0625)) * _4488), vec2(0.5), _4423 - vec2(0.5)) / _4550);
                            float _4508 = _4506.y;
                            _4506.y = mix(_4508, 1.0 - _4508, draw.options.z);
                            if ((_4483 - _4165) > dot(textureLod(garnet_sampler1, _4506, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4385 = 1.0;
                            }
                            else
                            {
                                _4385 = 0.0;
                            }
                            _4383++;
                            _4387 += _4385;
                            continue;
                        }
                        _4381 = 1.0 - (draw.cascadeShadow.data[13].z * (_4387 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3975 = (_3977 + 1) < _4010;
                    }
                    else
                    {
                        _3975 = false;
                    }
                    if (_3975)
                    {
                        float _4184 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3978);
                        if (_4184 > 0.0)
                        {
                            int _4188 = _3977 + 1;
                            bool _4189 = _4188 == 1;
                            if (_4189)
                            {
                                _3984 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3984 = 3.0;
                            }
                            if (_4189)
                            {
                                _3985 = _4375;
                            }
                            else
                            {
                                _3985 = _4379;
                            }
                            vec4 _4203 = vec4(draw.cascadeShadow.data[14].x + (float(_4188) * _4124), draw.cascadeShadow.data[14].y, _4124, draw.cascadeShadow.data[14].w);
                            float _4205 = _4129 * _3984;
                            do
                            {
                                vec4 _4596 = vec4(garnet_varying0 + (geomN * (_4143 * _3984)), 1.0) * _3985;
                                float _4598 = _4596.w;
                                vec3 _4600 = _4596.xyz / vec3(_4598);
                                if (_4598 <= 0.0)
                                {
                                    _4585 = true;
                                }
                                else
                                {
                                    _4585 = any(greaterThan(abs(_4600.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_4585)
                                {
                                    _4585 = true;
                                }
                                else
                                {
                                    _4585 = _4600.z < 0.0;
                                }
                                if (_4585)
                                {
                                    _4585 = true;
                                }
                                else
                                {
                                    _4585 = _4600.z > 1.0;
                                }
                                if (_4585)
                                {
                                    _4584 = 1.0;
                                    break;
                                }
                                uvec2 _4746 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _4753 = vec2(float(_4746.x), float(_4746.y));
                                vec2 _4626 = _4203.zw * _4753;
                                vec2 _4631 = ((_4600.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4626;
                                int _4586 = 0;
                                float _4588 = 0.0;
                                int _4587 = 0;
                                for (;;)
                                {
                                    if (!(_4586 < 8))
                                    {
                                        break;
                                    }
                                    float _4756 = float(_4586);
                                    float _4762 = (_4756 * 2.3999631404876708984375) + _3992;
                                    vec2 _4652 = _4203.xy + (clamp(_4631 + ((vec2(cos(_4762), sin(_4762)) * sqrt((_4756 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4626 - vec2(0.5)) / _4753);
                                    float _4654 = _4652.y;
                                    _4652.y = mix(_4654, 1.0 - _4654, draw.options.z);
                                    float _4769 = dot(textureLod(garnet_sampler1, _4652, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4769 < (_4600.z - _4205))
                                    {
                                        _4588 += _4769;
                                        _4587++;
                                    }
                                    _4586++;
                                    continue;
                                }
                                if (_4587 == 0)
                                {
                                    _4584 = 1.0;
                                    break;
                                }
                                float _4686 = _4600.z;
                                float _4691 = clamp(1.14999997615814208984375 + (max(_4686 - (_4588 / float(_4587)), 0.0) * (130.0 / _3984)), 1.14999997615814208984375, 7.5);
                                _4586 = 0;
                                float _4590 = 0.0;
                                for (;;)
                                {
                                    if (!(_4586 < 16))
                                    {
                                        break;
                                    }
                                    float _4772 = float(_4586);
                                    float _4778 = (_4772 * 2.3999631404876708984375) + _3992;
                                    vec2 _4709 = _4203.xy + (clamp(_4631 + ((vec2(cos(_4778), sin(_4778)) * sqrt((_4772 + 0.5) * 0.0625)) * _4691), vec2(0.5), _4626 - vec2(0.5)) / _4753);
                                    float _4711 = _4709.y;
                                    _4709.y = mix(_4711, 1.0 - _4711, draw.options.z);
                                    if ((_4686 - _4205) > dot(textureLod(garnet_sampler1, _4709, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4588 = 1.0;
                                    }
                                    else
                                    {
                                        _4588 = 0.0;
                                    }
                                    _4586++;
                                    _4590 += _4588;
                                    continue;
                                }
                                _4584 = 1.0 - (draw.cascadeShadow.data[13].z * (_4590 * 0.0625));
                                break;
                            } while(false);
                            _3974 = mix(_4381, _4584, _4184);
                            break;
                        }
                    }
                    _3974 = _4381;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3975 = true;
                }
                else
                {
                    _3975 = draw.shadow.w == 3.0;
                }
                if (!_3975)
                {
                    _3974 = 1.0;
                    break;
                }
                float _4227 = 1.0 - _3990;
                float _4236 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4227));
                vec4 _4240 = vec4(garnet_varying0 + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4227))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4242 = _4240.w;
                vec3 _4244 = _4240.xyz / vec3(_4242);
                if (_4242 <= 0.0)
                {
                    _3975 = true;
                }
                else
                {
                    _3975 = any(greaterThan(abs(_4244.xy), vec2(0.99500000476837158203125)));
                }
                if (_3975)
                {
                    _3975 = true;
                }
                else
                {
                    _3975 = _4244.z < 0.0;
                }
                if (_3975)
                {
                    _3975 = true;
                }
                else
                {
                    _3975 = _4244.z > 1.0;
                }
                if (_3975)
                {
                    _3974 = 1.0;
                    break;
                }
                vec2 _4791 = (_4244.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4786 = vec2(_4791.x, 1.0 - _4791.y);
                }
                else
                {
                    _4786 = _4791;
                }
                uvec2 _4810 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4272 = vec2(1.0) / vec2(float(_4810.x), float(_4810.y));
                _3976 = 0;
                _3978 = 0.0;
                _3977 = 0;
                for (;;)
                {
                    if (!(_3976 < 8))
                    {
                        break;
                    }
                    float _4820 = float(_3976);
                    float _4826 = (_4820 * 2.3999631404876708984375) + _3992;
                    float _4833 = dot(textureLod(garnet_sampler1, clamp(_4786 + (((vec2(cos(_4826), sin(_4826)) * sqrt((_4820 + 0.5) * 0.125)) * 6.5) * _4272), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4833 < (_4244.z - _4236))
                    {
                        _3978 += _4833;
                        _3977++;
                    }
                    _3976++;
                    continue;
                }
                if (_3977 == 0)
                {
                    _3974 = 1.0;
                    break;
                }
                float _4311 = _4244.z;
                float _4320 = clamp(1.25 + (max(_4311 - (_3978 / float(_3977)), 0.0) * 140.0), 1.25, 8.5);
                _3976 = 0;
                _3979 = 0.0;
                for (;;)
                {
                    if (!(_3976 < 16))
                    {
                        break;
                    }
                    float _4836 = float(_3976);
                    float _4842 = (_4836 * 2.3999631404876708984375) + _3992;
                    if ((_4311 - _4236) > dot(textureLod(garnet_sampler1, clamp(_4786 + (((vec2(cos(_4842), sin(_4842)) * sqrt((_4836 + 0.5) * 0.0625)) * _4320) * _4272), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3978 = 1.0;
                    }
                    else
                    {
                        _3978 = 0.0;
                    }
                    _3976++;
                    _3979 += _3978;
                    continue;
                }
                _3974 = 1.0 - (draw.shadow.y * (_3979 * 0.0625));
                break;
            } while(false);
            vis = _3974;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0) * _3974) * nScale, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2203 = max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2203) * vis) * nScale);
        specTotal += ((((rad * _1169) * (((pow(max(dot(N, normalize(L + _743)), 0.0), mix(72.0, 12.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * 0.3400000035762786865234375) * parameters.specularStrength)) * vis) * step(0.001000000047497451305389404296875, _2203));
        continue;
    }
    vec3 _4862 = garnet_varying0 - draw.environment.data[2].xyz;
    float _4866 = length(_4862);
    float _4874 = (draw.environment.data[1].w * _4866) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _4877 = _4862 / vec3(max(_4866, 9.9999999747524270787835121154785e-07));
    _4912 = false;
    vec3 _4913;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4912 = true;
            _4913 = draw.environment.data[1].xyz;
            break;
        }
        int _4914 = 0;
        vec3 _4915;
        for (;;)
        {
            bool _4932_ladder_break = false;
            do
            {
                if (!(_4914 < int(draw.environment.data[0].w)))
                {
                    _4932_ladder_break = true;
                    break;
                }
                int _4943 = 2 * _4914;
                int _4944 = 4 + _4943;
                if (draw.environment.data[_4944].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4915 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4915 = draw.environment.data[_4944].xyz;
                }
                float _4967 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4912 = true;
                _4913 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4943].xyz * draw.environment.data[3].y) * ((1.0 - _4967) / pow(max((1.0 + _4967) - ((2.0 * draw.environment.data[3].z) * dot(_4877, normalize(_4915))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4932_ladder_break = true;
                break;
            } while(false);
            if (_4932_ladder_break)
            {
                break;
            }
            _4914++;
            continue;
        }
        if (_4912)
        {
            break;
        }
        _4912 = true;
        _4913 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4903 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_buildingSplatFragment = vec4(mix(mix((mix(diffuseTint * vec3(0.819999992847442626953125, 0.910000026226043701171875, 1.10000002384185791015625), diffuseTint, vec3(smoothstep(0.0, 0.5, mainSunMask))) * ((mix((_2756 * vec3(1.03999996185302734375, 0.920000016689300537109375, 0.7599999904632568359375)) * 0.7799999713897705078125, _2756 * vec3(0.839999973773956298828125, 0.959999978542327880859375, 1.15999996662139892578125), vec3((N.y * 0.5) + 0.5)) * nScale) + direct)) + specTotal, _4913, vec3(1.0 - exp((-_4874) * _4874))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_4903) * _4903))), 1.0);
}

