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

float _9183;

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
    bool _4891 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _9054 = garnet_varying2;
        vec2 _9055 = garnet_varying5;
        vec2 _9056 = garnet_varying6;
        vec2 _9057 = garnet_varying7;
        vec2 _4411;
        do
        {
            if (draw.material.w > 2.5)
            {
                _4411 = _9057;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _4411 = _9056;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _4411 = _9055;
                break;
            }
            _4411 = _9054;
            break;
        } while(false);
        vec3 _4437 = vec3(_4411, 1.0);
        float _4441 = dot(draw.uvU.xyz, _4437);
        float _4445 = dot(draw.uvV.xyz, _4437);
        vec2 _4434;
        if (draw.options.y > 0.0)
        {
            _4434 = vec2(_4441, 1.0 - _4445);
        }
        else
        {
            _4434 = vec2(_4441, _4445);
        }
        vec4 _sampled = texture(garnet_sampler0, _4434);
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
            vec3 _505 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _511 = _505.xy - (_505.yz * vec2(0.0039215688593685626983642578125));
            vec3 _9113 = _505;
            _9113.x = _511.x;
            _9113.y = _511.y;
            entryPointParam_mesh3dFragment = vec4(_9113, 1.0);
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
            uvec2 _4463 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_4463.x), float(_4463.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _655 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _655.y = _655.y * draw.sceneDepthParams.w;
                vec4 _669 = vec4(_655, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_669.xyz / vec3(_669.w)) - garnet_varying0));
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
            vec4 _9119 = texel;
            _9119.x = normal.x;
            _9119.y = normal.y;
            _9119.z = normal.z;
            texel = _9119;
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
            float _4489 = abs(draw.mapFlags.x) - 1.0;
            vec2 _9062 = garnet_varying2;
            vec2 _9063 = garnet_varying5;
            vec2 _9064 = garnet_varying6;
            vec2 _9065 = garnet_varying7;
            vec2 _4491;
            do
            {
                if (_4489 > 2.5)
                {
                    _4491 = _9065;
                    break;
                }
                if (_4489 > 1.5)
                {
                    _4491 = _9064;
                    break;
                }
                if (_4489 > 0.5)
                {
                    _4491 = _9063;
                    break;
                }
                _4491 = _9062;
                break;
            } while(false);
            vec2 _4514;
            if (draw.mapFlags.x < 0.0)
            {
                _4514 = vec2(_4491.x, 1.0 - _4491.y);
            }
            else
            {
                _4514 = _4491;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _4514);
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
            float _4529 = abs(draw.mapFlags.y) - 1.0;
            vec2 _9070 = garnet_varying2;
            vec2 _9071 = garnet_varying5;
            vec2 _9072 = garnet_varying6;
            vec2 _9073 = garnet_varying7;
            vec2 _4531;
            do
            {
                if (_4529 > 2.5)
                {
                    _4531 = _9073;
                    break;
                }
                if (_4529 > 1.5)
                {
                    _4531 = _9072;
                    break;
                }
                if (_4529 > 0.5)
                {
                    _4531 = _9071;
                    break;
                }
                _4531 = _9070;
                break;
            } while(false);
            vec2 _4554;
            if (draw.mapFlags.y < 0.0)
            {
                _4554 = vec2(_4531.x, 1.0 - _4531.y);
            }
            else
            {
                _4554 = _4531;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _4554);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _4663;
                do
                {
                    vec3 _4672 = garnet_varying8.xyz - (normal * dot(normal, garnet_varying8.xyz));
                    float _4673 = dot(_4672, _4672);
                    if (_4673 < 9.9999999600419720025001879548654e-13)
                    {
                        _4663 = normal;
                        break;
                    }
                    vec3 _4678 = _4672 * inversesqrt(_4673);
                    float _4664;
                    if (garnet_varying8.w < 0.0)
                    {
                        _4664 = -1.0;
                    }
                    else
                    {
                        _4664 = 1.0;
                    }
                    vec3 _4689 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4699 = ((_4678 * (_4689.x * draw.physical.w)) + ((cross(normal, _4678) * _4664) * (_4689.y * draw.physical.w))) + (normal * _4689.z);
                    vec3 _4665;
                    if (dot(_4699, _4699) > 9.9999999600419720025001879548654e-13)
                    {
                        _4665 = normalize(_4699);
                    }
                    else
                    {
                        _4665 = normal;
                    }
                    _4663 = _4665;
                    break;
                } while(false);
                normal = _4663;
            }
            else
            {
                vec3 _4568 = dFdx(garnet_varying0);
                vec3 _4574 = dFdy(garnet_varying0);
                vec2 _4577 = dFdx(_4531);
                vec2 _4583 = dFdy(_4531);
                vec3 _4585;
                do
                {
                    float _4591 = _4577.x;
                    float _4592 = _4583.y;
                    float _4594 = _4577.y;
                    float _4595 = _4583.x;
                    float _4597 = (_4591 * _4592) - (_4594 * _4595);
                    if (abs(_4597) < 9.999999717180685365747194737196e-10)
                    {
                        _4585 = normal;
                        break;
                    }
                    float _4650;
                    if (_4597 > 0.0)
                    {
                        _4650 = 1.0;
                    }
                    else
                    {
                        if (_4597 < 0.0)
                        {
                            _4650 = -1.0;
                        }
                        else
                        {
                            _4650 = 0.0;
                        }
                    }
                    vec3 _4606 = ((_4568 * _4592) - (_4574 * _4594)) * _4650;
                    vec3 _4609 = _4606 - (normal * dot(normal, _4606));
                    float _4610 = dot(_4609, _4609);
                    if (_4610 < 9.9999999600419720025001879548654e-13)
                    {
                        _4585 = normal;
                        break;
                    }
                    vec3 _4615 = _4609 * inversesqrt(_4610);
                    vec3 _4616 = cross(normal, _4615);
                    float _4586;
                    if (dot(_4616, ((_4574 * _4591) - (_4568 * _4595)) * _4650) < 0.0)
                    {
                        _4586 = -1.0;
                    }
                    else
                    {
                        _4586 = 1.0;
                    }
                    vec3 _4630 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4640 = ((_4615 * (_4630.x * draw.physical.w)) + ((_4616 * _4586) * (_4630.y * draw.physical.w))) + (normal * _4630.z);
                    vec3 _4587;
                    if (dot(_4640, _4640) > 9.9999999600419720025001879548654e-13)
                    {
                        _4587 = normalize(_4640);
                    }
                    else
                    {
                        _4587 = normal;
                    }
                    _4585 = _4587;
                    break;
                } while(false);
                normal = _4585;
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
            float _4712 = abs(draw.mapFlags.z) - 1.0;
            vec2 _9078 = garnet_varying2;
            vec2 _9079 = garnet_varying5;
            vec2 _9080 = garnet_varying6;
            vec2 _9081 = garnet_varying7;
            vec2 _4714;
            do
            {
                if (_4712 > 2.5)
                {
                    _4714 = _9081;
                    break;
                }
                if (_4712 > 1.5)
                {
                    _4714 = _9080;
                    break;
                }
                if (_4712 > 0.5)
                {
                    _4714 = _9079;
                    break;
                }
                _4714 = _9078;
                break;
            } while(false);
            vec2 _4737;
            if (draw.mapFlags.z < 0.0)
            {
                _4737 = vec2(_4714.x, 1.0 - _4714.y);
            }
            else
            {
                _4737 = _4714;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _4737).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4752 = abs(draw.mapFlags.w) - 1.0;
            vec2 _9086 = garnet_varying2;
            vec2 _9087 = garnet_varying5;
            vec2 _9088 = garnet_varying6;
            vec2 _9089 = garnet_varying7;
            vec2 _4754;
            do
            {
                if (_4752 > 2.5)
                {
                    _4754 = _9089;
                    break;
                }
                if (_4752 > 1.5)
                {
                    _4754 = _9088;
                    break;
                }
                if (_4752 > 0.5)
                {
                    _4754 = _9087;
                    break;
                }
                _4754 = _9086;
                break;
            } while(false);
            vec2 _4777;
            if (draw.mapFlags.w < 0.0)
            {
                _4777 = vec2(_4754.x, 1.0 - _4754.y);
            }
            else
            {
                _4777 = _4754;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _4777).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _4790;
            do
            {
                if (debugView == 1)
                {
                    _4790 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _4790 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _4790 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _4821 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _4790 = vec4(_4821, _4821, _4821, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _4790 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _4882 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _4886 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _4890 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _4891 = false;
                int _4892;
                do
                {
                    int _4903 = int(draw.cascadeShadow.data[13].x);
                    if (_4903 < 2)
                    {
                        _4891 = true;
                        _4892 = -1;
                        break;
                    }
                    int _4893 = 0;
                    mat4 _4894;
                    bool _4895;
                    bool _4896;
                    bool _4897;
                    bool _4898;
                    for (;;)
                    {
                        if (!(_4893 < 3))
                        {
                            break;
                        }
                        if (_4893 >= _4903)
                        {
                            break;
                        }
                        if (_4893 == 0)
                        {
                            _4894 = _4882;
                        }
                        else
                        {
                            if (_4893 == 1)
                            {
                                _4894 = _4886;
                            }
                            else
                            {
                                _4894 = _4890;
                            }
                        }
                        vec4 _4931 = vec4(garnet_varying0, 1.0) * _4894;
                        float _4933 = _4931.w;
                        vec3 _4935 = _4931.xyz / vec3(_4933);
                        if (_4933 > 0.0)
                        {
                            _4895 = abs(_4935.x) <= 1.0;
                        }
                        else
                        {
                            _4895 = false;
                        }
                        if (_4895)
                        {
                            _4896 = abs(_4935.y) <= 1.0;
                        }
                        else
                        {
                            _4896 = false;
                        }
                        if (_4896)
                        {
                            _4897 = _4935.z >= 0.0;
                        }
                        else
                        {
                            _4897 = false;
                        }
                        if (_4897)
                        {
                            _4898 = _4935.z <= 1.0;
                        }
                        else
                        {
                            _4898 = false;
                        }
                        if (_4898)
                        {
                            _4891 = true;
                            _4892 = _4893;
                            break;
                        }
                        _4893++;
                        continue;
                    }
                    if (_4891)
                    {
                        break;
                    }
                    _4891 = true;
                    _4892 = -1;
                    break;
                } while(false);
                vec3 _4791;
                if (_4892 == 0)
                {
                    _4791 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_4892 == 1)
                    {
                        _4791 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_4892 == 2)
                        {
                            _4791 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _4791 = vec3(0.5);
                        }
                    }
                }
                _4790 = vec4(_4791 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _4790;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _4979 = normal * normal;
        vec3 _4976;
        if (normal.x >= 0.0)
        {
            _4976 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4976 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _4986 = _4976;
        if (normal.y >= 0.0)
        {
            _4976 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4976 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _4994 = _4976;
        if (normal.z >= 0.0)
        {
            _4976 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4976 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _9094 = garnet_varying2;
            vec2 _9095 = garnet_varying5;
            vec2 _9096 = garnet_varying6;
            vec2 _9097 = garnet_varying7;
            float _6080 = abs(draw.lightmap.x) - 1.0;
            vec2 _6082;
            do
            {
                if (_6080 > 2.5)
                {
                    _6082 = _9097;
                    break;
                }
                if (_6080 > 1.5)
                {
                    _6082 = _9096;
                    break;
                }
                if (_6080 > 0.5)
                {
                    _6082 = _9095;
                    break;
                }
                _6082 = _9094;
                break;
            } while(false);
            vec2 _6066 = (_6082 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _6105;
            if (draw.lightmap.x < 0.0)
            {
                _6105 = vec2(_6066.x, 1.0 - _6066.y);
            }
            else
            {
                _6105 = _6066;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _6105).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _5036 = max(int(draw.probeGrid.x + 0.5), 1);
                int _5040 = max(int(draw.probeGrid.y + 0.5), 1);
                int _5049 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _5051 = _5036 - 1;
                int _5053 = _5040 - 1;
                vec3 _5056 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_5049), float(_5051), float(_5053));
                int _5060 = clamp(int(floor(_5056.x)), 0, _5049);
                int _5064 = clamp(int(floor(_5056.y)), 0, _5051);
                int _5068 = clamp(int(floor(_5056.z)), 0, _5053);
                int _5070 = min((_5060 + 1), _5049);
                int _5072 = min((_5064 + 1), _5051);
                int _5074 = min((_5068 + 1), _5053);
                vec3 _5079 = _5056 - vec3(float(_5060), float(_5064), float(_5068));
                int _5105 = (_5068 * _5036) + _5064;
                int _5101;
                if (draw.probeGrid.z > 0.5)
                {
                    _5101 = ((_5036 * _5040) - 1) - _5105;
                }
                else
                {
                    _5101 = _5105;
                }
                int _5113 = _5060 * 7;
                vec4 _5118 = texelFetch(garnet_sampler11, ivec2(_5113, _5101), 0);
                vec4 _5125 = texelFetch(garnet_sampler11, ivec2(_5113 + 1, _5101), 0);
                vec4 _5132 = texelFetch(garnet_sampler11, ivec2(_5113 + 2, _5101), 0);
                vec4 _5139 = texelFetch(garnet_sampler11, ivec2(_5113 + 3, _5101), 0);
                vec4 _5146 = texelFetch(garnet_sampler11, ivec2(_5113 + 4, _5101), 0);
                vec4 _5153 = texelFetch(garnet_sampler11, ivec2(_5113 + 5, _5101), 0);
                float _5189 = 1.09254801273345947265625 * normal.x;
                vec3 _5219 = max(((((((((_5118.xyz * 0.2820949852466583251953125) + (vec3(_5118.w, _5125.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5125.zw, _5132.x) * (0.48860299587249755859375 * normal.z))) + (_5132.yzw * (0.48860299587249755859375 * normal.x))) + (_5139.xyz * (_5189 * normal.y))) + (vec3(_5139.w, _5146.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5146.zw, _5153.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5153.yzw * (_5189 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5113 + 6, _5101), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5224 = (_5068 * _5036) + _5064;
                int _5220;
                if (draw.probeGrid.z > 0.5)
                {
                    _5220 = ((_5036 * _5040) - 1) - _5224;
                }
                else
                {
                    _5220 = _5224;
                }
                int _5232 = _5070 * 7;
                vec4 _5237 = texelFetch(garnet_sampler11, ivec2(_5232, _5220), 0);
                vec4 _5244 = texelFetch(garnet_sampler11, ivec2(_5232 + 1, _5220), 0);
                vec4 _5251 = texelFetch(garnet_sampler11, ivec2(_5232 + 2, _5220), 0);
                vec4 _5258 = texelFetch(garnet_sampler11, ivec2(_5232 + 3, _5220), 0);
                vec4 _5265 = texelFetch(garnet_sampler11, ivec2(_5232 + 4, _5220), 0);
                vec4 _5272 = texelFetch(garnet_sampler11, ivec2(_5232 + 5, _5220), 0);
                float _5308 = 1.09254801273345947265625 * normal.x;
                vec3 _5338 = max(((((((((_5237.xyz * 0.2820949852466583251953125) + (vec3(_5237.w, _5244.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5244.zw, _5251.x) * (0.48860299587249755859375 * normal.z))) + (_5251.yzw * (0.48860299587249755859375 * normal.x))) + (_5258.xyz * (_5308 * normal.y))) + (vec3(_5258.w, _5265.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5265.zw, _5272.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5272.yzw * (_5308 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5232 + 6, _5220), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5343 = (_5068 * _5036) + _5072;
                int _5339;
                if (draw.probeGrid.z > 0.5)
                {
                    _5339 = ((_5036 * _5040) - 1) - _5343;
                }
                else
                {
                    _5339 = _5343;
                }
                int _5351 = _5060 * 7;
                vec4 _5356 = texelFetch(garnet_sampler11, ivec2(_5351, _5339), 0);
                vec4 _5363 = texelFetch(garnet_sampler11, ivec2(_5351 + 1, _5339), 0);
                vec4 _5370 = texelFetch(garnet_sampler11, ivec2(_5351 + 2, _5339), 0);
                vec4 _5377 = texelFetch(garnet_sampler11, ivec2(_5351 + 3, _5339), 0);
                vec4 _5384 = texelFetch(garnet_sampler11, ivec2(_5351 + 4, _5339), 0);
                vec4 _5391 = texelFetch(garnet_sampler11, ivec2(_5351 + 5, _5339), 0);
                float _5427 = 1.09254801273345947265625 * normal.x;
                vec3 _5457 = max(((((((((_5356.xyz * 0.2820949852466583251953125) + (vec3(_5356.w, _5363.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5363.zw, _5370.x) * (0.48860299587249755859375 * normal.z))) + (_5370.yzw * (0.48860299587249755859375 * normal.x))) + (_5377.xyz * (_5427 * normal.y))) + (vec3(_5377.w, _5384.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5384.zw, _5391.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5391.yzw * (_5427 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5351 + 6, _5339), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5462 = (_5068 * _5036) + _5072;
                int _5458;
                if (draw.probeGrid.z > 0.5)
                {
                    _5458 = ((_5036 * _5040) - 1) - _5462;
                }
                else
                {
                    _5458 = _5462;
                }
                int _5470 = _5070 * 7;
                vec4 _5475 = texelFetch(garnet_sampler11, ivec2(_5470, _5458), 0);
                vec4 _5482 = texelFetch(garnet_sampler11, ivec2(_5470 + 1, _5458), 0);
                vec4 _5489 = texelFetch(garnet_sampler11, ivec2(_5470 + 2, _5458), 0);
                vec4 _5496 = texelFetch(garnet_sampler11, ivec2(_5470 + 3, _5458), 0);
                vec4 _5503 = texelFetch(garnet_sampler11, ivec2(_5470 + 4, _5458), 0);
                vec4 _5510 = texelFetch(garnet_sampler11, ivec2(_5470 + 5, _5458), 0);
                float _5546 = 1.09254801273345947265625 * normal.x;
                vec3 _5576 = max(((((((((_5475.xyz * 0.2820949852466583251953125) + (vec3(_5475.w, _5482.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5482.zw, _5489.x) * (0.48860299587249755859375 * normal.z))) + (_5489.yzw * (0.48860299587249755859375 * normal.x))) + (_5496.xyz * (_5546 * normal.y))) + (vec3(_5496.w, _5503.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5503.zw, _5510.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5510.yzw * (_5546 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5470 + 6, _5458), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5581 = (_5074 * _5036) + _5064;
                int _5577;
                if (draw.probeGrid.z > 0.5)
                {
                    _5577 = ((_5036 * _5040) - 1) - _5581;
                }
                else
                {
                    _5577 = _5581;
                }
                int _5589 = _5060 * 7;
                vec4 _5594 = texelFetch(garnet_sampler11, ivec2(_5589, _5577), 0);
                vec4 _5601 = texelFetch(garnet_sampler11, ivec2(_5589 + 1, _5577), 0);
                vec4 _5608 = texelFetch(garnet_sampler11, ivec2(_5589 + 2, _5577), 0);
                vec4 _5615 = texelFetch(garnet_sampler11, ivec2(_5589 + 3, _5577), 0);
                vec4 _5622 = texelFetch(garnet_sampler11, ivec2(_5589 + 4, _5577), 0);
                vec4 _5629 = texelFetch(garnet_sampler11, ivec2(_5589 + 5, _5577), 0);
                float _5665 = 1.09254801273345947265625 * normal.x;
                vec3 _5695 = max(((((((((_5594.xyz * 0.2820949852466583251953125) + (vec3(_5594.w, _5601.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5601.zw, _5608.x) * (0.48860299587249755859375 * normal.z))) + (_5608.yzw * (0.48860299587249755859375 * normal.x))) + (_5615.xyz * (_5665 * normal.y))) + (vec3(_5615.w, _5622.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5622.zw, _5629.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5629.yzw * (_5665 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5589 + 6, _5577), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5700 = (_5074 * _5036) + _5064;
                int _5696;
                if (draw.probeGrid.z > 0.5)
                {
                    _5696 = ((_5036 * _5040) - 1) - _5700;
                }
                else
                {
                    _5696 = _5700;
                }
                int _5708 = _5070 * 7;
                vec4 _5713 = texelFetch(garnet_sampler11, ivec2(_5708, _5696), 0);
                vec4 _5720 = texelFetch(garnet_sampler11, ivec2(_5708 + 1, _5696), 0);
                vec4 _5727 = texelFetch(garnet_sampler11, ivec2(_5708 + 2, _5696), 0);
                vec4 _5734 = texelFetch(garnet_sampler11, ivec2(_5708 + 3, _5696), 0);
                vec4 _5741 = texelFetch(garnet_sampler11, ivec2(_5708 + 4, _5696), 0);
                vec4 _5748 = texelFetch(garnet_sampler11, ivec2(_5708 + 5, _5696), 0);
                float _5784 = 1.09254801273345947265625 * normal.x;
                vec3 _5814 = max(((((((((_5713.xyz * 0.2820949852466583251953125) + (vec3(_5713.w, _5720.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5720.zw, _5727.x) * (0.48860299587249755859375 * normal.z))) + (_5727.yzw * (0.48860299587249755859375 * normal.x))) + (_5734.xyz * (_5784 * normal.y))) + (vec3(_5734.w, _5741.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5741.zw, _5748.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5748.yzw * (_5784 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5708 + 6, _5696), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5819 = (_5074 * _5036) + _5072;
                int _5815;
                if (draw.probeGrid.z > 0.5)
                {
                    _5815 = ((_5036 * _5040) - 1) - _5819;
                }
                else
                {
                    _5815 = _5819;
                }
                int _5827 = _5060 * 7;
                vec4 _5832 = texelFetch(garnet_sampler11, ivec2(_5827, _5815), 0);
                vec4 _5839 = texelFetch(garnet_sampler11, ivec2(_5827 + 1, _5815), 0);
                vec4 _5846 = texelFetch(garnet_sampler11, ivec2(_5827 + 2, _5815), 0);
                vec4 _5853 = texelFetch(garnet_sampler11, ivec2(_5827 + 3, _5815), 0);
                vec4 _5860 = texelFetch(garnet_sampler11, ivec2(_5827 + 4, _5815), 0);
                vec4 _5867 = texelFetch(garnet_sampler11, ivec2(_5827 + 5, _5815), 0);
                float _5903 = 1.09254801273345947265625 * normal.x;
                vec3 _5933 = max(((((((((_5832.xyz * 0.2820949852466583251953125) + (vec3(_5832.w, _5839.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5839.zw, _5846.x) * (0.48860299587249755859375 * normal.z))) + (_5846.yzw * (0.48860299587249755859375 * normal.x))) + (_5853.xyz * (_5903 * normal.y))) + (vec3(_5853.w, _5860.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5860.zw, _5867.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5867.yzw * (_5903 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5827 + 6, _5815), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5938 = (_5074 * _5036) + _5072;
                int _5934;
                if (draw.probeGrid.z > 0.5)
                {
                    _5934 = ((_5036 * _5040) - 1) - _5938;
                }
                else
                {
                    _5934 = _5938;
                }
                int _5946 = _5070 * 7;
                vec4 _5951 = texelFetch(garnet_sampler11, ivec2(_5946, _5934), 0);
                vec4 _5958 = texelFetch(garnet_sampler11, ivec2(_5946 + 1, _5934), 0);
                vec4 _5965 = texelFetch(garnet_sampler11, ivec2(_5946 + 2, _5934), 0);
                vec4 _5972 = texelFetch(garnet_sampler11, ivec2(_5946 + 3, _5934), 0);
                vec4 _5979 = texelFetch(garnet_sampler11, ivec2(_5946 + 4, _5934), 0);
                vec4 _5986 = texelFetch(garnet_sampler11, ivec2(_5946 + 5, _5934), 0);
                float _6022 = 1.09254801273345947265625 * normal.x;
                vec3 _6052 = max(((((((((_5951.xyz * 0.2820949852466583251953125) + (vec3(_5951.w, _5958.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5958.zw, _5965.x) * (0.48860299587249755859375 * normal.z))) + (_5965.yzw * (0.48860299587249755859375 * normal.x))) + (_5972.xyz * (_6022 * normal.y))) + (vec3(_5972.w, _5979.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5979.zw, _5986.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5986.yzw * (_6022 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5946 + 6, _5934), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _5089 = vec3(_5079.x);
                vec3 _5095 = vec3(_5079.y);
                probe = mix(mix(mix(_5219, _5338, _5089), mix(_5457, _5576, _5089), _5095), mix(mix(_5695, _5814, _5089), mix(_5933, _6052, _5089), _5095), vec3(_5079.z));
            }
            else
            {
                probe = ((_4986 * _4979.x) + (_4994 * _4979.y)) + (_4976 * _4979.z);
            }
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        vec3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _6275;
                do
                {
                    vec3 _6281 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _6286 = min(min(_6281.x, _6281.y), _6281.z);
                    if (_6286 <= 0.0)
                    {
                        _6275 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _6275 = 1.0;
                        break;
                    }
                    _6275 = clamp(_6286 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_6275 > 0.0)
                {
                    uvec2 _6303 = uvec2(textureSize(garnet_sampler7, 0));
                    vec2 _6310 = vec2(float(_6303.x), float(_6303.y));
                    vec3 _6311;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6311 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6311 = normal;
                    }
                    vec3 _6312;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _6392;
                        do
                        {
                            float _6393;
                            if (abs(_6311.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6311.x < 0.0)
                                {
                                    _6393 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6393 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6393 = _6311.x;
                            }
                            float _6394;
                            if (abs(_6311.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6311.y < 0.0)
                                {
                                    _6394 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6394 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6394 = _6311.y;
                            }
                            float _6395;
                            if (abs(_6311.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6311.z < 0.0)
                                {
                                    _6395 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6395 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6395 = _6311.z;
                            }
                            vec3 _6433 = vec3(_6393, _6394, _6395);
                            vec3 _6438 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _6433, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _6433);
                            float _6443 = min(min(_6438.x, _6438.y), _6438.z);
                            if (_6443 <= 0.0)
                            {
                                _6392 = _6311;
                                break;
                            }
                            vec3 _6449 = (garnet_varying0 + (_6311 * _6443)) - draw.reflectionOrigin.xyz;
                            vec3 _6396;
                            if (dot(_6449, _6449) > 1.0000000133514319600180897396058e-10)
                            {
                                _6396 = normalize(_6449);
                            }
                            else
                            {
                                _6396 = _6311;
                            }
                            _6392 = _6396;
                            break;
                        } while(false);
                        _6312 = _6392;
                    }
                    else
                    {
                        _6312 = _6311;
                    }
                    vec3 _6313;
                    if (abs(_6312.y) < 0.89999997615814208984375)
                    {
                        _6313 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6313 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6345 = normalize(cross(_6313, _6312));
                    float _6348 = roughness * roughness;
                    vec2 _6459;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6493 = abs(_6312);
                        float _6494 = _6493.x;
                        float _6495 = _6493.y;
                        bool _6487;
                        if (_6494 >= _6495)
                        {
                            _6487 = _6494 >= _6493.z;
                        }
                        else
                        {
                            _6487 = false;
                        }
                        int _6488;
                        float _6489;
                        vec2 _6490;
                        if (_6487)
                        {
                            bool _6546 = _6312.x >= 0.0;
                            if (_6546)
                            {
                                _6488 = 0;
                            }
                            else
                            {
                                _6488 = 1;
                            }
                            if (_6546)
                            {
                                _6489 = -_6312.z;
                            }
                            else
                            {
                                _6489 = _6312.z;
                            }
                            _6490 = vec2(_6489, -_6312.y) / vec2(max(_6494, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6504 = _6493.z;
                            if (_6495 >= _6504)
                            {
                                bool _6527 = _6312.y >= 0.0;
                                if (_6527)
                                {
                                    _6488 = 2;
                                }
                                else
                                {
                                    _6488 = 3;
                                }
                                if (_6527)
                                {
                                    _6489 = _6312.z;
                                }
                                else
                                {
                                    _6489 = -_6312.z;
                                }
                                _6490 = vec2(_6312.x, _6489) / vec2(max(_6495, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6508 = _6312.z >= 0.0;
                                if (_6508)
                                {
                                    _6488 = 4;
                                }
                                else
                                {
                                    _6488 = 5;
                                }
                                if (_6508)
                                {
                                    _6489 = _6312.x;
                                }
                                else
                                {
                                    _6489 = -_6312.x;
                                }
                                _6490 = vec2(_6489, -_6312.y) / vec2(max(_6504, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6566 = vec2(0.5) / max(_6310 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6582 = (clamp((_6490 * 0.5) + vec2(0.5), _6566, vec2(1.0) - _6566) + vec2(float(_6488 - 3 * (_6488 / 3)), float(_6488 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6584 = _6582.y;
                        _6459 = vec2(_6582.x, mix(_6584, 1.0 - _6584, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6483 = acos(clamp(_6312.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6459 = vec2(fract(atan(_6312.z, _6312.x) * 0.15915493667125701904296875), mix(_6483, 1.0 - _6483, draw.environment.data[21].w));
                    }
                    vec3 _6351 = _6345 * _6348;
                    vec3 _6354 = normalize(_6312 + _6351);
                    vec2 _6588;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6622 = abs(_6354);
                        float _6623 = _6622.x;
                        float _6624 = _6622.y;
                        bool _6616;
                        if (_6623 >= _6624)
                        {
                            _6616 = _6623 >= _6622.z;
                        }
                        else
                        {
                            _6616 = false;
                        }
                        int _6617;
                        float _6618;
                        vec2 _6619;
                        if (_6616)
                        {
                            bool _6675 = _6354.x >= 0.0;
                            if (_6675)
                            {
                                _6617 = 0;
                            }
                            else
                            {
                                _6617 = 1;
                            }
                            if (_6675)
                            {
                                _6618 = -_6354.z;
                            }
                            else
                            {
                                _6618 = _6354.z;
                            }
                            _6619 = vec2(_6618, -_6354.y) / vec2(max(_6623, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6633 = _6622.z;
                            if (_6624 >= _6633)
                            {
                                bool _6656 = _6354.y >= 0.0;
                                if (_6656)
                                {
                                    _6617 = 2;
                                }
                                else
                                {
                                    _6617 = 3;
                                }
                                if (_6656)
                                {
                                    _6618 = _6354.z;
                                }
                                else
                                {
                                    _6618 = -_6354.z;
                                }
                                _6619 = vec2(_6354.x, _6618) / vec2(max(_6624, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6637 = _6354.z >= 0.0;
                                if (_6637)
                                {
                                    _6617 = 4;
                                }
                                else
                                {
                                    _6617 = 5;
                                }
                                if (_6637)
                                {
                                    _6618 = _6354.x;
                                }
                                else
                                {
                                    _6618 = -_6354.x;
                                }
                                _6619 = vec2(_6618, -_6354.y) / vec2(max(_6633, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6695 = vec2(0.5) / max(_6310 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6711 = (clamp((_6619 * 0.5) + vec2(0.5), _6695, vec2(1.0) - _6695) + vec2(float(_6617 - 3 * (_6617 / 3)), float(_6617 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6713 = _6711.y;
                        _6588 = vec2(_6711.x, mix(_6713, 1.0 - _6713, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6612 = acos(clamp(_6354.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6588 = vec2(fract(atan(_6354.z, _6354.x) * 0.15915493667125701904296875), mix(_6612, 1.0 - _6612, draw.environment.data[21].w));
                    }
                    vec3 _6358 = normalize(_6312 - _6351);
                    vec2 _6717;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6751 = abs(_6358);
                        float _6752 = _6751.x;
                        float _6753 = _6751.y;
                        bool _6745;
                        if (_6752 >= _6753)
                        {
                            _6745 = _6752 >= _6751.z;
                        }
                        else
                        {
                            _6745 = false;
                        }
                        int _6746;
                        float _6747;
                        vec2 _6748;
                        if (_6745)
                        {
                            bool _6804 = _6358.x >= 0.0;
                            if (_6804)
                            {
                                _6746 = 0;
                            }
                            else
                            {
                                _6746 = 1;
                            }
                            if (_6804)
                            {
                                _6747 = -_6358.z;
                            }
                            else
                            {
                                _6747 = _6358.z;
                            }
                            _6748 = vec2(_6747, -_6358.y) / vec2(max(_6752, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6762 = _6751.z;
                            if (_6753 >= _6762)
                            {
                                bool _6785 = _6358.y >= 0.0;
                                if (_6785)
                                {
                                    _6746 = 2;
                                }
                                else
                                {
                                    _6746 = 3;
                                }
                                if (_6785)
                                {
                                    _6747 = _6358.z;
                                }
                                else
                                {
                                    _6747 = -_6358.z;
                                }
                                _6748 = vec2(_6358.x, _6747) / vec2(max(_6753, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6766 = _6358.z >= 0.0;
                                if (_6766)
                                {
                                    _6746 = 4;
                                }
                                else
                                {
                                    _6746 = 5;
                                }
                                if (_6766)
                                {
                                    _6747 = _6358.x;
                                }
                                else
                                {
                                    _6747 = -_6358.x;
                                }
                                _6748 = vec2(_6747, -_6358.y) / vec2(max(_6762, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6824 = vec2(0.5) / max(_6310 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6840 = (clamp((_6748 * 0.5) + vec2(0.5), _6824, vec2(1.0) - _6824) + vec2(float(_6746 - 3 * (_6746 / 3)), float(_6746 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6842 = _6840.y;
                        _6717 = vec2(_6840.x, mix(_6842, 1.0 - _6842, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6741 = acos(clamp(_6358.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6717 = vec2(fract(atan(_6358.z, _6358.x) * 0.15915493667125701904296875), mix(_6741, 1.0 - _6741, draw.environment.data[21].w));
                    }
                    vec3 _6361 = cross(_6312, _6345) * _6348;
                    vec3 _6364 = normalize(_6312 + _6361);
                    vec2 _6846;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6880 = abs(_6364);
                        float _6881 = _6880.x;
                        float _6882 = _6880.y;
                        bool _6874;
                        if (_6881 >= _6882)
                        {
                            _6874 = _6881 >= _6880.z;
                        }
                        else
                        {
                            _6874 = false;
                        }
                        int _6875;
                        float _6876;
                        vec2 _6877;
                        if (_6874)
                        {
                            bool _6933 = _6364.x >= 0.0;
                            if (_6933)
                            {
                                _6875 = 0;
                            }
                            else
                            {
                                _6875 = 1;
                            }
                            if (_6933)
                            {
                                _6876 = -_6364.z;
                            }
                            else
                            {
                                _6876 = _6364.z;
                            }
                            _6877 = vec2(_6876, -_6364.y) / vec2(max(_6881, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6891 = _6880.z;
                            if (_6882 >= _6891)
                            {
                                bool _6914 = _6364.y >= 0.0;
                                if (_6914)
                                {
                                    _6875 = 2;
                                }
                                else
                                {
                                    _6875 = 3;
                                }
                                if (_6914)
                                {
                                    _6876 = _6364.z;
                                }
                                else
                                {
                                    _6876 = -_6364.z;
                                }
                                _6877 = vec2(_6364.x, _6876) / vec2(max(_6882, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6895 = _6364.z >= 0.0;
                                if (_6895)
                                {
                                    _6875 = 4;
                                }
                                else
                                {
                                    _6875 = 5;
                                }
                                if (_6895)
                                {
                                    _6876 = _6364.x;
                                }
                                else
                                {
                                    _6876 = -_6364.x;
                                }
                                _6877 = vec2(_6876, -_6364.y) / vec2(max(_6891, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6953 = vec2(0.5) / max(_6310 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6969 = (clamp((_6877 * 0.5) + vec2(0.5), _6953, vec2(1.0) - _6953) + vec2(float(_6875 - 3 * (_6875 / 3)), float(_6875 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6971 = _6969.y;
                        _6846 = vec2(_6969.x, mix(_6971, 1.0 - _6971, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6870 = acos(clamp(_6364.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6846 = vec2(fract(atan(_6364.z, _6364.x) * 0.15915493667125701904296875), mix(_6870, 1.0 - _6870, draw.environment.data[21].w));
                    }
                    vec3 _6369 = normalize(_6312 - _6361);
                    vec2 _6975;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7009 = abs(_6369);
                        float _7010 = _7009.x;
                        float _7011 = _7009.y;
                        bool _7003;
                        if (_7010 >= _7011)
                        {
                            _7003 = _7010 >= _7009.z;
                        }
                        else
                        {
                            _7003 = false;
                        }
                        int _7004;
                        float _7005;
                        vec2 _7006;
                        if (_7003)
                        {
                            bool _7062 = _6369.x >= 0.0;
                            if (_7062)
                            {
                                _7004 = 0;
                            }
                            else
                            {
                                _7004 = 1;
                            }
                            if (_7062)
                            {
                                _7005 = -_6369.z;
                            }
                            else
                            {
                                _7005 = _6369.z;
                            }
                            _7006 = vec2(_7005, -_6369.y) / vec2(max(_7010, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7020 = _7009.z;
                            if (_7011 >= _7020)
                            {
                                bool _7043 = _6369.y >= 0.0;
                                if (_7043)
                                {
                                    _7004 = 2;
                                }
                                else
                                {
                                    _7004 = 3;
                                }
                                if (_7043)
                                {
                                    _7005 = _6369.z;
                                }
                                else
                                {
                                    _7005 = -_6369.z;
                                }
                                _7006 = vec2(_6369.x, _7005) / vec2(max(_7011, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7024 = _6369.z >= 0.0;
                                if (_7024)
                                {
                                    _7004 = 4;
                                }
                                else
                                {
                                    _7004 = 5;
                                }
                                if (_7024)
                                {
                                    _7005 = _6369.x;
                                }
                                else
                                {
                                    _7005 = -_6369.x;
                                }
                                _7006 = vec2(_7005, -_6369.y) / vec2(max(_7020, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7082 = vec2(0.5) / max(_6310 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7098 = (clamp((_7006 * 0.5) + vec2(0.5), _7082, vec2(1.0) - _7082) + vec2(float(_7004 - 3 * (_7004 / 3)), float(_7004 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7100 = _7098.y;
                        _6975 = vec2(_7098.x, mix(_7100, 1.0 - _7100, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6999 = acos(clamp(_6369.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6975 = vec2(fract(atan(_6369.z, _6369.x) * 0.15915493667125701904296875), mix(_6999, 1.0 - _6999, draw.environment.data[21].w));
                    }
                    vec3 _6373 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(textureLod(garnet_sampler7, _6459, 0.0).xyz, (((textureLod(garnet_sampler7, _6588, 0.0).xyz + textureLod(garnet_sampler7, _6717, 0.0).xyz) + textureLod(garnet_sampler7, _6846, 0.0).xyz) + textureLod(garnet_sampler7, _6975, 0.0).xyz) * 0.25, vec3(_6348 * 0.800000011920928955078125)) * (_6373 + ((max(vec3(1.0 - roughness), _6373) - _6373) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _6275));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_6275 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    vec3 _7104;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7104 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7104 = normal;
                    }
                    vec3 _7105;
                    if (abs(_7104.y) < 0.89999997615814208984375)
                    {
                        _7105 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7105 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7126 = normalize(cross(_7105, _7104));
                    float _7129 = roughness * roughness;
                    float _7201 = acos(clamp(_7104.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7136 = _7126 * _7129;
                    vec3 _7139 = normalize(_7104 + _7136);
                    float _7215 = acos(clamp(_7139.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7147 = normalize(_7104 - _7136);
                    float _7229 = acos(clamp(_7147.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7154 = cross(_7104, _7126) * _7129;
                    vec3 _7157 = normalize(_7104 + _7154);
                    float _7243 = acos(clamp(_7157.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7166 = normalize(_7104 - _7154);
                    float _7257 = acos(clamp(_7166.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7174 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _7189 = mix(texture(garnet_sampler7, vec2(fract(atan(_7104.z, _7104.x) * 0.15915493667125701904296875), mix(_7201, 1.0 - _7201, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_7139.z, _7139.x) * 0.15915493667125701904296875), mix(_7215, 1.0 - _7215, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_7147.z, _7147.x) * 0.15915493667125701904296875), mix(_7229, 1.0 - _7229, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7157.z, _7157.x) * 0.15915493667125701904296875), mix(_7243, 1.0 - _7243, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7166.z, _7166.x) * 0.15915493667125701904296875), mix(_7257, 1.0 - _7257, draw.environment.data[21].w))).xyz) * 0.25, vec3(_7129 * 0.800000011920928955078125)) * (_7174 + ((max(vec3(1.0 - roughness), _7174) - _7174) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_7189 * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _6275)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    vec3 _6117;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6117 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6117 = normal;
                    }
                    vec3 _6118;
                    if (abs(_6117.y) < 0.89999997615814208984375)
                    {
                        _6118 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6118 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6139 = normalize(cross(_6118, _6117));
                    float _6142 = roughness * roughness;
                    float _6214 = acos(clamp(_6117.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6149 = _6139 * _6142;
                    vec3 _6152 = normalize(_6117 + _6149);
                    float _6228 = acos(clamp(_6152.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6160 = normalize(_6117 - _6149);
                    float _6242 = acos(clamp(_6160.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6167 = cross(_6117, _6139) * _6142;
                    vec3 _6170 = normalize(_6117 + _6167);
                    float _6256 = acos(clamp(_6170.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6179 = normalize(_6117 - _6167);
                    float _6270 = acos(clamp(_6179.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6187 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _6202 = mix(texture(garnet_sampler7, vec2(fract(atan(_6117.z, _6117.x) * 0.15915493667125701904296875), mix(_6214, 1.0 - _6214, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_6152.z, _6152.x) * 0.15915493667125701904296875), mix(_6228, 1.0 - _6228, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_6160.z, _6160.x) * 0.15915493667125701904296875), mix(_6242, 1.0 - _6242, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6170.z, _6170.x) * 0.15915493667125701904296875), mix(_6256, 1.0 - _6256, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6179.z, _6179.x) * 0.15915493667125701904296875), mix(_6270, 1.0 - _6270, draw.environment.data[21].w))).xyz) * 0.25, vec3(_6142 * 0.800000011920928955078125)) * (_6187 + ((max(vec3(1.0 - roughness), _6187) - _6187) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected = reflected_2 + ((_6202 * draw.environment.data[21].z) * ambientOcclusion);
                }
                else
                {
                    reflected = reflected_2;
                }
            }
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
            vec3 _2612 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9183).xyz;
            uvec2 _7837 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _7846;
            do
            {
                vec3 _7854 = abs(_2612);
                float _7855 = _7854.x;
                float _7856 = _7854.y;
                bool _7847;
                if (_7855 >= _7856)
                {
                    _7847 = _7855 >= _7854.z;
                }
                else
                {
                    _7847 = false;
                }
                int _7848;
                float _7849;
                vec3 _7850;
                if (_7847)
                {
                    bool _7901 = _2612.x >= 0.0;
                    if (_7901)
                    {
                        _7848 = 0;
                    }
                    else
                    {
                        _7848 = 1;
                    }
                    if (_7901)
                    {
                        _7849 = _2612.z;
                    }
                    else
                    {
                        _7849 = -_2612.z;
                    }
                    _7850 = vec3(_7849, _2612.y, _7855);
                }
                else
                {
                    float _7865 = _7854.z;
                    if (_7856 >= _7865)
                    {
                        bool _7884 = _2612.y >= 0.0;
                        if (_7884)
                        {
                            _7848 = 2;
                        }
                        else
                        {
                            _7848 = 3;
                        }
                        if (_7884)
                        {
                            _7849 = -_2612.z;
                        }
                        else
                        {
                            _7849 = _2612.z;
                        }
                        _7850 = vec3(-_2612.x, _7849, _7856);
                    }
                    else
                    {
                        bool _7869 = _2612.z >= 0.0;
                        if (_7869)
                        {
                            _7848 = 4;
                        }
                        else
                        {
                            _7848 = 5;
                        }
                        if (_7869)
                        {
                            _7849 = -_2612.x;
                        }
                        else
                        {
                            _7849 = _2612.x;
                        }
                        _7850 = vec3(_7849, _2612.y, _7865);
                    }
                }
                vec4 _7975 = vec4(_9183, _9183, _9183, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _7916 = _7975.w;
                vec4 _7994 = vec4(_9183, _9183, _9183, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _7918 = _7994.w;
                if (_7850.z < _7916)
                {
                    _7847 = true;
                }
                else
                {
                    _7847 = _7850.z > _7918;
                }
                if (_7847)
                {
                    _7846 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _7929 = vec2(1.5, 1.0) / vec2(float(_7837.x), float(_7837.y));
                _7846 = vec3((clamp(((_7850.xy * vec2(0.5, -0.5)) / vec2(_7850.z)) + vec2(0.5), _7929, vec2(1.0) - _7929) + vec2(float(_7848 - 3 * (_7848 / 3)), float(_7848 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_7918 / (_7918 - _7916)) * (1.0 - (_7916 / _7850.z)));
                break;
            } while(false);
            vec2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = vec2(_7846.x, 1.0 - _7846.y);
            }
            else
            {
                _43 = _7846.xy;
            }
            if ((_7846.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _43, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _7341 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _7345 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _7349 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _7356 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _7363 = vec2(float(_7356.x), float(_7356.y));
                float _7365;
                do
                {
                    int _7379 = int(draw.cascadeShadow.data[13].x);
                    if (_7379 < 2)
                    {
                        _7365 = 1.0;
                        break;
                    }
                    int _7366 = 0;
                    int _7367;
                    mat4 _7368;
                    bool _7369;
                    float _7370;
                    bool _7371;
                    bool _7372;
                    bool _7373;
                    for (;;)
                    {
                        if (!(_7366 < 3))
                        {
                            _7367 = -1;
                            _7370 = 0.0;
                            break;
                        }
                        if (_7366 >= _7379)
                        {
                            _7367 = -1;
                            _7370 = 0.0;
                            break;
                        }
                        if (_7366 == 0)
                        {
                            _7368 = _7341;
                        }
                        else
                        {
                            if (_7366 == 1)
                            {
                                _7368 = _7345;
                            }
                            else
                            {
                                _7368 = _7349;
                            }
                        }
                        vec4 _7407 = vec4(garnet_varying0, 1.0) * _7368;
                        float _7409 = _7407.w;
                        vec3 _7411 = _7407.xyz / vec3(_7409);
                        if (_7409 > 0.0)
                        {
                            _7369 = abs(_7411.x) <= 1.0;
                        }
                        else
                        {
                            _7369 = false;
                        }
                        if (_7369)
                        {
                            _7371 = abs(_7411.y) <= 1.0;
                        }
                        else
                        {
                            _7371 = false;
                        }
                        if (_7371)
                        {
                            _7372 = _7411.z >= 0.0;
                        }
                        else
                        {
                            _7372 = false;
                        }
                        if (_7372)
                        {
                            _7373 = _7411.z <= 1.0;
                        }
                        else
                        {
                            _7373 = false;
                        }
                        if (_7373)
                        {
                            _7367 = _7366;
                            _7370 = max(abs(_7411.x), abs(_7411.y));
                            break;
                        }
                        _7366++;
                        continue;
                    }
                    if (_7367 < 0)
                    {
                        _7365 = 1.0;
                        break;
                    }
                    float _7459 = draw.cascadeShadow.data[14].z / float(_7379);
                    bool _7461 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_7367 == 0)
                    {
                        _7368 = _7341;
                    }
                    else
                    {
                        if (_7367 == 1)
                        {
                            _7368 = _7345;
                        }
                        else
                        {
                            _7368 = _7349;
                        }
                    }
                    vec4 _7479 = vec4(draw.cascadeShadow.data[14].x + (float(_7367) * _7459), draw.cascadeShadow.data[14].y, _7459, draw.cascadeShadow.data[14].w);
                    float _7517;
                    do
                    {
                        vec4 _7530 = vec4(garnet_varying0, 1.0) * _7368;
                        float _7532 = _7530.w;
                        vec3 _7518 = _7530.xyz / vec3(_7532);
                        bool _7519;
                        if (_7532 <= 0.0)
                        {
                            _7519 = true;
                        }
                        else
                        {
                            _7519 = abs(_7518.x) > 1.0;
                        }
                        if (_7519)
                        {
                            _7519 = true;
                        }
                        else
                        {
                            _7519 = abs(_7518.y) > 1.0;
                        }
                        if (_7519)
                        {
                            _7519 = true;
                        }
                        else
                        {
                            _7519 = _7518.z < 0.0;
                        }
                        if (_7519)
                        {
                            _7519 = true;
                        }
                        else
                        {
                            _7519 = _7518.z > 1.0;
                        }
                        if (_7519)
                        {
                            _7517 = 1.0;
                            break;
                        }
                        vec3 _7568 = _7518;
                        vec2 _7572 = (_7568.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9126 = _7568;
                        _9126.x = _7572.x;
                        _9126.y = _7572.y;
                        _7518 = _9126;
                        vec2 _7578 = _7479.zw * _7363;
                        int _7520;
                        if (_7461)
                        {
                            _7520 = 1;
                        }
                        else
                        {
                            _7520 = 0;
                        }
                        int _7583 = -_7520;
                        int _7521 = _7583;
                        float _7522 = 0.0;
                        float _7525;
                        for (;;)
                        {
                            if (!(_7521 <= _7520))
                            {
                                break;
                            }
                            int _7523 = _7583;
                            for (;;)
                            {
                                if (!(_7523 <= _7520))
                                {
                                    break;
                                }
                                vec2 _7616 = _7479.xy + (clamp((_7518.xy * _7578) + vec2(float(_7523), float(_7521)), vec2(0.5), _7578 - vec2(0.5)) / _7363);
                                float _7618 = _7616.y;
                                _7616.y = mix(_7618, 1.0 - _7618, draw.options.z);
                                if ((_7518.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7616, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7525 = 1.0;
                                }
                                else
                                {
                                    _7525 = 0.0;
                                }
                                _7523++;
                                _7522 += _7525;
                                continue;
                            }
                            _7521++;
                            continue;
                        }
                        float _7649 = _7522;
                        if (_7520 == 1)
                        {
                            _7522 = 9.0;
                        }
                        else
                        {
                            _7522 = 1.0;
                        }
                        _7517 = 1.0 - ((draw.cascadeShadow.data[13].z * _7649) / _7522);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _7369 = (_7367 + 1) < _7379;
                    }
                    else
                    {
                        _7369 = false;
                    }
                    if (_7369)
                    {
                        float _7496 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7370);
                        if (_7496 > 0.0)
                        {
                            int _7500 = _7367 + 1;
                            mat4 _7374;
                            if (_7500 == 1)
                            {
                                _7374 = _7345;
                            }
                            else
                            {
                                _7374 = _7349;
                            }
                            vec4 _7508 = vec4(draw.cascadeShadow.data[14].x + (float(_7500) * _7459), draw.cascadeShadow.data[14].y, _7459, draw.cascadeShadow.data[14].w);
                            float _7665;
                            do
                            {
                                vec4 _7678 = vec4(garnet_varying0, 1.0) * _7374;
                                float _7680 = _7678.w;
                                vec3 _7666 = _7678.xyz / vec3(_7680);
                                bool _7667;
                                if (_7680 <= 0.0)
                                {
                                    _7667 = true;
                                }
                                else
                                {
                                    _7667 = abs(_7666.x) > 1.0;
                                }
                                if (_7667)
                                {
                                    _7667 = true;
                                }
                                else
                                {
                                    _7667 = abs(_7666.y) > 1.0;
                                }
                                if (_7667)
                                {
                                    _7667 = true;
                                }
                                else
                                {
                                    _7667 = _7666.z < 0.0;
                                }
                                if (_7667)
                                {
                                    _7667 = true;
                                }
                                else
                                {
                                    _7667 = _7666.z > 1.0;
                                }
                                if (_7667)
                                {
                                    _7665 = 1.0;
                                    break;
                                }
                                vec3 _7716 = _7666;
                                vec2 _7720 = (_7716.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9132 = _7716;
                                _9132.x = _7720.x;
                                _9132.y = _7720.y;
                                _7666 = _9132;
                                vec2 _7726 = _7508.zw * _7363;
                                int _7668;
                                if (_7461)
                                {
                                    _7668 = 1;
                                }
                                else
                                {
                                    _7668 = 0;
                                }
                                int _7731 = -_7668;
                                int _7669 = _7731;
                                float _7670 = 0.0;
                                float _7673;
                                for (;;)
                                {
                                    if (!(_7669 <= _7668))
                                    {
                                        break;
                                    }
                                    int _7671 = _7731;
                                    for (;;)
                                    {
                                        if (!(_7671 <= _7668))
                                        {
                                            break;
                                        }
                                        vec2 _7764 = _7508.xy + (clamp((_7666.xy * _7726) + vec2(float(_7671), float(_7669)), vec2(0.5), _7726 - vec2(0.5)) / _7363);
                                        float _7766 = _7764.y;
                                        _7764.y = mix(_7766, 1.0 - _7766, draw.options.z);
                                        if ((_7666.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7764, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7673 = 1.0;
                                        }
                                        else
                                        {
                                            _7673 = 0.0;
                                        }
                                        _7671++;
                                        _7670 += _7673;
                                        continue;
                                    }
                                    _7669++;
                                    continue;
                                }
                                float _7797 = _7670;
                                if (_7668 == 1)
                                {
                                    _7670 = 9.0;
                                }
                                else
                                {
                                    _7670 = 1.0;
                                }
                                _7665 = 1.0 - ((draw.cascadeShadow.data[13].z * _7797) / _7670);
                                break;
                            } while(false);
                            _7365 = mix(_7517, _7665, _7496);
                            break;
                        }
                    }
                    _7365 = _7517;
                    break;
                } while(false);
                blocked = _7365;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _3351 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _3353 = _3351.w;
                    vec3 q = _3351.xyz / vec3(_3353);
                    if (_3353 > 0.0)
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
                        vec2 _7266 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _7261;
                        if (draw.options.z > 0.0)
                        {
                            _7261 = vec2(_7266.x, 1.0 - _7266.y);
                        }
                        else
                        {
                            _7261 = _7266;
                        }
                        uvec2 _7285 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3416 = vec2(1.0) / vec2(float(_7285.x), float(_7285.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3426 = -radius;
                        y = _3426;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3426;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7261 + (vec2(float(x), float(y)) * _3416), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _7998;
        float _8048;
        vec3 _8049;
        bool _8050;
        int _8051;
        float _8056;
        vec3 _8228;
        bool _8229;
        int _8230;
        float _8231;
        vec3 _8232;
        float _8449;
        int _8451;
        mat4 _8452;
        bool _8453;
        float _8454;
        bool _8455;
        bool _8456;
        bool _8457;
        mat4 _8458;
        float _8601;
        bool _8603;
        int _8604;
        float _8609;
        float _8749;
        bool _8751;
        int _8752;
        float _8757;
        vec3 _8897;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _3509 = 2 * radius;
            int _3510 = 4 + _3509;
            bool _3514 = draw.environment.data[_3510].w > 0.0;
            if (_3514)
            {
                toLight = draw.environment.data[_3510].xyz - garnet_varying0;
            }
            else
            {
                toLight = draw.environment.data[_3510].xyz;
            }
            float _3525 = max(length(toLight), 9.9999999747524270787835121154785e-07);
            if (_3514)
            {
                gain = max(1.0 - (_3525 / draw.environment.data[_3510].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _3543 = 5 + _3509;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _7998 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3543].w, dot(-(toLight / vec3(_3525)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _7998 = 1.0;
            }
            float gain_1 = gain * _7998;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_3510].w == 0.0;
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
                    caster = _3514;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_3510].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9183).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _3630 = slot + 5;
            if (draw.boundShadow.data[_3630].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3630].z == 5.0;
            }
            if (_47)
            {
                mat4 _8425 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _8429 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _8433 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _8440 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _8447 = vec2(float(_8440.x), float(_8440.y));
                do
                {
                    int _8463 = int(draw.cascadeShadow.data[13].x);
                    if (_8463 < 2)
                    {
                        _8449 = 1.0;
                        break;
                    }
                    int _8450 = 0;
                    for (;;)
                    {
                        if (!(_8450 < 3))
                        {
                            _8451 = -1;
                            _8454 = 0.0;
                            break;
                        }
                        if (_8450 >= _8463)
                        {
                            _8451 = -1;
                            _8454 = 0.0;
                            break;
                        }
                        if (_8450 == 0)
                        {
                            _8452 = _8425;
                        }
                        else
                        {
                            if (_8450 == 1)
                            {
                                _8452 = _8429;
                            }
                            else
                            {
                                _8452 = _8433;
                            }
                        }
                        vec4 _8491 = vec4(garnet_varying0, 1.0) * _8452;
                        float _8493 = _8491.w;
                        vec3 _8495 = _8491.xyz / vec3(_8493);
                        if (_8493 > 0.0)
                        {
                            _8453 = abs(_8495.x) <= 1.0;
                        }
                        else
                        {
                            _8453 = false;
                        }
                        if (_8453)
                        {
                            _8455 = abs(_8495.y) <= 1.0;
                        }
                        else
                        {
                            _8455 = false;
                        }
                        if (_8455)
                        {
                            _8456 = _8495.z >= 0.0;
                        }
                        else
                        {
                            _8456 = false;
                        }
                        if (_8456)
                        {
                            _8457 = _8495.z <= 1.0;
                        }
                        else
                        {
                            _8457 = false;
                        }
                        if (_8457)
                        {
                            _8451 = _8450;
                            _8454 = max(abs(_8495.x), abs(_8495.y));
                            break;
                        }
                        _8450++;
                        continue;
                    }
                    if (_8451 < 0)
                    {
                        _8449 = 1.0;
                        break;
                    }
                    float _8543 = draw.cascadeShadow.data[14].z / float(_8463);
                    bool _8545 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_8451 == 0)
                    {
                        _8452 = _8425;
                    }
                    else
                    {
                        if (_8451 == 1)
                        {
                            _8452 = _8429;
                        }
                        else
                        {
                            _8452 = _8433;
                        }
                    }
                    vec4 _8563 = vec4(draw.cascadeShadow.data[14].x + (float(_8451) * _8543), draw.cascadeShadow.data[14].y, _8543, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _8614 = vec4(garnet_varying0, 1.0) * _8452;
                        float _8616 = _8614.w;
                        vec3 _8602 = _8614.xyz / vec3(_8616);
                        if (_8616 <= 0.0)
                        {
                            _8603 = true;
                        }
                        else
                        {
                            _8603 = abs(_8602.x) > 1.0;
                        }
                        if (_8603)
                        {
                            _8603 = true;
                        }
                        else
                        {
                            _8603 = abs(_8602.y) > 1.0;
                        }
                        if (_8603)
                        {
                            _8603 = true;
                        }
                        else
                        {
                            _8603 = _8602.z < 0.0;
                        }
                        if (_8603)
                        {
                            _8603 = true;
                        }
                        else
                        {
                            _8603 = _8602.z > 1.0;
                        }
                        if (_8603)
                        {
                            _8601 = 1.0;
                            break;
                        }
                        vec3 _8652 = _8602;
                        vec2 _8656 = (_8652.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9172 = _8652;
                        _9172.x = _8656.x;
                        _9172.y = _8656.y;
                        _8602 = _9172;
                        vec2 _8662 = _8563.zw * _8447;
                        if (_8545)
                        {
                            _8604 = 1;
                        }
                        else
                        {
                            _8604 = 0;
                        }
                        int _8667 = -_8604;
                        int _8605 = _8667;
                        float _8606 = 0.0;
                        for (;;)
                        {
                            if (!(_8605 <= _8604))
                            {
                                break;
                            }
                            int _8607 = _8667;
                            for (;;)
                            {
                                if (!(_8607 <= _8604))
                                {
                                    break;
                                }
                                vec2 _8700 = _8563.xy + (clamp((_8602.xy * _8662) + vec2(float(_8607), float(_8605)), vec2(0.5), _8662 - vec2(0.5)) / _8447);
                                float _8702 = _8700.y;
                                _8700.y = mix(_8702, 1.0 - _8702, draw.options.z);
                                if ((_8602.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8700, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8609 = 1.0;
                                }
                                else
                                {
                                    _8609 = 0.0;
                                }
                                _8607++;
                                _8606 += _8609;
                                continue;
                            }
                            _8605++;
                            continue;
                        }
                        float _8733 = _8606;
                        if (_8604 == 1)
                        {
                            _8606 = 9.0;
                        }
                        else
                        {
                            _8606 = 1.0;
                        }
                        _8601 = 1.0 - ((draw.cascadeShadow.data[13].z * _8733) / _8606);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _8453 = (_8451 + 1) < _8463;
                    }
                    else
                    {
                        _8453 = false;
                    }
                    if (_8453)
                    {
                        float _8580 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8454);
                        if (_8580 > 0.0)
                        {
                            int _8584 = _8451 + 1;
                            if (_8584 == 1)
                            {
                                _8458 = _8429;
                            }
                            else
                            {
                                _8458 = _8433;
                            }
                            vec4 _8592 = vec4(draw.cascadeShadow.data[14].x + (float(_8584) * _8543), draw.cascadeShadow.data[14].y, _8543, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _8762 = vec4(garnet_varying0, 1.0) * _8458;
                                float _8764 = _8762.w;
                                vec3 _8750 = _8762.xyz / vec3(_8764);
                                if (_8764 <= 0.0)
                                {
                                    _8751 = true;
                                }
                                else
                                {
                                    _8751 = abs(_8750.x) > 1.0;
                                }
                                if (_8751)
                                {
                                    _8751 = true;
                                }
                                else
                                {
                                    _8751 = abs(_8750.y) > 1.0;
                                }
                                if (_8751)
                                {
                                    _8751 = true;
                                }
                                else
                                {
                                    _8751 = _8750.z < 0.0;
                                }
                                if (_8751)
                                {
                                    _8751 = true;
                                }
                                else
                                {
                                    _8751 = _8750.z > 1.0;
                                }
                                if (_8751)
                                {
                                    _8749 = 1.0;
                                    break;
                                }
                                vec3 _8800 = _8750;
                                vec2 _8804 = (_8800.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9178 = _8800;
                                _9178.x = _8804.x;
                                _9178.y = _8804.y;
                                _8750 = _9178;
                                vec2 _8810 = _8592.zw * _8447;
                                if (_8545)
                                {
                                    _8752 = 1;
                                }
                                else
                                {
                                    _8752 = 0;
                                }
                                int _8815 = -_8752;
                                int _8753 = _8815;
                                float _8754 = 0.0;
                                for (;;)
                                {
                                    if (!(_8753 <= _8752))
                                    {
                                        break;
                                    }
                                    int _8755 = _8815;
                                    for (;;)
                                    {
                                        if (!(_8755 <= _8752))
                                        {
                                            break;
                                        }
                                        vec2 _8848 = _8592.xy + (clamp((_8750.xy * _8810) + vec2(float(_8755), float(_8753)), vec2(0.5), _8810 - vec2(0.5)) / _8447);
                                        float _8850 = _8848.y;
                                        _8848.y = mix(_8850, 1.0 - _8850, draw.options.z);
                                        if ((_8750.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8848, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8757 = 1.0;
                                        }
                                        else
                                        {
                                            _8757 = 0.0;
                                        }
                                        _8755++;
                                        _8754 += _8757;
                                        continue;
                                    }
                                    _8753++;
                                    continue;
                                }
                                float _8881 = _8754;
                                if (_8752 == 1)
                                {
                                    _8754 = 9.0;
                                }
                                else
                                {
                                    _8754 = 1.0;
                                }
                                _8749 = 1.0 - ((draw.cascadeShadow.data[13].z * _8881) / _8754);
                                break;
                            } while(false);
                            _8449 = mix(_8601, _8749, _8580);
                            break;
                        }
                    }
                    _8449 = _8601;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8449;
            }
            else
            {
                if (draw.boundShadow.data[_3630].z > 0.0)
                {
                    mat4 _8032 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3664 = slot + 4;
                    uvec2 _8039 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8046 = vec2(float(_8039.x), float(_8039.y));
                    do
                    {
                        vec2 _8061 = draw.boundShadow.data[_3664].zw * _8046;
                        if (draw.boundShadow.data[_3630].z == 2.0)
                        {
                            vec3 _8116 = garnet_varying0 - vec4(_8032[0].w, _8032[1].w, _8032[2].w, _9183).xyz;
                            do
                            {
                                vec3 _8236 = abs(_8116);
                                float _8237 = _8236.x;
                                float _8238 = _8236.y;
                                if (_8237 >= _8238)
                                {
                                    _8229 = _8237 >= _8236.z;
                                }
                                else
                                {
                                    _8229 = false;
                                }
                                if (_8229)
                                {
                                    bool _8283 = _8116.x >= 0.0;
                                    if (_8283)
                                    {
                                        _8230 = 0;
                                    }
                                    else
                                    {
                                        _8230 = 1;
                                    }
                                    if (_8283)
                                    {
                                        _8231 = _8116.z;
                                    }
                                    else
                                    {
                                        _8231 = -_8116.z;
                                    }
                                    _8232 = vec3(_8231, _8116.y, _8237);
                                }
                                else
                                {
                                    float _8247 = _8236.z;
                                    if (_8238 >= _8247)
                                    {
                                        bool _8266 = _8116.y >= 0.0;
                                        if (_8266)
                                        {
                                            _8230 = 2;
                                        }
                                        else
                                        {
                                            _8230 = 3;
                                        }
                                        if (_8266)
                                        {
                                            _8231 = -_8116.z;
                                        }
                                        else
                                        {
                                            _8231 = _8116.z;
                                        }
                                        _8232 = vec3(-_8116.x, _8231, _8238);
                                    }
                                    else
                                    {
                                        bool _8251 = _8116.z >= 0.0;
                                        if (_8251)
                                        {
                                            _8230 = 4;
                                        }
                                        else
                                        {
                                            _8230 = 5;
                                        }
                                        if (_8251)
                                        {
                                            _8231 = -_8116.x;
                                        }
                                        else
                                        {
                                            _8231 = _8116.x;
                                        }
                                        _8232 = vec3(_8231, _8116.y, _8247);
                                    }
                                }
                                vec4 _8357 = vec4(_9183, _9183, _9183, _8032[3].x);
                                float _8298 = _8357.w;
                                vec4 _8376 = vec4(_9183, _9183, _9183, _8032[3].y);
                                float _8300 = _8376.w;
                                if (_8232.z < _8298)
                                {
                                    _8229 = true;
                                }
                                else
                                {
                                    _8229 = _8232.z > _8300;
                                }
                                if (_8229)
                                {
                                    _8228 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _8311 = vec2(1.5, 1.0) / _8061;
                                _8228 = vec3((clamp(((_8232.xy * vec2(0.5, -0.5)) / vec2(_8232.z)) + vec2(0.5), _8311, vec2(1.0) - _8311) + vec2(float(_8230 - 3 * (_8230 / 3)), float(_8230 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_8300 / (_8300 - _8298)) * (1.0 - (_8298 / _8232.z)));
                                break;
                            } while(false);
                            _8049 = _8228;
                            if (_8228.z < 0.0)
                            {
                                _8048 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _8066 = vec4(garnet_varying0, 1.0) * _8032;
                            float _8068 = _8066.w;
                            _8049 = _8066.xyz / vec3(_8068);
                            if (_8068 <= 0.0)
                            {
                                _8050 = true;
                            }
                            else
                            {
                                _8050 = abs(_8049.x) > 1.0;
                            }
                            if (_8050)
                            {
                                _8050 = true;
                            }
                            else
                            {
                                _8050 = abs(_8049.y) > 1.0;
                            }
                            if (_8050)
                            {
                                _8050 = true;
                            }
                            else
                            {
                                _8050 = _8049.z < 0.0;
                            }
                            if (_8050)
                            {
                                _8050 = true;
                            }
                            else
                            {
                                _8050 = _8049.z > 1.0;
                            }
                            if (_8050)
                            {
                                _8048 = 1.0;
                                break;
                            }
                            vec3 _8104 = _8049;
                            vec2 _8108 = (_8104.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _9154 = _8104;
                            _9154.x = _8108.x;
                            _9154.y = _8108.y;
                            _8049 = _9154;
                        }
                        if (draw.boundShadow.data[_3630].z == 3.0)
                        {
                            _8051 = 1;
                        }
                        else
                        {
                            _8051 = 0;
                        }
                        int _8128 = -_8051;
                        int _8052 = _8128;
                        float _8053 = 0.0;
                        for (;;)
                        {
                            if (!(_8052 <= _8051))
                            {
                                break;
                            }
                            int _8054 = _8128;
                            for (;;)
                            {
                                if (!(_8054 <= _8051))
                                {
                                    break;
                                }
                                vec2 _8161 = draw.boundShadow.data[_3664].xy + (clamp((_8049.xy * _8061) + vec2(float(_8054), float(_8052)), vec2(0.5), _8061 - vec2(0.5)) / _8046);
                                float _8163 = _8161.y;
                                _8161.y = mix(_8163, 1.0 - _8163, draw.options.z);
                                if ((_8049.z - draw.boundShadow.data[_3630].x) > dot(textureLod(garnet_sampler1, _8161, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8056 = 1.0;
                                }
                                else
                                {
                                    _8056 = 0.0;
                                }
                                _8054++;
                                _8053 += _8056;
                                continue;
                            }
                            _8052++;
                            continue;
                        }
                        float _8196 = _8053;
                        if (_8051 == 1)
                        {
                            _8053 = 9.0;
                        }
                        else
                        {
                            _8053 = 1.0;
                        }
                        _8048 = 1.0 - ((draw.boundShadow.data[_3630].y * _8196) / _8053);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8048;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_3543].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = toLight / vec3(_3525);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _8902 = max(dot(normal, direction), 0.0);
                    if (_8902 <= 0.0)
                    {
                        _8897 = vec3(0.0);
                        break;
                    }
                    float _8907 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _8908 = eye + direction;
                    vec3 _8912 = _8908 * inversesqrt(max(dot(_8908, _8908), 9.9999999747524270787835121154785e-07));
                    float _8914 = max(dot(normal, _8912), 0.0);
                    float _8917 = max(roughness, 0.0900000035762786865234375);
                    float _8920 = ((_8917 * _8917) * _8917) * _8917;
                    float _8924 = ((_8914 * _8914) * (_8920 - 1.0)) + 1.0;
                    float _8929 = 1.0 - _8920;
                    vec3 _8943 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _8948 = _8943 + ((vec3(1.0) - _8943) * pow(1.0 - clamp(dot(eye, _8912), 0.0, 1.0), 5.0));
                    _8897 = (((((vec3(1.0) - _8948) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_8948 * (_8920 / ((3.1415927410125732421875 * _8924) * _8924))) * (0.5 / max((_8902 * sqrt(((_8907 * _8907) * _8929) + _8920)) + (_8907 * sqrt(((_8902 * _8902) * _8929) + _8920)), 9.9999997473787516355514526367188e-06)))) * _8902;
                    break;
                } while(false);
                reflected += (radiance * _8897);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4025 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_4025 > 0)
        {
            int _4050 = max(int(vec2(_9183, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            y = 0;
            vec3 light_1;
            float _8975;
            vec3 _8988;
            for (;;)
            {
                bool _249_ladder_break = false;
                do
                {
                    if (!(y < 248))
                    {
                        _249_ladder_break = true;
                        break;
                    }
                    if (y >= _4025)
                    {
                        _249_ladder_break = true;
                        break;
                    }
                    if (draw.clusterParams.y > 0.5)
                    {
                        x = (_4050 - 1) - y;
                    }
                    else
                    {
                        x = y;
                    }
                    vec4 _sampled_4 = texelFetch(garnet_sampler12, ivec2(0, x), 0);
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(1, x), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(2, x), 0);
                    float _4089 = _sampled_4.w;
                    bool _4090 = _4089 > 0.0;
                    if (_4090)
                    {
                        toLight = _sampled_4.xyz - garnet_varying0;
                    }
                    else
                    {
                        toLight = _sampled_4.xyz;
                    }
                    float _4101 = max(length(toLight), 9.9999999747524270787835121154785e-07);
                    if (_4090)
                    {
                        directionalShadow = _4101 >= _4089;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_4090)
                    {
                        gain = max(1.0 - (_4101 / _4089), 0.0);
                    }
                    else
                    {
                        gain = 1.0;
                    }
                    vec3 direction_1 = toLight / vec3(_4101);
                    vec3 _4122 = _sampled_6.xyz;
                    if (dot(_4122, _4122) > 0.0)
                    {
                        _8975 = smoothstep(_sampled_6.w, _sampled_5.w, dot(-direction_1, _4122));
                    }
                    else
                    {
                        _8975 = 1.0;
                    }
                    float gain_2 = gain * _8975;
                    vec3 radiance_1 = (_sampled_5.xyz * gain_2) * gain_2;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _8993 = max(dot(normal, direction_1), 0.0);
                            if (_8993 <= 0.0)
                            {
                                _8988 = vec3(0.0);
                                break;
                            }
                            float _8998 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _8999 = eye + direction_1;
                            vec3 _9003 = _8999 * inversesqrt(max(dot(_8999, _8999), 9.9999999747524270787835121154785e-07));
                            float _9005 = max(dot(normal, _9003), 0.0);
                            float _9008 = max(roughness, 0.0900000035762786865234375);
                            float _9011 = ((_9008 * _9008) * _9008) * _9008;
                            float _9015 = ((_9005 * _9005) * (_9011 - 1.0)) + 1.0;
                            float _9020 = 1.0 - _9011;
                            vec3 _9034 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _9039 = _9034 + ((vec3(1.0) - _9034) * pow(1.0 - clamp(dot(eye, _9003), 0.0, 1.0), 5.0));
                            _8988 = (((((vec3(1.0) - _9039) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9039 * (_9011 / ((3.1415927410125732421875 * _9015) * _9015))) * (0.5 / max((_8993 * sqrt(((_8998 * _8998) * _9020) + _9011)) + (_8998 * sqrt(((_8993 * _8993) * _9020) + _9011)), 9.9999997473787516355514526367188e-06)))) * _8993;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _8988);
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
                if (_249_ladder_break)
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
        vec3 _4218 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _286_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _286_ladder_break = true;
                        break;
                    }
                    int _4233 = 2 * radius;
                    int _4234 = 4 + _4233;
                    if (draw.environment.data[_4234].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_4234].xyz;
                    }
                    float _4272 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _4233].xyz * draw.environment.data[3].y) * (1.0 - _4272)) / vec3(pow(max((1.0 + _4272) - ((2.0 * draw.environment.data[3].z) * dot(_4218, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _286_ladder_break = true;
                    break;
                } while(false);
                if (_286_ladder_break)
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
        vec3 _4325 = mix(mix(toLight, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _4325, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_4325 * alpha, alpha);
        break;
    } while(false);
}

