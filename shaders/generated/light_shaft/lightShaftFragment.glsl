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
    float intensity;
    float seed;
    float dustStrength;
} parameters;

uniform sampler2D garnet_sampler8;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec3 garnet_varying1;
layout(location = 0) out vec4 entryPointParam_lightShaftFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    float _100 = garnet_varying2.x - 0.5;
    vec2 _135 = vec2((garnet_varying2.x * 4.0) + parameters.seed, (garnet_varying2.y * 5.0) - (draw.sceneEnv.data[0].x * 0.2800000011920928955078125));
    vec2 _383 = floor(_135);
    vec2 _384 = fract(_135);
    vec2 _389 = (_384 * _384) * (vec2(3.0) - (_384 * 2.0));
    vec2 _405 = fract(_383 * vec2(123.339996337890625, 456.209991455078125));
    vec2 _410 = _405 + vec2(dot(_405, _405 + vec2(45.31999969482421875)));
    vec2 _418 = fract((_383 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _423 = _418 + vec2(dot(_418, _418 + vec2(45.31999969482421875)));
    vec2 _431 = fract((_383 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _436 = _431 + vec2(dot(_431, _431 + vec2(45.31999969482421875)));
    vec2 _444 = fract((_383 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
    vec2 _449 = _444 + vec2(dot(_444, _444 + vec2(45.31999969482421875)));
    float _397 = _389.x;
    vec3 N;
    if (length(garnet_varying1) > 9.9999997473787516355514526367188e-05)
    {
        N = normalize(garnet_varying1);
    }
    else
    {
        N = vec3(0.0, 0.0, 1.0);
    }
    float _462;
    do
    {
        if (draw.sceneDepthParams.z <= 0.0)
        {
            _462 = 1.0;
            break;
        }
        float _474;
        do
        {
            uvec2 _530 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _521 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_530.x), float(_530.y))) - ivec2(1)), 0).xy, 0);
            float _523 = _521.x;
            if (_523 >= 1.0)
            {
                _474 = 1000000.0;
                break;
            }
            vec2 _489 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
            _489.y = _489.y * draw.sceneDepthParams.w;
            vec4 _499 = vec4(_489, _523, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
            _474 = length((_499.xyz / vec3(_499.w)) - garnet_varying0);
            break;
        } while(false);
        _462 = smoothstep(0.0, draw.sceneDepthParams.z, _474);
        break;
    } while(false);
    float _335 = ((((exp((_100 * _100) * (-14.3999996185302734375)) * (smoothstep(0.0, 0.2199999988079071044921875, garnet_varying2.y) * smoothstep(1.0, 0.1500000059604644775390625, garnet_varying2.y))) * (0.7799999713897705078125 + (0.2199999988079071044921875 * sin(((garnet_varying2.x * 8.5) + (draw.sceneEnv.data[0].x * 0.550000011920928955078125)) + (parameters.seed * 5.0))))) * (1.0 + (parameters.dustStrength * mix(mix(fract(_410.x * _410.y), fract(_423.x * _423.y), _397), mix(fract(_436.x * _436.y), fract(_449.x * _449.y), _397), _389.y)))) * smoothstep(0.0500000007450580596923828125, 0.449999988079071044921875, abs(dot(N, normalize(draw.environment.data[2].xyz - garnet_varying0))))) * _462;
    float alpha = _335 * max(parameters.intensity, 0.0);
    if (alpha <= 0.001000000047497451305389404296875)
    {
        discard;
    }
    entryPointParam_lightShaftFragment = vec4(draw.tint.xyz * alpha, alpha);
}

