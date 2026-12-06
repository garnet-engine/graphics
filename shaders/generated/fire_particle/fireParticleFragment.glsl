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
    int kind;
    float age;
    float seed;
    float intensity;
} parameters;

uniform sampler2D garnet_sampler8;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
layout(location = 0) out vec4 entryPointParam_fireParticleFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    float _104 = clamp(parameters.age, 0.0, 1.0);
    float _112 = max(parameters.intensity, 0.100000001490116119384765625);
    float _552;
    do
    {
        if (draw.sceneDepthParams.z <= 0.0)
        {
            _552 = 1.0;
            break;
        }
        float _564;
        do
        {
            uvec2 _620 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _611 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_620.x), float(_620.y))) - ivec2(1)), 0).xy, 0);
            float _613 = _611.x;
            if (_613 >= 1.0)
            {
                _564 = 1000000.0;
                break;
            }
            vec2 _579 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
            _579.y = _579.y * draw.sceneDepthParams.w;
            vec4 _589 = vec4(_579, _613, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
            _564 = length((_589.xyz / vec3(_589.w)) - garnet_varying0);
            break;
        } while(false);
        _552 = smoothstep(0.0, draw.sceneDepthParams.z, _564);
        break;
    } while(false);
    vec2 q = (garnet_varying2 * 2.0) - vec2(1.0);
    float alpha;
    vec3 col;
    if (parameters.kind < 1)
    {
        float _233 = q.y;
        vec2 _261 = vec2((garnet_varying2.x * 3.5) + parameters.seed, (garnet_varying2.y * 4.5) - (draw.sceneEnv.data[0].x * 4.19999980926513671875));
        vec2 _808 = floor(_261);
        vec2 _809 = fract(_261);
        vec2 _814 = (_809 * _809) * (vec2(3.0) - (_809 * 2.0));
        vec2 _830 = fract(_808 * vec2(123.339996337890625, 456.209991455078125));
        vec2 _835 = _830 + vec2(dot(_830, _830 + vec2(45.31999969482421875)));
        vec2 _843 = fract((_808 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _848 = _843 + vec2(dot(_843, _843 + vec2(45.31999969482421875)));
        vec2 _856 = fract((_808 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _861 = _856 + vec2(dot(_856, _856 + vec2(45.31999969482421875)));
        vec2 _869 = fract((_808 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
        vec2 _874 = _869 + vec2(dot(_869, _869 + vec2(45.31999969482421875)));
        float _822 = _814.x;
        float _315 = smoothstep(1.0, 0.119999997317790985107421875, length(vec2((q.x + ((sin(((draw.sceneEnv.data[0].x * 9.5) + (_233 * 4.5)) + (parameters.seed * 11.0)) * 0.180000007152557373046875) * (1.0 - garnet_varying2.y))) * mix(1.5, 0.85000002384185791015625, garnet_varying2.y), _233)) + ((mix(mix(fract(_835.x * _835.y), fract(_848.x * _848.y), _822), mix(fract(_861.x * _861.y), fract(_874.x * _874.y), _822), _814.y) - 0.5) * 0.449999988079071044921875));
        alpha = (_315 * (sin(_104 * 3.141590118408203125) * (1.0 - (_104 * 0.3499999940395355224609375)))) * _552;
        col = (mix(vec3(1.39999997615814208984375, 0.2800000011920928955078125, 0.039999999105930328369140625), vec3(2.7999999523162841796875, 1.75, 0.64999997615814208984375), vec3(clamp(_315 * (1.14999997615814208984375 - (_104 * 0.550000011920928955078125)), 0.0, 1.0))) * draw.tint.xyz) * _112;
    }
    else
    {
        if (parameters.kind < 2)
        {
            alpha = ((smoothstep(1.0, 0.0500000007450580596923828125, length(q)) * (1.0 - _104)) * (0.60000002384185791015625 + (0.4000000059604644775390625 * sin((draw.sceneEnv.data[0].x * 22.0) + (parameters.seed * 37.0))))) * _552;
            col = (vec3(3.2000000476837158203125, 1.85000002384185791015625, 0.550000011920928955078125) * draw.tint.xyz) * _112;
        }
        else
        {
            if (parameters.kind < 3)
            {
                vec2 _701 = (garnet_varying2 * 3.2000000476837158203125) + vec2(parameters.seed * 4.0, draw.sceneEnv.data[0].x * (-0.60000002384185791015625));
                int _702 = 0;
                float _703 = 0.5;
                float _704 = 0.0;
                for (;;)
                {
                    if (!(_702 < 3))
                    {
                        break;
                    }
                    vec2 _715 = _701;
                    vec2 _735 = floor(_715);
                    vec2 _736 = fract(_715);
                    vec2 _741 = (_736 * _736) * (vec2(3.0) - (_736 * 2.0));
                    vec2 _757 = fract(_735 * vec2(123.339996337890625, 456.209991455078125));
                    vec2 _762 = _757 + vec2(dot(_757, _757 + vec2(45.31999969482421875)));
                    vec2 _770 = fract((_735 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
                    vec2 _775 = _770 + vec2(dot(_770, _770 + vec2(45.31999969482421875)));
                    vec2 _783 = fract((_735 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
                    vec2 _788 = _783 + vec2(dot(_783, _783 + vec2(45.31999969482421875)));
                    vec2 _796 = fract((_735 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
                    vec2 _801 = _796 + vec2(dot(_796, _796 + vec2(45.31999969482421875)));
                    float _749 = _741.x;
                    float _717 = _703;
                    _701 = (_715 * 2.0299999713897705078125) + vec2(17.1000003814697265625, 31.700000762939453125);
                    _702++;
                    _703 = _717 * 0.5;
                    _704 += (_717 * mix(mix(fract(_762.x * _762.y), fract(_775.x * _775.y), _749), mix(fract(_788.x * _788.y), fract(_801.x * _801.y), _749), _741.y));
                    continue;
                }
                alpha = ((smoothstep(1.0, 0.1500000059604644775390625, length(q) + ((_704 - 0.5) * 0.4000000059604644775390625)) * sin(_104 * 3.141590118408203125)) * 0.4199999868869781494140625) * _552;
                col = (mix(vec3(0.2800000011920928955078125, 0.180000007152557373046875, 0.14000000059604644775390625), vec3(0.2199999988079071044921875, 0.23999999463558197021484375, 0.2800000011920928955078125), vec3(_104)) * draw.tint.xyz) * _112;
            }
            else
            {
                vec2 _482 = (garnet_varying2 * 6.0) + vec2(parameters.seed, draw.sceneEnv.data[0].x * 0.25);
                vec2 _630 = floor(_482);
                vec2 _631 = fract(_482);
                vec2 _636 = (_631 * _631) * (vec2(3.0) - (_631 * 2.0));
                vec2 _652 = fract(_630 * vec2(123.339996337890625, 456.209991455078125));
                vec2 _657 = _652 + vec2(dot(_652, _652 + vec2(45.31999969482421875)));
                vec2 _665 = fract((_630 + vec2(1.0, 0.0)) * vec2(123.339996337890625, 456.209991455078125));
                vec2 _670 = _665 + vec2(dot(_665, _665 + vec2(45.31999969482421875)));
                vec2 _678 = fract((_630 + vec2(0.0, 1.0)) * vec2(123.339996337890625, 456.209991455078125));
                vec2 _683 = _678 + vec2(dot(_678, _678 + vec2(45.31999969482421875)));
                vec2 _691 = fract((_630 + vec2(1.0)) * vec2(123.339996337890625, 456.209991455078125));
                vec2 _696 = _691 + vec2(dot(_691, _691 + vec2(45.31999969482421875)));
                float _644 = _636.x;
                alpha = smoothstep(1.0, 0.20000000298023223876953125, length(q)) * _552;
                col = (mix(vec3(0.60000002384185791015625, 0.07999999821186065673828125, 0.0199999995529651641845703125), vec3(2.400000095367431640625, 0.85000002384185791015625, 0.180000007152557373046875), vec3(mix(mix(fract(_657.x * _657.y), fract(_670.x * _670.y), _644), mix(fract(_683.x * _683.y), fract(_696.x * _696.y), _644), _636.y) * (0.7799999713897705078125 + (0.2199999988079071044921875 * sin((draw.sceneEnv.data[0].x * 3.2000000476837158203125) + (parameters.seed * 7.0)))))) * draw.tint.xyz) * _112;
            }
        }
    }
    if (alpha <= 0.00200000009499490261077880859375)
    {
        discard;
    }
    entryPointParam_fireParticleFragment = vec4(col * alpha, alpha);
}

