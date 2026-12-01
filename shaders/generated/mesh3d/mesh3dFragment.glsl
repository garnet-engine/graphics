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

float _4937;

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

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler7;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec3 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
layout(location = 0) out vec4 entryPointParam_mesh3dFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec3 _2777 = vec3(garnet_varying2, 1.0);
        float _2781 = dot(draw.uvU.xyz, _2777);
        float _2785 = dot(draw.uvV.xyz, _2777);
        vec2 _2774;
        if (draw.options.y > 0.0)
        {
            _2774 = vec2(_2781, 1.0 - _2785);
        }
        else
        {
            _2774 = vec2(_2781, _2785);
        }
        vec4 _sampled = texture(garnet_sampler0, _2774);
        vec4 texel = _sampled;
        float alpha_1 = (draw.tint.w * _sampled.w) * garnet_varying3.w;
        bool directionalShadow;
        if (draw.material.x == 1.0)
        {
            directionalShadow = alpha_1 < draw.material.y;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            discard;
        }
        if (draw.shadow.z == 2.0)
        {
            entryPointParam_mesh3dFragment = vec4(draw.tint.xyz, 1.0);
            break;
        }
        if (draw.shadow.z == 1.0)
        {
            vec3 _374 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _380 = _374.xy - (_374.yz * vec2(0.0039215688593685626983642578125));
            vec3 _4867 = _374;
            _4867.x = _380.x;
            _4867.y = _380.y;
            entryPointParam_mesh3dFragment = vec4(_4867, 1.0);
            break;
        }
        float alpha;
        if (draw.material.x != 2.0)
        {
            alpha = 1.0;
        }
        else
        {
            alpha = alpha_1;
        }
        if (draw.material.x == 2.0)
        {
            directionalShadow = draw.sceneDepthParams.z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            uvec2 _2803 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_2803.x), float(_2803.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _462 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _462.y = _462.y * draw.sceneDepthParams.w;
                vec4 _476 = vec4(_462, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_476.xyz / vec3(_476.w)) - garnet_varying0));
            }
        }
        vec3 normal;
        if (draw.attributes.z > 0.0)
        {
            if (texel.w > 0.0)
            {
                normal = texel.xyz / vec3(texel.w);
            }
            else
            {
                normal = vec3(0.0);
            }
            vec4 _4873 = texel;
            _4873.x = normal.x;
            _4873.y = normal.y;
            _4873.z = normal.z;
            texel = _4873;
        }
        float metallic;
        if (dot(garnet_varying1, garnet_varying1) > 0.0)
        {
            if (gl_FrontFacing)
            {
                metallic = 1.0;
            }
            else
            {
                metallic = -1.0;
            }
            normal = normalize(garnet_varying1) * metallic;
        }
        else
        {
            normal = normalize(cross(dFdx(garnet_varying0), dFdy(garnet_varying0)));
        }
        float roughness;
        if (draw.mapFlags.x != 0.0)
        {
            vec2 _2826;
            if (draw.mapFlags.x < 0.0)
            {
                _2826 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _2826 = garnet_varying2;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _2826);
            metallic = draw.physical.y * _sampled_2.z;
            roughness = draw.physical.z * _sampled_2.y;
        }
        else
        {
            metallic = draw.physical.y;
            roughness = draw.physical.z;
        }
        if (draw.mapFlags.y != 0.0)
        {
            vec2 _2838;
            if (draw.mapFlags.y < 0.0)
            {
                _2838 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _2838 = garnet_varying2;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _2838);
            vec3 _2852 = dFdx(garnet_varying0);
            vec3 _2858 = dFdy(garnet_varying0);
            vec2 _2861 = dFdx(garnet_varying2);
            vec2 _2867 = dFdy(garnet_varying2);
            vec3 _2869;
            do
            {
                float _2875 = _2861.x;
                float _2876 = _2867.y;
                float _2878 = _2861.y;
                float _2879 = _2867.x;
                float _2881 = (_2875 * _2876) - (_2878 * _2879);
                if (abs(_2881) < 9.999999717180685365747194737196e-10)
                {
                    _2869 = normal;
                    break;
                }
                float _2934;
                if (_2881 > 0.0)
                {
                    _2934 = 1.0;
                }
                else
                {
                    if (_2881 < 0.0)
                    {
                        _2934 = -1.0;
                    }
                    else
                    {
                        _2934 = 0.0;
                    }
                }
                vec3 _2890 = ((_2852 * _2876) - (_2858 * _2878)) * _2934;
                vec3 _2893 = _2890 - (normal * dot(normal, _2890));
                float _2894 = dot(_2893, _2893);
                if (_2894 < 9.9999999600419720025001879548654e-13)
                {
                    _2869 = normal;
                    break;
                }
                vec3 _2899 = _2893 * inversesqrt(_2894);
                vec3 _2900 = cross(normal, _2899);
                float _2870;
                if (dot(_2900, ((_2858 * _2875) - (_2852 * _2879)) * _2934) < 0.0)
                {
                    _2870 = -1.0;
                }
                else
                {
                    _2870 = 1.0;
                }
                vec3 _2914 = (_sampled_3.xyz * 2.0) - vec3(1.0);
                vec3 _2924 = ((_2899 * (_2914.x * draw.physical.w)) + ((_2900 * _2870) * (_2914.y * draw.physical.w))) + (normal * _2914.z);
                vec3 _2871;
                if (dot(_2924, _2924) > 9.9999999600419720025001879548654e-13)
                {
                    _2871 = normalize(_2924);
                }
                else
                {
                    _2871 = normal;
                }
                _2869 = _2871;
                break;
            } while(false);
            normal = _2869;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            vec2 _2946;
            if (draw.mapFlags.z < 0.0)
            {
                _2946 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _2946 = garnet_varying2;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _2946).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            vec2 _2958;
            if (draw.mapFlags.w < 0.0)
            {
                _2958 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _2958 = garnet_varying2;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _2958).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _2973 = normal * normal;
        vec3 _2970;
        if (normal.x >= 0.0)
        {
            _2970 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _2970 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _2980 = _2970;
        if (normal.y >= 0.0)
        {
            _2970 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _2970 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _2988 = _2970;
        if (normal.z >= 0.0)
        {
            _2970 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _2970 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 reflected_1 = (((draw.environment.data[0].xyz + (((_2980 * _2973.x) + (_2988 * _2973.y)) + (_2970 * _2973.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        if (draw.physical.x > 0.0)
        {
            directionalShadow = draw.environment.data[21].z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        vec3 reflected;
        if (directionalShadow)
        {
            vec3 _3000;
            if (dot(eye, eye) > 0.0)
            {
                _3000 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3000 = normal;
            }
            vec3 _3001;
            if (abs(_3000.y) < 0.89999997615814208984375)
            {
                _3001 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _3001 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _3022 = normalize(cross(_3001, _3000));
            float _3025 = roughness * roughness;
            float _3097 = acos(clamp(_3000.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3032 = _3022 * _3025;
            vec3 _3035 = normalize(_3000 + _3032);
            float _3111 = acos(clamp(_3035.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3043 = normalize(_3000 - _3032);
            float _3125 = acos(clamp(_3043.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3050 = cross(_3000, _3022) * _3025;
            vec3 _3053 = normalize(_3000 + _3050);
            float _3139 = acos(clamp(_3053.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3062 = normalize(_3000 - _3050);
            float _3153 = acos(clamp(_3062.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3070 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _3085 = mix(texture(garnet_sampler7, vec2(fract(atan(_3000.z, _3000.x) * 0.15915493667125701904296875), mix(_3097, 1.0 - _3097, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_3035.z, _3035.x) * 0.15915493667125701904296875), mix(_3111, 1.0 - _3111, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_3043.z, _3043.x) * 0.15915493667125701904296875), mix(_3125, 1.0 - _3125, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3053.z, _3053.x) * 0.15915493667125701904296875), mix(_3139, 1.0 - _3139, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3062.z, _3062.x) * 0.15915493667125701904296875), mix(_3153, 1.0 - _3153, draw.environment.data[21].w))).xyz) * 0.25, vec3(_3025 * 0.800000011920928955078125)) * (_3070 + ((max(vec3(1.0 - roughness), _3070) - _3070) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3085 * draw.environment.data[21].z) * ambientOcclusion);
        }
        else
        {
            reflected = reflected_1;
        }
        if (draw.shadow.w == 1.0)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw.shadow.w == 3.0;
        }
        if (directionalShadow)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw.shadow.w == 4.0;
        }
        if (directionalShadow)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw.shadow.w == 5.0;
        }
        bool _26;
        float blocked;
        int radius;
        if (draw.shadow.w == 2.0)
        {
            vec3 _1146 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _4937).xyz;
            uvec2 _3733 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _3742;
            do
            {
                vec3 _3750 = abs(_1146);
                float _3751 = _3750.x;
                float _3752 = _3750.y;
                bool _3743;
                if (_3751 >= _3752)
                {
                    _3743 = _3751 >= _3750.z;
                }
                else
                {
                    _3743 = false;
                }
                int _3744;
                float _3745;
                vec3 _3746;
                if (_3743)
                {
                    bool _3797 = _1146.x >= 0.0;
                    if (_3797)
                    {
                        _3744 = 0;
                    }
                    else
                    {
                        _3744 = 1;
                    }
                    if (_3797)
                    {
                        _3745 = _1146.z;
                    }
                    else
                    {
                        _3745 = -_1146.z;
                    }
                    _3746 = vec3(_3745, _1146.y, _3751);
                }
                else
                {
                    float _3761 = _3750.z;
                    if (_3752 >= _3761)
                    {
                        bool _3780 = _1146.y >= 0.0;
                        if (_3780)
                        {
                            _3744 = 2;
                        }
                        else
                        {
                            _3744 = 3;
                        }
                        if (_3780)
                        {
                            _3745 = -_1146.z;
                        }
                        else
                        {
                            _3745 = _1146.z;
                        }
                        _3746 = vec3(-_1146.x, _3745, _3752);
                    }
                    else
                    {
                        bool _3765 = _1146.z >= 0.0;
                        if (_3765)
                        {
                            _3744 = 4;
                        }
                        else
                        {
                            _3744 = 5;
                        }
                        if (_3765)
                        {
                            _3745 = -_1146.x;
                        }
                        else
                        {
                            _3745 = _1146.x;
                        }
                        _3746 = vec3(_3745, _1146.y, _3761);
                    }
                }
                vec4 _3871 = vec4(_4937, _4937, _4937, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _3812 = _3871.w;
                vec4 _3890 = vec4(_4937, _4937, _4937, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _3814 = _3890.w;
                if (_3746.z < _3812)
                {
                    _3743 = true;
                }
                else
                {
                    _3743 = _3746.z > _3814;
                }
                if (_3743)
                {
                    _3742 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _3825 = vec2(1.5, 1.0) / vec2(float(_3733.x), float(_3733.y));
                _3742 = vec3((clamp(((_3746.xy * vec2(0.5, -0.5)) / vec2(_3746.z)) + vec2(0.5), _3825, vec2(1.0) - _3825) + vec2(float(_3744 - 3 * (_3744 / 3)), float(_3744 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_3814 / (_3814 - _3812)) * (1.0 - (_3812 / _3746.z)));
                break;
            } while(false);
            vec2 _31;
            if (draw.options.z > 0.0)
            {
                _31 = vec2(_3742.x, 1.0 - _3742.y);
            }
            else
            {
                _31 = _3742.xy;
            }
            if ((_3742.z - draw.shadow.x) > dot(texture(garnet_sampler1, _31).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
            {
                ambientOcclusion = 1.0 - draw.shadow.y;
            }
            else
            {
                ambientOcclusion = 1.0;
            }
            blocked = ambientOcclusion;
        }
        else
        {
            if (draw.shadow.w == 4.0)
            {
                _26 = true;
            }
            else
            {
                _26 = draw.shadow.w == 5.0;
            }
            if (_26)
            {
                mat4 _3237 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3241 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3245 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _3252 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3259 = vec2(float(_3252.x), float(_3252.y));
                float _3261;
                do
                {
                    int _3275 = int(draw.cascadeShadow.data[13].x);
                    if (_3275 < 2)
                    {
                        _3261 = 1.0;
                        break;
                    }
                    int _3262 = 0;
                    int _3263;
                    mat4 _3264;
                    bool _3265;
                    float _3266;
                    bool _3267;
                    bool _3268;
                    bool _3269;
                    for (;;)
                    {
                        if (!(_3262 < 3))
                        {
                            _3263 = -1;
                            _3266 = 0.0;
                            break;
                        }
                        if (_3262 >= _3275)
                        {
                            _3263 = -1;
                            _3266 = 0.0;
                            break;
                        }
                        if (_3262 == 0)
                        {
                            _3264 = _3237;
                        }
                        else
                        {
                            if (_3262 == 1)
                            {
                                _3264 = _3241;
                            }
                            else
                            {
                                _3264 = _3245;
                            }
                        }
                        vec4 _3303 = vec4(garnet_varying0, 1.0) * _3264;
                        float _3305 = _3303.w;
                        vec3 _3307 = _3303.xyz / vec3(_3305);
                        if (_3305 > 0.0)
                        {
                            _3265 = abs(_3307.x) <= 1.0;
                        }
                        else
                        {
                            _3265 = false;
                        }
                        if (_3265)
                        {
                            _3267 = abs(_3307.y) <= 1.0;
                        }
                        else
                        {
                            _3267 = false;
                        }
                        if (_3267)
                        {
                            _3268 = _3307.z >= 0.0;
                        }
                        else
                        {
                            _3268 = false;
                        }
                        if (_3268)
                        {
                            _3269 = _3307.z <= 1.0;
                        }
                        else
                        {
                            _3269 = false;
                        }
                        if (_3269)
                        {
                            _3263 = _3262;
                            _3266 = max(abs(_3307.x), abs(_3307.y));
                            break;
                        }
                        _3262++;
                        continue;
                    }
                    if (_3263 < 0)
                    {
                        _3261 = 1.0;
                        break;
                    }
                    float _3355 = draw.cascadeShadow.data[14].z / float(_3275);
                    bool _3357 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3263 == 0)
                    {
                        _3264 = _3237;
                    }
                    else
                    {
                        if (_3263 == 1)
                        {
                            _3264 = _3241;
                        }
                        else
                        {
                            _3264 = _3245;
                        }
                    }
                    vec4 _3375 = vec4(draw.cascadeShadow.data[14].x + (float(_3263) * _3355), draw.cascadeShadow.data[14].y, _3355, draw.cascadeShadow.data[14].w);
                    float _3413;
                    do
                    {
                        vec4 _3426 = vec4(garnet_varying0, 1.0) * _3264;
                        float _3428 = _3426.w;
                        vec3 _3414 = _3426.xyz / vec3(_3428);
                        bool _3415;
                        if (_3428 <= 0.0)
                        {
                            _3415 = true;
                        }
                        else
                        {
                            _3415 = abs(_3414.x) > 1.0;
                        }
                        if (_3415)
                        {
                            _3415 = true;
                        }
                        else
                        {
                            _3415 = abs(_3414.y) > 1.0;
                        }
                        if (_3415)
                        {
                            _3415 = true;
                        }
                        else
                        {
                            _3415 = _3414.z < 0.0;
                        }
                        if (_3415)
                        {
                            _3415 = true;
                        }
                        else
                        {
                            _3415 = _3414.z > 1.0;
                        }
                        if (_3415)
                        {
                            _3413 = 1.0;
                            break;
                        }
                        vec3 _3464 = _3414;
                        vec2 _3468 = (_3464.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _4880 = _3464;
                        _4880.x = _3468.x;
                        _4880.y = _3468.y;
                        _3414 = _4880;
                        vec2 _3474 = _3375.zw * _3259;
                        int _3416;
                        if (_3357)
                        {
                            _3416 = 1;
                        }
                        else
                        {
                            _3416 = 0;
                        }
                        int _3479 = -_3416;
                        int _3417 = _3479;
                        float _3418 = 0.0;
                        float _3421;
                        for (;;)
                        {
                            if (!(_3417 <= _3416))
                            {
                                break;
                            }
                            int _3419 = _3479;
                            for (;;)
                            {
                                if (!(_3419 <= _3416))
                                {
                                    break;
                                }
                                vec2 _3512 = _3375.xy + (clamp((_3414.xy * _3474) + vec2(float(_3419), float(_3417)), vec2(0.5), _3474 - vec2(0.5)) / _3259);
                                float _3514 = _3512.y;
                                _3512.y = mix(_3514, 1.0 - _3514, draw.options.z);
                                if ((_3414.z - draw.cascadeShadow.data[13].y) > dot(texture(garnet_sampler1, _3512).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3421 = 1.0;
                                }
                                else
                                {
                                    _3421 = 0.0;
                                }
                                _3419++;
                                _3418 += _3421;
                                continue;
                            }
                            _3417++;
                            continue;
                        }
                        float _3545 = _3418;
                        if (_3416 == 1)
                        {
                            _3418 = 9.0;
                        }
                        else
                        {
                            _3418 = 1.0;
                        }
                        _3413 = 1.0 - ((draw.cascadeShadow.data[13].z * _3545) / _3418);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3265 = (_3263 + 1) < _3275;
                    }
                    else
                    {
                        _3265 = false;
                    }
                    if (_3265)
                    {
                        float _3392 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3266);
                        if (_3392 > 0.0)
                        {
                            int _3396 = _3263 + 1;
                            mat4 _3270;
                            if (_3396 == 1)
                            {
                                _3270 = _3241;
                            }
                            else
                            {
                                _3270 = _3245;
                            }
                            vec4 _3404 = vec4(draw.cascadeShadow.data[14].x + (float(_3396) * _3355), draw.cascadeShadow.data[14].y, _3355, draw.cascadeShadow.data[14].w);
                            float _3561;
                            do
                            {
                                vec4 _3574 = vec4(garnet_varying0, 1.0) * _3270;
                                float _3576 = _3574.w;
                                vec3 _3562 = _3574.xyz / vec3(_3576);
                                bool _3563;
                                if (_3576 <= 0.0)
                                {
                                    _3563 = true;
                                }
                                else
                                {
                                    _3563 = abs(_3562.x) > 1.0;
                                }
                                if (_3563)
                                {
                                    _3563 = true;
                                }
                                else
                                {
                                    _3563 = abs(_3562.y) > 1.0;
                                }
                                if (_3563)
                                {
                                    _3563 = true;
                                }
                                else
                                {
                                    _3563 = _3562.z < 0.0;
                                }
                                if (_3563)
                                {
                                    _3563 = true;
                                }
                                else
                                {
                                    _3563 = _3562.z > 1.0;
                                }
                                if (_3563)
                                {
                                    _3561 = 1.0;
                                    break;
                                }
                                vec3 _3612 = _3562;
                                vec2 _3616 = (_3612.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _4886 = _3612;
                                _4886.x = _3616.x;
                                _4886.y = _3616.y;
                                _3562 = _4886;
                                vec2 _3622 = _3404.zw * _3259;
                                int _3564;
                                if (_3357)
                                {
                                    _3564 = 1;
                                }
                                else
                                {
                                    _3564 = 0;
                                }
                                int _3627 = -_3564;
                                int _3565 = _3627;
                                float _3566 = 0.0;
                                float _3569;
                                for (;;)
                                {
                                    if (!(_3565 <= _3564))
                                    {
                                        break;
                                    }
                                    int _3567 = _3627;
                                    for (;;)
                                    {
                                        if (!(_3567 <= _3564))
                                        {
                                            break;
                                        }
                                        vec2 _3660 = _3404.xy + (clamp((_3562.xy * _3622) + vec2(float(_3567), float(_3565)), vec2(0.5), _3622 - vec2(0.5)) / _3259);
                                        float _3662 = _3660.y;
                                        _3660.y = mix(_3662, 1.0 - _3662, draw.options.z);
                                        if ((_3562.z - draw.cascadeShadow.data[13].y) > dot(texture(garnet_sampler1, _3660).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _3569 = 1.0;
                                        }
                                        else
                                        {
                                            _3569 = 0.0;
                                        }
                                        _3567++;
                                        _3566 += _3569;
                                        continue;
                                    }
                                    _3565++;
                                    continue;
                                }
                                float _3693 = _3566;
                                if (_3564 == 1)
                                {
                                    _3566 = 9.0;
                                }
                                else
                                {
                                    _3566 = 1.0;
                                }
                                _3561 = 1.0 - ((draw.cascadeShadow.data[13].z * _3693) / _3566);
                                break;
                            } while(false);
                            _3261 = mix(_3413, _3561, _3392);
                            break;
                        }
                    }
                    _3261 = _3413;
                    break;
                } while(false);
                blocked = _3261;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _1904 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _1906 = _1904.w;
                    vec3 q = _1904.xyz / vec3(_1906);
                    if (_1906 > 0.0)
                    {
                        _26 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z >= 0.0;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z <= 1.0;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        vec2 _3162 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _3157;
                        if (draw.options.z > 0.0)
                        {
                            _3157 = vec2(_3162.x, 1.0 - _3162.y);
                        }
                        else
                        {
                            _3157 = _3162;
                        }
                        uvec2 _3181 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _1969 = vec2(1.0) / vec2(float(_3181.x), float(_3181.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _1979 = -radius;
                        int y = _1979;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _1979;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(texture(garnet_sampler1, _3157 + (vec2(float(x), float(y)) * _1969)).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    ambientOcclusion = 1.0;
                                }
                                else
                                {
                                    ambientOcclusion = 0.0;
                                }
                                x++;
                                blocked += ambientOcclusion;
                                continue;
                            }
                            y++;
                            continue;
                        }
                        if (radius == 1)
                        {
                            ambientOcclusion = 9.0;
                        }
                        else
                        {
                            ambientOcclusion = 1.0;
                        }
                        blocked = 1.0 - ((draw.shadow.y * blocked) / ambientOcclusion);
                    }
                    else
                    {
                        blocked = 1.0;
                    }
                }
                else
                {
                    blocked = 1.0;
                }
            }
        }
        radius = 0;
        vec3 light = draw.environment.data[0].xyz;
        vec3 rgb;
        float gain;
        bool caster;
        bool _38;
        float occlusion;
        float occlusion_1;
        float _3894;
        float _3944;
        vec3 _3945;
        bool _3946;
        int _3947;
        float _3952;
        vec3 _4124;
        bool _4125;
        int _4126;
        float _4127;
        vec3 _4128;
        float _4345;
        int _4347;
        mat4 _4348;
        bool _4349;
        float _4350;
        bool _4351;
        bool _4352;
        bool _4353;
        mat4 _4354;
        float _4497;
        bool _4499;
        int _4500;
        float _4505;
        float _4645;
        bool _4647;
        int _4648;
        float _4653;
        vec3 _4793;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2063 = 2 * radius;
            int _2064 = 4 + _2063;
            bool _2068 = draw.environment.data[_2064].w > 0.0;
            if (_2068)
            {
                rgb = draw.environment.data[_2064].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_2064].xyz;
            }
            float _2079 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2068)
            {
                gain = max(1.0 - (_2079 / draw.environment.data[_2064].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2097 = 5 + _2063;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _3894 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2097].w, dot(-(rgb / vec3(_2079)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _3894 = 1.0;
            }
            float gain_1 = gain * _3894;
            if (directionalShadow)
            {
                _26 = draw.environment.data[_2064].w == 0.0;
            }
            else
            {
                _26 = false;
            }
            if (_26)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _2068;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _38 = length(draw.environment.data[_2064].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _4937).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _38 = false;
                }
                caster = _38;
            }
            if (caster)
            {
                occlusion = blocked;
            }
            else
            {
                occlusion = 1.0;
            }
            if (caster)
            {
                blocked = 1.0;
            }
            int slot = radius * 6;
            int _2184 = slot + 5;
            if (draw.boundShadow.data[_2184].z == 4.0)
            {
                _38 = true;
            }
            else
            {
                _38 = draw.boundShadow.data[_2184].z == 5.0;
            }
            if (_38)
            {
                mat4 _4321 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _4325 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _4329 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _4336 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4343 = vec2(float(_4336.x), float(_4336.y));
                do
                {
                    int _4359 = int(draw.cascadeShadow.data[13].x);
                    if (_4359 < 2)
                    {
                        _4345 = 1.0;
                        break;
                    }
                    int _4346 = 0;
                    for (;;)
                    {
                        if (!(_4346 < 3))
                        {
                            _4347 = -1;
                            _4350 = 0.0;
                            break;
                        }
                        if (_4346 >= _4359)
                        {
                            _4347 = -1;
                            _4350 = 0.0;
                            break;
                        }
                        if (_4346 == 0)
                        {
                            _4348 = _4321;
                        }
                        else
                        {
                            if (_4346 == 1)
                            {
                                _4348 = _4325;
                            }
                            else
                            {
                                _4348 = _4329;
                            }
                        }
                        vec4 _4387 = vec4(garnet_varying0, 1.0) * _4348;
                        float _4389 = _4387.w;
                        vec3 _4391 = _4387.xyz / vec3(_4389);
                        if (_4389 > 0.0)
                        {
                            _4349 = abs(_4391.x) <= 1.0;
                        }
                        else
                        {
                            _4349 = false;
                        }
                        if (_4349)
                        {
                            _4351 = abs(_4391.y) <= 1.0;
                        }
                        else
                        {
                            _4351 = false;
                        }
                        if (_4351)
                        {
                            _4352 = _4391.z >= 0.0;
                        }
                        else
                        {
                            _4352 = false;
                        }
                        if (_4352)
                        {
                            _4353 = _4391.z <= 1.0;
                        }
                        else
                        {
                            _4353 = false;
                        }
                        if (_4353)
                        {
                            _4347 = _4346;
                            _4350 = max(abs(_4391.x), abs(_4391.y));
                            break;
                        }
                        _4346++;
                        continue;
                    }
                    if (_4347 < 0)
                    {
                        _4345 = 1.0;
                        break;
                    }
                    float _4439 = draw.cascadeShadow.data[14].z / float(_4359);
                    bool _4441 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_4347 == 0)
                    {
                        _4348 = _4321;
                    }
                    else
                    {
                        if (_4347 == 1)
                        {
                            _4348 = _4325;
                        }
                        else
                        {
                            _4348 = _4329;
                        }
                    }
                    vec4 _4459 = vec4(draw.cascadeShadow.data[14].x + (float(_4347) * _4439), draw.cascadeShadow.data[14].y, _4439, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _4510 = vec4(garnet_varying0, 1.0) * _4348;
                        float _4512 = _4510.w;
                        vec3 _4498 = _4510.xyz / vec3(_4512);
                        if (_4512 <= 0.0)
                        {
                            _4499 = true;
                        }
                        else
                        {
                            _4499 = abs(_4498.x) > 1.0;
                        }
                        if (_4499)
                        {
                            _4499 = true;
                        }
                        else
                        {
                            _4499 = abs(_4498.y) > 1.0;
                        }
                        if (_4499)
                        {
                            _4499 = true;
                        }
                        else
                        {
                            _4499 = _4498.z < 0.0;
                        }
                        if (_4499)
                        {
                            _4499 = true;
                        }
                        else
                        {
                            _4499 = _4498.z > 1.0;
                        }
                        if (_4499)
                        {
                            _4497 = 1.0;
                            break;
                        }
                        vec3 _4548 = _4498;
                        vec2 _4552 = (_4548.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _4926 = _4548;
                        _4926.x = _4552.x;
                        _4926.y = _4552.y;
                        _4498 = _4926;
                        vec2 _4558 = _4459.zw * _4343;
                        if (_4441)
                        {
                            _4500 = 1;
                        }
                        else
                        {
                            _4500 = 0;
                        }
                        int _4563 = -_4500;
                        int _4501 = _4563;
                        float _4502 = 0.0;
                        for (;;)
                        {
                            if (!(_4501 <= _4500))
                            {
                                break;
                            }
                            int _4503 = _4563;
                            for (;;)
                            {
                                if (!(_4503 <= _4500))
                                {
                                    break;
                                }
                                vec2 _4596 = _4459.xy + (clamp((_4498.xy * _4558) + vec2(float(_4503), float(_4501)), vec2(0.5), _4558 - vec2(0.5)) / _4343);
                                float _4598 = _4596.y;
                                _4596.y = mix(_4598, 1.0 - _4598, draw.options.z);
                                if ((_4498.z - draw.cascadeShadow.data[13].y) > dot(texture(garnet_sampler1, _4596).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4505 = 1.0;
                                }
                                else
                                {
                                    _4505 = 0.0;
                                }
                                _4503++;
                                _4502 += _4505;
                                continue;
                            }
                            _4501++;
                            continue;
                        }
                        float _4629 = _4502;
                        if (_4500 == 1)
                        {
                            _4502 = 9.0;
                        }
                        else
                        {
                            _4502 = 1.0;
                        }
                        _4497 = 1.0 - ((draw.cascadeShadow.data[13].z * _4629) / _4502);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4349 = (_4347 + 1) < _4359;
                    }
                    else
                    {
                        _4349 = false;
                    }
                    if (_4349)
                    {
                        float _4476 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4350);
                        if (_4476 > 0.0)
                        {
                            int _4480 = _4347 + 1;
                            if (_4480 == 1)
                            {
                                _4354 = _4325;
                            }
                            else
                            {
                                _4354 = _4329;
                            }
                            vec4 _4488 = vec4(draw.cascadeShadow.data[14].x + (float(_4480) * _4439), draw.cascadeShadow.data[14].y, _4439, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _4658 = vec4(garnet_varying0, 1.0) * _4354;
                                float _4660 = _4658.w;
                                vec3 _4646 = _4658.xyz / vec3(_4660);
                                if (_4660 <= 0.0)
                                {
                                    _4647 = true;
                                }
                                else
                                {
                                    _4647 = abs(_4646.x) > 1.0;
                                }
                                if (_4647)
                                {
                                    _4647 = true;
                                }
                                else
                                {
                                    _4647 = abs(_4646.y) > 1.0;
                                }
                                if (_4647)
                                {
                                    _4647 = true;
                                }
                                else
                                {
                                    _4647 = _4646.z < 0.0;
                                }
                                if (_4647)
                                {
                                    _4647 = true;
                                }
                                else
                                {
                                    _4647 = _4646.z > 1.0;
                                }
                                if (_4647)
                                {
                                    _4645 = 1.0;
                                    break;
                                }
                                vec3 _4696 = _4646;
                                vec2 _4700 = (_4696.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _4932 = _4696;
                                _4932.x = _4700.x;
                                _4932.y = _4700.y;
                                _4646 = _4932;
                                vec2 _4706 = _4488.zw * _4343;
                                if (_4441)
                                {
                                    _4648 = 1;
                                }
                                else
                                {
                                    _4648 = 0;
                                }
                                int _4711 = -_4648;
                                int _4649 = _4711;
                                float _4650 = 0.0;
                                for (;;)
                                {
                                    if (!(_4649 <= _4648))
                                    {
                                        break;
                                    }
                                    int _4651 = _4711;
                                    for (;;)
                                    {
                                        if (!(_4651 <= _4648))
                                        {
                                            break;
                                        }
                                        vec2 _4744 = _4488.xy + (clamp((_4646.xy * _4706) + vec2(float(_4651), float(_4649)), vec2(0.5), _4706 - vec2(0.5)) / _4343);
                                        float _4746 = _4744.y;
                                        _4744.y = mix(_4746, 1.0 - _4746, draw.options.z);
                                        if ((_4646.z - draw.cascadeShadow.data[13].y) > dot(texture(garnet_sampler1, _4744).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4653 = 1.0;
                                        }
                                        else
                                        {
                                            _4653 = 0.0;
                                        }
                                        _4651++;
                                        _4650 += _4653;
                                        continue;
                                    }
                                    _4649++;
                                    continue;
                                }
                                float _4777 = _4650;
                                if (_4648 == 1)
                                {
                                    _4650 = 9.0;
                                }
                                else
                                {
                                    _4650 = 1.0;
                                }
                                _4645 = 1.0 - ((draw.cascadeShadow.data[13].z * _4777) / _4650);
                                break;
                            } while(false);
                            _4345 = mix(_4497, _4645, _4476);
                            break;
                        }
                    }
                    _4345 = _4497;
                    break;
                } while(false);
                occlusion_1 = occlusion * _4345;
            }
            else
            {
                if (draw.boundShadow.data[_2184].z > 0.0)
                {
                    mat4 _3928 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2218 = slot + 4;
                    uvec2 _3935 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _3942 = vec2(float(_3935.x), float(_3935.y));
                    do
                    {
                        vec2 _3957 = draw.boundShadow.data[_2218].zw * _3942;
                        if (draw.boundShadow.data[_2184].z == 2.0)
                        {
                            vec3 _4012 = garnet_varying0 - vec4(_3928[0].w, _3928[1].w, _3928[2].w, _4937).xyz;
                            do
                            {
                                vec3 _4132 = abs(_4012);
                                float _4133 = _4132.x;
                                float _4134 = _4132.y;
                                if (_4133 >= _4134)
                                {
                                    _4125 = _4133 >= _4132.z;
                                }
                                else
                                {
                                    _4125 = false;
                                }
                                if (_4125)
                                {
                                    bool _4179 = _4012.x >= 0.0;
                                    if (_4179)
                                    {
                                        _4126 = 0;
                                    }
                                    else
                                    {
                                        _4126 = 1;
                                    }
                                    if (_4179)
                                    {
                                        _4127 = _4012.z;
                                    }
                                    else
                                    {
                                        _4127 = -_4012.z;
                                    }
                                    _4128 = vec3(_4127, _4012.y, _4133);
                                }
                                else
                                {
                                    float _4143 = _4132.z;
                                    if (_4134 >= _4143)
                                    {
                                        bool _4162 = _4012.y >= 0.0;
                                        if (_4162)
                                        {
                                            _4126 = 2;
                                        }
                                        else
                                        {
                                            _4126 = 3;
                                        }
                                        if (_4162)
                                        {
                                            _4127 = -_4012.z;
                                        }
                                        else
                                        {
                                            _4127 = _4012.z;
                                        }
                                        _4128 = vec3(-_4012.x, _4127, _4134);
                                    }
                                    else
                                    {
                                        bool _4147 = _4012.z >= 0.0;
                                        if (_4147)
                                        {
                                            _4126 = 4;
                                        }
                                        else
                                        {
                                            _4126 = 5;
                                        }
                                        if (_4147)
                                        {
                                            _4127 = -_4012.x;
                                        }
                                        else
                                        {
                                            _4127 = _4012.x;
                                        }
                                        _4128 = vec3(_4127, _4012.y, _4143);
                                    }
                                }
                                vec4 _4253 = vec4(_4937, _4937, _4937, _3928[3].x);
                                float _4194 = _4253.w;
                                vec4 _4272 = vec4(_4937, _4937, _4937, _3928[3].y);
                                float _4196 = _4272.w;
                                if (_4128.z < _4194)
                                {
                                    _4125 = true;
                                }
                                else
                                {
                                    _4125 = _4128.z > _4196;
                                }
                                if (_4125)
                                {
                                    _4124 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _4207 = vec2(1.5, 1.0) / _3957;
                                _4124 = vec3((clamp(((_4128.xy * vec2(0.5, -0.5)) / vec2(_4128.z)) + vec2(0.5), _4207, vec2(1.0) - _4207) + vec2(float(_4126 - 3 * (_4126 / 3)), float(_4126 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4196 / (_4196 - _4194)) * (1.0 - (_4194 / _4128.z)));
                                break;
                            } while(false);
                            _3945 = _4124;
                            if (_4124.z < 0.0)
                            {
                                _3944 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _3962 = vec4(garnet_varying0, 1.0) * _3928;
                            float _3964 = _3962.w;
                            _3945 = _3962.xyz / vec3(_3964);
                            if (_3964 <= 0.0)
                            {
                                _3946 = true;
                            }
                            else
                            {
                                _3946 = abs(_3945.x) > 1.0;
                            }
                            if (_3946)
                            {
                                _3946 = true;
                            }
                            else
                            {
                                _3946 = abs(_3945.y) > 1.0;
                            }
                            if (_3946)
                            {
                                _3946 = true;
                            }
                            else
                            {
                                _3946 = _3945.z < 0.0;
                            }
                            if (_3946)
                            {
                                _3946 = true;
                            }
                            else
                            {
                                _3946 = _3945.z > 1.0;
                            }
                            if (_3946)
                            {
                                _3944 = 1.0;
                                break;
                            }
                            vec3 _4000 = _3945;
                            vec2 _4004 = (_4000.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _4908 = _4000;
                            _4908.x = _4004.x;
                            _4908.y = _4004.y;
                            _3945 = _4908;
                        }
                        if (draw.boundShadow.data[_2184].z == 3.0)
                        {
                            _3947 = 1;
                        }
                        else
                        {
                            _3947 = 0;
                        }
                        int _4024 = -_3947;
                        int _3948 = _4024;
                        float _3949 = 0.0;
                        for (;;)
                        {
                            if (!(_3948 <= _3947))
                            {
                                break;
                            }
                            int _3950 = _4024;
                            for (;;)
                            {
                                if (!(_3950 <= _3947))
                                {
                                    break;
                                }
                                vec2 _4057 = draw.boundShadow.data[_2218].xy + (clamp((_3945.xy * _3957) + vec2(float(_3950), float(_3948)), vec2(0.5), _3957 - vec2(0.5)) / _3942);
                                float _4059 = _4057.y;
                                _4057.y = mix(_4059, 1.0 - _4059, draw.options.z);
                                if ((_3945.z - draw.boundShadow.data[_2184].x) > dot(texture(garnet_sampler1, _4057).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3952 = 1.0;
                                }
                                else
                                {
                                    _3952 = 0.0;
                                }
                                _3950++;
                                _3949 += _3952;
                                continue;
                            }
                            _3948++;
                            continue;
                        }
                        float _4092 = _3949;
                        if (_3947 == 1)
                        {
                            _3949 = 9.0;
                        }
                        else
                        {
                            _3949 = 1.0;
                        }
                        _3944 = 1.0 - ((draw.boundShadow.data[_2184].y * _4092) / _3949);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _3944;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_2097].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = rgb / vec3(_2079);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _4798 = max(dot(normal, direction), 0.0);
                    if (_4798 <= 0.0)
                    {
                        _4793 = vec3(0.0);
                        break;
                    }
                    float _4803 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _4804 = eye + direction;
                    vec3 _4808 = _4804 * inversesqrt(max(dot(_4804, _4804), 9.9999999747524270787835121154785e-07));
                    float _4810 = max(dot(normal, _4808), 0.0);
                    float _4813 = max(roughness, 0.0900000035762786865234375);
                    float _4816 = ((_4813 * _4813) * _4813) * _4813;
                    float _4820 = ((_4810 * _4810) * (_4816 - 1.0)) + 1.0;
                    float _4825 = 1.0 - _4816;
                    vec3 _4839 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _4844 = _4839 + ((vec3(1.0) - _4839) * pow(1.0 - clamp(dot(eye, _4808), 0.0, 1.0), 5.0));
                    _4793 = (((((vec3(1.0) - _4844) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_4844 * (_4816 / ((3.1415927410125732421875 * _4820) * _4820))) * (0.5 / max((_4798 * sqrt(((_4803 * _4803) * _4825) + _4816)) + (_4803 * sqrt(((_4798 * _4798) * _4825) + _4816)), 9.9999997473787516355514526367188e-06)))) * _4798;
                    break;
                } while(false);
                reflected += (radiance * _4793);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        if (draw.material.z > 0.0)
        {
            rgb = albedo;
        }
        else
        {
            if (draw.physical.x > 0.0)
            {
                normal = reflected + mappedEmission;
            }
            else
            {
                normal = albedo * light;
            }
            rgb = normal;
        }
        float fog = (draw.environment.data[1].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        vec3 fogOffset = garnet_varying0 - draw.environment.data[2].xyz;
        vec3 _2626 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        vec3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _213_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _213_ladder_break = true;
                        break;
                    }
                    int _2641 = 2 * radius;
                    int _2642 = 4 + _2641;
                    if (draw.environment.data[_2642].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_2642].xyz;
                    }
                    float _2680 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _2641].xyz * draw.environment.data[3].y) * (1.0 - _2680)) / vec3(pow(max((1.0 + _2680) - ((2.0 * draw.environment.data[3].z) * dot(_2626, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _213_ladder_break = true;
                    break;
                } while(false);
                if (_213_ladder_break)
                {
                    break;
                }
                radius++;
                continue;
            }
        }
        else
        {
            sun = draw.environment.data[1].xyz;
        }
        float localFog = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        entryPointParam_mesh3dFragment = vec4(mix(mix(rgb, sun, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog))) * alpha, alpha);
        break;
    } while(false);
}

