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
    float tileScale;
    float cliffSlope;
    float waterY;
    int wetLine;
} parameters;

uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec3 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
layout(location = 0) out vec4 entryPointParam_terrainSplatFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3966 = false;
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
    float _167 = smoothstep(parameters.cliffSlope, parameters.cliffSlope + 0.180000007152557373046875, 1.0 - clamp(geomN.y, 0.0, 1.0));
    float _178 = max(max(0.0, 1.0 - ((s.x + s.y) + s.z)), _167);
    float _179 = 1.0 - _167;
    float _180 = s.x * _179;
    float _181 = s.y * _179;
    float _182 = s.z * _179;
    vec4 w = vec4(_180, _181, _182, _178) / vec4(max(((_180 + _181) + _182) + _178, 9.9999997473787516355514526367188e-05));
    float _193 = max(parameters.tileScale, 0.0500000007450580596923828125);
    vec2 _1888 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _1923 = floor(_1888);
    vec2 _1924 = fract(_1888);
    vec2 _1929 = (_1924 * _1924) * (vec2(3.0) - (_1924 * 2.0));
    vec2 _1945 = fract(_1923 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1950 = _1945 + vec2(dot(_1945, _1945 + vec2(45.31999969482421875)));
    vec2 _1958 = fract((_1923 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1963 = _1958 + vec2(dot(_1958, _1958 + vec2(45.31999969482421875)));
    vec2 _1971 = fract((_1923 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1976 = _1971 + vec2(dot(_1971, _1971 + vec2(45.31999969482421875)));
    vec2 _1984 = fract((_1923 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _1989 = _1984 + vec2(dot(_1984, _1984 + vec2(45.31999969482421875)));
    float _1937 = _1929.x;
    vec2 _2009 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2044 = floor(_2009);
    vec2 _2045 = fract(_2009);
    vec2 _2050 = (_2045 * _2045) * (vec2(3.0) - (_2045 * 2.0));
    vec2 _2066 = fract(_2044 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2071 = _2066 + vec2(dot(_2066, _2066 + vec2(45.31999969482421875)));
    vec2 _2079 = fract((_2044 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2084 = _2079 + vec2(dot(_2079, _2079 + vec2(45.31999969482421875)));
    vec2 _2092 = fract((_2044 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2097 = _2092 + vec2(dot(_2092, _2092 + vec2(45.31999969482421875)));
    vec2 _2105 = fract((_2044 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2110 = _2105 + vec2(dot(_2105, _2105 + vec2(45.31999969482421875)));
    float _2058 = _2050.x;
    vec2 _2130 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2165 = floor(_2130);
    vec2 _2166 = fract(_2130);
    vec2 _2171 = (_2166 * _2166) * (vec2(3.0) - (_2166 * 2.0));
    vec2 _2187 = fract(_2165 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2192 = _2187 + vec2(dot(_2187, _2187 + vec2(45.31999969482421875)));
    vec2 _2200 = fract((_2165 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2205 = _2200 + vec2(dot(_2200, _2200 + vec2(45.31999969482421875)));
    vec2 _2213 = fract((_2165 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2218 = _2213 + vec2(dot(_2213, _2213 + vec2(45.31999969482421875)));
    vec2 _2226 = fract((_2165 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2231 = _2226 + vec2(dot(_2226, _2226 + vec2(45.31999969482421875)));
    float _2179 = _2171.x;
    vec2 _2251 = garnet_varying0.xz * 0.0900000035762786865234375;
    vec2 _2286 = floor(_2251);
    vec2 _2287 = fract(_2251);
    vec2 _2292 = (_2287 * _2287) * (vec2(3.0) - (_2287 * 2.0));
    vec2 _2308 = fract(_2286 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2313 = _2308 + vec2(dot(_2308, _2308 + vec2(45.31999969482421875)));
    vec2 _2321 = fract((_2286 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2326 = _2321 + vec2(dot(_2321, _2321 + vec2(45.31999969482421875)));
    vec2 _2334 = fract((_2286 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2339 = _2334 + vec2(dot(_2334, _2334 + vec2(45.31999969482421875)));
    vec2 _2347 = fract((_2286 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _2352 = _2347 + vec2(dot(_2347, _2347 + vec2(45.31999969482421875)));
    float _2300 = _2292.x;
    float _311 = w.x;
    float _313 = w.y;
    float _316 = w.z;
    vec3 _318 = ((mix(texture(garnet_sampler0, (vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5).xyz, texture(garnet_sampler0, (vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5).xyz, vec3(mix(mix(fract(_1950.x * _1950.y), fract(_1963.x * _1963.y), _1937), mix(fract(_1976.x * _1976.y), fract(_1989.x * _1989.y), _1937), _1929.y) * 0.449999988079071044921875)) * _311) + (mix(texture(garnet_sampler0, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2071.x * _2071.y), fract(_2084.x * _2084.y), _2058), mix(fract(_2097.x * _2097.y), fract(_2110.x * _2110.y), _2058), _2050.y) * 0.449999988079071044921875)) * _313)) + (mix(texture(garnet_sampler0, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2192.x * _2192.y), fract(_2205.x * _2205.y), _2179), mix(fract(_2218.x * _2218.y), fract(_2231.x * _2231.y), _2179), _2171.y) * 0.449999988079071044921875)) * _316);
    float _319 = w.w;
    vec3 albedo_1 = ((_318 + (mix(texture(garnet_sampler0, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)).xyz, texture(garnet_sampler0, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)).xyz, vec3(mix(mix(fract(_2313.x * _2313.y), fract(_2326.x * _2326.y), _2300), mix(fract(_2339.x * _2339.y), fract(_2352.x * _2352.y), _2300), _2292.y) * 0.449999988079071044921875)) * _319)) * draw.tint.xyz) * garnet_varying3.xyz;
    vec3 N;
    float microShadow;
    if (abs(draw.mapFlags.y) > 0.5)
    {
        vec2 _2372 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2405 = floor(_2372);
        vec2 _2406 = fract(_2372);
        vec2 _2411 = (_2406 * _2406) * (vec2(3.0) - (_2406 * 2.0));
        vec2 _2427 = fract(_2405 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2432 = _2427 + vec2(dot(_2427, _2427 + vec2(45.31999969482421875)));
        vec2 _2440 = fract((_2405 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2445 = _2440 + vec2(dot(_2440, _2440 + vec2(45.31999969482421875)));
        vec2 _2453 = fract((_2405 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2458 = _2453 + vec2(dot(_2453, _2453 + vec2(45.31999969482421875)));
        vec2 _2466 = fract((_2405 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2471 = _2466 + vec2(dot(_2466, _2466 + vec2(45.31999969482421875)));
        float _2419 = _2411.x;
        vec2 _2491 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2524 = floor(_2491);
        vec2 _2525 = fract(_2491);
        vec2 _2530 = (_2525 * _2525) * (vec2(3.0) - (_2525 * 2.0));
        vec2 _2546 = fract(_2524 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2551 = _2546 + vec2(dot(_2546, _2546 + vec2(45.31999969482421875)));
        vec2 _2559 = fract((_2524 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2564 = _2559 + vec2(dot(_2559, _2559 + vec2(45.31999969482421875)));
        vec2 _2572 = fract((_2524 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2577 = _2572 + vec2(dot(_2572, _2572 + vec2(45.31999969482421875)));
        vec2 _2585 = fract((_2524 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2590 = _2585 + vec2(dot(_2585, _2585 + vec2(45.31999969482421875)));
        float _2538 = _2530.x;
        vec2 _2610 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2643 = floor(_2610);
        vec2 _2644 = fract(_2610);
        vec2 _2649 = (_2644 * _2644) * (vec2(3.0) - (_2644 * 2.0));
        vec2 _2665 = fract(_2643 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2670 = _2665 + vec2(dot(_2665, _2665 + vec2(45.31999969482421875)));
        vec2 _2678 = fract((_2643 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2683 = _2678 + vec2(dot(_2678, _2678 + vec2(45.31999969482421875)));
        vec2 _2691 = fract((_2643 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2696 = _2691 + vec2(dot(_2691, _2691 + vec2(45.31999969482421875)));
        vec2 _2704 = fract((_2643 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2709 = _2704 + vec2(dot(_2704, _2704 + vec2(45.31999969482421875)));
        float _2657 = _2649.x;
        vec2 _2729 = garnet_varying0.xz * 0.0900000035762786865234375;
        vec2 _2762 = floor(_2729);
        vec2 _2763 = fract(_2729);
        vec2 _2768 = (_2763 * _2763) * (vec2(3.0) - (_2763 * 2.0));
        vec2 _2784 = fract(_2762 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2789 = _2784 + vec2(dot(_2784, _2784 + vec2(45.31999969482421875)));
        vec2 _2797 = fract((_2762 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2802 = _2797 + vec2(dot(_2797, _2797 + vec2(45.31999969482421875)));
        vec2 _2810 = fract((_2762 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2815 = _2810 + vec2(dot(_2810, _2810 + vec2(45.31999969482421875)));
        vec2 _2823 = fract((_2762 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2828 = _2823 + vec2(dot(_2823, _2823 + vec2(45.31999969482421875)));
        float _2776 = _2768.x;
        vec4 _377 = ((mix(texture(garnet_sampler4, (vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5), texture(garnet_sampler4, (vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5), vec4(mix(mix(fract(_2432.x * _2432.y), fract(_2445.x * _2445.y), _2419), mix(fract(_2458.x * _2458.y), fract(_2471.x * _2471.y), _2419), _2411.y) * 0.449999988079071044921875)) * _311) + (mix(texture(garnet_sampler4, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.5, 0.0) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_2551.x * _2551.y), fract(_2564.x * _2564.y), _2538), mix(fract(_2577.x * _2577.y), fract(_2590.x * _2590.y), _2538), _2530.y) * 0.449999988079071044921875)) * _313)) + (mix(texture(garnet_sampler4, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.0, 0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_2670.x * _2670.y), fract(_2683.x * _2683.y), _2657), mix(fract(_2696.x * _2696.y), fract(_2709.x * _2709.y), _2657), _2649.y) * 0.449999988079071044921875)) * _316);
        vec4 nm = _377 + (mix(texture(garnet_sampler4, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract(garnet_varying0.xz * _193) * 0.9700000286102294921875)) * 0.5)), texture(garnet_sampler4, vec2(0.5) + ((vec2(0.014999999664723873138427734375) + (fract((vec2((garnet_varying0.x * 0.7799999713897705078125) - (garnet_varying0.z * 0.62000000476837158203125), (garnet_varying0.x * 0.62000000476837158203125) + (garnet_varying0.z * 0.7799999713897705078125)) + vec2(3.7000000476837158203125, 9.1000003814697265625)) * (_193 * 0.730000019073486328125)) * 0.9700000286102294921875)) * 0.5)), vec4(mix(mix(fract(_2789.x * _2789.y), fract(_2802.x * _2802.y), _2776), mix(fract(_2815.x * _2815.y), fract(_2828.x * _2828.y), _2776), _2768.y) * 0.449999988079071044921875)) * _319);
        vec3 _383 = (nm.xyz * 2.0) - vec3(1.0);
        vec2 _392 = _383.xy * (draw.physical.w * 1.4500000476837158203125);
        vec3 _4059 = _383;
        _4059.x = _392.x;
        _4059.y = _392.y;
        vec3 _405 = normalize(vec3(1.0, (-geomN.x) / max(geomN.y, 0.20000000298023223876953125), 0.0));
        N = normalize(((_405 * _4059.x) + (normalize(cross(geomN, _405)) * _4059.y)) + (geomN * max(_4059.z, 0.100000001490116119384765625)));
        microShadow = mix(0.7400000095367431640625, 1.0, nm.w);
    }
    else
    {
        N = geomN;
        microShadow = 1.0;
    }
    vec2 _2833 = garnet_varying0.xz * 0.04500000178813934326171875;
    int _2834 = 0;
    float _2835 = 0.5;
    float _2836 = 0.0;
    for (;;)
    {
        if (!(_2834 < 3))
        {
            break;
        }
        vec2 _2847 = _2833;
        vec2 _2867 = floor(_2847);
        vec2 _2868 = fract(_2847);
        vec2 _2873 = (_2868 * _2868) * (vec2(3.0) - (_2868 * 2.0));
        vec2 _2889 = fract(_2867 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2894 = _2889 + vec2(dot(_2889, _2889 + vec2(45.31999969482421875)));
        vec2 _2902 = fract((_2867 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2907 = _2902 + vec2(dot(_2902, _2902 + vec2(45.31999969482421875)));
        vec2 _2915 = fract((_2867 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2920 = _2915 + vec2(dot(_2915, _2915 + vec2(45.31999969482421875)));
        vec2 _2928 = fract((_2867 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _2933 = _2928 + vec2(dot(_2928, _2928 + vec2(45.31999969482421875)));
        float _2881 = _2873.x;
        float _2849 = _2835;
        _2833 = (_2847 * 2.0299999713897705078125) + vec2(17.1000003814697265625, 31.700000762939453125);
        _2834++;
        _2835 = _2849 * 0.5;
        _2836 += (_2849 * mix(mix(fract(_2894.x * _2894.y), fract(_2907.x * _2907.y), _2881), mix(fract(_2920.x * _2920.y), fract(_2933.x * _2933.y), _2881), _2873.y));
        continue;
    }
    vec3 albedo_2 = albedo_1 * (0.920000016689300537109375 + (0.1599999964237213134765625 * _2836));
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
    vec3 _533 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    int _2959 = int(draw.environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    vec3 direct = vec3(0.0);
    vec3 specTotal = vec3(0.0);
    bool _29;
    float vis;
    float mainSunMask_1;
    vec3 _2960;
    float _2961;
    float _3028;
    bool _3029;
    int _3030;
    int _3031;
    float _3032;
    float _3033;
    mat4 _3034;
    bool _3035;
    bool _3036;
    bool _3037;
    float _3038;
    mat4 _3039;
    float _3435;
    bool _3436;
    float _3638;
    bool _3639;
    vec2 _3840;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2959)
        {
            break;
        }
        int _2964 = 2 * i;
        int _2965 = 4 + _2964;
        bool _2970 = draw.environment.data[_2965].w > 0.0;
        if (_2970)
        {
            _2960 = draw.environment.data[_2965].xyz - garnet_varying0;
        }
        else
        {
            _2960 = draw.environment.data[_2965].xyz;
        }
        float _2979 = max(length(_2960), 9.9999999747524270787835121154785e-07);
        vec3 L = _2960 / vec3(_2979);
        if (_2970)
        {
            _2961 = max(1.0 - (_2979 / draw.environment.data[_2965].w), 0.0);
        }
        else
        {
            _2961 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _2961 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _2964].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _2964].xyz * _2961) * _2961;
        if (!shadowed)
        {
            _29 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _29 = false;
        }
        if (_29)
        {
            do
            {
                float _3044 = clamp(dot(geomN, L), 0.0, 1.0);
                float _3046 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw.shadow.w == 5.0;
                }
                if (_3029)
                {
                    int _3064 = int(draw.cascadeShadow.data[13].x);
                    if (_3064 < 2)
                    {
                        _3028 = 1.0;
                        break;
                    }
                    mat4 _3425 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _3429 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _3433 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3095 = 1.0 - _3044;
                    vec3 _3099 = garnet_varying0 + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3095)));
                    _3030 = 0;
                    for (;;)
                    {
                        if (!(_3030 < 3))
                        {
                            _3031 = -1;
                            _3032 = 0.0;
                            break;
                        }
                        if (_3030 >= _3064)
                        {
                            _3031 = -1;
                            _3032 = 0.0;
                            break;
                        }
                        if (_3030 == 0)
                        {
                            _3034 = _3425;
                        }
                        else
                        {
                            if (_3030 == 1)
                            {
                                _3034 = _3429;
                            }
                            else
                            {
                                _3034 = _3433;
                            }
                        }
                        vec4 _3124 = vec4(_3099, 1.0) * _3034;
                        float _3126 = _3124.w;
                        vec3 _3128 = _3124.xyz / vec3(_3126);
                        if (_3126 > 0.0)
                        {
                            _3029 = abs(_3128.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3029 = false;
                        }
                        if (_3029)
                        {
                            _3035 = abs(_3128.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3035 = false;
                        }
                        if (_3035)
                        {
                            _3036 = _3128.z >= 0.0;
                        }
                        else
                        {
                            _3036 = false;
                        }
                        if (_3036)
                        {
                            _3037 = _3128.z <= 1.0;
                        }
                        else
                        {
                            _3037 = false;
                        }
                        if (_3037)
                        {
                            _3031 = _3030;
                            _3032 = max(abs(_3128.x), abs(_3128.y));
                            break;
                        }
                        _3030++;
                        continue;
                    }
                    if (_3031 < 0)
                    {
                        _3028 = 1.0;
                        break;
                    }
                    float _3178 = draw.cascadeShadow.data[14].z / float(_3064);
                    float _3183 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3095));
                    bool _3187 = _3031 == 0;
                    if (_3187)
                    {
                        _3033 = 1.0;
                    }
                    else
                    {
                        if (_3031 == 1)
                        {
                            _3033 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3033 = 3.0;
                        }
                    }
                    float _3197 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3095);
                    if (_3187)
                    {
                        _3034 = _3425;
                    }
                    else
                    {
                        if (_3031 == 1)
                        {
                            _3034 = _3429;
                        }
                        else
                        {
                            _3034 = _3433;
                        }
                    }
                    vec4 _3217 = vec4(draw.cascadeShadow.data[14].x + (float(_3031) * _3178), draw.cascadeShadow.data[14].y, _3178, draw.cascadeShadow.data[14].w);
                    float _3219 = _3183 * _3033;
                    do
                    {
                        vec4 _3447 = vec4(garnet_varying0 + (geomN * (_3197 * _3033)), 1.0) * _3034;
                        float _3449 = _3447.w;
                        vec3 _3451 = _3447.xyz / vec3(_3449);
                        if (_3449 <= 0.0)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = any(greaterThan(abs(_3451.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z < 0.0;
                        }
                        if (_3436)
                        {
                            _3436 = true;
                        }
                        else
                        {
                            _3436 = _3451.z > 1.0;
                        }
                        if (_3436)
                        {
                            _3435 = 1.0;
                            break;
                        }
                        uvec2 _3597 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3604 = vec2(float(_3597.x), float(_3597.y));
                        vec2 _3477 = _3217.zw * _3604;
                        vec2 _3482 = ((_3451.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3477;
                        int _3437 = 0;
                        float _3439 = 0.0;
                        int _3438 = 0;
                        for (;;)
                        {
                            if (!(_3437 < 8))
                            {
                                break;
                            }
                            float _3607 = float(_3437);
                            float _3613 = (_3607 * 2.3999631404876708984375) + _3046;
                            vec2 _3503 = _3217.xy + (clamp(_3482 + ((vec2(cos(_3613), sin(_3613)) * sqrt((_3607 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3477 - vec2(0.5)) / _3604);
                            float _3505 = _3503.y;
                            _3503.y = mix(_3505, 1.0 - _3505, draw.options.z);
                            vec4 _3510 = texture(garnet_sampler1, _3503);
                            float _3620 = dot(_3510.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3620 < (_3451.z - _3219))
                            {
                                _3439 += _3620;
                                _3438++;
                            }
                            _3437++;
                            continue;
                        }
                        if (_3438 == 0)
                        {
                            _3435 = 1.0;
                            break;
                        }
                        float _3537 = _3451.z;
                        float _3542 = clamp(1.14999997615814208984375 + (max(_3537 - (_3439 / float(_3438)), 0.0) * (130.0 / _3033)), 1.14999997615814208984375, 7.5);
                        _3437 = 0;
                        float _3441 = 0.0;
                        for (;;)
                        {
                            if (!(_3437 < 16))
                            {
                                break;
                            }
                            float _3623 = float(_3437);
                            float _3629 = (_3623 * 2.3999631404876708984375) + _3046;
                            vec2 _3560 = _3217.xy + (clamp(_3482 + ((vec2(cos(_3629), sin(_3629)) * sqrt((_3623 + 0.5) * 0.0625)) * _3542), vec2(0.5), _3477 - vec2(0.5)) / _3604);
                            float _3562 = _3560.y;
                            _3560.y = mix(_3562, 1.0 - _3562, draw.options.z);
                            if ((_3537 - _3219) > dot(texture(garnet_sampler1, _3560).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3439 = 1.0;
                            }
                            else
                            {
                                _3439 = 0.0;
                            }
                            _3437++;
                            _3441 += _3439;
                            continue;
                        }
                        _3435 = 1.0 - (draw.cascadeShadow.data[13].z * (_3441 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3029 = (_3031 + 1) < _3064;
                    }
                    else
                    {
                        _3029 = false;
                    }
                    if (_3029)
                    {
                        float _3238 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3032);
                        if (_3238 > 0.0)
                        {
                            int _3242 = _3031 + 1;
                            bool _3243 = _3242 == 1;
                            if (_3243)
                            {
                                _3038 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3038 = 3.0;
                            }
                            if (_3243)
                            {
                                _3039 = _3429;
                            }
                            else
                            {
                                _3039 = _3433;
                            }
                            vec4 _3257 = vec4(draw.cascadeShadow.data[14].x + (float(_3242) * _3178), draw.cascadeShadow.data[14].y, _3178, draw.cascadeShadow.data[14].w);
                            float _3259 = _3183 * _3038;
                            do
                            {
                                vec4 _3650 = vec4(garnet_varying0 + (geomN * (_3197 * _3038)), 1.0) * _3039;
                                float _3652 = _3650.w;
                                vec3 _3654 = _3650.xyz / vec3(_3652);
                                if (_3652 <= 0.0)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = any(greaterThan(abs(_3654.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z < 0.0;
                                }
                                if (_3639)
                                {
                                    _3639 = true;
                                }
                                else
                                {
                                    _3639 = _3654.z > 1.0;
                                }
                                if (_3639)
                                {
                                    _3638 = 1.0;
                                    break;
                                }
                                uvec2 _3800 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _3807 = vec2(float(_3800.x), float(_3800.y));
                                vec2 _3680 = _3257.zw * _3807;
                                vec2 _3685 = ((_3654.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3680;
                                int _3640 = 0;
                                float _3642 = 0.0;
                                int _3641 = 0;
                                for (;;)
                                {
                                    if (!(_3640 < 8))
                                    {
                                        break;
                                    }
                                    float _3810 = float(_3640);
                                    float _3816 = (_3810 * 2.3999631404876708984375) + _3046;
                                    vec2 _3706 = _3257.xy + (clamp(_3685 + ((vec2(cos(_3816), sin(_3816)) * sqrt((_3810 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3680 - vec2(0.5)) / _3807);
                                    float _3708 = _3706.y;
                                    _3706.y = mix(_3708, 1.0 - _3708, draw.options.z);
                                    vec4 _3713 = texture(garnet_sampler1, _3706);
                                    float _3823 = dot(_3713.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_3823 < (_3654.z - _3259))
                                    {
                                        _3642 += _3823;
                                        _3641++;
                                    }
                                    _3640++;
                                    continue;
                                }
                                if (_3641 == 0)
                                {
                                    _3638 = 1.0;
                                    break;
                                }
                                float _3740 = _3654.z;
                                float _3745 = clamp(1.14999997615814208984375 + (max(_3740 - (_3642 / float(_3641)), 0.0) * (130.0 / _3038)), 1.14999997615814208984375, 7.5);
                                _3640 = 0;
                                float _3644 = 0.0;
                                for (;;)
                                {
                                    if (!(_3640 < 16))
                                    {
                                        break;
                                    }
                                    float _3826 = float(_3640);
                                    float _3832 = (_3826 * 2.3999631404876708984375) + _3046;
                                    vec2 _3763 = _3257.xy + (clamp(_3685 + ((vec2(cos(_3832), sin(_3832)) * sqrt((_3826 + 0.5) * 0.0625)) * _3745), vec2(0.5), _3680 - vec2(0.5)) / _3807);
                                    float _3765 = _3763.y;
                                    _3763.y = mix(_3765, 1.0 - _3765, draw.options.z);
                                    if ((_3740 - _3259) > dot(texture(garnet_sampler1, _3763).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _3642 = 1.0;
                                    }
                                    else
                                    {
                                        _3642 = 0.0;
                                    }
                                    _3640++;
                                    _3644 += _3642;
                                    continue;
                                }
                                _3638 = 1.0 - (draw.cascadeShadow.data[13].z * (_3644 * 0.0625));
                                break;
                            } while(false);
                            _3028 = mix(_3435, _3638, _3238);
                            break;
                        }
                    }
                    _3028 = _3435;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = draw.shadow.w == 3.0;
                }
                if (!_3029)
                {
                    _3028 = 1.0;
                    break;
                }
                float _3281 = 1.0 - _3044;
                float _3290 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3281));
                vec4 _3294 = vec4(garnet_varying0 + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3281))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _3296 = _3294.w;
                vec3 _3298 = _3294.xyz / vec3(_3296);
                if (_3296 <= 0.0)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = any(greaterThan(abs(_3298.xy), vec2(0.99500000476837158203125)));
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z < 0.0;
                }
                if (_3029)
                {
                    _3029 = true;
                }
                else
                {
                    _3029 = _3298.z > 1.0;
                }
                if (_3029)
                {
                    _3028 = 1.0;
                    break;
                }
                vec2 _3845 = (_3298.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _3840 = vec2(_3845.x, 1.0 - _3845.y);
                }
                else
                {
                    _3840 = _3845;
                }
                uvec2 _3864 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3326 = vec2(1.0) / vec2(float(_3864.x), float(_3864.y));
                _3030 = 0;
                _3032 = 0.0;
                _3031 = 0;
                for (;;)
                {
                    if (!(_3030 < 8))
                    {
                        break;
                    }
                    float _3874 = float(_3030);
                    float _3880 = (_3874 * 2.3999631404876708984375) + _3046;
                    vec4 _3342 = texture(garnet_sampler1, clamp(_3840 + (((vec2(cos(_3880), sin(_3880)) * sqrt((_3874 + 0.5) * 0.125)) * 6.5) * _3326), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)));
                    float _3887 = dot(_3342.xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_3887 < (_3298.z - _3290))
                    {
                        _3032 += _3887;
                        _3031++;
                    }
                    _3030++;
                    continue;
                }
                if (_3031 == 0)
                {
                    _3028 = 1.0;
                    break;
                }
                float _3365 = _3298.z;
                float _3374 = clamp(1.25 + (max(_3365 - (_3032 / float(_3031)), 0.0) * 140.0), 1.25, 8.5);
                _3030 = 0;
                _3033 = 0.0;
                for (;;)
                {
                    if (!(_3030 < 16))
                    {
                        break;
                    }
                    float _3890 = float(_3030);
                    float _3896 = (_3890 * 2.3999631404876708984375) + _3046;
                    if ((_3365 - _3290) > dot(texture(garnet_sampler1, clamp(_3840 + (((vec2(cos(_3896), sin(_3896)) * sqrt((_3890 + 0.5) * 0.0625)) * _3374) * _3326), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375))).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3032 = 1.0;
                    }
                    else
                    {
                        _3032 = 0.0;
                    }
                    _3030++;
                    _3033 += _3032;
                    continue;
                }
                _3028 = 1.0 - (draw.shadow.y * (_3033 * 0.0625));
                break;
            } while(false);
            vis = _3028;
            shadowed = true;
            mainSunMask_1 = clamp((max(dot(N, L), 0.0) * _3028) * microShadow, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _1612 = max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _1612) * vis) * microShadow);
        specTotal += (((rad * ((pow(max(dot(N, normalize(L + _533)), 0.0), mix(64.0, 14.0, rough)) * (1.0 - (rough * 0.85000002384185791015625))) * 0.2800000011920928955078125)) * vis) * step(0.001000000047497451305389404296875, _1612));
        continue;
    }
    vec3 _3916 = garnet_varying0 - draw.environment.data[2].xyz;
    float _3920 = length(_3916);
    float _3928 = (draw.environment.data[1].w * _3920) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _3931 = _3916 / vec3(max(_3920, 9.9999999747524270787835121154785e-07));
    _3966 = false;
    vec3 _3967;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _3966 = true;
            _3967 = draw.environment.data[1].xyz;
            break;
        }
        int _3968 = 0;
        vec3 _3969;
        for (;;)
        {
            bool _3986_ladder_break = false;
            do
            {
                if (!(_3968 < int(draw.environment.data[0].w)))
                {
                    _3986_ladder_break = true;
                    break;
                }
                int _3997 = 2 * _3968;
                int _3998 = 4 + _3997;
                if (draw.environment.data[_3998].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _3969 = draw.environment.data[22].xyz;
                }
                else
                {
                    _3969 = draw.environment.data[_3998].xyz;
                }
                float _4021 = draw.environment.data[3].z * draw.environment.data[3].z;
                _3966 = true;
                _3967 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _3997].xyz * draw.environment.data[3].y) * ((1.0 - _4021) / pow(max((1.0 + _4021) - ((2.0 * draw.environment.data[3].z) * dot(_3931, normalize(_3969))), 9.9999997473787516355514526367188e-05), 1.5)));
                _3986_ladder_break = true;
                break;
            } while(false);
            if (_3986_ladder_break)
            {
                break;
            }
            _3968++;
            continue;
        }
        if (_3966)
        {
            break;
        }
        _3966 = true;
        _3967 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _3957 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_terrainSplatFragment = vec4(mix(mix((mix(albedo * vec3(0.7799999713897705078125, 0.89999997615814208984375, 1.13999998569488525390625), albedo, vec3(smoothstep(0.0, 0.550000011920928955078125, mainSunMask))) * ((mix((draw.environment.data[0].xyz * vec3(1.019999980926513671875, 0.89999997615814208984375, 0.7400000095367431640625)) * 0.75, draw.environment.data[0].xyz * vec3(0.819999992847442626953125, 0.959999978542327880859375, 1.17999994754791259765625), vec3((N.y * 0.5) + 0.5)) * microShadow) + direct)) + specTotal, _3967, vec3(1.0 - exp((-_3928) * _3928))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_3957) * _3957))), 1.0);
}

