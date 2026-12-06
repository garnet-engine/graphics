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
    float cliffSlope;
    float waterY;
    int wetLine;
} parameters;

uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec3 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
layout(location = 0) out vec4 entryPointParam_terrainSplatFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _5511 = false;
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
        geomN = vec3(0.0, 1.0, 0.0);
    }
    vec4 s;
    if (abs(draw.mapFlags.z) > 0.5)
    {
        s = texture(garnet_sampler5, garnet_varying2);
    }
    else
    {
        s = vec4(1.0, 0.0, 0.0, 1.0);
    }
    float _170 = smoothstep(parameters.cliffSlope, parameters.cliffSlope + 0.180000007152557373046875, 1.0 - clamp(geomN.y, 0.0, 1.0));
    float _181 = max(max(0.0, 1.0 - ((s.x + s.y) + s.z)), _170);
    float _182 = 1.0 - _170;
    float _183 = s.x * _182;
    float _184 = s.y * _182;
    float _185 = s.z * _182;
    vec4 w = vec4(_183, _184, _185, _181) / vec4(max(((_183 + _184) + _185) + _181, 9.9999997473787516355514526367188e-05));
    float _196 = max(parameters.tileScale, 0.0500000007450580596923828125);
    vec2 _2297 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2332 = floor(_2297);
    vec2 _2333 = fract(_2297);
    vec2 _2338 = (_2333 * _2333) * (vec2(3.0) - (_2333 * 2.0));
    vec2 _2354 = fract(_2332 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2359 = _2354 + vec2(dot(_2354, _2354 + vec2(45.31999969482421875)));
    vec2 _2367 = fract((_2332 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2372 = _2367 + vec2(dot(_2367, _2367 + vec2(45.31999969482421875)));
    vec2 _2380 = fract((_2332 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2385 = _2380 + vec2(dot(_2380, _2380 + vec2(45.31999969482421875)));
    vec2 _2393 = fract((_2332 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2398 = _2393 + vec2(dot(_2393, _2393 + vec2(45.31999969482421875)));
    float _2346 = _2338.x;
    vec2 _2418 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2453 = floor(_2418);
    vec2 _2454 = fract(_2418);
    vec2 _2459 = (_2454 * _2454) * (vec2(3.0) - (_2454 * 2.0));
    vec2 _2475 = fract(_2453 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2480 = _2475 + vec2(dot(_2475, _2475 + vec2(45.31999969482421875)));
    vec2 _2488 = fract((_2453 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2493 = _2488 + vec2(dot(_2488, _2488 + vec2(45.31999969482421875)));
    vec2 _2501 = fract((_2453 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2506 = _2501 + vec2(dot(_2501, _2501 + vec2(45.31999969482421875)));
    vec2 _2514 = fract((_2453 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2519 = _2514 + vec2(dot(_2514, _2514 + vec2(45.31999969482421875)));
    float _2467 = _2459.x;
    vec2 _2539 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2574 = floor(_2539);
    vec2 _2575 = fract(_2539);
    vec2 _2580 = (_2575 * _2575) * (vec2(3.0) - (_2575 * 2.0));
    vec2 _2596 = fract(_2574 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2601 = _2596 + vec2(dot(_2596, _2596 + vec2(45.31999969482421875)));
    vec2 _2609 = fract((_2574 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2614 = _2609 + vec2(dot(_2609, _2609 + vec2(45.31999969482421875)));
    vec2 _2622 = fract((_2574 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2627 = _2622 + vec2(dot(_2622, _2622 + vec2(45.31999969482421875)));
    vec2 _2635 = fract((_2574 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2640 = _2635 + vec2(dot(_2635, _2635 + vec2(45.31999969482421875)));
    float _2588 = _2580.x;
    vec2 _2660 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2695 = floor(_2660);
    vec2 _2696 = fract(_2660);
    vec2 _2701 = (_2696 * _2696) * (vec2(3.0) - (_2696 * 2.0));
    vec2 _2717 = fract(_2695 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2722 = _2717 + vec2(dot(_2717, _2717 + vec2(45.31999969482421875)));
    vec2 _2730 = fract((_2695 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2735 = _2730 + vec2(dot(_2730, _2730 + vec2(45.31999969482421875)));
    vec2 _2743 = fract((_2695 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2748 = _2743 + vec2(dot(_2743, _2743 + vec2(45.31999969482421875)));
    vec2 _2756 = fract((_2695 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2761 = _2756 + vec2(dot(_2756, _2756 + vec2(45.31999969482421875)));
    float _2709 = _2701.x;
    float _314 = w.x;
    float _316 = w.y;
    float _319 = w.z;
    vec3 _321 = ((mix(texture(garnet_sampler0, (vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5).xyz, texture(garnet_sampler0, (vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5).xyz, vec3(mix(mix(fract(_2359.x * _2359.y), fract(_2372.x * _2372.y), _2346), mix(fract(_2385.x * _2385.y), fract(_2398.x * _2398.y), _2346), _2338.y) * 0.449999988079071044921875)) * _314) + (mix(texture(garnet_sampler0, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2480.x * _2480.y), fract(_2493.x * _2493.y), _2467), mix(fract(_2506.x * _2506.y), fract(_2519.x * _2519.y), _2467), _2459.y) * 0.449999988079071044921875)) * _316)) + (mix(texture(garnet_sampler0, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2601.x * _2601.y), fract(_2614.x * _2614.y), _2588), mix(fract(_2627.x * _2627.y), fract(_2640.x * _2640.y), _2588), _2580.y) * 0.449999988079071044921875)) * _319);
    float _322 = w.w;
    vec3 albedo_1 = ((_321 + (mix(texture(garnet_sampler0, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2722.x * _2722.y), fract(_2735.x * _2735.y), _2709), mix(fract(_2748.x * _2748.y), fract(_2761.x * _2761.y), _2709), _2701.y) * 0.449999988079071044921875)) * _322)) * draw.tint.xyz) * garnet_varying3.xyz;
    vec3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        vec2 _2781 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2814 = floor(_2781);
        vec2 _2815 = fract(_2781);
        vec2 _2820 = (_2815 * _2815) * (vec2(3.0) - (_2815 * 2.0));
        vec2 _2836 = fract(_2814 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2841 = _2836 + vec2(dot(_2836, _2836 + vec2(45.31999969482421875)));
        vec2 _2849 = fract((_2814 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2854 = _2849 + vec2(dot(_2849, _2849 + vec2(45.31999969482421875)));
        vec2 _2862 = fract((_2814 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2867 = _2862 + vec2(dot(_2862, _2862 + vec2(45.31999969482421875)));
        vec2 _2875 = fract((_2814 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2880 = _2875 + vec2(dot(_2875, _2875 + vec2(45.31999969482421875)));
        float _2828 = _2820.x;
        vec2 _2900 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2933 = floor(_2900);
        vec2 _2934 = fract(_2900);
        vec2 _2939 = (_2934 * _2934) * (vec2(3.0) - (_2934 * 2.0));
        vec2 _2955 = fract(_2933 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2960 = _2955 + vec2(dot(_2955, _2955 + vec2(45.31999969482421875)));
        vec2 _2968 = fract((_2933 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2973 = _2968 + vec2(dot(_2968, _2968 + vec2(45.31999969482421875)));
        vec2 _2981 = fract((_2933 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2986 = _2981 + vec2(dot(_2981, _2981 + vec2(45.31999969482421875)));
        vec2 _2994 = fract((_2933 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2999 = _2994 + vec2(dot(_2994, _2994 + vec2(45.31999969482421875)));
        float _2947 = _2939.x;
        vec2 _3019 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _3052 = floor(_3019);
        vec2 _3053 = fract(_3019);
        vec2 _3058 = (_3053 * _3053) * (vec2(3.0) - (_3053 * 2.0));
        vec2 _3074 = fract(_3052 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3079 = _3074 + vec2(dot(_3074, _3074 + vec2(45.31999969482421875)));
        vec2 _3087 = fract((_3052 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3092 = _3087 + vec2(dot(_3087, _3087 + vec2(45.31999969482421875)));
        vec2 _3100 = fract((_3052 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3105 = _3100 + vec2(dot(_3100, _3100 + vec2(45.31999969482421875)));
        vec2 _3113 = fract((_3052 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3118 = _3113 + vec2(dot(_3113, _3113 + vec2(45.31999969482421875)));
        float _3066 = _3058.x;
        vec2 _3138 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _3171 = floor(_3138);
        vec2 _3172 = fract(_3138);
        vec2 _3177 = (_3172 * _3172) * (vec2(3.0) - (_3172 * 2.0));
        vec2 _3193 = fract(_3171 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3198 = _3193 + vec2(dot(_3193, _3193 + vec2(45.31999969482421875)));
        vec2 _3206 = fract((_3171 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3211 = _3206 + vec2(dot(_3206, _3206 + vec2(45.31999969482421875)));
        vec2 _3219 = fract((_3171 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3224 = _3219 + vec2(dot(_3219, _3219 + vec2(45.31999969482421875)));
        vec2 _3232 = fract((_3171 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3237 = _3232 + vec2(dot(_3232, _3232 + vec2(45.31999969482421875)));
        float _3185 = _3177.x;
        vec4 _380 = ((mix(texture(garnet_sampler4, (vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5), texture(garnet_sampler4, (vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5), vec4(mix(mix(fract(_2841.x * _2841.y), fract(_2854.x * _2854.y), _2828), mix(fract(_2867.x * _2867.y), fract(_2880.x * _2880.y), _2828), _2820.y) * 0.449999988079071044921875)) * _314) + (mix(texture(garnet_sampler4, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_2960.x * _2960.y), fract(_2973.x * _2973.y), _2947), mix(fract(_2986.x * _2986.y), fract(_2999.x * _2999.y), _2947), _2939.y) * 0.449999988079071044921875)) * _316)) + (mix(texture(garnet_sampler4, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_3079.x * _3079.y), fract(_3092.x * _3092.y), _3066), mix(fract(_3105.x * _3105.y), fract(_3118.x * _3118.y), _3066), _3058.y) * 0.449999988079071044921875)) * _319);
        vec4 nm = _380 + (mix(texture(garnet_sampler4, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _196) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_196 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_3198.x * _3198.y), fract(_3211.x * _3211.y), _3185), mix(fract(_3224.x * _3224.y), fract(_3237.x * _3237.y), _3185), _3177.y) * 0.449999988079071044921875)) * _322);
        vec3 _386 = (nm.xyz * 2.0) - vec3(1.0);
        vec2 _395 = _386.xy * (draw.physical.w * 1.4500000476837158203125);
        vec3 _5617 = _386;
        _5617.x = _395.x;
        _5617.y = _395.y;
        vec3 _408 = normalize(vec3(1.0, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = normalize(((_408 * _5617.x) + (normalize(cross(geomN, _408)) * _5617.y)) + (geomN * max(_5617.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    vec2 _3242 = garnet_varying0.xz * 0.04500000178813934326171875;
    int _3243 = 0;
    float _3244 = 0.5;
    float _3245 = 0.0;
    for (;;)
    {
        if (!(_3243 < 3))
        {
            break;
        }
        vec2 _3256 = _3242;
        vec2 _3276 = floor(_3256);
        vec2 _3277 = fract(_3256);
        vec2 _3282 = (_3277 * _3277) * (vec2(3.0) - (_3277 * 2.0));
        vec2 _3298 = fract(_3276 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3303 = _3298 + vec2(dot(_3298, _3298 + vec2(45.31999969482421875)));
        vec2 _3311 = fract((_3276 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3316 = _3311 + vec2(dot(_3311, _3311 + vec2(45.31999969482421875)));
        vec2 _3324 = fract((_3276 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3329 = _3324 + vec2(dot(_3324, _3324 + vec2(45.31999969482421875)));
        vec2 _3337 = fract((_3276 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _3342 = _3337 + vec2(dot(_3337, _3337 + vec2(45.31999969482421875)));
        float _3290 = _3282.x;
        float _3258 = _3244;
        _3242 = (_3256 * 2.0299999713897705078125) + vec2(17.1000003814697265625, 31.700000762939453125);
        _3243++;
        _3244 = _3258 * 0.5;
        _3245 += (_3258 * mix(mix(fract(_3303.x * _3303.y), fract(_3316.x * _3316.y), _3290), mix(fract(_3329.x * _3329.y), fract(_3342.x * _3342.y), _3290), _3282.y));
        continue;
    }
    vec3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _3245));
    vec3 albedo;
    float rough;
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.4199999868869781494140625, garnet_varying0.y - parameters.waterY);
        rough = mix(0.819999992847442626953125, 0.1599999964237213134765625, wet);
        albedo = albedo_2 * mix(1.0, 0.63999998569488525390625, wet);
    }
    else
    {
        rough = 0.819999992847442626953125;
        albedo = albedo_2;
    }
    vec3 _536 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    vec3 _5595 = garnet_varying0;
    vec3 _5596 = garnet_varying1;
    vec2 _5597 = garnet_varying2;
    vec2 _5599 = garnet_varying5;
    vec2 _5600 = garnet_varying6;
    vec2 _5601 = garnet_varying7;
    vec3 _3355;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _3419 = abs(draw.lightmap.x) - 1.0;
            vec2 _3421;
            do
            {
                if (_3419 > 2.5)
                {
                    _3421 = _5601;
                    break;
                }
                if (_3419 > 1.5)
                {
                    _3421 = _5600;
                    break;
                }
                if (_3419 > 0.5)
                {
                    _3421 = _5599;
                    break;
                }
                _3421 = _5597;
                break;
            } while(false);
            vec2 _3405 = (_3421 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _3444;
            if (draw.lightmap.x < 0.0)
            {
                _3444 = vec2(_3405.x, 1.0 - _3405.y);
            }
            else
            {
                _3444 = _3405;
            }
            _3355 = texture(garnet_sampler10, _3444).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            vec3 _3356;
            if (dot(_5596, _5596) > 0.0)
            {
                _3356 = normalize(_5596);
            }
            else
            {
                _3356 = vec3(0.0, 1.0, 0.0);
            }
            int _3480 = max(int(draw.probeGrid.x + 0.5), 1);
            int _3484 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3493 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3495 = _3480 - 1;
            int _3497 = _3484 - 1;
            vec3 _3500 = clamp((_5595 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_3493), float(_3495), float(_3497));
            int _3504 = clamp(int(floor(_3500.x)), 0, _3493);
            int _3508 = clamp(int(floor(_3500.y)), 0, _3495);
            int _3512 = clamp(int(floor(_3500.z)), 0, _3497);
            int _3514 = min((_3504 + 1), _3493);
            int _3516 = min((_3508 + 1), _3495);
            int _3518 = min((_3512 + 1), _3497);
            vec3 _3523 = _3500 - vec3(float(_3504), float(_3508), float(_3512));
            int _3549 = (_3512 * _3480) + _3508;
            int _3545;
            if (draw.probeGrid.z > 0.5)
            {
                _3545 = ((_3480 * _3484) - 1) - _3549;
            }
            else
            {
                _3545 = _3549;
            }
            int _3557 = _3504 * 7;
            vec4 _3562 = texelFetch(garnet_sampler11, ivec2(_3557, _3545), 0);
            vec4 _3569 = texelFetch(garnet_sampler11, ivec2(_3557 + 1, _3545), 0);
            vec4 _3576 = texelFetch(garnet_sampler11, ivec2(_3557 + 2, _3545), 0);
            vec4 _3583 = texelFetch(garnet_sampler11, ivec2(_3557 + 3, _3545), 0);
            vec4 _3590 = texelFetch(garnet_sampler11, ivec2(_3557 + 4, _3545), 0);
            vec4 _3597 = texelFetch(garnet_sampler11, ivec2(_3557 + 5, _3545), 0);
            float _3633 = 1.09254801273345947265625 * _3356.x;
            vec3 _3663 = max(((((((((_3562.xyz * 0.2820949852466583251953125) + (vec3(_3562.w, _3569.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_3569.zw, _3576.x) * (0.48860299587249755859375 * _3356.z))) + (_3576.yzw * (0.48860299587249755859375 * _3356.x))) + (_3583.xyz * (_3633 * _3356.y))) + (vec3(_3583.w, _3590.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_3590.zw, _3597.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3597.yzw * (_3633 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_3557 + 6, _3545), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _3668 = (_3512 * _3480) + _3508;
            int _3664;
            if (draw.probeGrid.z > 0.5)
            {
                _3664 = ((_3480 * _3484) - 1) - _3668;
            }
            else
            {
                _3664 = _3668;
            }
            int _3676 = _3514 * 7;
            vec4 _3681 = texelFetch(garnet_sampler11, ivec2(_3676, _3664), 0);
            vec4 _3688 = texelFetch(garnet_sampler11, ivec2(_3676 + 1, _3664), 0);
            vec4 _3695 = texelFetch(garnet_sampler11, ivec2(_3676 + 2, _3664), 0);
            vec4 _3702 = texelFetch(garnet_sampler11, ivec2(_3676 + 3, _3664), 0);
            vec4 _3709 = texelFetch(garnet_sampler11, ivec2(_3676 + 4, _3664), 0);
            vec4 _3716 = texelFetch(garnet_sampler11, ivec2(_3676 + 5, _3664), 0);
            float _3752 = 1.09254801273345947265625 * _3356.x;
            vec3 _3782 = max(((((((((_3681.xyz * 0.2820949852466583251953125) + (vec3(_3681.w, _3688.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_3688.zw, _3695.x) * (0.48860299587249755859375 * _3356.z))) + (_3695.yzw * (0.48860299587249755859375 * _3356.x))) + (_3702.xyz * (_3752 * _3356.y))) + (vec3(_3702.w, _3709.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_3709.zw, _3716.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3716.yzw * (_3752 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_3676 + 6, _3664), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _3787 = (_3512 * _3480) + _3516;
            int _3783;
            if (draw.probeGrid.z > 0.5)
            {
                _3783 = ((_3480 * _3484) - 1) - _3787;
            }
            else
            {
                _3783 = _3787;
            }
            int _3795 = _3504 * 7;
            vec4 _3800 = texelFetch(garnet_sampler11, ivec2(_3795, _3783), 0);
            vec4 _3807 = texelFetch(garnet_sampler11, ivec2(_3795 + 1, _3783), 0);
            vec4 _3814 = texelFetch(garnet_sampler11, ivec2(_3795 + 2, _3783), 0);
            vec4 _3821 = texelFetch(garnet_sampler11, ivec2(_3795 + 3, _3783), 0);
            vec4 _3828 = texelFetch(garnet_sampler11, ivec2(_3795 + 4, _3783), 0);
            vec4 _3835 = texelFetch(garnet_sampler11, ivec2(_3795 + 5, _3783), 0);
            float _3871 = 1.09254801273345947265625 * _3356.x;
            vec3 _3901 = max(((((((((_3800.xyz * 0.2820949852466583251953125) + (vec3(_3800.w, _3807.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_3807.zw, _3814.x) * (0.48860299587249755859375 * _3356.z))) + (_3814.yzw * (0.48860299587249755859375 * _3356.x))) + (_3821.xyz * (_3871 * _3356.y))) + (vec3(_3821.w, _3828.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_3828.zw, _3835.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3835.yzw * (_3871 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_3795 + 6, _3783), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _3906 = (_3512 * _3480) + _3516;
            int _3902;
            if (draw.probeGrid.z > 0.5)
            {
                _3902 = ((_3480 * _3484) - 1) - _3906;
            }
            else
            {
                _3902 = _3906;
            }
            int _3914 = _3514 * 7;
            vec4 _3919 = texelFetch(garnet_sampler11, ivec2(_3914, _3902), 0);
            vec4 _3926 = texelFetch(garnet_sampler11, ivec2(_3914 + 1, _3902), 0);
            vec4 _3933 = texelFetch(garnet_sampler11, ivec2(_3914 + 2, _3902), 0);
            vec4 _3940 = texelFetch(garnet_sampler11, ivec2(_3914 + 3, _3902), 0);
            vec4 _3947 = texelFetch(garnet_sampler11, ivec2(_3914 + 4, _3902), 0);
            vec4 _3954 = texelFetch(garnet_sampler11, ivec2(_3914 + 5, _3902), 0);
            float _3990 = 1.09254801273345947265625 * _3356.x;
            vec3 _4020 = max(((((((((_3919.xyz * 0.2820949852466583251953125) + (vec3(_3919.w, _3926.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_3926.zw, _3933.x) * (0.48860299587249755859375 * _3356.z))) + (_3933.yzw * (0.48860299587249755859375 * _3356.x))) + (_3940.xyz * (_3990 * _3356.y))) + (vec3(_3940.w, _3947.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_3947.zw, _3954.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_3954.yzw * (_3990 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_3914 + 6, _3902), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _4025 = (_3518 * _3480) + _3508;
            int _4021;
            if (draw.probeGrid.z > 0.5)
            {
                _4021 = ((_3480 * _3484) - 1) - _4025;
            }
            else
            {
                _4021 = _4025;
            }
            int _4033 = _3504 * 7;
            vec4 _4038 = texelFetch(garnet_sampler11, ivec2(_4033, _4021), 0);
            vec4 _4045 = texelFetch(garnet_sampler11, ivec2(_4033 + 1, _4021), 0);
            vec4 _4052 = texelFetch(garnet_sampler11, ivec2(_4033 + 2, _4021), 0);
            vec4 _4059 = texelFetch(garnet_sampler11, ivec2(_4033 + 3, _4021), 0);
            vec4 _4066 = texelFetch(garnet_sampler11, ivec2(_4033 + 4, _4021), 0);
            vec4 _4073 = texelFetch(garnet_sampler11, ivec2(_4033 + 5, _4021), 0);
            float _4109 = 1.09254801273345947265625 * _3356.x;
            vec3 _4139 = max(((((((((_4038.xyz * 0.2820949852466583251953125) + (vec3(_4038.w, _4045.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_4045.zw, _4052.x) * (0.48860299587249755859375 * _3356.z))) + (_4052.yzw * (0.48860299587249755859375 * _3356.x))) + (_4059.xyz * (_4109 * _3356.y))) + (vec3(_4059.w, _4066.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_4066.zw, _4073.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4073.yzw * (_4109 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_4033 + 6, _4021), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _4144 = (_3518 * _3480) + _3508;
            int _4140;
            if (draw.probeGrid.z > 0.5)
            {
                _4140 = ((_3480 * _3484) - 1) - _4144;
            }
            else
            {
                _4140 = _4144;
            }
            int _4152 = _3514 * 7;
            vec4 _4157 = texelFetch(garnet_sampler11, ivec2(_4152, _4140), 0);
            vec4 _4164 = texelFetch(garnet_sampler11, ivec2(_4152 + 1, _4140), 0);
            vec4 _4171 = texelFetch(garnet_sampler11, ivec2(_4152 + 2, _4140), 0);
            vec4 _4178 = texelFetch(garnet_sampler11, ivec2(_4152 + 3, _4140), 0);
            vec4 _4185 = texelFetch(garnet_sampler11, ivec2(_4152 + 4, _4140), 0);
            vec4 _4192 = texelFetch(garnet_sampler11, ivec2(_4152 + 5, _4140), 0);
            float _4228 = 1.09254801273345947265625 * _3356.x;
            vec3 _4258 = max(((((((((_4157.xyz * 0.2820949852466583251953125) + (vec3(_4157.w, _4164.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_4164.zw, _4171.x) * (0.48860299587249755859375 * _3356.z))) + (_4171.yzw * (0.48860299587249755859375 * _3356.x))) + (_4178.xyz * (_4228 * _3356.y))) + (vec3(_4178.w, _4185.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_4185.zw, _4192.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4192.yzw * (_4228 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_4152 + 6, _4140), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _4263 = (_3518 * _3480) + _3516;
            int _4259;
            if (draw.probeGrid.z > 0.5)
            {
                _4259 = ((_3480 * _3484) - 1) - _4263;
            }
            else
            {
                _4259 = _4263;
            }
            int _4271 = _3504 * 7;
            vec4 _4276 = texelFetch(garnet_sampler11, ivec2(_4271, _4259), 0);
            vec4 _4283 = texelFetch(garnet_sampler11, ivec2(_4271 + 1, _4259), 0);
            vec4 _4290 = texelFetch(garnet_sampler11, ivec2(_4271 + 2, _4259), 0);
            vec4 _4297 = texelFetch(garnet_sampler11, ivec2(_4271 + 3, _4259), 0);
            vec4 _4304 = texelFetch(garnet_sampler11, ivec2(_4271 + 4, _4259), 0);
            vec4 _4311 = texelFetch(garnet_sampler11, ivec2(_4271 + 5, _4259), 0);
            float _4347 = 1.09254801273345947265625 * _3356.x;
            vec3 _4377 = max(((((((((_4276.xyz * 0.2820949852466583251953125) + (vec3(_4276.w, _4283.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_4283.zw, _4290.x) * (0.48860299587249755859375 * _3356.z))) + (_4290.yzw * (0.48860299587249755859375 * _3356.x))) + (_4297.xyz * (_4347 * _3356.y))) + (vec3(_4297.w, _4304.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_4304.zw, _4311.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4311.yzw * (_4347 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_4271 + 6, _4259), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            int _4382 = (_3518 * _3480) + _3516;
            int _4378;
            if (draw.probeGrid.z > 0.5)
            {
                _4378 = ((_3480 * _3484) - 1) - _4382;
            }
            else
            {
                _4378 = _4382;
            }
            int _4390 = _3514 * 7;
            vec4 _4395 = texelFetch(garnet_sampler11, ivec2(_4390, _4378), 0);
            vec4 _4402 = texelFetch(garnet_sampler11, ivec2(_4390 + 1, _4378), 0);
            vec4 _4409 = texelFetch(garnet_sampler11, ivec2(_4390 + 2, _4378), 0);
            vec4 _4416 = texelFetch(garnet_sampler11, ivec2(_4390 + 3, _4378), 0);
            vec4 _4423 = texelFetch(garnet_sampler11, ivec2(_4390 + 4, _4378), 0);
            vec4 _4430 = texelFetch(garnet_sampler11, ivec2(_4390 + 5, _4378), 0);
            float _4466 = 1.09254801273345947265625 * _3356.x;
            vec3 _4496 = max(((((((((_4395.xyz * 0.2820949852466583251953125) + (vec3(_4395.w, _4402.xy) * (0.48860299587249755859375 * _3356.y))) + (vec3(_4402.zw, _4409.x) * (0.48860299587249755859375 * _3356.z))) + (_4409.yzw * (0.48860299587249755859375 * _3356.x))) + (_4416.xyz * (_4466 * _3356.y))) + (vec3(_4416.w, _4423.xy) * ((1.09254801273345947265625 * _3356.y) * _3356.z))) + (vec3(_4423.zw, _4430.x) * (0.3153919875621795654296875 * (((3.0 * _3356.z) * _3356.z) - 1.0)))) + (_4430.yzw * (_4466 * _3356.z))) + (texelFetch(garnet_sampler11, ivec2(_4390 + 6, _4378), 0).xyz * (0.546274006366729736328125 * ((_3356.x * _3356.x) - (_3356.y * _3356.y)))), vec3(0.0));
            vec3 _3533 = vec3(_3523.x);
            vec3 _3539 = vec3(_3523.y);
            _3355 = mix(mix(mix(_3663, _3782, _3533), mix(_3901, _4020, _3533), _3539), mix(mix(_4139, _4258, _3533), mix(_4377, _4496, _3533), _3539), vec3(_3523.z));
            break;
        }
        _3355 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _4504 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _33;
    float vis;
    float mainSunMask_1;
    vec3 _4505;
    float _4506;
    float _4573;
    bool _4574;
    int _4575;
    int _4576;
    float _4577;
    float _4578;
    mat4 _4579;
    bool _4580;
    bool _4581;
    bool _4582;
    float _4583;
    mat4 _4584;
    float _4980;
    bool _4981;
    float _5183;
    bool _5184;
    vec2 _5385;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4504)
        {
            break;
        }
        int _4509 = 2 * i;
        int _4510 = 4 + _4509;
        bool _4515 = draw.environment.data[_4510].w > 0.0;
        if (_4515)
        {
            _4505 = draw.environment.data[_4510].xyz - garnet_varying0;
        }
        else
        {
            _4505 = draw.environment.data[_4510].xyz;
        }
        float _4524 = max(length(_4505), 9.9999999747524270787835121154785e-07);
        vec3 L = _4505 / vec3(_4524);
        if (_4515)
        {
            _4506 = max(1.0 - (_4524 / draw.environment.data[_4510].w), 0.0);
        }
        else
        {
            _4506 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4506 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4509].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _4509].xyz * _4506) * _4506;
        if (!shadowed)
        {
            _33 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _33 = false;
        }
        if (_33)
        {
            do
            {
                float _4589 = clamp(dot(geomN, L), 0.0, 1.0);
                float _4591 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw.shadow.w == 5.0;
                }
                if (_4574)
                {
                    int _4609 = int(draw.cascadeShadow.data[13].x);
                    if (_4609 < 2)
                    {
                        _4573 = 1.0;
                        break;
                    }
                    mat4 _4970 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _4974 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _4978 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4640 = 1.0 - _4589;
                    vec3 _4644 = garnet_varying0 + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4640)));
                    _4575 = 0;
                    for (;;)
                    {
                        if (!(_4575 < 3))
                        {
                            _4576 = -1;
                            _4577 = 0.0;
                            break;
                        }
                        if (_4575 >= _4609)
                        {
                            _4576 = -1;
                            _4577 = 0.0;
                            break;
                        }
                        if (_4575 == 0)
                        {
                            _4579 = _4970;
                        }
                        else
                        {
                            if (_4575 == 1)
                            {
                                _4579 = _4974;
                            }
                            else
                            {
                                _4579 = _4978;
                            }
                        }
                        vec4 _4669 = vec4(_4644, 1.0) * _4579;
                        float _4671 = _4669.w;
                        vec3 _4673 = _4669.xyz / vec3(_4671);
                        if (_4671 > 0.0)
                        {
                            _4574 = abs(_4673.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4574 = false;
                        }
                        if (_4574)
                        {
                            _4580 = abs(_4673.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4580 = false;
                        }
                        if (_4580)
                        {
                            _4581 = _4673.z >= 0.0;
                        }
                        else
                        {
                            _4581 = false;
                        }
                        if (_4581)
                        {
                            _4582 = _4673.z <= 1.0;
                        }
                        else
                        {
                            _4582 = false;
                        }
                        if (_4582)
                        {
                            _4576 = _4575;
                            _4577 = max(abs(_4673.x), abs(_4673.y));
                            break;
                        }
                        _4575++;
                        continue;
                    }
                    if (_4576 < 0)
                    {
                        _4573 = 1.0;
                        break;
                    }
                    float _4723 = draw.cascadeShadow.data[14].z / float(_4609);
                    float _4728 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4640));
                    bool _4732 = _4576 == 0;
                    if (_4732)
                    {
                        _4578 = 1.0;
                    }
                    else
                    {
                        if (_4576 == 1)
                        {
                            _4578 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4578 = 3.0;
                        }
                    }
                    float _4742 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4640);
                    if (_4732)
                    {
                        _4579 = _4970;
                    }
                    else
                    {
                        if (_4576 == 1)
                        {
                            _4579 = _4974;
                        }
                        else
                        {
                            _4579 = _4978;
                        }
                    }
                    vec4 _4762 = vec4(draw.cascadeShadow.data[14].x + (float(_4576) * _4723), draw.cascadeShadow.data[14].y, _4723, draw.cascadeShadow.data[14].w);
                    float _4764 = _4728 * _4578;
                    do
                    {
                        vec4 _4992 = vec4(garnet_varying0 + (geomN * (_4742 * _4578)), 1.0) * _4579;
                        float _4994 = _4992.w;
                        vec3 _4996 = _4992.xyz / vec3(_4994);
                        if (_4994 <= 0.0)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = any(greaterThan(abs(_4996.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z < 0.0;
                        }
                        if (_4981)
                        {
                            _4981 = true;
                        }
                        else
                        {
                            _4981 = _4996.z > 1.0;
                        }
                        if (_4981)
                        {
                            _4980 = 1.0;
                            break;
                        }
                        uvec2 _5142 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _5149 = vec2(float(_5142.x), float(_5142.y));
                        vec2 _5022 = _4762.zw * _5149;
                        vec2 _5027 = ((_4996.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5022;
                        int _4982 = 0;
                        float _4984 = 0.0;
                        int _4983 = 0;
                        for (;;)
                        {
                            if (!(_4982 < 8))
                            {
                                break;
                            }
                            float _5152 = float(_4982);
                            float _5158 = (_5152 * 2.3999631404876708984375) + _4591;
                            vec2 _5048 = _4762.xy + (clamp(_5027 + ((vec2(cos(_5158), sin(_5158)) * sqrt((_5152 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5022 - vec2(0.5)) / _5149);
                            float _5050 = _5048.y;
                            _5048.y = mix(_5050, 1.0 - _5050, draw.options.z);
                            float _5165 = dot(textureLod(garnet_sampler1, _5048, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_5165 < (_4996.z - _4764))
                            {
                                _4984 += _5165;
                                _4983++;
                            }
                            _4982++;
                            continue;
                        }
                        if (_4983 == 0)
                        {
                            _4980 = 1.0;
                            break;
                        }
                        float _5082 = _4996.z;
                        float _5087 = clamp(1.14999997615814208984375 + (max(_5082 - (_4984 / float(_4983)), 0.0) * (130.0 / _4578)), 1.14999997615814208984375, 7.5);
                        _4982 = 0;
                        float _4986 = 0.0;
                        for (;;)
                        {
                            if (!(_4982 < 16))
                            {
                                break;
                            }
                            float _5168 = float(_4982);
                            float _5174 = (_5168 * 2.3999631404876708984375) + _4591;
                            vec2 _5105 = _4762.xy + (clamp(_5027 + ((vec2(cos(_5174), sin(_5174)) * sqrt((_5168 + 0.5) * 0.0625)) * _5087), vec2(0.5), _5022 - vec2(0.5)) / _5149);
                            float _5107 = _5105.y;
                            _5105.y = mix(_5107, 1.0 - _5107, draw.options.z);
                            if ((_5082 - _4764) > dot(textureLod(garnet_sampler1, _5105, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4984 = 1.0;
                            }
                            else
                            {
                                _4984 = 0.0;
                            }
                            _4982++;
                            _4986 += _4984;
                            continue;
                        }
                        _4980 = 1.0 - (draw.cascadeShadow.data[13].z * (_4986 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4574 = (_4576 + 1) < _4609;
                    }
                    else
                    {
                        _4574 = false;
                    }
                    if (_4574)
                    {
                        float _4783 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4577);
                        if (_4783 > 0.0)
                        {
                            int _4787 = _4576 + 1;
                            bool _4788 = _4787 == 1;
                            if (_4788)
                            {
                                _4583 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4583 = 3.0;
                            }
                            if (_4788)
                            {
                                _4584 = _4974;
                            }
                            else
                            {
                                _4584 = _4978;
                            }
                            vec4 _4802 = vec4(draw.cascadeShadow.data[14].x + (float(_4787) * _4723), draw.cascadeShadow.data[14].y, _4723, draw.cascadeShadow.data[14].w);
                            float _4804 = _4728 * _4583;
                            do
                            {
                                vec4 _5195 = vec4(garnet_varying0 + (geomN * (_4742 * _4583)), 1.0) * _4584;
                                float _5197 = _5195.w;
                                vec3 _5199 = _5195.xyz / vec3(_5197);
                                if (_5197 <= 0.0)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = any(greaterThan(abs(_5199.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z < 0.0;
                                }
                                if (_5184)
                                {
                                    _5184 = true;
                                }
                                else
                                {
                                    _5184 = _5199.z > 1.0;
                                }
                                if (_5184)
                                {
                                    _5183 = 1.0;
                                    break;
                                }
                                uvec2 _5345 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _5352 = vec2(float(_5345.x), float(_5345.y));
                                vec2 _5225 = _4802.zw * _5352;
                                vec2 _5230 = ((_5199.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _5225;
                                int _5185 = 0;
                                float _5187 = 0.0;
                                int _5186 = 0;
                                for (;;)
                                {
                                    if (!(_5185 < 8))
                                    {
                                        break;
                                    }
                                    float _5355 = float(_5185);
                                    float _5361 = (_5355 * 2.3999631404876708984375) + _4591;
                                    vec2 _5251 = _4802.xy + (clamp(_5230 + ((vec2(cos(_5361), sin(_5361)) * sqrt((_5355 + 0.5) * 0.125)) * 5.5), vec2(0.5), _5225 - vec2(0.5)) / _5352);
                                    float _5253 = _5251.y;
                                    _5251.y = mix(_5253, 1.0 - _5253, draw.options.z);
                                    float _5368 = dot(textureLod(garnet_sampler1, _5251, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_5368 < (_5199.z - _4804))
                                    {
                                        _5187 += _5368;
                                        _5186++;
                                    }
                                    _5185++;
                                    continue;
                                }
                                if (_5186 == 0)
                                {
                                    _5183 = 1.0;
                                    break;
                                }
                                float _5285 = _5199.z;
                                float _5290 = clamp(1.14999997615814208984375 + (max(_5285 - (_5187 / float(_5186)), 0.0) * (130.0 / _4583)), 1.14999997615814208984375, 7.5);
                                _5185 = 0;
                                float _5189 = 0.0;
                                for (;;)
                                {
                                    if (!(_5185 < 16))
                                    {
                                        break;
                                    }
                                    float _5371 = float(_5185);
                                    float _5377 = (_5371 * 2.3999631404876708984375) + _4591;
                                    vec2 _5308 = _4802.xy + (clamp(_5230 + ((vec2(cos(_5377), sin(_5377)) * sqrt((_5371 + 0.5) * 0.0625)) * _5290), vec2(0.5), _5225 - vec2(0.5)) / _5352);
                                    float _5310 = _5308.y;
                                    _5308.y = mix(_5310, 1.0 - _5310, draw.options.z);
                                    if ((_5285 - _4804) > dot(textureLod(garnet_sampler1, _5308, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _5187 = 1.0;
                                    }
                                    else
                                    {
                                        _5187 = 0.0;
                                    }
                                    _5185++;
                                    _5189 += _5187;
                                    continue;
                                }
                                _5183 = 1.0 - (draw.cascadeShadow.data[13].z * (_5189 * 0.0625));
                                break;
                            } while(false);
                            _4573 = mix(_4980, _5183, _4783);
                            break;
                        }
                    }
                    _4573 = _4980;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = draw.shadow.w == 3.0;
                }
                if (!_4574)
                {
                    _4573 = 1.0;
                    break;
                }
                float _4826 = 1.0 - _4589;
                float _4835 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4826));
                vec4 _4839 = vec4(garnet_varying0 + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4826))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _4841 = _4839.w;
                vec3 _4843 = _4839.xyz / vec3(_4841);
                if (_4841 <= 0.0)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = any(greaterThan(abs(_4843.xy), vec2(0.99500000476837158203125)));
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z < 0.0;
                }
                if (_4574)
                {
                    _4574 = true;
                }
                else
                {
                    _4574 = _4843.z > 1.0;
                }
                if (_4574)
                {
                    _4573 = 1.0;
                    break;
                }
                vec2 _5390 = (_4843.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _5385 = vec2(_5390.x, 1.0 - _5390.y);
                }
                else
                {
                    _5385 = _5390;
                }
                uvec2 _5409 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4871 = vec2(1.0) / vec2(float(_5409.x), float(_5409.y));
                _4575 = 0;
                _4577 = 0.0;
                _4576 = 0;
                for (;;)
                {
                    if (!(_4575 < 8))
                    {
                        break;
                    }
                    float _5419 = float(_4575);
                    float _5425 = (_5419 * 2.3999631404876708984375) + _4591;
                    float _5432 = dot(textureLod(garnet_sampler1, clamp(_5385 + (((vec2(cos(_5425), sin(_5425)) * sqrt((_5419 + 0.5) * 0.125)) * 6.5) * _4871), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5432 < (_4843.z - _4835))
                    {
                        _4577 += _5432;
                        _4576++;
                    }
                    _4575++;
                    continue;
                }
                if (_4576 == 0)
                {
                    _4573 = 1.0;
                    break;
                }
                float _4910 = _4843.z;
                float _4919 = clamp(1.25 + (max(_4910 - (_4577 / float(_4576)), 0.0) * 140.0), 1.25, 8.5);
                _4575 = 0;
                _4578 = 0.0;
                for (;;)
                {
                    if (!(_4575 < 16))
                    {
                        break;
                    }
                    float _5435 = float(_4575);
                    float _5441 = (_5435 * 2.3999631404876708984375) + _4591;
                    if ((_4910 - _4835) > dot(textureLod(garnet_sampler1, clamp(_5385 + (((vec2(cos(_5441), sin(_5441)) * sqrt((_5435 + 0.5) * 0.0625)) * _4919) * _4871), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4577 = 1.0;
                    }
                    else
                    {
                        _4577 = 0.0;
                    }
                    _4575++;
                    _4578 += _4577;
                    continue;
                }
                _4573 = 1.0 - (draw.shadow.y * (_4578 * 0.0625));
                break;
            } while(false);
            vis = _4573;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0) * _4573) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2013 = max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2013) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _536)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _2013));
        continue;
    }
    vec3 _5461 = garnet_varying0 - draw.environment.data[2].xyz;
    float _5465 = length(_5461);
    float _5473 = (draw.environment.data[1].w * _5465) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _5476 = _5461 / vec3(max(_5465, 9.9999999747524270787835121154785e-07));
    _5511 = false;
    vec3 _5512;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5511 = true;
            _5512 = draw.environment.data[1].xyz;
            break;
        }
        int _5513 = 0;
        vec3 _5514;
        for (;;)
        {
            bool _5531_ladder_break = false;
            do
            {
                if (!(_5513 < int(draw.environment.data[0].w)))
                {
                    _5531_ladder_break = true;
                    break;
                }
                int _5542 = 2 * _5513;
                int _5543 = 4 + _5542;
                if (draw.environment.data[_5543].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5514 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5514 = draw.environment.data[_5543].xyz;
                }
                float _5566 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5511 = true;
                _5512 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5542].xyz * draw.environment.data[3].y) * ((1.0 - _5566) / pow(max((1.0 + _5566) - ((2.0 * draw.environment.data[3].z) * dot(_5476, normalize(_5514))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5531_ladder_break = true;
                break;
            } while(false);
            if (_5531_ladder_break)
            {
                break;
            }
            _5513++;
            continue;
        }
        if (_5511)
        {
            break;
        }
        _5511 = true;
        _5512 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5502 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_terrainSplatFragment = vec4(mix(mix((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((_3355 * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, _3355 * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _5512, vec3(1.0 - exp((-_5473) * _5473))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_5502) * _5502))), 1.0);
}

