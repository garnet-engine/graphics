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

float _7667;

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
} draw;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
uniform sampler2D garnet_sampler7;
uniform sampler2D garnet_sampler1;
uniform sampler2D garnet_sampler12;

in vec3 garnet_varying0;
in vec3 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
in vec4 garnet_varying8;
in vec4 garnet_varying9;
in vec4 garnet_varying10;
layout(location = 0) out vec4 entryPointParam_mesh3dFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _4362 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _7538 = garnet_varying2;
        vec2 _7539 = garnet_varying5;
        vec2 _7540 = garnet_varying6;
        vec2 _7541 = garnet_varying7;
        vec2 _3882;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3882 = _7541;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3882 = _7540;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3882 = _7539;
                break;
            }
            _3882 = _7538;
            break;
        } while(false);
        vec3 _3908 = vec3(_3882, 1.0);
        float _3912 = dot(draw.uvU.xyz, _3908);
        float _3916 = dot(draw.uvV.xyz, _3908);
        vec2 _3905;
        if (draw.options.y > 0.0)
        {
            _3905 = vec2(_3912, 1.0 - _3916);
        }
        else
        {
            _3905 = vec2(_3912, _3916);
        }
        vec4 _sampled = texture(garnet_sampler0, _3905);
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
            vec3 _494 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _500 = _494.xy - (_494.yz * vec2(0.0039215688593685626983642578125));
            vec3 _7597 = _494;
            _7597.x = _500.x;
            _7597.y = _500.y;
            entryPointParam_mesh3dFragment = vec4(_7597, 1.0);
            break;
        }
        if (draw.shadow.z == 3.0)
        {
            vec2 currNdc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
            vec2 prevNdc = garnet_varying10.xy / vec2(max(abs(garnet_varying10.w), 9.9999999747524270787835121154785e-07));
            entryPointParam_mesh3dFragment = vec4(vec2((currNdc.x * 0.5) + 0.5, 0.5 - (currNdc.y * 0.5)) - vec2((prevNdc.x * 0.5) + 0.5, 0.5 - (prevNdc.y * 0.5)), 0.0, 1.0);
            break;
        }
        if (draw.material.x != 2.0)
        {
            directionalShadow = draw.material.x != 4.0;
        }
        else
        {
            directionalShadow = false;
        }
        float alpha;
        if (directionalShadow)
        {
            alpha = 1.0;
        }
        else
        {
            alpha = alpha_1;
        }
        if (draw.material.x == 2.0)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw.material.x == 4.0;
        }
        if (directionalShadow)
        {
            directionalShadow = draw.sceneDepthParams.z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            uvec2 _3934 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_3934.x), float(_3934.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _644 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _644.y = _644.y * draw.sceneDepthParams.w;
                vec4 _658 = vec4(_644, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_658.xyz / vec3(_658.w)) - garnet_varying0));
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
            vec4 _7603 = texel;
            _7603.x = normal.x;
            _7603.y = normal.y;
            _7603.z = normal.z;
            texel = _7603;
        }
        float roughness;
        if (dot(garnet_varying1, garnet_varying1) > 0.0)
        {
            if (gl_FrontFacing)
            {
                roughness = 1.0;
            }
            else
            {
                roughness = -1.0;
            }
            normal = normalize(garnet_varying1) * roughness;
        }
        else
        {
            normal = normalize(cross(dFdx(garnet_varying0), dFdy(garnet_varying0)));
        }
        float metallic;
        if (draw.mapFlags.x != 0.0)
        {
            float _3960 = abs(draw.mapFlags.x) - 1.0;
            vec2 _7546 = garnet_varying2;
            vec2 _7547 = garnet_varying5;
            vec2 _7548 = garnet_varying6;
            vec2 _7549 = garnet_varying7;
            vec2 _3962;
            do
            {
                if (_3960 > 2.5)
                {
                    _3962 = _7549;
                    break;
                }
                if (_3960 > 1.5)
                {
                    _3962 = _7548;
                    break;
                }
                if (_3960 > 0.5)
                {
                    _3962 = _7547;
                    break;
                }
                _3962 = _7546;
                break;
            } while(false);
            vec2 _3985;
            if (draw.mapFlags.x < 0.0)
            {
                _3985 = vec2(_3962.x, 1.0 - _3962.y);
            }
            else
            {
                _3985 = _3962;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _3985);
            roughness = draw.physical.z * _sampled_2.y;
            metallic = draw.physical.y * _sampled_2.z;
        }
        else
        {
            roughness = draw.physical.z;
            metallic = draw.physical.y;
        }
        if (draw.mapFlags.y != 0.0)
        {
            float _4000 = abs(draw.mapFlags.y) - 1.0;
            vec2 _7554 = garnet_varying2;
            vec2 _7555 = garnet_varying5;
            vec2 _7556 = garnet_varying6;
            vec2 _7557 = garnet_varying7;
            vec2 _4002;
            do
            {
                if (_4000 > 2.5)
                {
                    _4002 = _7557;
                    break;
                }
                if (_4000 > 1.5)
                {
                    _4002 = _7556;
                    break;
                }
                if (_4000 > 0.5)
                {
                    _4002 = _7555;
                    break;
                }
                _4002 = _7554;
                break;
            } while(false);
            vec2 _4025;
            if (draw.mapFlags.y < 0.0)
            {
                _4025 = vec2(_4002.x, 1.0 - _4002.y);
            }
            else
            {
                _4025 = _4002;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _4025);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _4134;
                do
                {
                    vec3 _4143 = garnet_varying8.xyz - (normal * dot(normal, garnet_varying8.xyz));
                    float _4144 = dot(_4143, _4143);
                    if (_4144 < 9.9999999600419720025001879548654e-13)
                    {
                        _4134 = normal;
                        break;
                    }
                    vec3 _4149 = _4143 * inversesqrt(_4144);
                    float _4135;
                    if (garnet_varying8.w < 0.0)
                    {
                        _4135 = -1.0;
                    }
                    else
                    {
                        _4135 = 1.0;
                    }
                    vec3 _4160 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4170 = ((_4149 * (_4160.x * draw.physical.w)) + ((cross(normal, _4149) * _4135) * (_4160.y * draw.physical.w))) + (normal * _4160.z);
                    vec3 _4136;
                    if (dot(_4170, _4170) > 9.9999999600419720025001879548654e-13)
                    {
                        _4136 = normalize(_4170);
                    }
                    else
                    {
                        _4136 = normal;
                    }
                    _4134 = _4136;
                    break;
                } while(false);
                normal = _4134;
            }
            else
            {
                vec3 _4039 = dFdx(garnet_varying0);
                vec3 _4045 = dFdy(garnet_varying0);
                vec2 _4048 = dFdx(_4002);
                vec2 _4054 = dFdy(_4002);
                vec3 _4056;
                do
                {
                    float _4062 = _4048.x;
                    float _4063 = _4054.y;
                    float _4065 = _4048.y;
                    float _4066 = _4054.x;
                    float _4068 = (_4062 * _4063) - (_4065 * _4066);
                    if (abs(_4068) < 9.999999717180685365747194737196e-10)
                    {
                        _4056 = normal;
                        break;
                    }
                    float _4121;
                    if (_4068 > 0.0)
                    {
                        _4121 = 1.0;
                    }
                    else
                    {
                        if (_4068 < 0.0)
                        {
                            _4121 = -1.0;
                        }
                        else
                        {
                            _4121 = 0.0;
                        }
                    }
                    vec3 _4077 = ((_4039 * _4063) - (_4045 * _4065)) * _4121;
                    vec3 _4080 = _4077 - (normal * dot(normal, _4077));
                    float _4081 = dot(_4080, _4080);
                    if (_4081 < 9.9999999600419720025001879548654e-13)
                    {
                        _4056 = normal;
                        break;
                    }
                    vec3 _4086 = _4080 * inversesqrt(_4081);
                    vec3 _4087 = cross(normal, _4086);
                    float _4057;
                    if (dot(_4087, ((_4045 * _4062) - (_4039 * _4066)) * _4121) < 0.0)
                    {
                        _4057 = -1.0;
                    }
                    else
                    {
                        _4057 = 1.0;
                    }
                    vec3 _4101 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4111 = ((_4086 * (_4101.x * draw.physical.w)) + ((_4087 * _4057) * (_4101.y * draw.physical.w))) + (normal * _4101.z);
                    vec3 _4058;
                    if (dot(_4111, _4111) > 9.9999999600419720025001879548654e-13)
                    {
                        _4058 = normalize(_4111);
                    }
                    else
                    {
                        _4058 = normal;
                    }
                    _4056 = _4058;
                    break;
                } while(false);
                normal = _4056;
            }
        }
        if (draw.shadow.z == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4((normal * 0.5) + vec3(0.5), roughness);
            break;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _4183 = abs(draw.mapFlags.z) - 1.0;
            vec2 _7562 = garnet_varying2;
            vec2 _7563 = garnet_varying5;
            vec2 _7564 = garnet_varying6;
            vec2 _7565 = garnet_varying7;
            vec2 _4185;
            do
            {
                if (_4183 > 2.5)
                {
                    _4185 = _7565;
                    break;
                }
                if (_4183 > 1.5)
                {
                    _4185 = _7564;
                    break;
                }
                if (_4183 > 0.5)
                {
                    _4185 = _7563;
                    break;
                }
                _4185 = _7562;
                break;
            } while(false);
            vec2 _4208;
            if (draw.mapFlags.z < 0.0)
            {
                _4208 = vec2(_4185.x, 1.0 - _4185.y);
            }
            else
            {
                _4208 = _4185;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _4208).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4223 = abs(draw.mapFlags.w) - 1.0;
            vec2 _7570 = garnet_varying2;
            vec2 _7571 = garnet_varying5;
            vec2 _7572 = garnet_varying6;
            vec2 _7573 = garnet_varying7;
            vec2 _4225;
            do
            {
                if (_4223 > 2.5)
                {
                    _4225 = _7573;
                    break;
                }
                if (_4223 > 1.5)
                {
                    _4225 = _7572;
                    break;
                }
                if (_4223 > 0.5)
                {
                    _4225 = _7571;
                    break;
                }
                _4225 = _7570;
                break;
            } while(false);
            vec2 _4248;
            if (draw.mapFlags.w < 0.0)
            {
                _4248 = vec2(_4225.x, 1.0 - _4225.y);
            }
            else
            {
                _4248 = _4225;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _4248).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _4261;
            do
            {
                if (debugView == 1)
                {
                    _4261 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _4261 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _4261 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _4292 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _4261 = vec4(_4292, _4292, _4292, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _4261 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _4353 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _4357 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _4361 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _4362 = false;
                int _4363;
                do
                {
                    int _4374 = int(draw.cascadeShadow.data[13].x);
                    if (_4374 < 2)
                    {
                        _4362 = true;
                        _4363 = -1;
                        break;
                    }
                    int _4364 = 0;
                    mat4 _4365;
                    bool _4366;
                    bool _4367;
                    bool _4368;
                    bool _4369;
                    for (;;)
                    {
                        if (!(_4364 < 3))
                        {
                            break;
                        }
                        if (_4364 >= _4374)
                        {
                            break;
                        }
                        if (_4364 == 0)
                        {
                            _4365 = _4353;
                        }
                        else
                        {
                            if (_4364 == 1)
                            {
                                _4365 = _4357;
                            }
                            else
                            {
                                _4365 = _4361;
                            }
                        }
                        vec4 _4402 = vec4(garnet_varying0, 1.0) * _4365;
                        float _4404 = _4402.w;
                        vec3 _4406 = _4402.xyz / vec3(_4404);
                        if (_4404 > 0.0)
                        {
                            _4366 = abs(_4406.x) <= 1.0;
                        }
                        else
                        {
                            _4366 = false;
                        }
                        if (_4366)
                        {
                            _4367 = abs(_4406.y) <= 1.0;
                        }
                        else
                        {
                            _4367 = false;
                        }
                        if (_4367)
                        {
                            _4368 = _4406.z >= 0.0;
                        }
                        else
                        {
                            _4368 = false;
                        }
                        if (_4368)
                        {
                            _4369 = _4406.z <= 1.0;
                        }
                        else
                        {
                            _4369 = false;
                        }
                        if (_4369)
                        {
                            _4362 = true;
                            _4363 = _4364;
                            break;
                        }
                        _4364++;
                        continue;
                    }
                    if (_4362)
                    {
                        break;
                    }
                    _4362 = true;
                    _4363 = -1;
                    break;
                } while(false);
                vec3 _4262;
                if (_4363 == 0)
                {
                    _4262 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_4363 == 1)
                    {
                        _4262 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_4363 == 2)
                        {
                            _4262 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _4262 = vec3(0.5);
                        }
                    }
                }
                _4261 = vec4(_4262 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _4261;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _4450 = normal * normal;
        vec3 _4447;
        if (normal.x >= 0.0)
        {
            _4447 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4447 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4457 = _4447;
        if (normal.y >= 0.0)
        {
            _4447 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4447 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4465 = _4447;
        if (normal.z >= 0.0)
        {
            _4447 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4447 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _7578 = garnet_varying2;
            vec2 _7579 = garnet_varying5;
            vec2 _7580 = garnet_varying6;
            vec2 _7581 = garnet_varying7;
            float _5551 = abs(draw.lightmap.x) - 1.0;
            vec2 _5553;
            do
            {
                if (_5551 > 2.5)
                {
                    _5553 = _7581;
                    break;
                }
                if (_5551 > 1.5)
                {
                    _5553 = _7580;
                    break;
                }
                if (_5551 > 0.5)
                {
                    _5553 = _7579;
                    break;
                }
                _5553 = _7578;
                break;
            } while(false);
            vec2 _5537 = (_5553 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _5576;
            if (draw.lightmap.x < 0.0)
            {
                _5576 = vec2(_5537.x, 1.0 - _5537.y);
            }
            else
            {
                _5576 = _5537;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _5576).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _4507 = max(int(draw.probeGrid.x + 0.5), 1);
                int _4511 = max(int(draw.probeGrid.y + 0.5), 1);
                int _4520 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _4522 = _4507 - 1;
                int _4524 = _4511 - 1;
                vec3 _4527 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_4520), float(_4522), float(_4524));
                int _4531 = clamp(int(floor(_4527.x)), 0, _4520);
                int _4535 = clamp(int(floor(_4527.y)), 0, _4522);
                int _4539 = clamp(int(floor(_4527.z)), 0, _4524);
                int _4541 = min((_4531 + 1), _4520);
                int _4543 = min((_4535 + 1), _4522);
                int _4545 = min((_4539 + 1), _4524);
                vec3 _4550 = _4527 - vec3(float(_4531), float(_4535), float(_4539));
                int _4576 = (_4539 * _4507) + _4535;
                int _4572;
                if (draw.probeGrid.z > 0.5)
                {
                    _4572 = ((_4507 * _4511) - 1) - _4576;
                }
                else
                {
                    _4572 = _4576;
                }
                int _4584 = _4531 * 7;
                vec4 _4589 = texelFetch(garnet_sampler11, ivec2(_4584, _4572), 0);
                vec4 _4596 = texelFetch(garnet_sampler11, ivec2(_4584 + 1, _4572), 0);
                vec4 _4603 = texelFetch(garnet_sampler11, ivec2(_4584 + 2, _4572), 0);
                vec4 _4610 = texelFetch(garnet_sampler11, ivec2(_4584 + 3, _4572), 0);
                vec4 _4617 = texelFetch(garnet_sampler11, ivec2(_4584 + 4, _4572), 0);
                vec4 _4624 = texelFetch(garnet_sampler11, ivec2(_4584 + 5, _4572), 0);
                float _4660 = 1.09254801273345947265625 * normal.x;
                vec3 _4690 = max(((((((((_4589.xyz * 0.2820949852466583251953125) + (vec3(_4589.w, _4596.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_4596.zw, _4603.x) * (0.48860299587249755859375 * normal.z))) + (_4603.yzw * (0.48860299587249755859375 * normal.x))) + (_4610.xyz * (_4660 * normal.y))) + (vec3(_4610.w, _4617.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_4617.zw, _4624.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_4624.yzw * (_4660 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_4584 + 6, _4572), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _4695 = (_4539 * _4507) + _4535;
                int _4691;
                if (draw.probeGrid.z > 0.5)
                {
                    _4691 = ((_4507 * _4511) - 1) - _4695;
                }
                else
                {
                    _4691 = _4695;
                }
                int _4703 = _4541 * 7;
                vec4 _4708 = texelFetch(garnet_sampler11, ivec2(_4703, _4691), 0);
                vec4 _4715 = texelFetch(garnet_sampler11, ivec2(_4703 + 1, _4691), 0);
                vec4 _4722 = texelFetch(garnet_sampler11, ivec2(_4703 + 2, _4691), 0);
                vec4 _4729 = texelFetch(garnet_sampler11, ivec2(_4703 + 3, _4691), 0);
                vec4 _4736 = texelFetch(garnet_sampler11, ivec2(_4703 + 4, _4691), 0);
                vec4 _4743 = texelFetch(garnet_sampler11, ivec2(_4703 + 5, _4691), 0);
                float _4779 = 1.09254801273345947265625 * normal.x;
                vec3 _4809 = max(((((((((_4708.xyz * 0.2820949852466583251953125) + (vec3(_4708.w, _4715.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_4715.zw, _4722.x) * (0.48860299587249755859375 * normal.z))) + (_4722.yzw * (0.48860299587249755859375 * normal.x))) + (_4729.xyz * (_4779 * normal.y))) + (vec3(_4729.w, _4736.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_4736.zw, _4743.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_4743.yzw * (_4779 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_4703 + 6, _4691), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _4814 = (_4539 * _4507) + _4543;
                int _4810;
                if (draw.probeGrid.z > 0.5)
                {
                    _4810 = ((_4507 * _4511) - 1) - _4814;
                }
                else
                {
                    _4810 = _4814;
                }
                int _4822 = _4531 * 7;
                vec4 _4827 = texelFetch(garnet_sampler11, ivec2(_4822, _4810), 0);
                vec4 _4834 = texelFetch(garnet_sampler11, ivec2(_4822 + 1, _4810), 0);
                vec4 _4841 = texelFetch(garnet_sampler11, ivec2(_4822 + 2, _4810), 0);
                vec4 _4848 = texelFetch(garnet_sampler11, ivec2(_4822 + 3, _4810), 0);
                vec4 _4855 = texelFetch(garnet_sampler11, ivec2(_4822 + 4, _4810), 0);
                vec4 _4862 = texelFetch(garnet_sampler11, ivec2(_4822 + 5, _4810), 0);
                float _4898 = 1.09254801273345947265625 * normal.x;
                vec3 _4928 = max(((((((((_4827.xyz * 0.2820949852466583251953125) + (vec3(_4827.w, _4834.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_4834.zw, _4841.x) * (0.48860299587249755859375 * normal.z))) + (_4841.yzw * (0.48860299587249755859375 * normal.x))) + (_4848.xyz * (_4898 * normal.y))) + (vec3(_4848.w, _4855.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_4855.zw, _4862.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_4862.yzw * (_4898 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_4822 + 6, _4810), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _4933 = (_4539 * _4507) + _4543;
                int _4929;
                if (draw.probeGrid.z > 0.5)
                {
                    _4929 = ((_4507 * _4511) - 1) - _4933;
                }
                else
                {
                    _4929 = _4933;
                }
                int _4941 = _4541 * 7;
                vec4 _4946 = texelFetch(garnet_sampler11, ivec2(_4941, _4929), 0);
                vec4 _4953 = texelFetch(garnet_sampler11, ivec2(_4941 + 1, _4929), 0);
                vec4 _4960 = texelFetch(garnet_sampler11, ivec2(_4941 + 2, _4929), 0);
                vec4 _4967 = texelFetch(garnet_sampler11, ivec2(_4941 + 3, _4929), 0);
                vec4 _4974 = texelFetch(garnet_sampler11, ivec2(_4941 + 4, _4929), 0);
                vec4 _4981 = texelFetch(garnet_sampler11, ivec2(_4941 + 5, _4929), 0);
                float _5017 = 1.09254801273345947265625 * normal.x;
                vec3 _5047 = max(((((((((_4946.xyz * 0.2820949852466583251953125) + (vec3(_4946.w, _4953.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_4953.zw, _4960.x) * (0.48860299587249755859375 * normal.z))) + (_4960.yzw * (0.48860299587249755859375 * normal.x))) + (_4967.xyz * (_5017 * normal.y))) + (vec3(_4967.w, _4974.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_4974.zw, _4981.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_4981.yzw * (_5017 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_4941 + 6, _4929), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5052 = (_4545 * _4507) + _4535;
                int _5048;
                if (draw.probeGrid.z > 0.5)
                {
                    _5048 = ((_4507 * _4511) - 1) - _5052;
                }
                else
                {
                    _5048 = _5052;
                }
                int _5060 = _4531 * 7;
                vec4 _5065 = texelFetch(garnet_sampler11, ivec2(_5060, _5048), 0);
                vec4 _5072 = texelFetch(garnet_sampler11, ivec2(_5060 + 1, _5048), 0);
                vec4 _5079 = texelFetch(garnet_sampler11, ivec2(_5060 + 2, _5048), 0);
                vec4 _5086 = texelFetch(garnet_sampler11, ivec2(_5060 + 3, _5048), 0);
                vec4 _5093 = texelFetch(garnet_sampler11, ivec2(_5060 + 4, _5048), 0);
                vec4 _5100 = texelFetch(garnet_sampler11, ivec2(_5060 + 5, _5048), 0);
                float _5136 = 1.09254801273345947265625 * normal.x;
                vec3 _5166 = max(((((((((_5065.xyz * 0.2820949852466583251953125) + (vec3(_5065.w, _5072.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5072.zw, _5079.x) * (0.48860299587249755859375 * normal.z))) + (_5079.yzw * (0.48860299587249755859375 * normal.x))) + (_5086.xyz * (_5136 * normal.y))) + (vec3(_5086.w, _5093.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5093.zw, _5100.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5100.yzw * (_5136 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5060 + 6, _5048), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5171 = (_4545 * _4507) + _4535;
                int _5167;
                if (draw.probeGrid.z > 0.5)
                {
                    _5167 = ((_4507 * _4511) - 1) - _5171;
                }
                else
                {
                    _5167 = _5171;
                }
                int _5179 = _4541 * 7;
                vec4 _5184 = texelFetch(garnet_sampler11, ivec2(_5179, _5167), 0);
                vec4 _5191 = texelFetch(garnet_sampler11, ivec2(_5179 + 1, _5167), 0);
                vec4 _5198 = texelFetch(garnet_sampler11, ivec2(_5179 + 2, _5167), 0);
                vec4 _5205 = texelFetch(garnet_sampler11, ivec2(_5179 + 3, _5167), 0);
                vec4 _5212 = texelFetch(garnet_sampler11, ivec2(_5179 + 4, _5167), 0);
                vec4 _5219 = texelFetch(garnet_sampler11, ivec2(_5179 + 5, _5167), 0);
                float _5255 = 1.09254801273345947265625 * normal.x;
                vec3 _5285 = max(((((((((_5184.xyz * 0.2820949852466583251953125) + (vec3(_5184.w, _5191.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5191.zw, _5198.x) * (0.48860299587249755859375 * normal.z))) + (_5198.yzw * (0.48860299587249755859375 * normal.x))) + (_5205.xyz * (_5255 * normal.y))) + (vec3(_5205.w, _5212.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5212.zw, _5219.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5219.yzw * (_5255 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5179 + 6, _5167), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5290 = (_4545 * _4507) + _4543;
                int _5286;
                if (draw.probeGrid.z > 0.5)
                {
                    _5286 = ((_4507 * _4511) - 1) - _5290;
                }
                else
                {
                    _5286 = _5290;
                }
                int _5298 = _4531 * 7;
                vec4 _5303 = texelFetch(garnet_sampler11, ivec2(_5298, _5286), 0);
                vec4 _5310 = texelFetch(garnet_sampler11, ivec2(_5298 + 1, _5286), 0);
                vec4 _5317 = texelFetch(garnet_sampler11, ivec2(_5298 + 2, _5286), 0);
                vec4 _5324 = texelFetch(garnet_sampler11, ivec2(_5298 + 3, _5286), 0);
                vec4 _5331 = texelFetch(garnet_sampler11, ivec2(_5298 + 4, _5286), 0);
                vec4 _5338 = texelFetch(garnet_sampler11, ivec2(_5298 + 5, _5286), 0);
                float _5374 = 1.09254801273345947265625 * normal.x;
                vec3 _5404 = max(((((((((_5303.xyz * 0.2820949852466583251953125) + (vec3(_5303.w, _5310.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5310.zw, _5317.x) * (0.48860299587249755859375 * normal.z))) + (_5317.yzw * (0.48860299587249755859375 * normal.x))) + (_5324.xyz * (_5374 * normal.y))) + (vec3(_5324.w, _5331.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5331.zw, _5338.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5338.yzw * (_5374 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5298 + 6, _5286), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5409 = (_4545 * _4507) + _4543;
                int _5405;
                if (draw.probeGrid.z > 0.5)
                {
                    _5405 = ((_4507 * _4511) - 1) - _5409;
                }
                else
                {
                    _5405 = _5409;
                }
                int _5417 = _4541 * 7;
                vec4 _5422 = texelFetch(garnet_sampler11, ivec2(_5417, _5405), 0);
                vec4 _5429 = texelFetch(garnet_sampler11, ivec2(_5417 + 1, _5405), 0);
                vec4 _5436 = texelFetch(garnet_sampler11, ivec2(_5417 + 2, _5405), 0);
                vec4 _5443 = texelFetch(garnet_sampler11, ivec2(_5417 + 3, _5405), 0);
                vec4 _5450 = texelFetch(garnet_sampler11, ivec2(_5417 + 4, _5405), 0);
                vec4 _5457 = texelFetch(garnet_sampler11, ivec2(_5417 + 5, _5405), 0);
                float _5493 = 1.09254801273345947265625 * normal.x;
                vec3 _5523 = max(((((((((_5422.xyz * 0.2820949852466583251953125) + (vec3(_5422.w, _5429.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5429.zw, _5436.x) * (0.48860299587249755859375 * normal.z))) + (_5436.yzw * (0.48860299587249755859375 * normal.x))) + (_5443.xyz * (_5493 * normal.y))) + (vec3(_5443.w, _5450.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5450.zw, _5457.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5457.yzw * (_5493 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5417 + 6, _5405), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _4560 = vec3(_4550.x);
                vec3 _4566 = vec3(_4550.y);
                probe = mix(mix(mix(_4690, _4809, _4560), mix(_4928, _5047, _4560), _4566), mix(mix(_5166, _5285, _4560), mix(_5404, _5523, _4560), _4566), vec3(_4550.z));
            }
            else
            {
                probe = ((_4457 * _4450.x) + (_4465 * _4450.y)) + (_4447 * _4450.z);
            }
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            vec3 _5588;
            if (dot(eye, eye) > 0.0)
            {
                _5588 = normalize(reflect(-eye, normal));
            }
            else
            {
                _5588 = normal;
            }
            vec3 _5589;
            if (abs(_5588.y) < 0.89999997615814208984375)
            {
                _5589 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _5589 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _5610 = normalize(cross(_5589, _5588));
            float _5613 = roughness * roughness;
            float _5685 = acos(clamp(_5588.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _5620 = _5610 * _5613;
            vec3 _5623 = normalize(_5588 + _5620);
            float _5699 = acos(clamp(_5623.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _5631 = normalize(_5588 - _5620);
            float _5713 = acos(clamp(_5631.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _5638 = cross(_5588, _5610) * _5613;
            vec3 _5641 = normalize(_5588 + _5638);
            float _5727 = acos(clamp(_5641.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _5650 = normalize(_5588 - _5638);
            float _5741 = acos(clamp(_5650.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _5658 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _5673 = mix(texture(garnet_sampler7, vec2(fract(atan(_5588.z, _5588.x) * 0.15915493667125701904296875), mix(_5685, 1.0 - _5685, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_5623.z, _5623.x) * 0.15915493667125701904296875), mix(_5699, 1.0 - _5699, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_5631.z, _5631.x) * 0.15915493667125701904296875), mix(_5713, 1.0 - _5713, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_5641.z, _5641.x) * 0.15915493667125701904296875), mix(_5727, 1.0 - _5727, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_5650.z, _5650.x) * 0.15915493667125701904296875), mix(_5741, 1.0 - _5741, draw.environment.data[21].w))).xyz) * 0.25, vec3(_5613 * 0.800000011920928955078125)) * (_5658 + ((max(vec3(1.0 - roughness), _5658) - _5658) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_2 + ((_5673 * draw.environment.data[21].z) * ambientOcclusion);
        }
        else
        {
            reflected = reflected_2;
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
        bool _36;
        float blocked;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            vec3 _2092 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _7667).xyz;
            uvec2 _6321 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _6330;
            do
            {
                vec3 _6338 = abs(_2092);
                float _6339 = _6338.x;
                float _6340 = _6338.y;
                bool _6331;
                if (_6339 >= _6340)
                {
                    _6331 = _6339 >= _6338.z;
                }
                else
                {
                    _6331 = false;
                }
                int _6332;
                float _6333;
                vec3 _6334;
                if (_6331)
                {
                    bool _6385 = _2092.x >= 0.0;
                    if (_6385)
                    {
                        _6332 = 0;
                    }
                    else
                    {
                        _6332 = 1;
                    }
                    if (_6385)
                    {
                        _6333 = _2092.z;
                    }
                    else
                    {
                        _6333 = -_2092.z;
                    }
                    _6334 = vec3(_6333, _2092.y, _6339);
                }
                else
                {
                    float _6349 = _6338.z;
                    if (_6340 >= _6349)
                    {
                        bool _6368 = _2092.y >= 0.0;
                        if (_6368)
                        {
                            _6332 = 2;
                        }
                        else
                        {
                            _6332 = 3;
                        }
                        if (_6368)
                        {
                            _6333 = -_2092.z;
                        }
                        else
                        {
                            _6333 = _2092.z;
                        }
                        _6334 = vec3(-_2092.x, _6333, _6340);
                    }
                    else
                    {
                        bool _6353 = _2092.z >= 0.0;
                        if (_6353)
                        {
                            _6332 = 4;
                        }
                        else
                        {
                            _6332 = 5;
                        }
                        if (_6353)
                        {
                            _6333 = -_2092.x;
                        }
                        else
                        {
                            _6333 = _2092.x;
                        }
                        _6334 = vec3(_6333, _2092.y, _6349);
                    }
                }
                vec4 _6459 = vec4(_7667, _7667, _7667, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _6400 = _6459.w;
                vec4 _6478 = vec4(_7667, _7667, _7667, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _6402 = _6478.w;
                if (_6334.z < _6400)
                {
                    _6331 = true;
                }
                else
                {
                    _6331 = _6334.z > _6402;
                }
                if (_6331)
                {
                    _6330 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _6413 = vec2(1.5, 1.0) / vec2(float(_6321.x), float(_6321.y));
                _6330 = vec3((clamp(((_6334.xy * vec2(0.5, -0.5)) / vec2(_6334.z)) + vec2(0.5), _6413, vec2(1.0) - _6413) + vec2(float(_6332 - 3 * (_6332 / 3)), float(_6332 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_6402 / (_6402 - _6400)) * (1.0 - (_6400 / _6334.z)));
                break;
            } while(false);
            vec2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = vec2(_6330.x, 1.0 - _6330.y);
            }
            else
            {
                _43 = _6330.xy;
            }
            if ((_6330.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _43, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                _36 = true;
            }
            else
            {
                _36 = draw.shadow.w == 5.0;
            }
            if (_36)
            {
                mat4 _5825 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5829 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5833 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _5840 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _5847 = vec2(float(_5840.x), float(_5840.y));
                float _5849;
                do
                {
                    int _5863 = int(draw.cascadeShadow.data[13].x);
                    if (_5863 < 2)
                    {
                        _5849 = 1.0;
                        break;
                    }
                    int _5850 = 0;
                    int _5851;
                    mat4 _5852;
                    bool _5853;
                    float _5854;
                    bool _5855;
                    bool _5856;
                    bool _5857;
                    for (;;)
                    {
                        if (!(_5850 < 3))
                        {
                            _5851 = -1;
                            _5854 = 0.0;
                            break;
                        }
                        if (_5850 >= _5863)
                        {
                            _5851 = -1;
                            _5854 = 0.0;
                            break;
                        }
                        if (_5850 == 0)
                        {
                            _5852 = _5825;
                        }
                        else
                        {
                            if (_5850 == 1)
                            {
                                _5852 = _5829;
                            }
                            else
                            {
                                _5852 = _5833;
                            }
                        }
                        vec4 _5891 = vec4(garnet_varying0, 1.0) * _5852;
                        float _5893 = _5891.w;
                        vec3 _5895 = _5891.xyz / vec3(_5893);
                        if (_5893 > 0.0)
                        {
                            _5853 = abs(_5895.x) <= 1.0;
                        }
                        else
                        {
                            _5853 = false;
                        }
                        if (_5853)
                        {
                            _5855 = abs(_5895.y) <= 1.0;
                        }
                        else
                        {
                            _5855 = false;
                        }
                        if (_5855)
                        {
                            _5856 = _5895.z >= 0.0;
                        }
                        else
                        {
                            _5856 = false;
                        }
                        if (_5856)
                        {
                            _5857 = _5895.z <= 1.0;
                        }
                        else
                        {
                            _5857 = false;
                        }
                        if (_5857)
                        {
                            _5851 = _5850;
                            _5854 = max(abs(_5895.x), abs(_5895.y));
                            break;
                        }
                        _5850++;
                        continue;
                    }
                    if (_5851 < 0)
                    {
                        _5849 = 1.0;
                        break;
                    }
                    float _5943 = draw.cascadeShadow.data[14].z / float(_5863);
                    bool _5945 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_5851 == 0)
                    {
                        _5852 = _5825;
                    }
                    else
                    {
                        if (_5851 == 1)
                        {
                            _5852 = _5829;
                        }
                        else
                        {
                            _5852 = _5833;
                        }
                    }
                    vec4 _5963 = vec4(draw.cascadeShadow.data[14].x + (float(_5851) * _5943), draw.cascadeShadow.data[14].y, _5943, draw.cascadeShadow.data[14].w);
                    float _6001;
                    do
                    {
                        vec4 _6014 = vec4(garnet_varying0, 1.0) * _5852;
                        float _6016 = _6014.w;
                        vec3 _6002 = _6014.xyz / vec3(_6016);
                        bool _6003;
                        if (_6016 <= 0.0)
                        {
                            _6003 = true;
                        }
                        else
                        {
                            _6003 = abs(_6002.x) > 1.0;
                        }
                        if (_6003)
                        {
                            _6003 = true;
                        }
                        else
                        {
                            _6003 = abs(_6002.y) > 1.0;
                        }
                        if (_6003)
                        {
                            _6003 = true;
                        }
                        else
                        {
                            _6003 = _6002.z < 0.0;
                        }
                        if (_6003)
                        {
                            _6003 = true;
                        }
                        else
                        {
                            _6003 = _6002.z > 1.0;
                        }
                        if (_6003)
                        {
                            _6001 = 1.0;
                            break;
                        }
                        vec3 _6052 = _6002;
                        vec2 _6056 = (_6052.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _7610 = _6052;
                        _7610.x = _6056.x;
                        _7610.y = _6056.y;
                        _6002 = _7610;
                        vec2 _6062 = _5963.zw * _5847;
                        int _6004;
                        if (_5945)
                        {
                            _6004 = 1;
                        }
                        else
                        {
                            _6004 = 0;
                        }
                        int _6067 = -_6004;
                        int _6005 = _6067;
                        float _6006 = 0.0;
                        float _6009;
                        for (;;)
                        {
                            if (!(_6005 <= _6004))
                            {
                                break;
                            }
                            int _6007 = _6067;
                            for (;;)
                            {
                                if (!(_6007 <= _6004))
                                {
                                    break;
                                }
                                vec2 _6100 = _5963.xy + (clamp((_6002.xy * _6062) + vec2(float(_6007), float(_6005)), vec2(0.5), _6062 - vec2(0.5)) / _5847);
                                float _6102 = _6100.y;
                                _6100.y = mix(_6102, 1.0 - _6102, draw.options.z);
                                if ((_6002.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _6100, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _6009 = 1.0;
                                }
                                else
                                {
                                    _6009 = 0.0;
                                }
                                _6007++;
                                _6006 += _6009;
                                continue;
                            }
                            _6005++;
                            continue;
                        }
                        float _6133 = _6006;
                        if (_6004 == 1)
                        {
                            _6006 = 9.0;
                        }
                        else
                        {
                            _6006 = 1.0;
                        }
                        _6001 = 1.0 - ((draw.cascadeShadow.data[13].z * _6133) / _6006);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5853 = (_5851 + 1) < _5863;
                    }
                    else
                    {
                        _5853 = false;
                    }
                    if (_5853)
                    {
                        float _5980 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5854);
                        if (_5980 > 0.0)
                        {
                            int _5984 = _5851 + 1;
                            mat4 _5858;
                            if (_5984 == 1)
                            {
                                _5858 = _5829;
                            }
                            else
                            {
                                _5858 = _5833;
                            }
                            vec4 _5992 = vec4(draw.cascadeShadow.data[14].x + (float(_5984) * _5943), draw.cascadeShadow.data[14].y, _5943, draw.cascadeShadow.data[14].w);
                            float _6149;
                            do
                            {
                                vec4 _6162 = vec4(garnet_varying0, 1.0) * _5858;
                                float _6164 = _6162.w;
                                vec3 _6150 = _6162.xyz / vec3(_6164);
                                bool _6151;
                                if (_6164 <= 0.0)
                                {
                                    _6151 = true;
                                }
                                else
                                {
                                    _6151 = abs(_6150.x) > 1.0;
                                }
                                if (_6151)
                                {
                                    _6151 = true;
                                }
                                else
                                {
                                    _6151 = abs(_6150.y) > 1.0;
                                }
                                if (_6151)
                                {
                                    _6151 = true;
                                }
                                else
                                {
                                    _6151 = _6150.z < 0.0;
                                }
                                if (_6151)
                                {
                                    _6151 = true;
                                }
                                else
                                {
                                    _6151 = _6150.z > 1.0;
                                }
                                if (_6151)
                                {
                                    _6149 = 1.0;
                                    break;
                                }
                                vec3 _6200 = _6150;
                                vec2 _6204 = (_6200.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _7616 = _6200;
                                _7616.x = _6204.x;
                                _7616.y = _6204.y;
                                _6150 = _7616;
                                vec2 _6210 = _5992.zw * _5847;
                                int _6152;
                                if (_5945)
                                {
                                    _6152 = 1;
                                }
                                else
                                {
                                    _6152 = 0;
                                }
                                int _6215 = -_6152;
                                int _6153 = _6215;
                                float _6154 = 0.0;
                                float _6157;
                                for (;;)
                                {
                                    if (!(_6153 <= _6152))
                                    {
                                        break;
                                    }
                                    int _6155 = _6215;
                                    for (;;)
                                    {
                                        if (!(_6155 <= _6152))
                                        {
                                            break;
                                        }
                                        vec2 _6248 = _5992.xy + (clamp((_6150.xy * _6210) + vec2(float(_6155), float(_6153)), vec2(0.5), _6210 - vec2(0.5)) / _5847);
                                        float _6250 = _6248.y;
                                        _6248.y = mix(_6250, 1.0 - _6250, draw.options.z);
                                        if ((_6150.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _6248, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _6157 = 1.0;
                                        }
                                        else
                                        {
                                            _6157 = 0.0;
                                        }
                                        _6155++;
                                        _6154 += _6157;
                                        continue;
                                    }
                                    _6153++;
                                    continue;
                                }
                                float _6281 = _6154;
                                if (_6152 == 1)
                                {
                                    _6154 = 9.0;
                                }
                                else
                                {
                                    _6154 = 1.0;
                                }
                                _6149 = 1.0 - ((draw.cascadeShadow.data[13].z * _6281) / _6154);
                                break;
                            } while(false);
                            _5849 = mix(_6001, _6149, _5980);
                            break;
                        }
                    }
                    _5849 = _6001;
                    break;
                } while(false);
                blocked = _5849;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _2831 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2833 = _2831.w;
                    vec3 q = _2831.xyz / vec3(_2833);
                    if (_2833 > 0.0)
                    {
                        _36 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        _36 = q.z >= 0.0;
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        _36 = q.z <= 1.0;
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        vec2 _5750 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _5745;
                        if (draw.options.z > 0.0)
                        {
                            _5745 = vec2(_5750.x, 1.0 - _5750.y);
                        }
                        else
                        {
                            _5745 = _5750;
                        }
                        uvec2 _5769 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2896 = vec2(1.0) / vec2(float(_5769.x), float(_5769.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2906 = -radius;
                        y = _2906;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _2906;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _5745 + (vec2(float(x), float(y)) * _2896), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float gain;
        vec3 toLight;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _6482;
        float _6532;
        vec3 _6533;
        bool _6534;
        int _6535;
        float _6540;
        vec3 _6712;
        bool _6713;
        int _6714;
        float _6715;
        vec3 _6716;
        float _6933;
        int _6935;
        mat4 _6936;
        bool _6937;
        float _6938;
        bool _6939;
        bool _6940;
        bool _6941;
        mat4 _6942;
        float _7085;
        bool _7087;
        int _7088;
        float _7093;
        float _7233;
        bool _7235;
        int _7236;
        float _7241;
        vec3 _7381;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2989 = 2 * radius;
            int _2990 = 4 + _2989;
            bool _2994 = draw.environment.data[_2990].w > 0.0;
            if (_2994)
            {
                toLight = draw.environment.data[_2990].xyz - garnet_varying0;
            }
            else
            {
                toLight = draw.environment.data[_2990].xyz;
            }
            float _3005 = max(length(toLight), 9.9999999747524270787835121154785e-07);
            if (_2994)
            {
                gain = max(1.0 - (_3005 / draw.environment.data[_2990].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _3023 = 5 + _2989;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _6482 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3023].w, dot(-(toLight / vec3(_3005)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _6482 = 1.0;
            }
            float gain_1 = gain * _6482;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_2990].w == 0.0;
            }
            else
            {
                _36 = false;
            }
            if (_36)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _2994;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_2990].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _7667).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _47 = false;
                }
                caster = _47;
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
            int _3110 = slot + 5;
            if (draw.boundShadow.data[_3110].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3110].z == 5.0;
            }
            if (_47)
            {
                mat4 _6909 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _6913 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _6917 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _6924 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _6931 = vec2(float(_6924.x), float(_6924.y));
                do
                {
                    int _6947 = int(draw.cascadeShadow.data[13].x);
                    if (_6947 < 2)
                    {
                        _6933 = 1.0;
                        break;
                    }
                    int _6934 = 0;
                    for (;;)
                    {
                        if (!(_6934 < 3))
                        {
                            _6935 = -1;
                            _6938 = 0.0;
                            break;
                        }
                        if (_6934 >= _6947)
                        {
                            _6935 = -1;
                            _6938 = 0.0;
                            break;
                        }
                        if (_6934 == 0)
                        {
                            _6936 = _6909;
                        }
                        else
                        {
                            if (_6934 == 1)
                            {
                                _6936 = _6913;
                            }
                            else
                            {
                                _6936 = _6917;
                            }
                        }
                        vec4 _6975 = vec4(garnet_varying0, 1.0) * _6936;
                        float _6977 = _6975.w;
                        vec3 _6979 = _6975.xyz / vec3(_6977);
                        if (_6977 > 0.0)
                        {
                            _6937 = abs(_6979.x) <= 1.0;
                        }
                        else
                        {
                            _6937 = false;
                        }
                        if (_6937)
                        {
                            _6939 = abs(_6979.y) <= 1.0;
                        }
                        else
                        {
                            _6939 = false;
                        }
                        if (_6939)
                        {
                            _6940 = _6979.z >= 0.0;
                        }
                        else
                        {
                            _6940 = false;
                        }
                        if (_6940)
                        {
                            _6941 = _6979.z <= 1.0;
                        }
                        else
                        {
                            _6941 = false;
                        }
                        if (_6941)
                        {
                            _6935 = _6934;
                            _6938 = max(abs(_6979.x), abs(_6979.y));
                            break;
                        }
                        _6934++;
                        continue;
                    }
                    if (_6935 < 0)
                    {
                        _6933 = 1.0;
                        break;
                    }
                    float _7027 = draw.cascadeShadow.data[14].z / float(_6947);
                    bool _7029 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_6935 == 0)
                    {
                        _6936 = _6909;
                    }
                    else
                    {
                        if (_6935 == 1)
                        {
                            _6936 = _6913;
                        }
                        else
                        {
                            _6936 = _6917;
                        }
                    }
                    vec4 _7047 = vec4(draw.cascadeShadow.data[14].x + (float(_6935) * _7027), draw.cascadeShadow.data[14].y, _7027, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _7098 = vec4(garnet_varying0, 1.0) * _6936;
                        float _7100 = _7098.w;
                        vec3 _7086 = _7098.xyz / vec3(_7100);
                        if (_7100 <= 0.0)
                        {
                            _7087 = true;
                        }
                        else
                        {
                            _7087 = abs(_7086.x) > 1.0;
                        }
                        if (_7087)
                        {
                            _7087 = true;
                        }
                        else
                        {
                            _7087 = abs(_7086.y) > 1.0;
                        }
                        if (_7087)
                        {
                            _7087 = true;
                        }
                        else
                        {
                            _7087 = _7086.z < 0.0;
                        }
                        if (_7087)
                        {
                            _7087 = true;
                        }
                        else
                        {
                            _7087 = _7086.z > 1.0;
                        }
                        if (_7087)
                        {
                            _7085 = 1.0;
                            break;
                        }
                        vec3 _7136 = _7086;
                        vec2 _7140 = (_7136.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _7656 = _7136;
                        _7656.x = _7140.x;
                        _7656.y = _7140.y;
                        _7086 = _7656;
                        vec2 _7146 = _7047.zw * _6931;
                        if (_7029)
                        {
                            _7088 = 1;
                        }
                        else
                        {
                            _7088 = 0;
                        }
                        int _7151 = -_7088;
                        int _7089 = _7151;
                        float _7090 = 0.0;
                        for (;;)
                        {
                            if (!(_7089 <= _7088))
                            {
                                break;
                            }
                            int _7091 = _7151;
                            for (;;)
                            {
                                if (!(_7091 <= _7088))
                                {
                                    break;
                                }
                                vec2 _7184 = _7047.xy + (clamp((_7086.xy * _7146) + vec2(float(_7091), float(_7089)), vec2(0.5), _7146 - vec2(0.5)) / _6931);
                                float _7186 = _7184.y;
                                _7184.y = mix(_7186, 1.0 - _7186, draw.options.z);
                                if ((_7086.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7184, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7093 = 1.0;
                                }
                                else
                                {
                                    _7093 = 0.0;
                                }
                                _7091++;
                                _7090 += _7093;
                                continue;
                            }
                            _7089++;
                            continue;
                        }
                        float _7217 = _7090;
                        if (_7088 == 1)
                        {
                            _7090 = 9.0;
                        }
                        else
                        {
                            _7090 = 1.0;
                        }
                        _7085 = 1.0 - ((draw.cascadeShadow.data[13].z * _7217) / _7090);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _6937 = (_6935 + 1) < _6947;
                    }
                    else
                    {
                        _6937 = false;
                    }
                    if (_6937)
                    {
                        float _7064 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _6938);
                        if (_7064 > 0.0)
                        {
                            int _7068 = _6935 + 1;
                            if (_7068 == 1)
                            {
                                _6942 = _6913;
                            }
                            else
                            {
                                _6942 = _6917;
                            }
                            vec4 _7076 = vec4(draw.cascadeShadow.data[14].x + (float(_7068) * _7027), draw.cascadeShadow.data[14].y, _7027, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _7246 = vec4(garnet_varying0, 1.0) * _6942;
                                float _7248 = _7246.w;
                                vec3 _7234 = _7246.xyz / vec3(_7248);
                                if (_7248 <= 0.0)
                                {
                                    _7235 = true;
                                }
                                else
                                {
                                    _7235 = abs(_7234.x) > 1.0;
                                }
                                if (_7235)
                                {
                                    _7235 = true;
                                }
                                else
                                {
                                    _7235 = abs(_7234.y) > 1.0;
                                }
                                if (_7235)
                                {
                                    _7235 = true;
                                }
                                else
                                {
                                    _7235 = _7234.z < 0.0;
                                }
                                if (_7235)
                                {
                                    _7235 = true;
                                }
                                else
                                {
                                    _7235 = _7234.z > 1.0;
                                }
                                if (_7235)
                                {
                                    _7233 = 1.0;
                                    break;
                                }
                                vec3 _7284 = _7234;
                                vec2 _7288 = (_7284.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _7662 = _7284;
                                _7662.x = _7288.x;
                                _7662.y = _7288.y;
                                _7234 = _7662;
                                vec2 _7294 = _7076.zw * _6931;
                                if (_7029)
                                {
                                    _7236 = 1;
                                }
                                else
                                {
                                    _7236 = 0;
                                }
                                int _7299 = -_7236;
                                int _7237 = _7299;
                                float _7238 = 0.0;
                                for (;;)
                                {
                                    if (!(_7237 <= _7236))
                                    {
                                        break;
                                    }
                                    int _7239 = _7299;
                                    for (;;)
                                    {
                                        if (!(_7239 <= _7236))
                                        {
                                            break;
                                        }
                                        vec2 _7332 = _7076.xy + (clamp((_7234.xy * _7294) + vec2(float(_7239), float(_7237)), vec2(0.5), _7294 - vec2(0.5)) / _6931);
                                        float _7334 = _7332.y;
                                        _7332.y = mix(_7334, 1.0 - _7334, draw.options.z);
                                        if ((_7234.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7332, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7241 = 1.0;
                                        }
                                        else
                                        {
                                            _7241 = 0.0;
                                        }
                                        _7239++;
                                        _7238 += _7241;
                                        continue;
                                    }
                                    _7237++;
                                    continue;
                                }
                                float _7365 = _7238;
                                if (_7236 == 1)
                                {
                                    _7238 = 9.0;
                                }
                                else
                                {
                                    _7238 = 1.0;
                                }
                                _7233 = 1.0 - ((draw.cascadeShadow.data[13].z * _7365) / _7238);
                                break;
                            } while(false);
                            _6933 = mix(_7085, _7233, _7064);
                            break;
                        }
                    }
                    _6933 = _7085;
                    break;
                } while(false);
                occlusion_1 = occlusion * _6933;
            }
            else
            {
                if (draw.boundShadow.data[_3110].z > 0.0)
                {
                    mat4 _6516 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3144 = slot + 4;
                    uvec2 _6523 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _6530 = vec2(float(_6523.x), float(_6523.y));
                    do
                    {
                        vec2 _6545 = draw.boundShadow.data[_3144].zw * _6530;
                        if (draw.boundShadow.data[_3110].z == 2.0)
                        {
                            vec3 _6600 = garnet_varying0 - vec4(_6516[0].w, _6516[1].w, _6516[2].w, _7667).xyz;
                            do
                            {
                                vec3 _6720 = abs(_6600);
                                float _6721 = _6720.x;
                                float _6722 = _6720.y;
                                if (_6721 >= _6722)
                                {
                                    _6713 = _6721 >= _6720.z;
                                }
                                else
                                {
                                    _6713 = false;
                                }
                                if (_6713)
                                {
                                    bool _6767 = _6600.x >= 0.0;
                                    if (_6767)
                                    {
                                        _6714 = 0;
                                    }
                                    else
                                    {
                                        _6714 = 1;
                                    }
                                    if (_6767)
                                    {
                                        _6715 = _6600.z;
                                    }
                                    else
                                    {
                                        _6715 = -_6600.z;
                                    }
                                    _6716 = vec3(_6715, _6600.y, _6721);
                                }
                                else
                                {
                                    float _6731 = _6720.z;
                                    if (_6722 >= _6731)
                                    {
                                        bool _6750 = _6600.y >= 0.0;
                                        if (_6750)
                                        {
                                            _6714 = 2;
                                        }
                                        else
                                        {
                                            _6714 = 3;
                                        }
                                        if (_6750)
                                        {
                                            _6715 = -_6600.z;
                                        }
                                        else
                                        {
                                            _6715 = _6600.z;
                                        }
                                        _6716 = vec3(-_6600.x, _6715, _6722);
                                    }
                                    else
                                    {
                                        bool _6735 = _6600.z >= 0.0;
                                        if (_6735)
                                        {
                                            _6714 = 4;
                                        }
                                        else
                                        {
                                            _6714 = 5;
                                        }
                                        if (_6735)
                                        {
                                            _6715 = -_6600.x;
                                        }
                                        else
                                        {
                                            _6715 = _6600.x;
                                        }
                                        _6716 = vec3(_6715, _6600.y, _6731);
                                    }
                                }
                                vec4 _6841 = vec4(_7667, _7667, _7667, _6516[3].x);
                                float _6782 = _6841.w;
                                vec4 _6860 = vec4(_7667, _7667, _7667, _6516[3].y);
                                float _6784 = _6860.w;
                                if (_6716.z < _6782)
                                {
                                    _6713 = true;
                                }
                                else
                                {
                                    _6713 = _6716.z > _6784;
                                }
                                if (_6713)
                                {
                                    _6712 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _6795 = vec2(1.5, 1.0) / _6545;
                                _6712 = vec3((clamp(((_6716.xy * vec2(0.5, -0.5)) / vec2(_6716.z)) + vec2(0.5), _6795, vec2(1.0) - _6795) + vec2(float(_6714 - 3 * (_6714 / 3)), float(_6714 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_6784 / (_6784 - _6782)) * (1.0 - (_6782 / _6716.z)));
                                break;
                            } while(false);
                            _6533 = _6712;
                            if (_6712.z < 0.0)
                            {
                                _6532 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _6550 = vec4(garnet_varying0, 1.0) * _6516;
                            float _6552 = _6550.w;
                            _6533 = _6550.xyz / vec3(_6552);
                            if (_6552 <= 0.0)
                            {
                                _6534 = true;
                            }
                            else
                            {
                                _6534 = abs(_6533.x) > 1.0;
                            }
                            if (_6534)
                            {
                                _6534 = true;
                            }
                            else
                            {
                                _6534 = abs(_6533.y) > 1.0;
                            }
                            if (_6534)
                            {
                                _6534 = true;
                            }
                            else
                            {
                                _6534 = _6533.z < 0.0;
                            }
                            if (_6534)
                            {
                                _6534 = true;
                            }
                            else
                            {
                                _6534 = _6533.z > 1.0;
                            }
                            if (_6534)
                            {
                                _6532 = 1.0;
                                break;
                            }
                            vec3 _6588 = _6533;
                            vec2 _6592 = (_6588.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _7638 = _6588;
                            _7638.x = _6592.x;
                            _7638.y = _6592.y;
                            _6533 = _7638;
                        }
                        if (draw.boundShadow.data[_3110].z == 3.0)
                        {
                            _6535 = 1;
                        }
                        else
                        {
                            _6535 = 0;
                        }
                        int _6612 = -_6535;
                        int _6536 = _6612;
                        float _6537 = 0.0;
                        for (;;)
                        {
                            if (!(_6536 <= _6535))
                            {
                                break;
                            }
                            int _6538 = _6612;
                            for (;;)
                            {
                                if (!(_6538 <= _6535))
                                {
                                    break;
                                }
                                vec2 _6645 = draw.boundShadow.data[_3144].xy + (clamp((_6533.xy * _6545) + vec2(float(_6538), float(_6536)), vec2(0.5), _6545 - vec2(0.5)) / _6530);
                                float _6647 = _6645.y;
                                _6645.y = mix(_6647, 1.0 - _6647, draw.options.z);
                                if ((_6533.z - draw.boundShadow.data[_3110].x) > dot(textureLod(garnet_sampler1, _6645, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _6540 = 1.0;
                                }
                                else
                                {
                                    _6540 = 0.0;
                                }
                                _6538++;
                                _6537 += _6540;
                                continue;
                            }
                            _6536++;
                            continue;
                        }
                        float _6680 = _6537;
                        if (_6535 == 1)
                        {
                            _6537 = 9.0;
                        }
                        else
                        {
                            _6537 = 1.0;
                        }
                        _6532 = 1.0 - ((draw.boundShadow.data[_3110].y * _6680) / _6537);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _6532;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_3023].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = toLight / vec3(_3005);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _7386 = max(dot(normal, direction), 0.0);
                    if (_7386 <= 0.0)
                    {
                        _7381 = vec3(0.0);
                        break;
                    }
                    float _7391 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _7392 = eye + direction;
                    vec3 _7396 = _7392 * inversesqrt(max(dot(_7392, _7392), 9.9999999747524270787835121154785e-07));
                    float _7398 = max(dot(normal, _7396), 0.0);
                    float _7401 = max(roughness, 0.0900000035762786865234375);
                    float _7404 = ((_7401 * _7401) * _7401) * _7401;
                    float _7408 = ((_7398 * _7398) * (_7404 - 1.0)) + 1.0;
                    float _7413 = 1.0 - _7404;
                    vec3 _7427 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _7432 = _7427 + ((vec3(1.0) - _7427) * pow(1.0 - clamp(dot(eye, _7396), 0.0, 1.0), 5.0));
                    _7381 = (((((vec3(1.0) - _7432) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_7432 * (_7404 / ((3.1415927410125732421875 * _7408) * _7408))) * (0.5 / max((_7386 * sqrt(((_7391 * _7391) * _7413) + _7404)) + (_7391 * sqrt(((_7386 * _7386) * _7413) + _7404)), 9.9999997473787516355514526367188e-06)))) * _7386;
                    break;
                } while(false);
                reflected += (radiance * _7381);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _3506 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_3506 > 0)
        {
            int _3531 = max(int(vec2(_7667, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            y = 0;
            vec3 light_1;
            float _7459;
            vec3 _7472;
            for (;;)
            {
                bool _238_ladder_break = false;
                do
                {
                    if (!(y < 248))
                    {
                        _238_ladder_break = true;
                        break;
                    }
                    if (y >= _3506)
                    {
                        _238_ladder_break = true;
                        break;
                    }
                    if (draw.clusterParams.y > 0.5)
                    {
                        x = (_3531 - 1) - y;
                    }
                    else
                    {
                        x = y;
                    }
                    vec4 _sampled_4 = texelFetch(garnet_sampler12, ivec2(0, x), 0);
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(1, x), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(2, x), 0);
                    float _3570 = _sampled_4.w;
                    bool _3571 = _3570 > 0.0;
                    if (_3571)
                    {
                        toLight = _sampled_4.xyz - garnet_varying0;
                    }
                    else
                    {
                        toLight = _sampled_4.xyz;
                    }
                    float _3582 = max(length(toLight), 9.9999999747524270787835121154785e-07);
                    if (_3571)
                    {
                        directionalShadow = _3582 >= _3570;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_3571)
                    {
                        gain = max(1.0 - (_3582 / _3570), 0.0);
                    }
                    else
                    {
                        gain = 1.0;
                    }
                    vec3 direction_1 = toLight / vec3(_3582);
                    vec3 _3603 = _sampled_6.xyz;
                    if (dot(_3603, _3603) > 0.0)
                    {
                        _7459 = smoothstep(_sampled_6.w, _sampled_5.w, dot(-direction_1, _3603));
                    }
                    else
                    {
                        _7459 = 1.0;
                    }
                    float gain_2 = gain * _7459;
                    vec3 radiance_1 = (_sampled_5.xyz * gain_2) * gain_2;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _7477 = max(dot(normal, direction_1), 0.0);
                            if (_7477 <= 0.0)
                            {
                                _7472 = vec3(0.0);
                                break;
                            }
                            float _7482 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _7483 = eye + direction_1;
                            vec3 _7487 = _7483 * inversesqrt(max(dot(_7483, _7483), 9.9999999747524270787835121154785e-07));
                            float _7489 = max(dot(normal, _7487), 0.0);
                            float _7492 = max(roughness, 0.0900000035762786865234375);
                            float _7495 = ((_7492 * _7492) * _7492) * _7492;
                            float _7499 = ((_7489 * _7489) * (_7495 - 1.0)) + 1.0;
                            float _7504 = 1.0 - _7495;
                            vec3 _7518 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _7523 = _7518 + ((vec3(1.0) - _7518) * pow(1.0 - clamp(dot(eye, _7487), 0.0, 1.0), 5.0));
                            _7472 = (((((vec3(1.0) - _7523) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_7523 * (_7495 / ((3.1415927410125732421875 * _7499) * _7499))) * (0.5 / max((_7477 * sqrt(((_7482 * _7482) * _7504) + _7495)) + (_7482 * sqrt(((_7477 * _7477) * _7504) + _7495)), 9.9999997473787516355514526367188e-06)))) * _7477;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _7472);
                        light_1 = light;
                    }
                    else
                    {
                        reflected_1 = reflected;
                        light_1 = light + (radiance_1 * max(dot(normal, direction_1), 0.0));
                    }
                    reflected = reflected_1;
                    light = light_1;
                    break;
                } while(false);
                if (_238_ladder_break)
                {
                    break;
                }
                y++;
                continue;
            }
        }
        if (draw.material.z > 0.0)
        {
            toLight = albedo;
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
            toLight = normal;
        }
        float fog = (draw.environment.data[1].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        vec3 fogOffset = garnet_varying0 - draw.environment.data[2].xyz;
        vec3 _3699 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _275_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _275_ladder_break = true;
                        break;
                    }
                    int _3714 = 2 * radius;
                    int _3715 = 4 + _3714;
                    if (draw.environment.data[_3715].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_3715].xyz;
                    }
                    float _3753 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3714].xyz * draw.environment.data[3].y) * (1.0 - _3753)) / vec3(pow(max((1.0 + _3753) - ((2.0 * draw.environment.data[3].z) * dot(_3699, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _275_ladder_break = true;
                    break;
                } while(false);
                if (_275_ladder_break)
                {
                    break;
                }
                radius++;
                continue;
            }
        }
        else
        {
            reflected_1 = draw.environment.data[1].xyz;
        }
        float localFog = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        vec3 _3806 = mix(mix(toLight, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _3806, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_3806 * alpha, alpha);
        break;
    } while(false);
}

