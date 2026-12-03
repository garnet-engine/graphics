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

float _5408;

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
    bool _3355 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec3 _3060 = vec3(garnet_varying2, 1.0);
        float _3064 = dot(draw.uvU.xyz, _3060);
        float _3068 = dot(draw.uvV.xyz, _3060);
        vec2 _3057;
        if (draw.options.y > 0.0)
        {
            _3057 = vec2(_3064, 1.0 - _3068);
        }
        else
        {
            _3057 = vec2(_3064, _3068);
        }
        vec4 _sampled = texture(garnet_sampler0, _3057);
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
            vec3 _376 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _382 = _376.xy - (_376.yz * vec2(0.0039215688593685626983642578125));
            vec3 _5338 = _376;
            _5338.x = _382.x;
            _5338.y = _382.y;
            entryPointParam_mesh3dFragment = vec4(_5338, 1.0);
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
            uvec2 _3086 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_3086.x), float(_3086.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _464 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _464.y = _464.y * draw.sceneDepthParams.w;
                vec4 _478 = vec4(_464, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_478.xyz / vec3(_478.w)) - garnet_varying0));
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
            vec4 _5344 = texel;
            _5344.x = normal.x;
            _5344.y = normal.y;
            _5344.z = normal.z;
            texel = _5344;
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
            vec2 _3109;
            if (draw.mapFlags.x < 0.0)
            {
                _3109 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _3109 = garnet_varying2;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _3109);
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
            vec2 _3121;
            if (draw.mapFlags.y < 0.0)
            {
                _3121 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _3121 = garnet_varying2;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _3121);
            vec3 _3135 = dFdx(garnet_varying0);
            vec3 _3141 = dFdy(garnet_varying0);
            vec2 _3144 = dFdx(garnet_varying2);
            vec2 _3150 = dFdy(garnet_varying2);
            vec3 _3152;
            do
            {
                float _3158 = _3144.x;
                float _3159 = _3150.y;
                float _3161 = _3144.y;
                float _3162 = _3150.x;
                float _3164 = (_3158 * _3159) - (_3161 * _3162);
                if (abs(_3164) < 9.999999717180685365747194737196e-10)
                {
                    _3152 = normal;
                    break;
                }
                float _3217;
                if (_3164 > 0.0)
                {
                    _3217 = 1.0;
                }
                else
                {
                    if (_3164 < 0.0)
                    {
                        _3217 = -1.0;
                    }
                    else
                    {
                        _3217 = 0.0;
                    }
                }
                vec3 _3173 = ((_3135 * _3159) - (_3141 * _3161)) * _3217;
                vec3 _3176 = _3173 - (normal * dot(normal, _3173));
                float _3177 = dot(_3176, _3176);
                if (_3177 < 9.9999999600419720025001879548654e-13)
                {
                    _3152 = normal;
                    break;
                }
                vec3 _3182 = _3176 * inversesqrt(_3177);
                vec3 _3183 = cross(normal, _3182);
                float _3153;
                if (dot(_3183, ((_3141 * _3158) - (_3135 * _3162)) * _3217) < 0.0)
                {
                    _3153 = -1.0;
                }
                else
                {
                    _3153 = 1.0;
                }
                vec3 _3197 = (_sampled_3.xyz * 2.0) - vec3(1.0);
                vec3 _3207 = ((_3182 * (_3197.x * draw.physical.w)) + ((_3183 * _3153) * (_3197.y * draw.physical.w))) + (normal * _3197.z);
                vec3 _3154;
                if (dot(_3207, _3207) > 9.9999999600419720025001879548654e-13)
                {
                    _3154 = normalize(_3207);
                }
                else
                {
                    _3154 = normal;
                }
                _3152 = _3154;
                break;
            } while(false);
            normal = _3152;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            vec2 _3229;
            if (draw.mapFlags.z < 0.0)
            {
                _3229 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _3229 = garnet_varying2;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _3229).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            vec2 _3241;
            if (draw.mapFlags.w < 0.0)
            {
                _3241 = vec2(garnet_varying2.x, 1.0 - garnet_varying2.y);
            }
            else
            {
                _3241 = garnet_varying2;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _3241).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _3254;
            do
            {
                if (debugView == 1)
                {
                    _3254 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3254 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3254 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3285 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3254 = vec4(_3285, _3285, _3285, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3254 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _3346 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3350 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3354 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3355 = false;
                int _3356;
                do
                {
                    int _3367 = int(draw.cascadeShadow.data[13].x);
                    if (_3367 < 2)
                    {
                        _3355 = true;
                        _3356 = -1;
                        break;
                    }
                    int _3357 = 0;
                    mat4 _3358;
                    bool _3359;
                    bool _3360;
                    bool _3361;
                    bool _3362;
                    for (;;)
                    {
                        if (!(_3357 < 3))
                        {
                            break;
                        }
                        if (_3357 >= _3367)
                        {
                            break;
                        }
                        if (_3357 == 0)
                        {
                            _3358 = _3346;
                        }
                        else
                        {
                            if (_3357 == 1)
                            {
                                _3358 = _3350;
                            }
                            else
                            {
                                _3358 = _3354;
                            }
                        }
                        vec4 _3395 = vec4(garnet_varying0, 1.0) * _3358;
                        float _3397 = _3395.w;
                        vec3 _3399 = _3395.xyz / vec3(_3397);
                        if (_3397 > 0.0)
                        {
                            _3359 = abs(_3399.x) <= 1.0;
                        }
                        else
                        {
                            _3359 = false;
                        }
                        if (_3359)
                        {
                            _3360 = abs(_3399.y) <= 1.0;
                        }
                        else
                        {
                            _3360 = false;
                        }
                        if (_3360)
                        {
                            _3361 = _3399.z >= 0.0;
                        }
                        else
                        {
                            _3361 = false;
                        }
                        if (_3361)
                        {
                            _3362 = _3399.z <= 1.0;
                        }
                        else
                        {
                            _3362 = false;
                        }
                        if (_3362)
                        {
                            _3355 = true;
                            _3356 = _3357;
                            break;
                        }
                        _3357++;
                        continue;
                    }
                    if (_3355)
                    {
                        break;
                    }
                    _3355 = true;
                    _3356 = -1;
                    break;
                } while(false);
                vec3 _3255;
                if (_3356 == 0)
                {
                    _3255 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3356 == 1)
                    {
                        _3255 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3356 == 2)
                        {
                            _3255 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3255 = vec3(0.5);
                        }
                    }
                }
                _3254 = vec4(_3255 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3254;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _3443 = normal * normal;
        vec3 _3440;
        if (normal.x >= 0.0)
        {
            _3440 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3440 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _3450 = _3440;
        if (normal.y >= 0.0)
        {
            _3440 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3440 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _3458 = _3440;
        if (normal.z >= 0.0)
        {
            _3440 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3440 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 reflected_1 = (((draw.environment.data[0].xyz + (((_3450 * _3443.x) + (_3458 * _3443.y)) + (_3440 * _3443.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            vec3 _3470;
            if (dot(eye, eye) > 0.0)
            {
                _3470 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3470 = normal;
            }
            vec3 _3471;
            if (abs(_3470.y) < 0.89999997615814208984375)
            {
                _3471 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _3471 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _3492 = normalize(cross(_3471, _3470));
            float _3495 = roughness * roughness;
            float _3567 = acos(clamp(_3470.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3502 = _3492 * _3495;
            vec3 _3505 = normalize(_3470 + _3502);
            float _3581 = acos(clamp(_3505.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3513 = normalize(_3470 - _3502);
            float _3595 = acos(clamp(_3513.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3520 = cross(_3470, _3492) * _3495;
            vec3 _3523 = normalize(_3470 + _3520);
            float _3609 = acos(clamp(_3523.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3532 = normalize(_3470 - _3520);
            float _3623 = acos(clamp(_3532.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3540 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _3555 = mix(texture(garnet_sampler7, vec2(fract(atan(_3470.z, _3470.x) * 0.15915493667125701904296875), mix(_3567, 1.0 - _3567, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_3505.z, _3505.x) * 0.15915493667125701904296875), mix(_3581, 1.0 - _3581, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_3513.z, _3513.x) * 0.15915493667125701904296875), mix(_3595, 1.0 - _3595, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3523.z, _3523.x) * 0.15915493667125701904296875), mix(_3609, 1.0 - _3609, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3532.z, _3532.x) * 0.15915493667125701904296875), mix(_3623, 1.0 - _3623, draw.environment.data[21].w))).xyz) * 0.25, vec3(_3495 * 0.800000011920928955078125)) * (_3540 + ((max(vec3(1.0 - roughness), _3540) - _3540) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3555 * draw.environment.data[21].z) * ambientOcclusion);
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
            vec3 _1436 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5408).xyz;
            uvec2 _4203 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _4212;
            do
            {
                vec3 _4220 = abs(_1436);
                float _4221 = _4220.x;
                float _4222 = _4220.y;
                bool _4213;
                if (_4221 >= _4222)
                {
                    _4213 = _4221 >= _4220.z;
                }
                else
                {
                    _4213 = false;
                }
                int _4214;
                float _4215;
                vec3 _4216;
                if (_4213)
                {
                    bool _4267 = _1436.x >= 0.0;
                    if (_4267)
                    {
                        _4214 = 0;
                    }
                    else
                    {
                        _4214 = 1;
                    }
                    if (_4267)
                    {
                        _4215 = _1436.z;
                    }
                    else
                    {
                        _4215 = -_1436.z;
                    }
                    _4216 = vec3(_4215, _1436.y, _4221);
                }
                else
                {
                    float _4231 = _4220.z;
                    if (_4222 >= _4231)
                    {
                        bool _4250 = _1436.y >= 0.0;
                        if (_4250)
                        {
                            _4214 = 2;
                        }
                        else
                        {
                            _4214 = 3;
                        }
                        if (_4250)
                        {
                            _4215 = -_1436.z;
                        }
                        else
                        {
                            _4215 = _1436.z;
                        }
                        _4216 = vec3(-_1436.x, _4215, _4222);
                    }
                    else
                    {
                        bool _4235 = _1436.z >= 0.0;
                        if (_4235)
                        {
                            _4214 = 4;
                        }
                        else
                        {
                            _4214 = 5;
                        }
                        if (_4235)
                        {
                            _4215 = -_1436.x;
                        }
                        else
                        {
                            _4215 = _1436.x;
                        }
                        _4216 = vec3(_4215, _1436.y, _4231);
                    }
                }
                vec4 _4341 = vec4(_5408, _5408, _5408, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _4282 = _4341.w;
                vec4 _4360 = vec4(_5408, _5408, _5408, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _4284 = _4360.w;
                if (_4216.z < _4282)
                {
                    _4213 = true;
                }
                else
                {
                    _4213 = _4216.z > _4284;
                }
                if (_4213)
                {
                    _4212 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _4295 = vec2(1.5, 1.0) / vec2(float(_4203.x), float(_4203.y));
                _4212 = vec3((clamp(((_4216.xy * vec2(0.5, -0.5)) / vec2(_4216.z)) + vec2(0.5), _4295, vec2(1.0) - _4295) + vec2(float(_4214 - 3 * (_4214 / 3)), float(_4214 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4284 / (_4284 - _4282)) * (1.0 - (_4282 / _4216.z)));
                break;
            } while(false);
            vec2 _31;
            if (draw.options.z > 0.0)
            {
                _31 = vec2(_4212.x, 1.0 - _4212.y);
            }
            else
            {
                _31 = _4212.xy;
            }
            if ((_4212.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _31, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _3707 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3711 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3715 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _3722 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3729 = vec2(float(_3722.x), float(_3722.y));
                float _3731;
                do
                {
                    int _3745 = int(draw.cascadeShadow.data[13].x);
                    if (_3745 < 2)
                    {
                        _3731 = 1.0;
                        break;
                    }
                    int _3732 = 0;
                    int _3733;
                    mat4 _3734;
                    bool _3735;
                    float _3736;
                    bool _3737;
                    bool _3738;
                    bool _3739;
                    for (;;)
                    {
                        if (!(_3732 < 3))
                        {
                            _3733 = -1;
                            _3736 = 0.0;
                            break;
                        }
                        if (_3732 >= _3745)
                        {
                            _3733 = -1;
                            _3736 = 0.0;
                            break;
                        }
                        if (_3732 == 0)
                        {
                            _3734 = _3707;
                        }
                        else
                        {
                            if (_3732 == 1)
                            {
                                _3734 = _3711;
                            }
                            else
                            {
                                _3734 = _3715;
                            }
                        }
                        vec4 _3773 = vec4(garnet_varying0, 1.0) * _3734;
                        float _3775 = _3773.w;
                        vec3 _3777 = _3773.xyz / vec3(_3775);
                        if (_3775 > 0.0)
                        {
                            _3735 = abs(_3777.x) <= 1.0;
                        }
                        else
                        {
                            _3735 = false;
                        }
                        if (_3735)
                        {
                            _3737 = abs(_3777.y) <= 1.0;
                        }
                        else
                        {
                            _3737 = false;
                        }
                        if (_3737)
                        {
                            _3738 = _3777.z >= 0.0;
                        }
                        else
                        {
                            _3738 = false;
                        }
                        if (_3738)
                        {
                            _3739 = _3777.z <= 1.0;
                        }
                        else
                        {
                            _3739 = false;
                        }
                        if (_3739)
                        {
                            _3733 = _3732;
                            _3736 = max(abs(_3777.x), abs(_3777.y));
                            break;
                        }
                        _3732++;
                        continue;
                    }
                    if (_3733 < 0)
                    {
                        _3731 = 1.0;
                        break;
                    }
                    float _3825 = draw.cascadeShadow.data[14].z / float(_3745);
                    bool _3827 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3733 == 0)
                    {
                        _3734 = _3707;
                    }
                    else
                    {
                        if (_3733 == 1)
                        {
                            _3734 = _3711;
                        }
                        else
                        {
                            _3734 = _3715;
                        }
                    }
                    vec4 _3845 = vec4(draw.cascadeShadow.data[14].x + (float(_3733) * _3825), draw.cascadeShadow.data[14].y, _3825, draw.cascadeShadow.data[14].w);
                    float _3883;
                    do
                    {
                        vec4 _3896 = vec4(garnet_varying0, 1.0) * _3734;
                        float _3898 = _3896.w;
                        vec3 _3884 = _3896.xyz / vec3(_3898);
                        bool _3885;
                        if (_3898 <= 0.0)
                        {
                            _3885 = true;
                        }
                        else
                        {
                            _3885 = abs(_3884.x) > 1.0;
                        }
                        if (_3885)
                        {
                            _3885 = true;
                        }
                        else
                        {
                            _3885 = abs(_3884.y) > 1.0;
                        }
                        if (_3885)
                        {
                            _3885 = true;
                        }
                        else
                        {
                            _3885 = _3884.z < 0.0;
                        }
                        if (_3885)
                        {
                            _3885 = true;
                        }
                        else
                        {
                            _3885 = _3884.z > 1.0;
                        }
                        if (_3885)
                        {
                            _3883 = 1.0;
                            break;
                        }
                        vec3 _3934 = _3884;
                        vec2 _3938 = (_3934.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5351 = _3934;
                        _5351.x = _3938.x;
                        _5351.y = _3938.y;
                        _3884 = _5351;
                        vec2 _3944 = _3845.zw * _3729;
                        int _3886;
                        if (_3827)
                        {
                            _3886 = 1;
                        }
                        else
                        {
                            _3886 = 0;
                        }
                        int _3949 = -_3886;
                        int _3887 = _3949;
                        float _3888 = 0.0;
                        float _3891;
                        for (;;)
                        {
                            if (!(_3887 <= _3886))
                            {
                                break;
                            }
                            int _3889 = _3949;
                            for (;;)
                            {
                                if (!(_3889 <= _3886))
                                {
                                    break;
                                }
                                vec2 _3982 = _3845.xy + (clamp((_3884.xy * _3944) + vec2(float(_3889), float(_3887)), vec2(0.5), _3944 - vec2(0.5)) / _3729);
                                float _3984 = _3982.y;
                                _3982.y = mix(_3984, 1.0 - _3984, draw.options.z);
                                if ((_3884.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _3982, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3891 = 1.0;
                                }
                                else
                                {
                                    _3891 = 0.0;
                                }
                                _3889++;
                                _3888 += _3891;
                                continue;
                            }
                            _3887++;
                            continue;
                        }
                        float _4015 = _3888;
                        if (_3886 == 1)
                        {
                            _3888 = 9.0;
                        }
                        else
                        {
                            _3888 = 1.0;
                        }
                        _3883 = 1.0 - ((draw.cascadeShadow.data[13].z * _4015) / _3888);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3735 = (_3733 + 1) < _3745;
                    }
                    else
                    {
                        _3735 = false;
                    }
                    if (_3735)
                    {
                        float _3862 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3736);
                        if (_3862 > 0.0)
                        {
                            int _3866 = _3733 + 1;
                            mat4 _3740;
                            if (_3866 == 1)
                            {
                                _3740 = _3711;
                            }
                            else
                            {
                                _3740 = _3715;
                            }
                            vec4 _3874 = vec4(draw.cascadeShadow.data[14].x + (float(_3866) * _3825), draw.cascadeShadow.data[14].y, _3825, draw.cascadeShadow.data[14].w);
                            float _4031;
                            do
                            {
                                vec4 _4044 = vec4(garnet_varying0, 1.0) * _3740;
                                float _4046 = _4044.w;
                                vec3 _4032 = _4044.xyz / vec3(_4046);
                                bool _4033;
                                if (_4046 <= 0.0)
                                {
                                    _4033 = true;
                                }
                                else
                                {
                                    _4033 = abs(_4032.x) > 1.0;
                                }
                                if (_4033)
                                {
                                    _4033 = true;
                                }
                                else
                                {
                                    _4033 = abs(_4032.y) > 1.0;
                                }
                                if (_4033)
                                {
                                    _4033 = true;
                                }
                                else
                                {
                                    _4033 = _4032.z < 0.0;
                                }
                                if (_4033)
                                {
                                    _4033 = true;
                                }
                                else
                                {
                                    _4033 = _4032.z > 1.0;
                                }
                                if (_4033)
                                {
                                    _4031 = 1.0;
                                    break;
                                }
                                vec3 _4082 = _4032;
                                vec2 _4086 = (_4082.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5357 = _4082;
                                _5357.x = _4086.x;
                                _5357.y = _4086.y;
                                _4032 = _5357;
                                vec2 _4092 = _3874.zw * _3729;
                                int _4034;
                                if (_3827)
                                {
                                    _4034 = 1;
                                }
                                else
                                {
                                    _4034 = 0;
                                }
                                int _4097 = -_4034;
                                int _4035 = _4097;
                                float _4036 = 0.0;
                                float _4039;
                                for (;;)
                                {
                                    if (!(_4035 <= _4034))
                                    {
                                        break;
                                    }
                                    int _4037 = _4097;
                                    for (;;)
                                    {
                                        if (!(_4037 <= _4034))
                                        {
                                            break;
                                        }
                                        vec2 _4130 = _3874.xy + (clamp((_4032.xy * _4092) + vec2(float(_4037), float(_4035)), vec2(0.5), _4092 - vec2(0.5)) / _3729);
                                        float _4132 = _4130.y;
                                        _4130.y = mix(_4132, 1.0 - _4132, draw.options.z);
                                        if ((_4032.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4130, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4039 = 1.0;
                                        }
                                        else
                                        {
                                            _4039 = 0.0;
                                        }
                                        _4037++;
                                        _4036 += _4039;
                                        continue;
                                    }
                                    _4035++;
                                    continue;
                                }
                                float _4163 = _4036;
                                if (_4034 == 1)
                                {
                                    _4036 = 9.0;
                                }
                                else
                                {
                                    _4036 = 1.0;
                                }
                                _4031 = 1.0 - ((draw.cascadeShadow.data[13].z * _4163) / _4036);
                                break;
                            } while(false);
                            _3731 = mix(_3883, _4031, _3862);
                            break;
                        }
                    }
                    _3731 = _3883;
                    break;
                } while(false);
                blocked = _3731;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _2176 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2178 = _2176.w;
                    vec3 q = _2176.xyz / vec3(_2178);
                    if (_2178 > 0.0)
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
                        vec2 _3632 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _3627;
                        if (draw.options.z > 0.0)
                        {
                            _3627 = vec2(_3632.x, 1.0 - _3632.y);
                        }
                        else
                        {
                            _3627 = _3632;
                        }
                        uvec2 _3651 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2241 = vec2(1.0) / vec2(float(_3651.x), float(_3651.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2251 = -radius;
                        int y = _2251;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2251;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _3627 + (vec2(float(x), float(y)) * _2241), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _4364;
        float _4414;
        vec3 _4415;
        bool _4416;
        int _4417;
        float _4422;
        vec3 _4594;
        bool _4595;
        int _4596;
        float _4597;
        vec3 _4598;
        float _4815;
        int _4817;
        mat4 _4818;
        bool _4819;
        float _4820;
        bool _4821;
        bool _4822;
        bool _4823;
        mat4 _4824;
        float _4967;
        bool _4969;
        int _4970;
        float _4975;
        float _5115;
        bool _5117;
        int _5118;
        float _5123;
        vec3 _5263;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2335 = 2 * radius;
            int _2336 = 4 + _2335;
            bool _2340 = draw.environment.data[_2336].w > 0.0;
            if (_2340)
            {
                rgb = draw.environment.data[_2336].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_2336].xyz;
            }
            float _2351 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2340)
            {
                gain = max(1.0 - (_2351 / draw.environment.data[_2336].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2369 = 5 + _2335;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4364 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2369].w, dot(-(rgb / vec3(_2351)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4364 = 1.0;
            }
            float gain_1 = gain * _4364;
            if (directionalShadow)
            {
                _26 = draw.environment.data[_2336].w == 0.0;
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
                    caster = _2340;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _38 = length(draw.environment.data[_2336].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5408).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2456 = slot + 5;
            if (draw.boundShadow.data[_2456].z == 4.0)
            {
                _38 = true;
            }
            else
            {
                _38 = draw.boundShadow.data[_2456].z == 5.0;
            }
            if (_38)
            {
                mat4 _4791 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _4795 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _4799 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _4806 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4813 = vec2(float(_4806.x), float(_4806.y));
                do
                {
                    int _4829 = int(draw.cascadeShadow.data[13].x);
                    if (_4829 < 2)
                    {
                        _4815 = 1.0;
                        break;
                    }
                    int _4816 = 0;
                    for (;;)
                    {
                        if (!(_4816 < 3))
                        {
                            _4817 = -1;
                            _4820 = 0.0;
                            break;
                        }
                        if (_4816 >= _4829)
                        {
                            _4817 = -1;
                            _4820 = 0.0;
                            break;
                        }
                        if (_4816 == 0)
                        {
                            _4818 = _4791;
                        }
                        else
                        {
                            if (_4816 == 1)
                            {
                                _4818 = _4795;
                            }
                            else
                            {
                                _4818 = _4799;
                            }
                        }
                        vec4 _4857 = vec4(garnet_varying0, 1.0) * _4818;
                        float _4859 = _4857.w;
                        vec3 _4861 = _4857.xyz / vec3(_4859);
                        if (_4859 > 0.0)
                        {
                            _4819 = abs(_4861.x) <= 1.0;
                        }
                        else
                        {
                            _4819 = false;
                        }
                        if (_4819)
                        {
                            _4821 = abs(_4861.y) <= 1.0;
                        }
                        else
                        {
                            _4821 = false;
                        }
                        if (_4821)
                        {
                            _4822 = _4861.z >= 0.0;
                        }
                        else
                        {
                            _4822 = false;
                        }
                        if (_4822)
                        {
                            _4823 = _4861.z <= 1.0;
                        }
                        else
                        {
                            _4823 = false;
                        }
                        if (_4823)
                        {
                            _4817 = _4816;
                            _4820 = max(abs(_4861.x), abs(_4861.y));
                            break;
                        }
                        _4816++;
                        continue;
                    }
                    if (_4817 < 0)
                    {
                        _4815 = 1.0;
                        break;
                    }
                    float _4909 = draw.cascadeShadow.data[14].z / float(_4829);
                    bool _4911 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_4817 == 0)
                    {
                        _4818 = _4791;
                    }
                    else
                    {
                        if (_4817 == 1)
                        {
                            _4818 = _4795;
                        }
                        else
                        {
                            _4818 = _4799;
                        }
                    }
                    vec4 _4929 = vec4(draw.cascadeShadow.data[14].x + (float(_4817) * _4909), draw.cascadeShadow.data[14].y, _4909, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _4980 = vec4(garnet_varying0, 1.0) * _4818;
                        float _4982 = _4980.w;
                        vec3 _4968 = _4980.xyz / vec3(_4982);
                        if (_4982 <= 0.0)
                        {
                            _4969 = true;
                        }
                        else
                        {
                            _4969 = abs(_4968.x) > 1.0;
                        }
                        if (_4969)
                        {
                            _4969 = true;
                        }
                        else
                        {
                            _4969 = abs(_4968.y) > 1.0;
                        }
                        if (_4969)
                        {
                            _4969 = true;
                        }
                        else
                        {
                            _4969 = _4968.z < 0.0;
                        }
                        if (_4969)
                        {
                            _4969 = true;
                        }
                        else
                        {
                            _4969 = _4968.z > 1.0;
                        }
                        if (_4969)
                        {
                            _4967 = 1.0;
                            break;
                        }
                        vec3 _5018 = _4968;
                        vec2 _5022 = (_5018.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5397 = _5018;
                        _5397.x = _5022.x;
                        _5397.y = _5022.y;
                        _4968 = _5397;
                        vec2 _5028 = _4929.zw * _4813;
                        if (_4911)
                        {
                            _4970 = 1;
                        }
                        else
                        {
                            _4970 = 0;
                        }
                        int _5033 = -_4970;
                        int _4971 = _5033;
                        float _4972 = 0.0;
                        for (;;)
                        {
                            if (!(_4971 <= _4970))
                            {
                                break;
                            }
                            int _4973 = _5033;
                            for (;;)
                            {
                                if (!(_4973 <= _4970))
                                {
                                    break;
                                }
                                vec2 _5066 = _4929.xy + (clamp((_4968.xy * _5028) + vec2(float(_4973), float(_4971)), vec2(0.5), _5028 - vec2(0.5)) / _4813);
                                float _5068 = _5066.y;
                                _5066.y = mix(_5068, 1.0 - _5068, draw.options.z);
                                if ((_4968.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5066, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4975 = 1.0;
                                }
                                else
                                {
                                    _4975 = 0.0;
                                }
                                _4973++;
                                _4972 += _4975;
                                continue;
                            }
                            _4971++;
                            continue;
                        }
                        float _5099 = _4972;
                        if (_4970 == 1)
                        {
                            _4972 = 9.0;
                        }
                        else
                        {
                            _4972 = 1.0;
                        }
                        _4967 = 1.0 - ((draw.cascadeShadow.data[13].z * _5099) / _4972);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4819 = (_4817 + 1) < _4829;
                    }
                    else
                    {
                        _4819 = false;
                    }
                    if (_4819)
                    {
                        float _4946 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4820);
                        if (_4946 > 0.0)
                        {
                            int _4950 = _4817 + 1;
                            if (_4950 == 1)
                            {
                                _4824 = _4795;
                            }
                            else
                            {
                                _4824 = _4799;
                            }
                            vec4 _4958 = vec4(draw.cascadeShadow.data[14].x + (float(_4950) * _4909), draw.cascadeShadow.data[14].y, _4909, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _5128 = vec4(garnet_varying0, 1.0) * _4824;
                                float _5130 = _5128.w;
                                vec3 _5116 = _5128.xyz / vec3(_5130);
                                if (_5130 <= 0.0)
                                {
                                    _5117 = true;
                                }
                                else
                                {
                                    _5117 = abs(_5116.x) > 1.0;
                                }
                                if (_5117)
                                {
                                    _5117 = true;
                                }
                                else
                                {
                                    _5117 = abs(_5116.y) > 1.0;
                                }
                                if (_5117)
                                {
                                    _5117 = true;
                                }
                                else
                                {
                                    _5117 = _5116.z < 0.0;
                                }
                                if (_5117)
                                {
                                    _5117 = true;
                                }
                                else
                                {
                                    _5117 = _5116.z > 1.0;
                                }
                                if (_5117)
                                {
                                    _5115 = 1.0;
                                    break;
                                }
                                vec3 _5166 = _5116;
                                vec2 _5170 = (_5166.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5403 = _5166;
                                _5403.x = _5170.x;
                                _5403.y = _5170.y;
                                _5116 = _5403;
                                vec2 _5176 = _4958.zw * _4813;
                                if (_4911)
                                {
                                    _5118 = 1;
                                }
                                else
                                {
                                    _5118 = 0;
                                }
                                int _5181 = -_5118;
                                int _5119 = _5181;
                                float _5120 = 0.0;
                                for (;;)
                                {
                                    if (!(_5119 <= _5118))
                                    {
                                        break;
                                    }
                                    int _5121 = _5181;
                                    for (;;)
                                    {
                                        if (!(_5121 <= _5118))
                                        {
                                            break;
                                        }
                                        vec2 _5214 = _4958.xy + (clamp((_5116.xy * _5176) + vec2(float(_5121), float(_5119)), vec2(0.5), _5176 - vec2(0.5)) / _4813);
                                        float _5216 = _5214.y;
                                        _5214.y = mix(_5216, 1.0 - _5216, draw.options.z);
                                        if ((_5116.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5214, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5123 = 1.0;
                                        }
                                        else
                                        {
                                            _5123 = 0.0;
                                        }
                                        _5121++;
                                        _5120 += _5123;
                                        continue;
                                    }
                                    _5119++;
                                    continue;
                                }
                                float _5247 = _5120;
                                if (_5118 == 1)
                                {
                                    _5120 = 9.0;
                                }
                                else
                                {
                                    _5120 = 1.0;
                                }
                                _5115 = 1.0 - ((draw.cascadeShadow.data[13].z * _5247) / _5120);
                                break;
                            } while(false);
                            _4815 = mix(_4967, _5115, _4946);
                            break;
                        }
                    }
                    _4815 = _4967;
                    break;
                } while(false);
                occlusion_1 = occlusion * _4815;
            }
            else
            {
                if (draw.boundShadow.data[_2456].z > 0.0)
                {
                    mat4 _4398 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2490 = slot + 4;
                    uvec2 _4405 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _4412 = vec2(float(_4405.x), float(_4405.y));
                    do
                    {
                        vec2 _4427 = draw.boundShadow.data[_2490].zw * _4412;
                        if (draw.boundShadow.data[_2456].z == 2.0)
                        {
                            vec3 _4482 = garnet_varying0 - vec4(_4398[0].w, _4398[1].w, _4398[2].w, _5408).xyz;
                            do
                            {
                                vec3 _4602 = abs(_4482);
                                float _4603 = _4602.x;
                                float _4604 = _4602.y;
                                if (_4603 >= _4604)
                                {
                                    _4595 = _4603 >= _4602.z;
                                }
                                else
                                {
                                    _4595 = false;
                                }
                                if (_4595)
                                {
                                    bool _4649 = _4482.x >= 0.0;
                                    if (_4649)
                                    {
                                        _4596 = 0;
                                    }
                                    else
                                    {
                                        _4596 = 1;
                                    }
                                    if (_4649)
                                    {
                                        _4597 = _4482.z;
                                    }
                                    else
                                    {
                                        _4597 = -_4482.z;
                                    }
                                    _4598 = vec3(_4597, _4482.y, _4603);
                                }
                                else
                                {
                                    float _4613 = _4602.z;
                                    if (_4604 >= _4613)
                                    {
                                        bool _4632 = _4482.y >= 0.0;
                                        if (_4632)
                                        {
                                            _4596 = 2;
                                        }
                                        else
                                        {
                                            _4596 = 3;
                                        }
                                        if (_4632)
                                        {
                                            _4597 = -_4482.z;
                                        }
                                        else
                                        {
                                            _4597 = _4482.z;
                                        }
                                        _4598 = vec3(-_4482.x, _4597, _4604);
                                    }
                                    else
                                    {
                                        bool _4617 = _4482.z >= 0.0;
                                        if (_4617)
                                        {
                                            _4596 = 4;
                                        }
                                        else
                                        {
                                            _4596 = 5;
                                        }
                                        if (_4617)
                                        {
                                            _4597 = -_4482.x;
                                        }
                                        else
                                        {
                                            _4597 = _4482.x;
                                        }
                                        _4598 = vec3(_4597, _4482.y, _4613);
                                    }
                                }
                                vec4 _4723 = vec4(_5408, _5408, _5408, _4398[3].x);
                                float _4664 = _4723.w;
                                vec4 _4742 = vec4(_5408, _5408, _5408, _4398[3].y);
                                float _4666 = _4742.w;
                                if (_4598.z < _4664)
                                {
                                    _4595 = true;
                                }
                                else
                                {
                                    _4595 = _4598.z > _4666;
                                }
                                if (_4595)
                                {
                                    _4594 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _4677 = vec2(1.5, 1.0) / _4427;
                                _4594 = vec3((clamp(((_4598.xy * vec2(0.5, -0.5)) / vec2(_4598.z)) + vec2(0.5), _4677, vec2(1.0) - _4677) + vec2(float(_4596 - 3 * (_4596 / 3)), float(_4596 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4666 / (_4666 - _4664)) * (1.0 - (_4664 / _4598.z)));
                                break;
                            } while(false);
                            _4415 = _4594;
                            if (_4594.z < 0.0)
                            {
                                _4414 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _4432 = vec4(garnet_varying0, 1.0) * _4398;
                            float _4434 = _4432.w;
                            _4415 = _4432.xyz / vec3(_4434);
                            if (_4434 <= 0.0)
                            {
                                _4416 = true;
                            }
                            else
                            {
                                _4416 = abs(_4415.x) > 1.0;
                            }
                            if (_4416)
                            {
                                _4416 = true;
                            }
                            else
                            {
                                _4416 = abs(_4415.y) > 1.0;
                            }
                            if (_4416)
                            {
                                _4416 = true;
                            }
                            else
                            {
                                _4416 = _4415.z < 0.0;
                            }
                            if (_4416)
                            {
                                _4416 = true;
                            }
                            else
                            {
                                _4416 = _4415.z > 1.0;
                            }
                            if (_4416)
                            {
                                _4414 = 1.0;
                                break;
                            }
                            vec3 _4470 = _4415;
                            vec2 _4474 = (_4470.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _5379 = _4470;
                            _5379.x = _4474.x;
                            _5379.y = _4474.y;
                            _4415 = _5379;
                        }
                        if (draw.boundShadow.data[_2456].z == 3.0)
                        {
                            _4417 = 1;
                        }
                        else
                        {
                            _4417 = 0;
                        }
                        int _4494 = -_4417;
                        int _4418 = _4494;
                        float _4419 = 0.0;
                        for (;;)
                        {
                            if (!(_4418 <= _4417))
                            {
                                break;
                            }
                            int _4420 = _4494;
                            for (;;)
                            {
                                if (!(_4420 <= _4417))
                                {
                                    break;
                                }
                                vec2 _4527 = draw.boundShadow.data[_2490].xy + (clamp((_4415.xy * _4427) + vec2(float(_4420), float(_4418)), vec2(0.5), _4427 - vec2(0.5)) / _4412);
                                float _4529 = _4527.y;
                                _4527.y = mix(_4529, 1.0 - _4529, draw.options.z);
                                if ((_4415.z - draw.boundShadow.data[_2456].x) > dot(textureLod(garnet_sampler1, _4527, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4422 = 1.0;
                                }
                                else
                                {
                                    _4422 = 0.0;
                                }
                                _4420++;
                                _4419 += _4422;
                                continue;
                            }
                            _4418++;
                            continue;
                        }
                        float _4562 = _4419;
                        if (_4417 == 1)
                        {
                            _4419 = 9.0;
                        }
                        else
                        {
                            _4419 = 1.0;
                        }
                        _4414 = 1.0 - ((draw.boundShadow.data[_2456].y * _4562) / _4419);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4414;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_2369].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = rgb / vec3(_2351);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5268 = max(dot(normal, direction), 0.0);
                    if (_5268 <= 0.0)
                    {
                        _5263 = vec3(0.0);
                        break;
                    }
                    float _5273 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _5274 = eye + direction;
                    vec3 _5278 = _5274 * inversesqrt(max(dot(_5274, _5274), 9.9999999747524270787835121154785e-07));
                    float _5280 = max(dot(normal, _5278), 0.0);
                    float _5283 = max(roughness, 0.0900000035762786865234375);
                    float _5286 = ((_5283 * _5283) * _5283) * _5283;
                    float _5290 = ((_5280 * _5280) * (_5286 - 1.0)) + 1.0;
                    float _5295 = 1.0 - _5286;
                    vec3 _5309 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _5314 = _5309 + ((vec3(1.0) - _5309) * pow(1.0 - clamp(dot(eye, _5278), 0.0, 1.0), 5.0));
                    _5263 = (((((vec3(1.0) - _5314) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_5314 * (_5286 / ((3.1415927410125732421875 * _5290) * _5290))) * (0.5 / max((_5268 * sqrt(((_5273 * _5273) * _5295) + _5286)) + (_5273 * sqrt(((_5268 * _5268) * _5295) + _5286)), 9.9999997473787516355514526367188e-06)))) * _5268;
                    break;
                } while(false);
                reflected += (radiance * _5263);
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
        vec3 _2897 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        vec3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _215_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _215_ladder_break = true;
                        break;
                    }
                    int _2912 = 2 * radius;
                    int _2913 = 4 + _2912;
                    if (draw.environment.data[_2913].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_2913].xyz;
                    }
                    float _2951 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _2912].xyz * draw.environment.data[3].y) * (1.0 - _2951)) / vec3(pow(max((1.0 + _2951) - ((2.0 * draw.environment.data[3].z) * dot(_2897, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _215_ladder_break = true;
                    break;
                } while(false);
                if (_215_ladder_break)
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

