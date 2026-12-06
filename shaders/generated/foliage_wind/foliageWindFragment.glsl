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
    int mode;
    float swayAmplitude;
    float translucency;
} parameters;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec3 garnet_varying1;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
layout(location = 0) out vec4 entryPointParam_foliageWindFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _4324 = false;
    if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
    {
        discard;
    }
    float amp = max(parameters.swayAmplitude, 0.0199999995529651641845703125) * max(draw.sceneEnv.data[0].w, 0.3499999940395355224609375);
    vec2 localUV = garnet_varying2;
    bool _177 = parameters.mode < 1;
    float push;
    if (_177)
    {
        float _183 = clamp(1.0 - localUV.y, 0.0, 1.0);
        if (draw.sceneEnv.data[1].w > 0.00999999977648258209228515625)
        {
            vec2 delta = garnet_varying0.xz - draw.sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05))) * (1.0 - smoothstep(0.0, draw.sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875;
        }
        else
        {
            push = 0.0;
        }
        vec2 _220 = localUV;
        _220.x = clamp(_220.x + ((((sin((draw.sceneEnv.data[0].x * 2.2000000476837158203125) + (dot(garnet_varying0.xz, draw.sceneEnv.data[0].yz) * 0.449999988079071044921875)) * 0.064999997615814208984375) * amp) + push) * (_183 * _183)), 0.00200000009499490261077880859375, 0.99800002574920654296875);
        localUV = _220;
    }
    else
    {
        if (parameters.mode < 2)
        {
            float flutter = ((sin(((draw.sceneEnv.data[0].x * 2.599999904632568359375) + (garnet_varying0.x * 0.699999988079071044921875)) + (garnet_varying0.z * 0.5)) * 0.0320000015199184417724609375) * amp) * length(localUV - vec2(0.5));
            localUV = clamp(localUV + vec2(flutter, flutter * 0.60000002384185791015625), vec2(0.00200000009499490261077880859375), vec2(0.99800002574920654296875));
        }
        else
        {
            vec2 _262 = localUV;
            float _265 = clamp(1.0 - _262.y, 0.0, 1.0);
            _262.x = clamp(_262.x + (((sin(((draw.sceneEnv.data[0].x * 1.89999997615814208984375) + (garnet_varying0.x * 0.60000002384185791015625)) - (_265 * 3.2000000476837158203125)) * 0.10999999940395355224609375) * amp) * _265), 0.00200000009499490261077880859375, 0.99800002574920654296875);
            localUV = _262;
        }
    }
    vec3 _2140 = vec3(localUV, 1.0);
    float _2144 = dot(draw.uvU.xyz, _2140);
    float _2148 = dot(draw.uvV.xyz, _2140);
    vec2 _2137;
    if (draw.options.y > 0.0)
    {
        _2137 = vec2(_2144, 1.0 - _2148);
    }
    else
    {
        _2137 = vec2(_2144, _2148);
    }
    vec4 texel = texture(garnet_sampler0, _2137);
    bool shadowed;
    if (draw.attributes.z > 0.0)
    {
        shadowed = texel.w > 0.0;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        vec4 _345 = texel;
        vec3 _350 = _345.xyz / vec3(_345.w);
        vec4 _4431 = _345;
        _4431.x = _350.x;
        _4431.y = _350.y;
        _4431.z = _350.z;
        texel = _4431;
    }
    float alpha = (draw.tint.w * texel.w) * garnet_varying3.w;
    if (draw.material.x == 1.0)
    {
        shadowed = alpha < draw.material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard;
    }
    vec3 albedo_1 = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
    vec3 albedo;
    if (_177)
    {
        albedo = albedo_1 * mix(0.7200000286102294921875, 0.959999978542327880859375, clamp(1.0 - localUV.y, 0.0, 1.0));
    }
    else
    {
        albedo = albedo_1;
    }
    vec3 _20;
    if (length(garnet_varying1) > 9.9999997473787516355514526367188e-05)
    {
        _20 = normalize(garnet_varying1);
    }
    else
    {
        _20 = vec3(0.0, 1.0, 0.0);
    }
    vec3 _433 = normalize(draw.environment.data[2].xyz - garnet_varying0);
    vec3 _4408 = garnet_varying0;
    vec3 _4409 = garnet_varying1;
    vec2 _4410 = garnet_varying2;
    vec2 _4412 = garnet_varying5;
    vec2 _4413 = garnet_varying6;
    vec2 _4414 = garnet_varying7;
    vec3 _2168;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2232 = abs(draw.lightmap.x) - 1.0;
            vec2 _2234;
            do
            {
                if (_2232 > 2.5)
                {
                    _2234 = _4414;
                    break;
                }
                if (_2232 > 1.5)
                {
                    _2234 = _4413;
                    break;
                }
                if (_2232 > 0.5)
                {
                    _2234 = _4412;
                    break;
                }
                _2234 = _4410;
                break;
            } while(false);
            vec2 _2218 = (_2234 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _2257;
            if (draw.lightmap.x < 0.0)
            {
                _2257 = vec2(_2218.x, 1.0 - _2218.y);
            }
            else
            {
                _2257 = _2218;
            }
            _2168 = texture(garnet_sampler10, _2257).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            vec3 _2169;
            if (dot(_4409, _4409) > 0.0)
            {
                _2169 = normalize(_4409);
            }
            else
            {
                _2169 = vec3(0.0, 1.0, 0.0);
            }
            int _2293 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2297 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2306 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2308 = _2293 - 1;
            int _2310 = _2297 - 1;
            vec3 _2313 = clamp((_4408 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_2306), float(_2308), float(_2310));
            int _2317 = clamp(int(floor(_2313.x)), 0, _2306);
            int _2321 = clamp(int(floor(_2313.y)), 0, _2308);
            int _2325 = clamp(int(floor(_2313.z)), 0, _2310);
            int _2327 = min((_2317 + 1), _2306);
            int _2329 = min((_2321 + 1), _2308);
            int _2331 = min((_2325 + 1), _2310);
            vec3 _2336 = _2313 - vec3(float(_2317), float(_2321), float(_2325));
            int _2362 = (_2325 * _2293) + _2321;
            int _2358;
            if (draw.probeGrid.z > 0.5)
            {
                _2358 = ((_2293 * _2297) - 1) - _2362;
            }
            else
            {
                _2358 = _2362;
            }
            int _2370 = _2317 * 7;
            vec4 _2375 = texelFetch(garnet_sampler11, ivec2(_2370, _2358), 0);
            vec4 _2382 = texelFetch(garnet_sampler11, ivec2(_2370 + 1, _2358), 0);
            vec4 _2389 = texelFetch(garnet_sampler11, ivec2(_2370 + 2, _2358), 0);
            vec4 _2396 = texelFetch(garnet_sampler11, ivec2(_2370 + 3, _2358), 0);
            vec4 _2403 = texelFetch(garnet_sampler11, ivec2(_2370 + 4, _2358), 0);
            vec4 _2410 = texelFetch(garnet_sampler11, ivec2(_2370 + 5, _2358), 0);
            float _2446 = 1.09254801273345947265625 * _2169.x;
            vec3 _2476 = max(((((((((_2375.xyz * 0.2820949852466583251953125) + (vec3(_2375.w, _2382.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2382.zw, _2389.x) * (0.48860299587249755859375 * _2169.z))) + (_2389.yzw * (0.48860299587249755859375 * _2169.x))) + (_2396.xyz * (_2446 * _2169.y))) + (vec3(_2396.w, _2403.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2403.zw, _2410.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2410.yzw * (_2446 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2370 + 6, _2358), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _2481 = (_2325 * _2293) + _2321;
            int _2477;
            if (draw.probeGrid.z > 0.5)
            {
                _2477 = ((_2293 * _2297) - 1) - _2481;
            }
            else
            {
                _2477 = _2481;
            }
            int _2489 = _2327 * 7;
            vec4 _2494 = texelFetch(garnet_sampler11, ivec2(_2489, _2477), 0);
            vec4 _2501 = texelFetch(garnet_sampler11, ivec2(_2489 + 1, _2477), 0);
            vec4 _2508 = texelFetch(garnet_sampler11, ivec2(_2489 + 2, _2477), 0);
            vec4 _2515 = texelFetch(garnet_sampler11, ivec2(_2489 + 3, _2477), 0);
            vec4 _2522 = texelFetch(garnet_sampler11, ivec2(_2489 + 4, _2477), 0);
            vec4 _2529 = texelFetch(garnet_sampler11, ivec2(_2489 + 5, _2477), 0);
            float _2565 = 1.09254801273345947265625 * _2169.x;
            vec3 _2595 = max(((((((((_2494.xyz * 0.2820949852466583251953125) + (vec3(_2494.w, _2501.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2501.zw, _2508.x) * (0.48860299587249755859375 * _2169.z))) + (_2508.yzw * (0.48860299587249755859375 * _2169.x))) + (_2515.xyz * (_2565 * _2169.y))) + (vec3(_2515.w, _2522.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2522.zw, _2529.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2529.yzw * (_2565 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2489 + 6, _2477), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _2600 = (_2325 * _2293) + _2329;
            int _2596;
            if (draw.probeGrid.z > 0.5)
            {
                _2596 = ((_2293 * _2297) - 1) - _2600;
            }
            else
            {
                _2596 = _2600;
            }
            int _2608 = _2317 * 7;
            vec4 _2613 = texelFetch(garnet_sampler11, ivec2(_2608, _2596), 0);
            vec4 _2620 = texelFetch(garnet_sampler11, ivec2(_2608 + 1, _2596), 0);
            vec4 _2627 = texelFetch(garnet_sampler11, ivec2(_2608 + 2, _2596), 0);
            vec4 _2634 = texelFetch(garnet_sampler11, ivec2(_2608 + 3, _2596), 0);
            vec4 _2641 = texelFetch(garnet_sampler11, ivec2(_2608 + 4, _2596), 0);
            vec4 _2648 = texelFetch(garnet_sampler11, ivec2(_2608 + 5, _2596), 0);
            float _2684 = 1.09254801273345947265625 * _2169.x;
            vec3 _2714 = max(((((((((_2613.xyz * 0.2820949852466583251953125) + (vec3(_2613.w, _2620.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2620.zw, _2627.x) * (0.48860299587249755859375 * _2169.z))) + (_2627.yzw * (0.48860299587249755859375 * _2169.x))) + (_2634.xyz * (_2684 * _2169.y))) + (vec3(_2634.w, _2641.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2641.zw, _2648.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2648.yzw * (_2684 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2608 + 6, _2596), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _2719 = (_2325 * _2293) + _2329;
            int _2715;
            if (draw.probeGrid.z > 0.5)
            {
                _2715 = ((_2293 * _2297) - 1) - _2719;
            }
            else
            {
                _2715 = _2719;
            }
            int _2727 = _2327 * 7;
            vec4 _2732 = texelFetch(garnet_sampler11, ivec2(_2727, _2715), 0);
            vec4 _2739 = texelFetch(garnet_sampler11, ivec2(_2727 + 1, _2715), 0);
            vec4 _2746 = texelFetch(garnet_sampler11, ivec2(_2727 + 2, _2715), 0);
            vec4 _2753 = texelFetch(garnet_sampler11, ivec2(_2727 + 3, _2715), 0);
            vec4 _2760 = texelFetch(garnet_sampler11, ivec2(_2727 + 4, _2715), 0);
            vec4 _2767 = texelFetch(garnet_sampler11, ivec2(_2727 + 5, _2715), 0);
            float _2803 = 1.09254801273345947265625 * _2169.x;
            vec3 _2833 = max(((((((((_2732.xyz * 0.2820949852466583251953125) + (vec3(_2732.w, _2739.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2739.zw, _2746.x) * (0.48860299587249755859375 * _2169.z))) + (_2746.yzw * (0.48860299587249755859375 * _2169.x))) + (_2753.xyz * (_2803 * _2169.y))) + (vec3(_2753.w, _2760.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2760.zw, _2767.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2767.yzw * (_2803 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2727 + 6, _2715), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _2838 = (_2331 * _2293) + _2321;
            int _2834;
            if (draw.probeGrid.z > 0.5)
            {
                _2834 = ((_2293 * _2297) - 1) - _2838;
            }
            else
            {
                _2834 = _2838;
            }
            int _2846 = _2317 * 7;
            vec4 _2851 = texelFetch(garnet_sampler11, ivec2(_2846, _2834), 0);
            vec4 _2858 = texelFetch(garnet_sampler11, ivec2(_2846 + 1, _2834), 0);
            vec4 _2865 = texelFetch(garnet_sampler11, ivec2(_2846 + 2, _2834), 0);
            vec4 _2872 = texelFetch(garnet_sampler11, ivec2(_2846 + 3, _2834), 0);
            vec4 _2879 = texelFetch(garnet_sampler11, ivec2(_2846 + 4, _2834), 0);
            vec4 _2886 = texelFetch(garnet_sampler11, ivec2(_2846 + 5, _2834), 0);
            float _2922 = 1.09254801273345947265625 * _2169.x;
            vec3 _2952 = max(((((((((_2851.xyz * 0.2820949852466583251953125) + (vec3(_2851.w, _2858.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2858.zw, _2865.x) * (0.48860299587249755859375 * _2169.z))) + (_2865.yzw * (0.48860299587249755859375 * _2169.x))) + (_2872.xyz * (_2922 * _2169.y))) + (vec3(_2872.w, _2879.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2879.zw, _2886.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_2886.yzw * (_2922 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2846 + 6, _2834), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _2957 = (_2331 * _2293) + _2321;
            int _2953;
            if (draw.probeGrid.z > 0.5)
            {
                _2953 = ((_2293 * _2297) - 1) - _2957;
            }
            else
            {
                _2953 = _2957;
            }
            int _2965 = _2327 * 7;
            vec4 _2970 = texelFetch(garnet_sampler11, ivec2(_2965, _2953), 0);
            vec4 _2977 = texelFetch(garnet_sampler11, ivec2(_2965 + 1, _2953), 0);
            vec4 _2984 = texelFetch(garnet_sampler11, ivec2(_2965 + 2, _2953), 0);
            vec4 _2991 = texelFetch(garnet_sampler11, ivec2(_2965 + 3, _2953), 0);
            vec4 _2998 = texelFetch(garnet_sampler11, ivec2(_2965 + 4, _2953), 0);
            vec4 _3005 = texelFetch(garnet_sampler11, ivec2(_2965 + 5, _2953), 0);
            float _3041 = 1.09254801273345947265625 * _2169.x;
            vec3 _3071 = max(((((((((_2970.xyz * 0.2820949852466583251953125) + (vec3(_2970.w, _2977.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_2977.zw, _2984.x) * (0.48860299587249755859375 * _2169.z))) + (_2984.yzw * (0.48860299587249755859375 * _2169.x))) + (_2991.xyz * (_3041 * _2169.y))) + (vec3(_2991.w, _2998.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_2998.zw, _3005.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3005.yzw * (_3041 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_2965 + 6, _2953), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _3076 = (_2331 * _2293) + _2329;
            int _3072;
            if (draw.probeGrid.z > 0.5)
            {
                _3072 = ((_2293 * _2297) - 1) - _3076;
            }
            else
            {
                _3072 = _3076;
            }
            int _3084 = _2317 * 7;
            vec4 _3089 = texelFetch(garnet_sampler11, ivec2(_3084, _3072), 0);
            vec4 _3096 = texelFetch(garnet_sampler11, ivec2(_3084 + 1, _3072), 0);
            vec4 _3103 = texelFetch(garnet_sampler11, ivec2(_3084 + 2, _3072), 0);
            vec4 _3110 = texelFetch(garnet_sampler11, ivec2(_3084 + 3, _3072), 0);
            vec4 _3117 = texelFetch(garnet_sampler11, ivec2(_3084 + 4, _3072), 0);
            vec4 _3124 = texelFetch(garnet_sampler11, ivec2(_3084 + 5, _3072), 0);
            float _3160 = 1.09254801273345947265625 * _2169.x;
            vec3 _3190 = max(((((((((_3089.xyz * 0.2820949852466583251953125) + (vec3(_3089.w, _3096.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_3096.zw, _3103.x) * (0.48860299587249755859375 * _2169.z))) + (_3103.yzw * (0.48860299587249755859375 * _2169.x))) + (_3110.xyz * (_3160 * _2169.y))) + (vec3(_3110.w, _3117.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_3117.zw, _3124.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3124.yzw * (_3160 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_3084 + 6, _3072), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            int _3195 = (_2331 * _2293) + _2329;
            int _3191;
            if (draw.probeGrid.z > 0.5)
            {
                _3191 = ((_2293 * _2297) - 1) - _3195;
            }
            else
            {
                _3191 = _3195;
            }
            int _3203 = _2327 * 7;
            vec4 _3208 = texelFetch(garnet_sampler11, ivec2(_3203, _3191), 0);
            vec4 _3215 = texelFetch(garnet_sampler11, ivec2(_3203 + 1, _3191), 0);
            vec4 _3222 = texelFetch(garnet_sampler11, ivec2(_3203 + 2, _3191), 0);
            vec4 _3229 = texelFetch(garnet_sampler11, ivec2(_3203 + 3, _3191), 0);
            vec4 _3236 = texelFetch(garnet_sampler11, ivec2(_3203 + 4, _3191), 0);
            vec4 _3243 = texelFetch(garnet_sampler11, ivec2(_3203 + 5, _3191), 0);
            float _3279 = 1.09254801273345947265625 * _2169.x;
            vec3 _3309 = max(((((((((_3208.xyz * 0.2820949852466583251953125) + (vec3(_3208.w, _3215.xy) * (0.48860299587249755859375 * _2169.y))) + (vec3(_3215.zw, _3222.x) * (0.48860299587249755859375 * _2169.z))) + (_3222.yzw * (0.48860299587249755859375 * _2169.x))) + (_3229.xyz * (_3279 * _2169.y))) + (vec3(_3229.w, _3236.xy) * ((1.09254801273345947265625 * _2169.y) * _2169.z))) + (vec3(_3236.zw, _3243.x) * (0.3153919875621795654296875 * (((3.0 * _2169.z) * _2169.z) - 1.0)))) + (_3243.yzw * (_3279 * _2169.z))) + (texelFetch(garnet_sampler11, ivec2(_3203 + 6, _3191), 0).xyz * (0.546274006366729736328125 * ((_2169.x * _2169.x) - (_2169.y * _2169.y)))), vec3(0.0));
            vec3 _2346 = vec3(_2336.x);
            vec3 _2352 = vec3(_2336.y);
            _2168 = mix(mix(mix(_2476, _2595, _2346), mix(_2714, _2833, _2346), _2352), mix(mix(_2952, _3071, _2346), mix(_3190, _3309, _2346), _2352), vec3(_2336.z));
            break;
        }
        _2168 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3317 = int(draw.environment.data[0].w);
    shadowed = false;
    int i = 0;
    vec3 lit = albedo * _2168;
    bool _30;
    vec3 _3318;
    float _3319;
    float _3386;
    bool _3387;
    int _3388;
    int _3389;
    float _3390;
    float _3391;
    mat4 _3392;
    bool _3393;
    bool _3394;
    bool _3395;
    float _3396;
    mat4 _3397;
    float _3793;
    bool _3794;
    float _3996;
    bool _3997;
    vec2 _4198;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3317)
        {
            break;
        }
        int _3322 = 2 * i;
        int _3323 = 4 + _3322;
        bool _3328 = draw.environment.data[_3323].w > 0.0;
        if (_3328)
        {
            _3318 = draw.environment.data[_3323].xyz - garnet_varying0;
        }
        else
        {
            _3318 = draw.environment.data[_3323].xyz;
        }
        float _3337 = max(length(_3318), 9.9999999747524270787835121154785e-07);
        vec3 L = _3318 / vec3(_3337);
        if (_3328)
        {
            _3319 = max(1.0 - (_3337 / draw.environment.data[_3323].w), 0.0);
        }
        else
        {
            _3319 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3319 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3322].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        vec3 rad = (draw.environment.data[5 + _3322].xyz * _3319) * _3319;
        if (!shadowed)
        {
            _30 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _30 = false;
        }
        if (_30)
        {
            do
            {
                float _3402 = clamp(dot(_20, L), 0.0, 1.0);
                float _3404 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw.shadow.w == 5.0;
                }
                if (_3387)
                {
                    int _3422 = int(draw.cascadeShadow.data[13].x);
                    if (_3422 < 2)
                    {
                        _3386 = 1.0;
                        break;
                    }
                    mat4 _3783 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _3787 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _3791 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _3453 = 1.0 - _3402;
                    vec3 _3457 = garnet_varying0 + (_20 * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _3453)));
                    _3388 = 0;
                    for (;;)
                    {
                        if (!(_3388 < 3))
                        {
                            _3389 = -1;
                            _3390 = 0.0;
                            break;
                        }
                        if (_3388 >= _3422)
                        {
                            _3389 = -1;
                            _3390 = 0.0;
                            break;
                        }
                        if (_3388 == 0)
                        {
                            _3392 = _3783;
                        }
                        else
                        {
                            if (_3388 == 1)
                            {
                                _3392 = _3787;
                            }
                            else
                            {
                                _3392 = _3791;
                            }
                        }
                        vec4 _3482 = vec4(_3457, 1.0) * _3392;
                        float _3484 = _3482.w;
                        vec3 _3486 = _3482.xyz / vec3(_3484);
                        if (_3484 > 0.0)
                        {
                            _3387 = abs(_3486.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3387 = false;
                        }
                        if (_3387)
                        {
                            _3393 = abs(_3486.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3393 = false;
                        }
                        if (_3393)
                        {
                            _3394 = _3486.z >= 0.0;
                        }
                        else
                        {
                            _3394 = false;
                        }
                        if (_3394)
                        {
                            _3395 = _3486.z <= 1.0;
                        }
                        else
                        {
                            _3395 = false;
                        }
                        if (_3395)
                        {
                            _3389 = _3388;
                            _3390 = max(abs(_3486.x), abs(_3486.y));
                            break;
                        }
                        _3388++;
                        continue;
                    }
                    if (_3389 < 0)
                    {
                        _3386 = 1.0;
                        break;
                    }
                    float _3536 = draw.cascadeShadow.data[14].z / float(_3422);
                    float _3541 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _3453));
                    bool _3545 = _3389 == 0;
                    if (_3545)
                    {
                        _3391 = 1.0;
                    }
                    else
                    {
                        if (_3389 == 1)
                        {
                            _3391 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3391 = 3.0;
                        }
                    }
                    float _3555 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _3453);
                    if (_3545)
                    {
                        _3392 = _3783;
                    }
                    else
                    {
                        if (_3389 == 1)
                        {
                            _3392 = _3787;
                        }
                        else
                        {
                            _3392 = _3791;
                        }
                    }
                    vec4 _3575 = vec4(draw.cascadeShadow.data[14].x + (float(_3389) * _3536), draw.cascadeShadow.data[14].y, _3536, draw.cascadeShadow.data[14].w);
                    float _3577 = _3541 * _3391;
                    do
                    {
                        vec4 _3805 = vec4(garnet_varying0 + (_20 * (_3555 * _3391)), 1.0) * _3392;
                        float _3807 = _3805.w;
                        vec3 _3809 = _3805.xyz / vec3(_3807);
                        if (_3807 <= 0.0)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = any(greaterThan(abs(_3809.xy), vec2(0.99500000476837158203125)));
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z < 0.0;
                        }
                        if (_3794)
                        {
                            _3794 = true;
                        }
                        else
                        {
                            _3794 = _3809.z > 1.0;
                        }
                        if (_3794)
                        {
                            _3793 = 1.0;
                            break;
                        }
                        uvec2 _3955 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3962 = vec2(float(_3955.x), float(_3955.y));
                        vec2 _3835 = _3575.zw * _3962;
                        vec2 _3840 = ((_3809.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _3835;
                        int _3795 = 0;
                        float _3797 = 0.0;
                        int _3796 = 0;
                        for (;;)
                        {
                            if (!(_3795 < 8))
                            {
                                break;
                            }
                            float _3965 = float(_3795);
                            float _3971 = (_3965 * 2.3999631404876708984375) + _3404;
                            vec2 _3861 = _3575.xy + (clamp(_3840 + ((vec2(cos(_3971), sin(_3971)) * sqrt((_3965 + 0.5) * 0.125)) * 5.5), vec2(0.5), _3835 - vec2(0.5)) / _3962);
                            float _3863 = _3861.y;
                            _3861.y = mix(_3863, 1.0 - _3863, draw.options.z);
                            float _3978 = dot(textureLod(garnet_sampler1, _3861, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_3978 < (_3809.z - _3577))
                            {
                                _3797 += _3978;
                                _3796++;
                            }
                            _3795++;
                            continue;
                        }
                        if (_3796 == 0)
                        {
                            _3793 = 1.0;
                            break;
                        }
                        float _3895 = _3809.z;
                        float _3900 = clamp(1.14999997615814208984375 + (max(_3895 - (_3797 / float(_3796)), 0.0) * (130.0 / _3391)), 1.14999997615814208984375, 7.5);
                        _3795 = 0;
                        float _3799 = 0.0;
                        for (;;)
                        {
                            if (!(_3795 < 16))
                            {
                                break;
                            }
                            float _3981 = float(_3795);
                            float _3987 = (_3981 * 2.3999631404876708984375) + _3404;
                            vec2 _3918 = _3575.xy + (clamp(_3840 + ((vec2(cos(_3987), sin(_3987)) * sqrt((_3981 + 0.5) * 0.0625)) * _3900), vec2(0.5), _3835 - vec2(0.5)) / _3962);
                            float _3920 = _3918.y;
                            _3918.y = mix(_3920, 1.0 - _3920, draw.options.z);
                            if ((_3895 - _3577) > dot(textureLod(garnet_sampler1, _3918, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _3797 = 1.0;
                            }
                            else
                            {
                                _3797 = 0.0;
                            }
                            _3795++;
                            _3799 += _3797;
                            continue;
                        }
                        _3793 = 1.0 - (draw.cascadeShadow.data[13].z * (_3799 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3387 = (_3389 + 1) < _3422;
                    }
                    else
                    {
                        _3387 = false;
                    }
                    if (_3387)
                    {
                        float _3596 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3390);
                        if (_3596 > 0.0)
                        {
                            int _3600 = _3389 + 1;
                            bool _3601 = _3600 == 1;
                            if (_3601)
                            {
                                _3396 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3396 = 3.0;
                            }
                            if (_3601)
                            {
                                _3397 = _3787;
                            }
                            else
                            {
                                _3397 = _3791;
                            }
                            vec4 _3615 = vec4(draw.cascadeShadow.data[14].x + (float(_3600) * _3536), draw.cascadeShadow.data[14].y, _3536, draw.cascadeShadow.data[14].w);
                            float _3617 = _3541 * _3396;
                            do
                            {
                                vec4 _4008 = vec4(garnet_varying0 + (_20 * (_3555 * _3396)), 1.0) * _3397;
                                float _4010 = _4008.w;
                                vec3 _4012 = _4008.xyz / vec3(_4010);
                                if (_4010 <= 0.0)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = any(greaterThan(abs(_4012.xy), vec2(0.99500000476837158203125)));
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z < 0.0;
                                }
                                if (_3997)
                                {
                                    _3997 = true;
                                }
                                else
                                {
                                    _3997 = _4012.z > 1.0;
                                }
                                if (_3997)
                                {
                                    _3996 = 1.0;
                                    break;
                                }
                                uvec2 _4158 = uvec2(textureSize(garnet_sampler1, 0));
                                vec2 _4165 = vec2(float(_4158.x), float(_4158.y));
                                vec2 _4038 = _3615.zw * _4165;
                                vec2 _4043 = ((_4012.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _4038;
                                int _3998 = 0;
                                float _4000 = 0.0;
                                int _3999 = 0;
                                for (;;)
                                {
                                    if (!(_3998 < 8))
                                    {
                                        break;
                                    }
                                    float _4168 = float(_3998);
                                    float _4174 = (_4168 * 2.3999631404876708984375) + _3404;
                                    vec2 _4064 = _3615.xy + (clamp(_4043 + ((vec2(cos(_4174), sin(_4174)) * sqrt((_4168 + 0.5) * 0.125)) * 5.5), vec2(0.5), _4038 - vec2(0.5)) / _4165);
                                    float _4066 = _4064.y;
                                    _4064.y = mix(_4066, 1.0 - _4066, draw.options.z);
                                    float _4181 = dot(textureLod(garnet_sampler1, _4064, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4181 < (_4012.z - _3617))
                                    {
                                        _4000 += _4181;
                                        _3999++;
                                    }
                                    _3998++;
                                    continue;
                                }
                                if (_3999 == 0)
                                {
                                    _3996 = 1.0;
                                    break;
                                }
                                float _4098 = _4012.z;
                                float _4103 = clamp(1.14999997615814208984375 + (max(_4098 - (_4000 / float(_3999)), 0.0) * (130.0 / _3396)), 1.14999997615814208984375, 7.5);
                                _3998 = 0;
                                float _4002 = 0.0;
                                for (;;)
                                {
                                    if (!(_3998 < 16))
                                    {
                                        break;
                                    }
                                    float _4184 = float(_3998);
                                    float _4190 = (_4184 * 2.3999631404876708984375) + _3404;
                                    vec2 _4121 = _3615.xy + (clamp(_4043 + ((vec2(cos(_4190), sin(_4190)) * sqrt((_4184 + 0.5) * 0.0625)) * _4103), vec2(0.5), _4038 - vec2(0.5)) / _4165);
                                    float _4123 = _4121.y;
                                    _4121.y = mix(_4123, 1.0 - _4123, draw.options.z);
                                    if ((_4098 - _3617) > dot(textureLod(garnet_sampler1, _4121, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4000 = 1.0;
                                    }
                                    else
                                    {
                                        _4000 = 0.0;
                                    }
                                    _3998++;
                                    _4002 += _4000;
                                    continue;
                                }
                                _3996 = 1.0 - (draw.cascadeShadow.data[13].z * (_4002 * 0.0625));
                                break;
                            } while(false);
                            _3386 = mix(_3793, _3996, _3596);
                            break;
                        }
                    }
                    _3386 = _3793;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = draw.shadow.w == 3.0;
                }
                if (!_3387)
                {
                    _3386 = 1.0;
                    break;
                }
                float _3639 = 1.0 - _3402;
                float _3648 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _3639));
                vec4 _3652 = vec4(garnet_varying0 + (_20 * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _3639))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                float _3654 = _3652.w;
                vec3 _3656 = _3652.xyz / vec3(_3654);
                if (_3654 <= 0.0)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = any(greaterThan(abs(_3656.xy), vec2(0.99500000476837158203125)));
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z < 0.0;
                }
                if (_3387)
                {
                    _3387 = true;
                }
                else
                {
                    _3387 = _3656.z > 1.0;
                }
                if (_3387)
                {
                    _3386 = 1.0;
                    break;
                }
                vec2 _4203 = (_3656.xy * vec2(0.5, -0.5)) + vec2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4198 = vec2(_4203.x, 1.0 - _4203.y);
                }
                else
                {
                    _4198 = _4203;
                }
                uvec2 _4222 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3684 = vec2(1.0) / vec2(float(_4222.x), float(_4222.y));
                _3388 = 0;
                _3390 = 0.0;
                _3389 = 0;
                for (;;)
                {
                    if (!(_3388 < 8))
                    {
                        break;
                    }
                    float _4232 = float(_3388);
                    float _4238 = (_4232 * 2.3999631404876708984375) + _3404;
                    float _4245 = dot(textureLod(garnet_sampler1, clamp(_4198 + (((vec2(cos(_4238), sin(_4238)) * sqrt((_4232 + 0.5) * 0.125)) * 6.5) * _3684), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4245 < (_3656.z - _3648))
                    {
                        _3390 += _4245;
                        _3389++;
                    }
                    _3388++;
                    continue;
                }
                if (_3389 == 0)
                {
                    _3386 = 1.0;
                    break;
                }
                float _3723 = _3656.z;
                float _3732 = clamp(1.25 + (max(_3723 - (_3390 / float(_3389)), 0.0) * 140.0), 1.25, 8.5);
                _3388 = 0;
                _3391 = 0.0;
                for (;;)
                {
                    if (!(_3388 < 16))
                    {
                        break;
                    }
                    float _4248 = float(_3388);
                    float _4254 = (_4248 * 2.3999631404876708984375) + _3404;
                    if ((_3723 - _3648) > dot(textureLod(garnet_sampler1, clamp(_4198 + (((vec2(cos(_4254), sin(_4254)) * sqrt((_4248 + 0.5) * 0.0625)) * _3732) * _3684), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3390 = 1.0;
                    }
                    else
                    {
                        _3390 = 0.0;
                    }
                    _3388++;
                    _3391 += _3390;
                    continue;
                }
                _3386 = 1.0 - (draw.shadow.y * (_3391 * 0.0625));
                break;
            } while(false);
            push = _3386;
            shadowed = true;
        }
        else
        {
            push = 1.0;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_20, L) + 0.3499999940395355224609375) * 0.740740716457366943359375, 0.0) + (pow(clamp(dot(_433, -L), 0.0, 1.0), 2.5) * parameters.translucency))) * push);
        continue;
    }
    vec3 _4274 = garnet_varying0 - draw.environment.data[2].xyz;
    float _4278 = length(_4274);
    float _4286 = (draw.environment.data[1].w * _4278) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    vec3 _4289 = _4274 / vec3(max(_4278, 9.9999999747524270787835121154785e-07));
    _4324 = false;
    vec3 _4325;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4324 = true;
            _4325 = draw.environment.data[1].xyz;
            break;
        }
        int _4326 = 0;
        vec3 _4327;
        for (;;)
        {
            bool _4344_ladder_break = false;
            do
            {
                if (!(_4326 < int(draw.environment.data[0].w)))
                {
                    _4344_ladder_break = true;
                    break;
                }
                int _4355 = 2 * _4326;
                int _4356 = 4 + _4355;
                if (draw.environment.data[_4356].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4327 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4327 = draw.environment.data[_4356].xyz;
                }
                float _4379 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4324 = true;
                _4325 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4355].xyz * draw.environment.data[3].y) * ((1.0 - _4379) / pow(max((1.0 + _4379) - ((2.0 * draw.environment.data[3].z) * dot(_4289, normalize(_4327))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4344_ladder_break = true;
                break;
            } while(false);
            if (_4344_ladder_break)
            {
                break;
            }
            _4326++;
            continue;
        }
        if (_4324)
        {
            break;
        }
        _4324 = true;
        _4325 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4315 = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    entryPointParam_foliageWindFragment = vec4(mix(mix(lit, _4325, vec3(1.0 - exp((-_4286) * _4286))), draw.environment.data[20].xyz, vec3(1.0 - exp((-_4315) * _4315))) * alpha, alpha);
}

