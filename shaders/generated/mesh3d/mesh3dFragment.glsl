#version 330
#if defined(GL_EXT_control_flow_attributes)
#extension GL_EXT_control_flow_attributes : require
#define SPIRV_CROSS_FLATTEN [[flatten]]
#define SPIRV_CROSS_BRANCH [[dont_flatten]]
#define SPIRV_CROSS_UNROLL [[unroll]]
#define SPIRV_CROSS_LOOP [[dont_unroll]]
#else
#define SPIRV_CROSS_FLATTEN
#define SPIRV_CROSS_BRANCH
#define SPIRV_CROSS_UNROLL
#define SPIRV_CROSS_LOOP
#endif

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

float _10574;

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

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler10;
uniform sampler2D garnet_sampler11;
uniform sampler2D garnet_sampler14;
uniform sampler2D garnet_sampler7;
uniform sampler2D garnet_sampler1;
uniform sampler2D garnet_sampler12;
uniform sampler2D garnet_sampler15;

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
    bool _6049 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _10434 = garnet_varying2;
        vec2 _10435 = garnet_varying5;
        vec2 _10436 = garnet_varying6;
        vec2 _10437 = garnet_varying7;
        vec2 _5569;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5569 = _10437;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5569 = _10436;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5569 = _10435;
                break;
            }
            _5569 = _10434;
            break;
        } while(false);
        vec3 _5595 = vec3(_5569, 1.0);
        float _5599 = dot(draw.uvU.xyz, _5595);
        float _5603 = dot(draw.uvV.xyz, _5595);
        vec2 _5592;
        if (draw.options.y > 0.0)
        {
            _5592 = vec2(_5599, 1.0 - _5603);
        }
        else
        {
            _5592 = vec2(_5599, _5603);
        }
        vec4 _sampled = texture(garnet_sampler0, _5592);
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
            vec3 _542 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _548 = _542.xy - (_542.yz * vec2(0.0039215688593685626983642578125));
            vec3 _10496 = _542;
            _10496.x = _548.x;
            _10496.y = _548.y;
            entryPointParam_mesh3dFragment = vec4(_10496, 1.0);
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
            uvec2 _5621 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_5621.x), float(_5621.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _692 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _692.y = _692.y * draw.sceneDepthParams.w;
                vec4 _706 = vec4(_692, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_706.xyz / vec3(_706.w)) - garnet_varying0));
            }
        }
        vec3 geomNormal;
        if (draw.attributes.z > 0.0)
        {
            if (texel.w > 0.0)
            {
                geomNormal = texel.xyz / vec3(texel.w);
            }
            else
            {
                geomNormal = vec3(0.0);
            }
            vec4 _10502 = texel;
            _10502.x = geomNormal.x;
            _10502.y = geomNormal.y;
            _10502.z = geomNormal.z;
            texel = _10502;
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
            geomNormal = normalize(garnet_varying1) * roughness;
        }
        else
        {
            geomNormal = normalize(cross(dFdx(garnet_varying0), dFdy(garnet_varying0)));
        }
        float metallic;
        if (draw.mapFlags.x != 0.0)
        {
            float _5647 = abs(draw.mapFlags.x) - 1.0;
            vec2 _10442 = garnet_varying2;
            vec2 _10443 = garnet_varying5;
            vec2 _10444 = garnet_varying6;
            vec2 _10445 = garnet_varying7;
            vec2 _5649;
            do
            {
                if (_5647 > 2.5)
                {
                    _5649 = _10445;
                    break;
                }
                if (_5647 > 1.5)
                {
                    _5649 = _10444;
                    break;
                }
                if (_5647 > 0.5)
                {
                    _5649 = _10443;
                    break;
                }
                _5649 = _10442;
                break;
            } while(false);
            vec2 _5672;
            if (draw.mapFlags.x < 0.0)
            {
                _5672 = vec2(_5649.x, 1.0 - _5649.y);
            }
            else
            {
                _5672 = _5649;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _5672);
            roughness = draw.physical.z * _sampled_2.y;
            metallic = draw.physical.y * _sampled_2.z;
        }
        else
        {
            roughness = draw.physical.z;
            metallic = draw.physical.y;
        }
        vec3 normal;
        if (draw.mapFlags.y != 0.0)
        {
            float _5687 = abs(draw.mapFlags.y) - 1.0;
            vec2 _10450 = garnet_varying2;
            vec2 _10451 = garnet_varying5;
            vec2 _10452 = garnet_varying6;
            vec2 _10453 = garnet_varying7;
            vec2 _5689;
            do
            {
                if (_5687 > 2.5)
                {
                    _5689 = _10453;
                    break;
                }
                if (_5687 > 1.5)
                {
                    _5689 = _10452;
                    break;
                }
                if (_5687 > 0.5)
                {
                    _5689 = _10451;
                    break;
                }
                _5689 = _10450;
                break;
            } while(false);
            vec2 _5712;
            if (draw.mapFlags.y < 0.0)
            {
                _5712 = vec2(_5689.x, 1.0 - _5689.y);
            }
            else
            {
                _5712 = _5689;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _5712);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _5821;
                do
                {
                    vec3 _5830 = garnet_varying8.xyz - (geomNormal * dot(geomNormal, garnet_varying8.xyz));
                    float _5831 = dot(_5830, _5830);
                    if (_5831 < 9.9999999600419720025001879548654e-13)
                    {
                        _5821 = geomNormal;
                        break;
                    }
                    vec3 _5836 = _5830 * inversesqrt(_5831);
                    float _5822;
                    if (garnet_varying8.w < 0.0)
                    {
                        _5822 = -1.0;
                    }
                    else
                    {
                        _5822 = 1.0;
                    }
                    vec3 _5847 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5857 = ((_5836 * (_5847.x * draw.physical.w)) + ((cross(geomNormal, _5836) * _5822) * (_5847.y * draw.physical.w))) + (geomNormal * _5847.z);
                    vec3 _5823;
                    if (dot(_5857, _5857) > 9.9999999600419720025001879548654e-13)
                    {
                        _5823 = normalize(_5857);
                    }
                    else
                    {
                        _5823 = geomNormal;
                    }
                    _5821 = _5823;
                    break;
                } while(false);
                normal = _5821;
            }
            else
            {
                vec3 _5726 = dFdx(garnet_varying0);
                vec3 _5732 = dFdy(garnet_varying0);
                vec2 _5735 = dFdx(_5689);
                vec2 _5741 = dFdy(_5689);
                vec3 _5743;
                do
                {
                    float _5749 = _5735.x;
                    float _5750 = _5741.y;
                    float _5752 = _5735.y;
                    float _5753 = _5741.x;
                    float _5755 = (_5749 * _5750) - (_5752 * _5753);
                    if (abs(_5755) < 9.999999717180685365747194737196e-10)
                    {
                        _5743 = geomNormal;
                        break;
                    }
                    float _5808;
                    if (_5755 > 0.0)
                    {
                        _5808 = 1.0;
                    }
                    else
                    {
                        if (_5755 < 0.0)
                        {
                            _5808 = -1.0;
                        }
                        else
                        {
                            _5808 = 0.0;
                        }
                    }
                    vec3 _5764 = ((_5726 * _5750) - (_5732 * _5752)) * _5808;
                    vec3 _5767 = _5764 - (geomNormal * dot(geomNormal, _5764));
                    float _5768 = dot(_5767, _5767);
                    if (_5768 < 9.9999999600419720025001879548654e-13)
                    {
                        _5743 = geomNormal;
                        break;
                    }
                    vec3 _5773 = _5767 * inversesqrt(_5768);
                    vec3 _5774 = cross(geomNormal, _5773);
                    float _5744;
                    if (dot(_5774, ((_5732 * _5749) - (_5726 * _5753)) * _5808) < 0.0)
                    {
                        _5744 = -1.0;
                    }
                    else
                    {
                        _5744 = 1.0;
                    }
                    vec3 _5788 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5798 = ((_5773 * (_5788.x * draw.physical.w)) + ((_5774 * _5744) * (_5788.y * draw.physical.w))) + (geomNormal * _5788.z);
                    vec3 _5745;
                    if (dot(_5798, _5798) > 9.9999999600419720025001879548654e-13)
                    {
                        _5745 = normalize(_5798);
                    }
                    else
                    {
                        _5745 = geomNormal;
                    }
                    _5743 = _5745;
                    break;
                } while(false);
                normal = _5743;
            }
        }
        else
        {
            normal = geomNormal;
        }
        if (draw.shadow.z == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4((normal * 0.5) + vec3(0.5), roughness);
            break;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _5870 = abs(draw.mapFlags.z) - 1.0;
            vec2 _10458 = garnet_varying2;
            vec2 _10459 = garnet_varying5;
            vec2 _10460 = garnet_varying6;
            vec2 _10461 = garnet_varying7;
            vec2 _5872;
            do
            {
                if (_5870 > 2.5)
                {
                    _5872 = _10461;
                    break;
                }
                if (_5870 > 1.5)
                {
                    _5872 = _10460;
                    break;
                }
                if (_5870 > 0.5)
                {
                    _5872 = _10459;
                    break;
                }
                _5872 = _10458;
                break;
            } while(false);
            vec2 _5895;
            if (draw.mapFlags.z < 0.0)
            {
                _5895 = vec2(_5872.x, 1.0 - _5872.y);
            }
            else
            {
                _5895 = _5872;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _5895).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5910 = abs(draw.mapFlags.w) - 1.0;
            vec2 _10466 = garnet_varying2;
            vec2 _10467 = garnet_varying5;
            vec2 _10468 = garnet_varying6;
            vec2 _10469 = garnet_varying7;
            vec2 _5912;
            do
            {
                if (_5910 > 2.5)
                {
                    _5912 = _10469;
                    break;
                }
                if (_5910 > 1.5)
                {
                    _5912 = _10468;
                    break;
                }
                if (_5910 > 0.5)
                {
                    _5912 = _10467;
                    break;
                }
                _5912 = _10466;
                break;
            } while(false);
            vec2 _5935;
            if (draw.mapFlags.w < 0.0)
            {
                _5935 = vec2(_5912.x, 1.0 - _5912.y);
            }
            else
            {
                _5935 = _5912;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _5935).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _5948;
            do
            {
                if (debugView == 1)
                {
                    _5948 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5948 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5948 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5979 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5948 = vec4(_5979, _5979, _5979, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5948 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _6040 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _6044 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _6048 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6049 = false;
                int _6050;
                do
                {
                    int _6061 = int(draw.cascadeShadow.data[13].x);
                    if (_6061 < 2)
                    {
                        _6049 = true;
                        _6050 = -1;
                        break;
                    }
                    int _6051 = 0;
                    mat4 _6052;
                    bool _6053;
                    bool _6054;
                    bool _6055;
                    bool _6056;
                    for (;;)
                    {
                        if (!(_6051 < 3))
                        {
                            break;
                        }
                        if (_6051 >= _6061)
                        {
                            break;
                        }
                        if (_6051 == 0)
                        {
                            _6052 = _6040;
                        }
                        else
                        {
                            if (_6051 == 1)
                            {
                                _6052 = _6044;
                            }
                            else
                            {
                                _6052 = _6048;
                            }
                        }
                        vec4 _6089 = vec4(garnet_varying0, 1.0) * _6052;
                        float _6091 = _6089.w;
                        vec3 _6093 = _6089.xyz / vec3(_6091);
                        if (_6091 > 0.0)
                        {
                            _6053 = abs(_6093.x) <= 1.0;
                        }
                        else
                        {
                            _6053 = false;
                        }
                        if (_6053)
                        {
                            _6054 = abs(_6093.y) <= 1.0;
                        }
                        else
                        {
                            _6054 = false;
                        }
                        if (_6054)
                        {
                            _6055 = _6093.z >= 0.0;
                        }
                        else
                        {
                            _6055 = false;
                        }
                        if (_6055)
                        {
                            _6056 = _6093.z <= 1.0;
                        }
                        else
                        {
                            _6056 = false;
                        }
                        if (_6056)
                        {
                            _6049 = true;
                            _6050 = _6051;
                            break;
                        }
                        _6051++;
                        continue;
                    }
                    if (_6049)
                    {
                        break;
                    }
                    _6049 = true;
                    _6050 = -1;
                    break;
                } while(false);
                vec3 _5949;
                if (_6050 == 0)
                {
                    _5949 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6050 == 1)
                    {
                        _5949 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6050 == 2)
                        {
                            _5949 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5949 = vec3(0.5);
                        }
                    }
                }
                _5948 = vec4(_5949 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5948;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _6137 = normal * normal;
        vec3 _6134;
        if (normal.x >= 0.0)
        {
            _6134 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6134 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _6144 = _6134;
        if (normal.y >= 0.0)
        {
            _6134 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6134 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _6152 = _6134;
        if (normal.z >= 0.0)
        {
            _6134 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6134 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _10474 = garnet_varying2;
            vec2 _10475 = garnet_varying5;
            vec2 _10476 = garnet_varying6;
            vec2 _10477 = garnet_varying7;
            float _7238 = abs(draw.lightmap.x) - 1.0;
            vec2 _7240;
            do
            {
                if (_7238 > 2.5)
                {
                    _7240 = _10477;
                    break;
                }
                if (_7238 > 1.5)
                {
                    _7240 = _10476;
                    break;
                }
                if (_7238 > 0.5)
                {
                    _7240 = _10475;
                    break;
                }
                _7240 = _10474;
                break;
            } while(false);
            vec2 _7224 = (_7240 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _7263;
            if (draw.lightmap.x < 0.0)
            {
                _7263 = vec2(_7224.x, 1.0 - _7224.y);
            }
            else
            {
                _7263 = _7224;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _7263).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6194 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6198 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6207 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6209 = _6194 - 1;
                int _6211 = _6198 - 1;
                vec3 _6214 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_6207), float(_6209), float(_6211));
                int _6218 = clamp(int(floor(_6214.x)), 0, _6207);
                int _6222 = clamp(int(floor(_6214.y)), 0, _6209);
                int _6226 = clamp(int(floor(_6214.z)), 0, _6211);
                int _6228 = min((_6218 + 1), _6207);
                int _6230 = min((_6222 + 1), _6209);
                int _6232 = min((_6226 + 1), _6211);
                vec3 _6237 = _6214 - vec3(float(_6218), float(_6222), float(_6226));
                int _6263 = (_6226 * _6194) + _6222;
                int _6259;
                if (draw.probeGrid.z > 0.5)
                {
                    _6259 = ((_6194 * _6198) - 1) - _6263;
                }
                else
                {
                    _6259 = _6263;
                }
                int _6271 = _6218 * 7;
                vec4 _6276 = texelFetch(garnet_sampler11, ivec2(_6271, _6259), 0);
                vec4 _6283 = texelFetch(garnet_sampler11, ivec2(_6271 + 1, _6259), 0);
                vec4 _6290 = texelFetch(garnet_sampler11, ivec2(_6271 + 2, _6259), 0);
                vec4 _6297 = texelFetch(garnet_sampler11, ivec2(_6271 + 3, _6259), 0);
                vec4 _6304 = texelFetch(garnet_sampler11, ivec2(_6271 + 4, _6259), 0);
                vec4 _6311 = texelFetch(garnet_sampler11, ivec2(_6271 + 5, _6259), 0);
                float _6347 = 1.09254801273345947265625 * normal.x;
                vec3 _6377 = max(((((((((_6276.xyz * 0.2820949852466583251953125) + (vec3(_6276.w, _6283.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6283.zw, _6290.x) * (0.48860299587249755859375 * normal.z))) + (_6290.yzw * (0.48860299587249755859375 * normal.x))) + (_6297.xyz * (_6347 * normal.y))) + (vec3(_6297.w, _6304.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6304.zw, _6311.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6311.yzw * (_6347 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6271 + 6, _6259), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6382 = (_6226 * _6194) + _6222;
                int _6378;
                if (draw.probeGrid.z > 0.5)
                {
                    _6378 = ((_6194 * _6198) - 1) - _6382;
                }
                else
                {
                    _6378 = _6382;
                }
                int _6390 = _6228 * 7;
                vec4 _6395 = texelFetch(garnet_sampler11, ivec2(_6390, _6378), 0);
                vec4 _6402 = texelFetch(garnet_sampler11, ivec2(_6390 + 1, _6378), 0);
                vec4 _6409 = texelFetch(garnet_sampler11, ivec2(_6390 + 2, _6378), 0);
                vec4 _6416 = texelFetch(garnet_sampler11, ivec2(_6390 + 3, _6378), 0);
                vec4 _6423 = texelFetch(garnet_sampler11, ivec2(_6390 + 4, _6378), 0);
                vec4 _6430 = texelFetch(garnet_sampler11, ivec2(_6390 + 5, _6378), 0);
                float _6466 = 1.09254801273345947265625 * normal.x;
                vec3 _6496 = max(((((((((_6395.xyz * 0.2820949852466583251953125) + (vec3(_6395.w, _6402.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6402.zw, _6409.x) * (0.48860299587249755859375 * normal.z))) + (_6409.yzw * (0.48860299587249755859375 * normal.x))) + (_6416.xyz * (_6466 * normal.y))) + (vec3(_6416.w, _6423.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6423.zw, _6430.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6430.yzw * (_6466 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6390 + 6, _6378), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6501 = (_6226 * _6194) + _6230;
                int _6497;
                if (draw.probeGrid.z > 0.5)
                {
                    _6497 = ((_6194 * _6198) - 1) - _6501;
                }
                else
                {
                    _6497 = _6501;
                }
                int _6509 = _6218 * 7;
                vec4 _6514 = texelFetch(garnet_sampler11, ivec2(_6509, _6497), 0);
                vec4 _6521 = texelFetch(garnet_sampler11, ivec2(_6509 + 1, _6497), 0);
                vec4 _6528 = texelFetch(garnet_sampler11, ivec2(_6509 + 2, _6497), 0);
                vec4 _6535 = texelFetch(garnet_sampler11, ivec2(_6509 + 3, _6497), 0);
                vec4 _6542 = texelFetch(garnet_sampler11, ivec2(_6509 + 4, _6497), 0);
                vec4 _6549 = texelFetch(garnet_sampler11, ivec2(_6509 + 5, _6497), 0);
                float _6585 = 1.09254801273345947265625 * normal.x;
                vec3 _6615 = max(((((((((_6514.xyz * 0.2820949852466583251953125) + (vec3(_6514.w, _6521.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6521.zw, _6528.x) * (0.48860299587249755859375 * normal.z))) + (_6528.yzw * (0.48860299587249755859375 * normal.x))) + (_6535.xyz * (_6585 * normal.y))) + (vec3(_6535.w, _6542.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6542.zw, _6549.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6549.yzw * (_6585 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6509 + 6, _6497), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6620 = (_6226 * _6194) + _6230;
                int _6616;
                if (draw.probeGrid.z > 0.5)
                {
                    _6616 = ((_6194 * _6198) - 1) - _6620;
                }
                else
                {
                    _6616 = _6620;
                }
                int _6628 = _6228 * 7;
                vec4 _6633 = texelFetch(garnet_sampler11, ivec2(_6628, _6616), 0);
                vec4 _6640 = texelFetch(garnet_sampler11, ivec2(_6628 + 1, _6616), 0);
                vec4 _6647 = texelFetch(garnet_sampler11, ivec2(_6628 + 2, _6616), 0);
                vec4 _6654 = texelFetch(garnet_sampler11, ivec2(_6628 + 3, _6616), 0);
                vec4 _6661 = texelFetch(garnet_sampler11, ivec2(_6628 + 4, _6616), 0);
                vec4 _6668 = texelFetch(garnet_sampler11, ivec2(_6628 + 5, _6616), 0);
                float _6704 = 1.09254801273345947265625 * normal.x;
                vec3 _6734 = max(((((((((_6633.xyz * 0.2820949852466583251953125) + (vec3(_6633.w, _6640.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6640.zw, _6647.x) * (0.48860299587249755859375 * normal.z))) + (_6647.yzw * (0.48860299587249755859375 * normal.x))) + (_6654.xyz * (_6704 * normal.y))) + (vec3(_6654.w, _6661.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6661.zw, _6668.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6668.yzw * (_6704 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6628 + 6, _6616), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6739 = (_6232 * _6194) + _6222;
                int _6735;
                if (draw.probeGrid.z > 0.5)
                {
                    _6735 = ((_6194 * _6198) - 1) - _6739;
                }
                else
                {
                    _6735 = _6739;
                }
                int _6747 = _6218 * 7;
                vec4 _6752 = texelFetch(garnet_sampler11, ivec2(_6747, _6735), 0);
                vec4 _6759 = texelFetch(garnet_sampler11, ivec2(_6747 + 1, _6735), 0);
                vec4 _6766 = texelFetch(garnet_sampler11, ivec2(_6747 + 2, _6735), 0);
                vec4 _6773 = texelFetch(garnet_sampler11, ivec2(_6747 + 3, _6735), 0);
                vec4 _6780 = texelFetch(garnet_sampler11, ivec2(_6747 + 4, _6735), 0);
                vec4 _6787 = texelFetch(garnet_sampler11, ivec2(_6747 + 5, _6735), 0);
                float _6823 = 1.09254801273345947265625 * normal.x;
                vec3 _6853 = max(((((((((_6752.xyz * 0.2820949852466583251953125) + (vec3(_6752.w, _6759.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6759.zw, _6766.x) * (0.48860299587249755859375 * normal.z))) + (_6766.yzw * (0.48860299587249755859375 * normal.x))) + (_6773.xyz * (_6823 * normal.y))) + (vec3(_6773.w, _6780.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6780.zw, _6787.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6787.yzw * (_6823 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6747 + 6, _6735), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6858 = (_6232 * _6194) + _6222;
                int _6854;
                if (draw.probeGrid.z > 0.5)
                {
                    _6854 = ((_6194 * _6198) - 1) - _6858;
                }
                else
                {
                    _6854 = _6858;
                }
                int _6866 = _6228 * 7;
                vec4 _6871 = texelFetch(garnet_sampler11, ivec2(_6866, _6854), 0);
                vec4 _6878 = texelFetch(garnet_sampler11, ivec2(_6866 + 1, _6854), 0);
                vec4 _6885 = texelFetch(garnet_sampler11, ivec2(_6866 + 2, _6854), 0);
                vec4 _6892 = texelFetch(garnet_sampler11, ivec2(_6866 + 3, _6854), 0);
                vec4 _6899 = texelFetch(garnet_sampler11, ivec2(_6866 + 4, _6854), 0);
                vec4 _6906 = texelFetch(garnet_sampler11, ivec2(_6866 + 5, _6854), 0);
                float _6942 = 1.09254801273345947265625 * normal.x;
                vec3 _6972 = max(((((((((_6871.xyz * 0.2820949852466583251953125) + (vec3(_6871.w, _6878.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6878.zw, _6885.x) * (0.48860299587249755859375 * normal.z))) + (_6885.yzw * (0.48860299587249755859375 * normal.x))) + (_6892.xyz * (_6942 * normal.y))) + (vec3(_6892.w, _6899.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6899.zw, _6906.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6906.yzw * (_6942 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6866 + 6, _6854), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6977 = (_6232 * _6194) + _6230;
                int _6973;
                if (draw.probeGrid.z > 0.5)
                {
                    _6973 = ((_6194 * _6198) - 1) - _6977;
                }
                else
                {
                    _6973 = _6977;
                }
                int _6985 = _6218 * 7;
                vec4 _6990 = texelFetch(garnet_sampler11, ivec2(_6985, _6973), 0);
                vec4 _6997 = texelFetch(garnet_sampler11, ivec2(_6985 + 1, _6973), 0);
                vec4 _7004 = texelFetch(garnet_sampler11, ivec2(_6985 + 2, _6973), 0);
                vec4 _7011 = texelFetch(garnet_sampler11, ivec2(_6985 + 3, _6973), 0);
                vec4 _7018 = texelFetch(garnet_sampler11, ivec2(_6985 + 4, _6973), 0);
                vec4 _7025 = texelFetch(garnet_sampler11, ivec2(_6985 + 5, _6973), 0);
                float _7061 = 1.09254801273345947265625 * normal.x;
                vec3 _7091 = max(((((((((_6990.xyz * 0.2820949852466583251953125) + (vec3(_6990.w, _6997.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6997.zw, _7004.x) * (0.48860299587249755859375 * normal.z))) + (_7004.yzw * (0.48860299587249755859375 * normal.x))) + (_7011.xyz * (_7061 * normal.y))) + (vec3(_7011.w, _7018.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7018.zw, _7025.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7025.yzw * (_7061 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6985 + 6, _6973), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _7096 = (_6232 * _6194) + _6230;
                int _7092;
                if (draw.probeGrid.z > 0.5)
                {
                    _7092 = ((_6194 * _6198) - 1) - _7096;
                }
                else
                {
                    _7092 = _7096;
                }
                int _7104 = _6228 * 7;
                vec4 _7109 = texelFetch(garnet_sampler11, ivec2(_7104, _7092), 0);
                vec4 _7116 = texelFetch(garnet_sampler11, ivec2(_7104 + 1, _7092), 0);
                vec4 _7123 = texelFetch(garnet_sampler11, ivec2(_7104 + 2, _7092), 0);
                vec4 _7130 = texelFetch(garnet_sampler11, ivec2(_7104 + 3, _7092), 0);
                vec4 _7137 = texelFetch(garnet_sampler11, ivec2(_7104 + 4, _7092), 0);
                vec4 _7144 = texelFetch(garnet_sampler11, ivec2(_7104 + 5, _7092), 0);
                float _7180 = 1.09254801273345947265625 * normal.x;
                vec3 _7210 = max(((((((((_7109.xyz * 0.2820949852466583251953125) + (vec3(_7109.w, _7116.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7116.zw, _7123.x) * (0.48860299587249755859375 * normal.z))) + (_7123.yzw * (0.48860299587249755859375 * normal.x))) + (_7130.xyz * (_7180 * normal.y))) + (vec3(_7130.w, _7137.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7137.zw, _7144.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7144.yzw * (_7180 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7104 + 6, _7092), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _6247 = vec3(_6237.x);
                vec3 _6253 = vec3(_6237.y);
                probe = mix(mix(mix(_6377, _6496, _6247), mix(_6615, _6734, _6247), _6253), mix(mix(_6853, _6972, _6247), mix(_7091, _7210, _6247), _6253), vec3(_6237.z));
            }
            else
            {
                probe = ((_6144 * _6137.x) + (_6152 * _6137.y)) + (_6134 * _6137.z);
            }
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        float probeW;
        vec3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _7276;
                do
                {
                    vec3 _7282 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _7287 = min(min(_7282.x, _7282.y), _7282.z);
                    if (_7287 <= 0.0)
                    {
                        _7276 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7276 = 1.0;
                        break;
                    }
                    _7276 = clamp(_7287 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7276 > 0.0)
                {
                    uvec2 _7304 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _7311 = vec2(float(_7304.x), float(_7304.y));
                    vec3 _7312;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7312 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7312 = normal;
                    }
                    vec3 _7313;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _7426;
                        do
                        {
                            float _7427;
                            if (abs(_7312.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7312.x < 0.0)
                                {
                                    _7427 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7427 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7427 = _7312.x;
                            }
                            float _7428;
                            if (abs(_7312.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7312.y < 0.0)
                                {
                                    _7428 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7428 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7428 = _7312.y;
                            }
                            float _7429;
                            if (abs(_7312.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7312.z < 0.0)
                                {
                                    _7429 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7429 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7429 = _7312.z;
                            }
                            vec3 _7467 = vec3(_7427, _7428, _7429);
                            vec3 _7472 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _7467, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _7467);
                            float _7477 = min(min(_7472.x, _7472.y), _7472.z);
                            if (_7477 <= 0.0)
                            {
                                _7426 = _7312;
                                break;
                            }
                            vec3 _7483 = (garnet_varying0 + (_7312 * _7477)) - draw.reflectionOrigin.xyz;
                            vec3 _7430;
                            if (dot(_7483, _7483) > 1.0000000133514319600180897396058e-10)
                            {
                                _7430 = normalize(_7483);
                            }
                            else
                            {
                                _7430 = _7312;
                            }
                            _7426 = _7430;
                            break;
                        } while(false);
                        _7313 = _7426;
                    }
                    else
                    {
                        _7313 = _7312;
                    }
                    vec3 _7314;
                    if (abs(_7313.y) < 0.89999997615814208984375)
                    {
                        _7314 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7314 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7353 = normalize(cross(_7314, _7313));
                    vec3 _7355 = cross(_7313, _7353);
                    float _7356 = roughness * roughness;
                    vec3 _7315 = vec3(0.0);
                    int _7317 = 0;
                    vec3 _7316 = vec3(0.0);
                    vec3 _7318;
                    float _7319;
                    vec3 _7320;
                    vec3 _7321;
                    vec2 _7493;
                    bool _7521;
                    int _7522;
                    float _7523;
                    vec2 _7524;
                    SPIRV_CROSS_LOOP
                    for (;;)
                    {
                        if (!(_7317 < 5))
                        {
                            break;
                        }
                        if (_7317 < 2)
                        {
                            _7318 = _7353;
                        }
                        else
                        {
                            _7318 = _7355;
                        }
                        if ((_7317 & 1) == 0)
                        {
                            _7319 = _7356;
                        }
                        else
                        {
                            _7319 = -_7356;
                        }
                        bool _7378 = _7317 == 4;
                        if (_7378)
                        {
                            _7320 = _7313;
                        }
                        else
                        {
                            _7320 = normalize(_7313 + (_7318 * _7319));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            vec3 _7527 = abs(_7320);
                            float _7528 = _7527.x;
                            float _7529 = _7527.y;
                            if (_7528 >= _7529)
                            {
                                _7521 = _7528 >= _7527.z;
                            }
                            else
                            {
                                _7521 = false;
                            }
                            if (_7521)
                            {
                                bool _7580 = _7320.x >= 0.0;
                                if (_7580)
                                {
                                    _7522 = 0;
                                }
                                else
                                {
                                    _7522 = 1;
                                }
                                if (_7580)
                                {
                                    _7523 = -_7320.z;
                                }
                                else
                                {
                                    _7523 = _7320.z;
                                }
                                _7524 = vec2(_7523, -_7320.y) / vec2(max(_7528, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7538 = _7527.z;
                                if (_7529 >= _7538)
                                {
                                    bool _7561 = _7320.y >= 0.0;
                                    if (_7561)
                                    {
                                        _7522 = 2;
                                    }
                                    else
                                    {
                                        _7522 = 3;
                                    }
                                    if (_7561)
                                    {
                                        _7523 = _7320.z;
                                    }
                                    else
                                    {
                                        _7523 = -_7320.z;
                                    }
                                    _7524 = vec2(_7320.x, _7523) / vec2(max(_7529, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7542 = _7320.z >= 0.0;
                                    if (_7542)
                                    {
                                        _7522 = 4;
                                    }
                                    else
                                    {
                                        _7522 = 5;
                                    }
                                    if (_7542)
                                    {
                                        _7523 = _7320.x;
                                    }
                                    else
                                    {
                                        _7523 = -_7320.x;
                                    }
                                    _7524 = vec2(_7523, -_7320.y) / vec2(max(_7538, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            vec2 _7600 = vec2(0.5) / max(_7311 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                            vec2 _7616 = (clamp((_7524 * 0.5) + vec2(0.5), _7600, vec2(1.0) - _7600) + vec2(float(_7522 - 3 * (_7522 / 3)), float(_7522 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                            float _7618 = _7616.y;
                            _7493 = vec2(_7616.x, mix(_7618, 1.0 - _7618, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7517 = acos(clamp(_7320.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7493 = vec2(fract(atan(_7320.z, _7320.x) * 0.15915493667125701904296875), mix(_7517, 1.0 - _7517, draw.clusterDepthParams.w));
                        }
                        vec3 _7506 = textureLod(garnet_sampler14, _7493, 0.0).xyz;
                        if (_7378)
                        {
                            _7321 = _7506;
                        }
                        else
                        {
                            _7321 = _7315;
                            _7316 += _7506;
                        }
                        _7315 = _7321;
                        _7317++;
                        continue;
                    }
                    vec3 _7405 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(_7315, _7316 * 0.25, vec3(_7356 * 0.800000011920928955078125)) * (_7405 + ((max(vec3(1.0 - roughness), _7405) - _7405) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7276));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7276;
            }
            else
            {
                probeW = 0.0;
                reflected = reflected_2;
            }
            if (probeW < 1.0)
            {
                directionalShadow = draw.environment.data[21].z > 0.0;
            }
            else
            {
                directionalShadow = false;
            }
            if (directionalShadow)
            {
                vec3 _7622;
                if (dot(eye, eye) > 0.0)
                {
                    _7622 = normalize(reflect(-eye, normal));
                }
                else
                {
                    _7622 = normal;
                }
                vec3 _7623;
                if (abs(_7622.y) < 0.89999997615814208984375)
                {
                    _7623 = vec3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7623 = vec3(1.0, 0.0, 0.0);
                }
                vec3 _7648 = normalize(cross(_7623, _7622));
                vec3 _7650 = cross(_7622, _7648);
                float _7651 = roughness * roughness;
                float _7652 = _7651 * 5.0;
                float _7732 = acos(clamp(_7622.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7625 = 0;
                vec3 _7624 = vec3(0.0);
                vec3 _7626;
                float _7627;
                SPIRV_CROSS_LOOP
                for (;;)
                {
                    if (!(_7625 < 4))
                    {
                        break;
                    }
                    if (_7625 < 2)
                    {
                        _7626 = _7648;
                    }
                    else
                    {
                        _7626 = _7650;
                    }
                    if ((_7625 & 1) == 0)
                    {
                        _7627 = _7651;
                    }
                    else
                    {
                        _7627 = -_7651;
                    }
                    vec3 _7684 = normalize(_7622 + (_7626 * _7627));
                    float _7746 = acos(clamp(_7684.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7625++;
                    _7624 += textureLod(garnet_sampler7, vec2(fract(atan(_7684.z, _7684.x) * 0.15915493667125701904296875), mix(_7746, 1.0 - _7746, draw.environment.data[21].w)), _7652).xyz;
                    continue;
                }
                vec3 _7701 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                reflected += ((((mix(textureLod(garnet_sampler7, vec2(fract(atan(_7622.z, _7622.x) * 0.15915493667125701904296875), mix(_7732, 1.0 - _7732, draw.environment.data[21].w)), _7652).xyz, _7624 * 0.25, vec3(_7651 * 0.800000011920928955078125)) * (_7701 + ((max(vec3(1.0 - roughness), _7701) - _7701) * pow(1.0 - clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (vec3(1.0) + (_7701 * ((_7651 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
        bool _38;
        vec3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            vec3 _2738 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10574).xyz;
            uvec2 _9203 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _9212;
            do
            {
                vec3 _9220 = abs(_2738);
                float _9221 = _9220.x;
                float _9222 = _9220.y;
                bool _9213;
                if (_9221 >= _9222)
                {
                    _9213 = _9221 >= _9220.z;
                }
                else
                {
                    _9213 = false;
                }
                int _9214;
                float _9215;
                vec3 _9216;
                if (_9213)
                {
                    bool _9267 = _2738.x >= 0.0;
                    if (_9267)
                    {
                        _9214 = 0;
                    }
                    else
                    {
                        _9214 = 1;
                    }
                    if (_9267)
                    {
                        _9215 = _2738.z;
                    }
                    else
                    {
                        _9215 = -_2738.z;
                    }
                    _9216 = vec3(_9215, _2738.y, _9221);
                }
                else
                {
                    float _9231 = _9220.z;
                    if (_9222 >= _9231)
                    {
                        bool _9250 = _2738.y >= 0.0;
                        if (_9250)
                        {
                            _9214 = 2;
                        }
                        else
                        {
                            _9214 = 3;
                        }
                        if (_9250)
                        {
                            _9215 = -_2738.z;
                        }
                        else
                        {
                            _9215 = _2738.z;
                        }
                        _9216 = vec3(-_2738.x, _9215, _9222);
                    }
                    else
                    {
                        bool _9235 = _2738.z >= 0.0;
                        if (_9235)
                        {
                            _9214 = 4;
                        }
                        else
                        {
                            _9214 = 5;
                        }
                        if (_9235)
                        {
                            _9215 = -_2738.x;
                        }
                        else
                        {
                            _9215 = _2738.x;
                        }
                        _9216 = vec3(_9215, _2738.y, _9231);
                    }
                }
                vec4 _9341 = vec4(_10574, _10574, _10574, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _9282 = _9341.w;
                vec4 _9360 = vec4(_10574, _10574, _10574, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _9284 = _9360.w;
                if (_9216.z < _9282)
                {
                    _9213 = true;
                }
                else
                {
                    _9213 = _9216.z > _9284;
                }
                if (_9213)
                {
                    _9212 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _9295 = vec2(1.5, 1.0) / vec2(float(_9203.x), float(_9203.y));
                _9212 = vec3((clamp(((_9216.xy * vec2(0.5, -0.5)) / vec2(_9216.z)) + vec2(0.5), _9295, vec2(1.0) - _9295) + vec2(float(_9214 - 3 * (_9214 / 3)), float(_9214 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9284 / (_9284 - _9282)) * (1.0 - (_9282 / _9216.z)));
                break;
            } while(false);
            vec2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = vec2(_9212.x, 1.0 - _9212.y);
            }
            else
            {
                _45 = _9212.xy;
            }
            if ((_9212.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _45, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
            {
                ambientOcclusion = 1.0 - draw.shadow.y;
            }
            else
            {
                ambientOcclusion = 1.0;
            }
            probeW = ambientOcclusion;
        }
        else
        {
            if (draw.shadow.w == 5.0)
            {
                radius = 0;
                for (;;)
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sunDir = vec3(0.0, 1.0, 0.0);
                        break;
                    }
                    int _2984 = 4 + (2 * radius);
                    if (draw.environment.data[_2984].w == 0.0)
                    {
                        sunDir = normalize(draw.environment.data[_2984].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8302;
                do
                {
                    float _8318 = clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8320 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8303;
                    if (draw.shadow.w == 4.0)
                    {
                        _8303 = true;
                    }
                    else
                    {
                        _8303 = draw.shadow.w == 5.0;
                    }
                    int _8304;
                    int _8305;
                    float _8306;
                    float _8307;
                    if (_8303)
                    {
                        int _8338 = int(draw.cascadeShadow.data[13].x);
                        if (_8338 < 2)
                        {
                            _8302 = 1.0;
                            break;
                        }
                        mat4 _8699 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        mat4 _8703 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        mat4 _8707 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8369 = 1.0 - _8318;
                        vec3 _8373 = garnet_varying0 + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8369)));
                        _8304 = 0;
                        mat4 _8308;
                        bool _8309;
                        bool _8310;
                        bool _8311;
                        for (;;)
                        {
                            if (!(_8304 < 3))
                            {
                                _8305 = -1;
                                _8306 = 0.0;
                                break;
                            }
                            if (_8304 >= _8338)
                            {
                                _8305 = -1;
                                _8306 = 0.0;
                                break;
                            }
                            if (_8304 == 0)
                            {
                                _8308 = _8699;
                            }
                            else
                            {
                                if (_8304 == 1)
                                {
                                    _8308 = _8703;
                                }
                                else
                                {
                                    _8308 = _8707;
                                }
                            }
                            vec4 _8398 = vec4(_8373, 1.0) * _8308;
                            float _8400 = _8398.w;
                            vec3 _8402 = _8398.xyz / vec3(_8400);
                            if (_8400 > 0.0)
                            {
                                _8303 = abs(_8402.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8303 = false;
                            }
                            if (_8303)
                            {
                                _8309 = abs(_8402.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8309 = false;
                            }
                            if (_8309)
                            {
                                _8310 = _8402.z >= 0.0;
                            }
                            else
                            {
                                _8310 = false;
                            }
                            if (_8310)
                            {
                                _8311 = _8402.z <= 1.0;
                            }
                            else
                            {
                                _8311 = false;
                            }
                            if (_8311)
                            {
                                _8305 = _8304;
                                _8306 = max(abs(_8402.x), abs(_8402.y));
                                break;
                            }
                            _8304++;
                            continue;
                        }
                        if (_8305 < 0)
                        {
                            _8302 = 1.0;
                            break;
                        }
                        float _8452 = draw.cascadeShadow.data[14].z / float(_8338);
                        float _8457 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8369));
                        bool _8461 = _8305 == 0;
                        if (_8461)
                        {
                            _8307 = 1.0;
                        }
                        else
                        {
                            if (_8305 == 1)
                            {
                                _8307 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8307 = 3.0;
                            }
                        }
                        float _8471 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8369);
                        if (_8461)
                        {
                            _8308 = _8699;
                        }
                        else
                        {
                            if (_8305 == 1)
                            {
                                _8308 = _8703;
                            }
                            else
                            {
                                _8308 = _8707;
                            }
                        }
                        vec4 _8491 = vec4(draw.cascadeShadow.data[14].x + (float(_8305) * _8452), draw.cascadeShadow.data[14].y, _8452, draw.cascadeShadow.data[14].w);
                        float _8493 = _8457 * _8307;
                        float _8709;
                        do
                        {
                            vec4 _8721 = vec4(garnet_varying0 + (geomNormal * (_8471 * _8307)), 1.0) * _8308;
                            float _8723 = _8721.w;
                            vec3 _8725 = _8721.xyz / vec3(_8723);
                            bool _8710;
                            if (_8723 <= 0.0)
                            {
                                _8710 = true;
                            }
                            else
                            {
                                _8710 = any(greaterThan(abs(_8725.xy), vec2(0.99500000476837158203125)));
                            }
                            if (_8710)
                            {
                                _8710 = true;
                            }
                            else
                            {
                                _8710 = _8725.z < 0.0;
                            }
                            if (_8710)
                            {
                                _8710 = true;
                            }
                            else
                            {
                                _8710 = _8725.z > 1.0;
                            }
                            if (_8710)
                            {
                                _8709 = 1.0;
                                break;
                            }
                            uvec2 _8871 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _8878 = vec2(float(_8871.x), float(_8871.y));
                            vec2 _8751 = _8491.zw * _8878;
                            vec2 _8756 = ((_8725.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _8751;
                            int _8711 = 0;
                            float _8713 = 0.0;
                            int _8712 = 0;
                            for (;;)
                            {
                                if (!(_8711 < 8))
                                {
                                    break;
                                }
                                float _8881 = float(_8711);
                                float _8887 = (_8881 * 2.3999631404876708984375) + _8320;
                                vec2 _8777 = _8491.xy + (clamp(_8756 + ((vec2(cos(_8887), sin(_8887)) * sqrt((_8881 + 0.5) * 0.125)) * 5.5), vec2(0.5), _8751 - vec2(0.5)) / _8878);
                                float _8779 = _8777.y;
                                _8777.y = mix(_8779, 1.0 - _8779, draw.options.z);
                                float _8894 = dot(textureLod(garnet_sampler1, _8777, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_8894 < (_8725.z - _8493))
                                {
                                    _8713 += _8894;
                                    _8712++;
                                }
                                _8711++;
                                continue;
                            }
                            if (_8712 == 0)
                            {
                                _8709 = 1.0;
                                break;
                            }
                            float _8811 = _8725.z;
                            float _8816 = clamp(1.14999997615814208984375 + (max(_8811 - (_8713 / float(_8712)), 0.0) * (130.0 / _8307)), 1.14999997615814208984375, 7.5);
                            _8711 = 0;
                            float _8715 = 0.0;
                            for (;;)
                            {
                                if (!(_8711 < 16))
                                {
                                    break;
                                }
                                float _8897 = float(_8711);
                                float _8903 = (_8897 * 2.3999631404876708984375) + _8320;
                                vec2 _8834 = _8491.xy + (clamp(_8756 + ((vec2(cos(_8903), sin(_8903)) * sqrt((_8897 + 0.5) * 0.0625)) * _8816), vec2(0.5), _8751 - vec2(0.5)) / _8878);
                                float _8836 = _8834.y;
                                _8834.y = mix(_8836, 1.0 - _8836, draw.options.z);
                                if ((_8811 - _8493) > dot(textureLod(garnet_sampler1, _8834, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8713 = 1.0;
                                }
                                else
                                {
                                    _8713 = 0.0;
                                }
                                _8711++;
                                _8715 += _8713;
                                continue;
                            }
                            _8709 = 1.0 - (draw.cascadeShadow.data[13].z * (_8715 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8303 = (_8305 + 1) < _8338;
                        }
                        else
                        {
                            _8303 = false;
                        }
                        if (_8303)
                        {
                            float _8512 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8306);
                            if (_8512 > 0.0)
                            {
                                int _8516 = _8305 + 1;
                                bool _8517 = _8516 == 1;
                                float _8312;
                                if (_8517)
                                {
                                    _8312 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8312 = 3.0;
                                }
                                mat4 _8313;
                                if (_8517)
                                {
                                    _8313 = _8703;
                                }
                                else
                                {
                                    _8313 = _8707;
                                }
                                vec4 _8531 = vec4(draw.cascadeShadow.data[14].x + (float(_8516) * _8452), draw.cascadeShadow.data[14].y, _8452, draw.cascadeShadow.data[14].w);
                                float _8533 = _8457 * _8312;
                                float _8912;
                                do
                                {
                                    vec4 _8924 = vec4(garnet_varying0 + (geomNormal * (_8471 * _8312)), 1.0) * _8313;
                                    float _8926 = _8924.w;
                                    vec3 _8928 = _8924.xyz / vec3(_8926);
                                    bool _8913;
                                    if (_8926 <= 0.0)
                                    {
                                        _8913 = true;
                                    }
                                    else
                                    {
                                        _8913 = any(greaterThan(abs(_8928.xy), vec2(0.99500000476837158203125)));
                                    }
                                    if (_8913)
                                    {
                                        _8913 = true;
                                    }
                                    else
                                    {
                                        _8913 = _8928.z < 0.0;
                                    }
                                    if (_8913)
                                    {
                                        _8913 = true;
                                    }
                                    else
                                    {
                                        _8913 = _8928.z > 1.0;
                                    }
                                    if (_8913)
                                    {
                                        _8912 = 1.0;
                                        break;
                                    }
                                    uvec2 _9074 = uvec2(textureSize(garnet_sampler1, 0));
                                    vec2 _9081 = vec2(float(_9074.x), float(_9074.y));
                                    vec2 _8954 = _8531.zw * _9081;
                                    vec2 _8959 = ((_8928.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _8954;
                                    int _8914 = 0;
                                    float _8916 = 0.0;
                                    int _8915 = 0;
                                    for (;;)
                                    {
                                        if (!(_8914 < 8))
                                        {
                                            break;
                                        }
                                        float _9084 = float(_8914);
                                        float _9090 = (_9084 * 2.3999631404876708984375) + _8320;
                                        vec2 _8980 = _8531.xy + (clamp(_8959 + ((vec2(cos(_9090), sin(_9090)) * sqrt((_9084 + 0.5) * 0.125)) * 5.5), vec2(0.5), _8954 - vec2(0.5)) / _9081);
                                        float _8982 = _8980.y;
                                        _8980.y = mix(_8982, 1.0 - _8982, draw.options.z);
                                        float _9097 = dot(textureLod(garnet_sampler1, _8980, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9097 < (_8928.z - _8533))
                                        {
                                            _8916 += _9097;
                                            _8915++;
                                        }
                                        _8914++;
                                        continue;
                                    }
                                    if (_8915 == 0)
                                    {
                                        _8912 = 1.0;
                                        break;
                                    }
                                    float _9014 = _8928.z;
                                    float _9019 = clamp(1.14999997615814208984375 + (max(_9014 - (_8916 / float(_8915)), 0.0) * (130.0 / _8312)), 1.14999997615814208984375, 7.5);
                                    _8914 = 0;
                                    float _8918 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_8914 < 16))
                                        {
                                            break;
                                        }
                                        float _9100 = float(_8914);
                                        float _9106 = (_9100 * 2.3999631404876708984375) + _8320;
                                        vec2 _9037 = _8531.xy + (clamp(_8959 + ((vec2(cos(_9106), sin(_9106)) * sqrt((_9100 + 0.5) * 0.0625)) * _9019), vec2(0.5), _8954 - vec2(0.5)) / _9081);
                                        float _9039 = _9037.y;
                                        _9037.y = mix(_9039, 1.0 - _9039, draw.options.z);
                                        if ((_9014 - _8533) > dot(textureLod(garnet_sampler1, _9037, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8916 = 1.0;
                                        }
                                        else
                                        {
                                            _8916 = 0.0;
                                        }
                                        _8914++;
                                        _8918 += _8916;
                                        continue;
                                    }
                                    _8912 = 1.0 - (draw.cascadeShadow.data[13].z * (_8918 * 0.0625));
                                    break;
                                } while(false);
                                _8302 = mix(_8709, _8912, _8512);
                                break;
                            }
                        }
                        _8302 = _8709;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8303 = true;
                    }
                    else
                    {
                        _8303 = draw.shadow.w == 3.0;
                    }
                    if (!_8303)
                    {
                        _8302 = 1.0;
                        break;
                    }
                    float _8555 = 1.0 - _8318;
                    float _8564 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8555));
                    vec4 _8568 = vec4(garnet_varying0 + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8555))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _8570 = _8568.w;
                    vec3 _8572 = _8568.xyz / vec3(_8570);
                    if (_8570 <= 0.0)
                    {
                        _8303 = true;
                    }
                    else
                    {
                        _8303 = any(greaterThan(abs(_8572.xy), vec2(0.99500000476837158203125)));
                    }
                    if (_8303)
                    {
                        _8303 = true;
                    }
                    else
                    {
                        _8303 = _8572.z < 0.0;
                    }
                    if (_8303)
                    {
                        _8303 = true;
                    }
                    else
                    {
                        _8303 = _8572.z > 1.0;
                    }
                    if (_8303)
                    {
                        _8302 = 1.0;
                        break;
                    }
                    vec2 _9119 = (_8572.xy * vec2(0.5, -0.5)) + vec2(0.5);
                    vec2 _9114;
                    if (draw.options.z > 0.0)
                    {
                        _9114 = vec2(_9119.x, 1.0 - _9119.y);
                    }
                    else
                    {
                        _9114 = _9119;
                    }
                    uvec2 _9138 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8600 = vec2(1.0) / vec2(float(_9138.x), float(_9138.y));
                    _8304 = 0;
                    _8306 = 0.0;
                    _8305 = 0;
                    for (;;)
                    {
                        if (!(_8304 < 8))
                        {
                            break;
                        }
                        float _9148 = float(_8304);
                        float _9154 = (_9148 * 2.3999631404876708984375) + _8320;
                        float _9161 = dot(textureLod(garnet_sampler1, clamp(_9114 + (((vec2(cos(_9154), sin(_9154)) * sqrt((_9148 + 0.5) * 0.125)) * 6.5) * _8600), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9161 < (_8572.z - _8564))
                        {
                            _8306 += _9161;
                            _8305++;
                        }
                        _8304++;
                        continue;
                    }
                    if (_8305 == 0)
                    {
                        _8302 = 1.0;
                        break;
                    }
                    float _8639 = _8572.z;
                    float _8648 = clamp(1.25 + (max(_8639 - (_8306 / float(_8305)), 0.0) * 140.0), 1.25, 8.5);
                    _8304 = 0;
                    _8307 = 0.0;
                    for (;;)
                    {
                        if (!(_8304 < 16))
                        {
                            break;
                        }
                        float _9164 = float(_8304);
                        float _9170 = (_9164 * 2.3999631404876708984375) + _8320;
                        if ((_8639 - _8564) > dot(textureLod(garnet_sampler1, clamp(_9114 + (((vec2(cos(_9170), sin(_9170)) * sqrt((_9164 + 0.5) * 0.0625)) * _8648) * _8600), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8306 = 1.0;
                        }
                        else
                        {
                            _8306 = 0.0;
                        }
                        _8304++;
                        _8307 += _8306;
                        continue;
                    }
                    _8302 = 1.0 - (draw.shadow.y * (_8307 * 0.0625));
                    break;
                } while(false);
                probeW = _8302;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    mat4 _7830 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _7834 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _7838 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uvec2 _7845 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _7852 = vec2(float(_7845.x), float(_7845.y));
                    float _7854;
                    do
                    {
                        int _7868 = int(draw.cascadeShadow.data[13].x);
                        if (_7868 < 2)
                        {
                            _7854 = 1.0;
                            break;
                        }
                        int _7855 = 0;
                        int _7856;
                        mat4 _7857;
                        bool _7858;
                        float _7859;
                        bool _7860;
                        bool _7861;
                        bool _7862;
                        for (;;)
                        {
                            if (!(_7855 < 3))
                            {
                                _7856 = -1;
                                _7859 = 0.0;
                                break;
                            }
                            if (_7855 >= _7868)
                            {
                                _7856 = -1;
                                _7859 = 0.0;
                                break;
                            }
                            if (_7855 == 0)
                            {
                                _7857 = _7830;
                            }
                            else
                            {
                                if (_7855 == 1)
                                {
                                    _7857 = _7834;
                                }
                                else
                                {
                                    _7857 = _7838;
                                }
                            }
                            vec4 _7896 = vec4(garnet_varying0, 1.0) * _7857;
                            float _7898 = _7896.w;
                            vec3 _7900 = _7896.xyz / vec3(_7898);
                            if (_7898 > 0.0)
                            {
                                _7858 = abs(_7900.x) <= 1.0;
                            }
                            else
                            {
                                _7858 = false;
                            }
                            if (_7858)
                            {
                                _7860 = abs(_7900.y) <= 1.0;
                            }
                            else
                            {
                                _7860 = false;
                            }
                            if (_7860)
                            {
                                _7861 = _7900.z >= 0.0;
                            }
                            else
                            {
                                _7861 = false;
                            }
                            if (_7861)
                            {
                                _7862 = _7900.z <= 1.0;
                            }
                            else
                            {
                                _7862 = false;
                            }
                            if (_7862)
                            {
                                _7856 = _7855;
                                _7859 = max(abs(_7900.x), abs(_7900.y));
                                break;
                            }
                            _7855++;
                            continue;
                        }
                        if (_7856 < 0)
                        {
                            _7854 = 1.0;
                            break;
                        }
                        float _7948 = draw.cascadeShadow.data[14].z / float(_7868);
                        bool _7950 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7856 == 0)
                        {
                            _7857 = _7830;
                        }
                        else
                        {
                            if (_7856 == 1)
                            {
                                _7857 = _7834;
                            }
                            else
                            {
                                _7857 = _7838;
                            }
                        }
                        vec4 _7968 = vec4(draw.cascadeShadow.data[14].x + (float(_7856) * _7948), draw.cascadeShadow.data[14].y, _7948, draw.cascadeShadow.data[14].w);
                        float _8006;
                        do
                        {
                            vec4 _8019 = vec4(garnet_varying0, 1.0) * _7857;
                            float _8021 = _8019.w;
                            vec3 _8007 = _8019.xyz / vec3(_8021);
                            bool _8008;
                            if (_8021 <= 0.0)
                            {
                                _8008 = true;
                            }
                            else
                            {
                                _8008 = abs(_8007.x) > 1.0;
                            }
                            if (_8008)
                            {
                                _8008 = true;
                            }
                            else
                            {
                                _8008 = abs(_8007.y) > 1.0;
                            }
                            if (_8008)
                            {
                                _8008 = true;
                            }
                            else
                            {
                                _8008 = _8007.z < 0.0;
                            }
                            if (_8008)
                            {
                                _8008 = true;
                            }
                            else
                            {
                                _8008 = _8007.z > 1.0;
                            }
                            if (_8008)
                            {
                                _8006 = 1.0;
                                break;
                            }
                            vec3 _8057 = _8007;
                            vec2 _8061 = (_8057.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10509 = _8057;
                            _10509.x = _8061.x;
                            _10509.y = _8061.y;
                            _8007 = _10509;
                            vec2 _8067 = _7968.zw * _7852;
                            int _8009;
                            if (_7950)
                            {
                                _8009 = 1;
                            }
                            else
                            {
                                _8009 = 0;
                            }
                            int _8072 = -_8009;
                            int _8010 = _8072;
                            float _8011 = 0.0;
                            float _8014;
                            for (;;)
                            {
                                if (!(_8010 <= _8009))
                                {
                                    break;
                                }
                                int _8012 = _8072;
                                for (;;)
                                {
                                    if (!(_8012 <= _8009))
                                    {
                                        break;
                                    }
                                    vec2 _8105 = _7968.xy + (clamp((_8007.xy * _8067) + vec2(float(_8012), float(_8010)), vec2(0.5), _8067 - vec2(0.5)) / _7852);
                                    float _8107 = _8105.y;
                                    _8105.y = mix(_8107, 1.0 - _8107, draw.options.z);
                                    if ((_8007.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8105, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8014 = 1.0;
                                    }
                                    else
                                    {
                                        _8014 = 0.0;
                                    }
                                    _8012++;
                                    _8011 += _8014;
                                    continue;
                                }
                                _8010++;
                                continue;
                            }
                            float _8138 = _8011;
                            if (_8009 == 1)
                            {
                                _8011 = 9.0;
                            }
                            else
                            {
                                _8011 = 1.0;
                            }
                            _8006 = 1.0 - ((draw.cascadeShadow.data[13].z * _8138) / _8011);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7858 = (_7856 + 1) < _7868;
                        }
                        else
                        {
                            _7858 = false;
                        }
                        if (_7858)
                        {
                            float _7985 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7859);
                            if (_7985 > 0.0)
                            {
                                int _7989 = _7856 + 1;
                                mat4 _7863;
                                if (_7989 == 1)
                                {
                                    _7863 = _7834;
                                }
                                else
                                {
                                    _7863 = _7838;
                                }
                                vec4 _7997 = vec4(draw.cascadeShadow.data[14].x + (float(_7989) * _7948), draw.cascadeShadow.data[14].y, _7948, draw.cascadeShadow.data[14].w);
                                float _8154;
                                do
                                {
                                    vec4 _8167 = vec4(garnet_varying0, 1.0) * _7863;
                                    float _8169 = _8167.w;
                                    vec3 _8155 = _8167.xyz / vec3(_8169);
                                    bool _8156;
                                    if (_8169 <= 0.0)
                                    {
                                        _8156 = true;
                                    }
                                    else
                                    {
                                        _8156 = abs(_8155.x) > 1.0;
                                    }
                                    if (_8156)
                                    {
                                        _8156 = true;
                                    }
                                    else
                                    {
                                        _8156 = abs(_8155.y) > 1.0;
                                    }
                                    if (_8156)
                                    {
                                        _8156 = true;
                                    }
                                    else
                                    {
                                        _8156 = _8155.z < 0.0;
                                    }
                                    if (_8156)
                                    {
                                        _8156 = true;
                                    }
                                    else
                                    {
                                        _8156 = _8155.z > 1.0;
                                    }
                                    if (_8156)
                                    {
                                        _8154 = 1.0;
                                        break;
                                    }
                                    vec3 _8205 = _8155;
                                    vec2 _8209 = (_8205.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                    vec3 _10515 = _8205;
                                    _10515.x = _8209.x;
                                    _10515.y = _8209.y;
                                    _8155 = _10515;
                                    vec2 _8215 = _7997.zw * _7852;
                                    int _8157;
                                    if (_7950)
                                    {
                                        _8157 = 1;
                                    }
                                    else
                                    {
                                        _8157 = 0;
                                    }
                                    int _8220 = -_8157;
                                    int _8158 = _8220;
                                    float _8159 = 0.0;
                                    float _8162;
                                    for (;;)
                                    {
                                        if (!(_8158 <= _8157))
                                        {
                                            break;
                                        }
                                        int _8160 = _8220;
                                        for (;;)
                                        {
                                            if (!(_8160 <= _8157))
                                            {
                                                break;
                                            }
                                            vec2 _8253 = _7997.xy + (clamp((_8155.xy * _8215) + vec2(float(_8160), float(_8158)), vec2(0.5), _8215 - vec2(0.5)) / _7852);
                                            float _8255 = _8253.y;
                                            _8253.y = mix(_8255, 1.0 - _8255, draw.options.z);
                                            if ((_8155.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8253, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8162 = 1.0;
                                            }
                                            else
                                            {
                                                _8162 = 0.0;
                                            }
                                            _8160++;
                                            _8159 += _8162;
                                            continue;
                                        }
                                        _8158++;
                                        continue;
                                    }
                                    float _8286 = _8159;
                                    if (_8157 == 1)
                                    {
                                        _8159 = 9.0;
                                    }
                                    else
                                    {
                                        _8159 = 1.0;
                                    }
                                    _8154 = 1.0 - ((draw.cascadeShadow.data[13].z * _8286) / _8159);
                                    break;
                                } while(false);
                                _7854 = mix(_8006, _8154, _7985);
                                break;
                            }
                        }
                        _7854 = _8006;
                        break;
                    } while(false);
                    probeW = _7854;
                }
                else
                {
                    if (directionalShadow)
                    {
                        vec4 _4348 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                        float _4350 = _4348.w;
                        vec3 q = _4348.xyz / vec3(_4350);
                        if (_4350 > 0.0)
                        {
                            _38 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            _38 = q.z >= 0.0;
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            _38 = q.z <= 1.0;
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            vec2 _7755 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec2 _7750;
                            if (draw.options.z > 0.0)
                            {
                                _7750 = vec2(_7755.x, 1.0 - _7755.y);
                            }
                            else
                            {
                                _7750 = _7755;
                            }
                            uvec2 _7774 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _4386 = vec2(1.0) / vec2(float(_7774.x), float(_7774.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4396 = -radius;
                            y = _4396;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4396;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7750 + (vec2(float(x), float(y)) * _4386), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        ambientOcclusion = 1.0;
                                    }
                                    else
                                    {
                                        ambientOcclusion = 0.0;
                                    }
                                    x++;
                                    probeW += ambientOcclusion;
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
                            probeW = 1.0 - ((draw.shadow.y * probeW) / ambientOcclusion);
                        }
                        else
                        {
                            probeW = 1.0;
                        }
                    }
                    else
                    {
                        probeW = 1.0;
                    }
                }
            }
        }
        radius = 0;
        float rawIdx;
        bool caster;
        bool _48;
        float occlusion;
        float occlusion_1;
        float _9364;
        float _9414;
        vec3 _9415;
        bool _9416;
        int _9417;
        float _9422;
        vec3 _9594;
        bool _9595;
        int _9596;
        float _9597;
        vec3 _9598;
        float _9815;
        int _9817;
        mat4 _9818;
        bool _9819;
        float _9820;
        bool _9821;
        bool _9822;
        bool _9823;
        mat4 _9824;
        float _9967;
        bool _9969;
        int _9970;
        float _9975;
        float _10115;
        bool _10117;
        int _10118;
        float _10123;
        vec3 _10263;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4480 = 2 * radius;
            int _4481 = 4 + _4480;
            bool _4485 = draw.environment.data[_4481].w > 0.0;
            if (_4485)
            {
                sunDir = draw.environment.data[_4481].xyz - garnet_varying0;
            }
            else
            {
                sunDir = draw.environment.data[_4481].xyz;
            }
            float _4496 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4485)
            {
                rawIdx = max(1.0 - (_4496 / draw.environment.data[_4481].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4513 = 5 + _4480;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9364 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4513].w, dot(-(sunDir / vec3(_4496)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9364 = 1.0;
            }
            float gain = rawIdx * _9364;
            if (directionalShadow)
            {
                _38 = draw.environment.data[_4481].w == 0.0;
            }
            else
            {
                _38 = false;
            }
            if (_38)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _4485;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4481].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10574).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _48 = false;
                }
                caster = _48;
            }
            if (caster)
            {
                occlusion = probeW;
            }
            else
            {
                occlusion = 1.0;
            }
            if (caster)
            {
                probeW = 1.0;
            }
            int slot = radius * 6;
            int _4600 = slot + 5;
            if (draw.boundShadow.data[_4600].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4600].z == 5.0;
            }
            if (_48)
            {
                mat4 _9791 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _9795 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _9799 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _9806 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _9813 = vec2(float(_9806.x), float(_9806.y));
                do
                {
                    int _9829 = int(draw.cascadeShadow.data[13].x);
                    if (_9829 < 2)
                    {
                        _9815 = 1.0;
                        break;
                    }
                    int _9816 = 0;
                    for (;;)
                    {
                        if (!(_9816 < 3))
                        {
                            _9817 = -1;
                            _9820 = 0.0;
                            break;
                        }
                        if (_9816 >= _9829)
                        {
                            _9817 = -1;
                            _9820 = 0.0;
                            break;
                        }
                        if (_9816 == 0)
                        {
                            _9818 = _9791;
                        }
                        else
                        {
                            if (_9816 == 1)
                            {
                                _9818 = _9795;
                            }
                            else
                            {
                                _9818 = _9799;
                            }
                        }
                        vec4 _9857 = vec4(garnet_varying0, 1.0) * _9818;
                        float _9859 = _9857.w;
                        vec3 _9861 = _9857.xyz / vec3(_9859);
                        if (_9859 > 0.0)
                        {
                            _9819 = abs(_9861.x) <= 1.0;
                        }
                        else
                        {
                            _9819 = false;
                        }
                        if (_9819)
                        {
                            _9821 = abs(_9861.y) <= 1.0;
                        }
                        else
                        {
                            _9821 = false;
                        }
                        if (_9821)
                        {
                            _9822 = _9861.z >= 0.0;
                        }
                        else
                        {
                            _9822 = false;
                        }
                        if (_9822)
                        {
                            _9823 = _9861.z <= 1.0;
                        }
                        else
                        {
                            _9823 = false;
                        }
                        if (_9823)
                        {
                            _9817 = _9816;
                            _9820 = max(abs(_9861.x), abs(_9861.y));
                            break;
                        }
                        _9816++;
                        continue;
                    }
                    if (_9817 < 0)
                    {
                        _9815 = 1.0;
                        break;
                    }
                    float _9909 = draw.cascadeShadow.data[14].z / float(_9829);
                    bool _9911 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9817 == 0)
                    {
                        _9818 = _9791;
                    }
                    else
                    {
                        if (_9817 == 1)
                        {
                            _9818 = _9795;
                        }
                        else
                        {
                            _9818 = _9799;
                        }
                    }
                    vec4 _9929 = vec4(draw.cascadeShadow.data[14].x + (float(_9817) * _9909), draw.cascadeShadow.data[14].y, _9909, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _9980 = vec4(garnet_varying0, 1.0) * _9818;
                        float _9982 = _9980.w;
                        vec3 _9968 = _9980.xyz / vec3(_9982);
                        if (_9982 <= 0.0)
                        {
                            _9969 = true;
                        }
                        else
                        {
                            _9969 = abs(_9968.x) > 1.0;
                        }
                        if (_9969)
                        {
                            _9969 = true;
                        }
                        else
                        {
                            _9969 = abs(_9968.y) > 1.0;
                        }
                        if (_9969)
                        {
                            _9969 = true;
                        }
                        else
                        {
                            _9969 = _9968.z < 0.0;
                        }
                        if (_9969)
                        {
                            _9969 = true;
                        }
                        else
                        {
                            _9969 = _9968.z > 1.0;
                        }
                        if (_9969)
                        {
                            _9967 = 1.0;
                            break;
                        }
                        vec3 _10018 = _9968;
                        vec2 _10022 = (_10018.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _10563 = _10018;
                        _10563.x = _10022.x;
                        _10563.y = _10022.y;
                        _9968 = _10563;
                        vec2 _10028 = _9929.zw * _9813;
                        if (_9911)
                        {
                            _9970 = 1;
                        }
                        else
                        {
                            _9970 = 0;
                        }
                        int _10033 = -_9970;
                        int _9971 = _10033;
                        float _9972 = 0.0;
                        for (;;)
                        {
                            if (!(_9971 <= _9970))
                            {
                                break;
                            }
                            int _9973 = _10033;
                            for (;;)
                            {
                                if (!(_9973 <= _9970))
                                {
                                    break;
                                }
                                vec2 _10066 = _9929.xy + (clamp((_9968.xy * _10028) + vec2(float(_9973), float(_9971)), vec2(0.5), _10028 - vec2(0.5)) / _9813);
                                float _10068 = _10066.y;
                                _10066.y = mix(_10068, 1.0 - _10068, draw.options.z);
                                if ((_9968.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10066, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9975 = 1.0;
                                }
                                else
                                {
                                    _9975 = 0.0;
                                }
                                _9973++;
                                _9972 += _9975;
                                continue;
                            }
                            _9971++;
                            continue;
                        }
                        float _10099 = _9972;
                        if (_9970 == 1)
                        {
                            _9972 = 9.0;
                        }
                        else
                        {
                            _9972 = 1.0;
                        }
                        _9967 = 1.0 - ((draw.cascadeShadow.data[13].z * _10099) / _9972);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9819 = (_9817 + 1) < _9829;
                    }
                    else
                    {
                        _9819 = false;
                    }
                    if (_9819)
                    {
                        float _9946 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9820);
                        if (_9946 > 0.0)
                        {
                            int _9950 = _9817 + 1;
                            if (_9950 == 1)
                            {
                                _9824 = _9795;
                            }
                            else
                            {
                                _9824 = _9799;
                            }
                            vec4 _9958 = vec4(draw.cascadeShadow.data[14].x + (float(_9950) * _9909), draw.cascadeShadow.data[14].y, _9909, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _10128 = vec4(garnet_varying0, 1.0) * _9824;
                                float _10130 = _10128.w;
                                vec3 _10116 = _10128.xyz / vec3(_10130);
                                if (_10130 <= 0.0)
                                {
                                    _10117 = true;
                                }
                                else
                                {
                                    _10117 = abs(_10116.x) > 1.0;
                                }
                                if (_10117)
                                {
                                    _10117 = true;
                                }
                                else
                                {
                                    _10117 = abs(_10116.y) > 1.0;
                                }
                                if (_10117)
                                {
                                    _10117 = true;
                                }
                                else
                                {
                                    _10117 = _10116.z < 0.0;
                                }
                                if (_10117)
                                {
                                    _10117 = true;
                                }
                                else
                                {
                                    _10117 = _10116.z > 1.0;
                                }
                                if (_10117)
                                {
                                    _10115 = 1.0;
                                    break;
                                }
                                vec3 _10166 = _10116;
                                vec2 _10170 = (_10166.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _10569 = _10166;
                                _10569.x = _10170.x;
                                _10569.y = _10170.y;
                                _10116 = _10569;
                                vec2 _10176 = _9958.zw * _9813;
                                if (_9911)
                                {
                                    _10118 = 1;
                                }
                                else
                                {
                                    _10118 = 0;
                                }
                                int _10181 = -_10118;
                                int _10119 = _10181;
                                float _10120 = 0.0;
                                for (;;)
                                {
                                    if (!(_10119 <= _10118))
                                    {
                                        break;
                                    }
                                    int _10121 = _10181;
                                    for (;;)
                                    {
                                        if (!(_10121 <= _10118))
                                        {
                                            break;
                                        }
                                        vec2 _10214 = _9958.xy + (clamp((_10116.xy * _10176) + vec2(float(_10121), float(_10119)), vec2(0.5), _10176 - vec2(0.5)) / _9813);
                                        float _10216 = _10214.y;
                                        _10214.y = mix(_10216, 1.0 - _10216, draw.options.z);
                                        if ((_10116.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10214, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10123 = 1.0;
                                        }
                                        else
                                        {
                                            _10123 = 0.0;
                                        }
                                        _10121++;
                                        _10120 += _10123;
                                        continue;
                                    }
                                    _10119++;
                                    continue;
                                }
                                float _10247 = _10120;
                                if (_10118 == 1)
                                {
                                    _10120 = 9.0;
                                }
                                else
                                {
                                    _10120 = 1.0;
                                }
                                _10115 = 1.0 - ((draw.cascadeShadow.data[13].z * _10247) / _10120);
                                break;
                            } while(false);
                            _9815 = mix(_9967, _10115, _9946);
                            break;
                        }
                    }
                    _9815 = _9967;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9815;
            }
            else
            {
                if (draw.boundShadow.data[_4600].z > 0.0)
                {
                    mat4 _9398 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4634 = slot + 4;
                    uvec2 _9405 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _9412 = vec2(float(_9405.x), float(_9405.y));
                    do
                    {
                        vec2 _9427 = draw.boundShadow.data[_4634].zw * _9412;
                        if (draw.boundShadow.data[_4600].z == 2.0)
                        {
                            vec3 _9482 = garnet_varying0 - vec4(_9398[0].w, _9398[1].w, _9398[2].w, _10574).xyz;
                            do
                            {
                                vec3 _9602 = abs(_9482);
                                float _9603 = _9602.x;
                                float _9604 = _9602.y;
                                if (_9603 >= _9604)
                                {
                                    _9595 = _9603 >= _9602.z;
                                }
                                else
                                {
                                    _9595 = false;
                                }
                                if (_9595)
                                {
                                    bool _9649 = _9482.x >= 0.0;
                                    if (_9649)
                                    {
                                        _9596 = 0;
                                    }
                                    else
                                    {
                                        _9596 = 1;
                                    }
                                    if (_9649)
                                    {
                                        _9597 = _9482.z;
                                    }
                                    else
                                    {
                                        _9597 = -_9482.z;
                                    }
                                    _9598 = vec3(_9597, _9482.y, _9603);
                                }
                                else
                                {
                                    float _9613 = _9602.z;
                                    if (_9604 >= _9613)
                                    {
                                        bool _9632 = _9482.y >= 0.0;
                                        if (_9632)
                                        {
                                            _9596 = 2;
                                        }
                                        else
                                        {
                                            _9596 = 3;
                                        }
                                        if (_9632)
                                        {
                                            _9597 = -_9482.z;
                                        }
                                        else
                                        {
                                            _9597 = _9482.z;
                                        }
                                        _9598 = vec3(-_9482.x, _9597, _9604);
                                    }
                                    else
                                    {
                                        bool _9617 = _9482.z >= 0.0;
                                        if (_9617)
                                        {
                                            _9596 = 4;
                                        }
                                        else
                                        {
                                            _9596 = 5;
                                        }
                                        if (_9617)
                                        {
                                            _9597 = -_9482.x;
                                        }
                                        else
                                        {
                                            _9597 = _9482.x;
                                        }
                                        _9598 = vec3(_9597, _9482.y, _9613);
                                    }
                                }
                                vec4 _9723 = vec4(_10574, _10574, _10574, _9398[3].x);
                                float _9664 = _9723.w;
                                vec4 _9742 = vec4(_10574, _10574, _10574, _9398[3].y);
                                float _9666 = _9742.w;
                                if (_9598.z < _9664)
                                {
                                    _9595 = true;
                                }
                                else
                                {
                                    _9595 = _9598.z > _9666;
                                }
                                if (_9595)
                                {
                                    _9594 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _9677 = vec2(1.5, 1.0) / _9427;
                                _9594 = vec3((clamp(((_9598.xy * vec2(0.5, -0.5)) / vec2(_9598.z)) + vec2(0.5), _9677, vec2(1.0) - _9677) + vec2(float(_9596 - 3 * (_9596 / 3)), float(_9596 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9666 / (_9666 - _9664)) * (1.0 - (_9664 / _9598.z)));
                                break;
                            } while(false);
                            _9415 = _9594;
                            if (_9594.z < 0.0)
                            {
                                _9414 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _9432 = vec4(garnet_varying0, 1.0) * _9398;
                            float _9434 = _9432.w;
                            _9415 = _9432.xyz / vec3(_9434);
                            if (_9434 <= 0.0)
                            {
                                _9416 = true;
                            }
                            else
                            {
                                _9416 = abs(_9415.x) > 1.0;
                            }
                            if (_9416)
                            {
                                _9416 = true;
                            }
                            else
                            {
                                _9416 = abs(_9415.y) > 1.0;
                            }
                            if (_9416)
                            {
                                _9416 = true;
                            }
                            else
                            {
                                _9416 = _9415.z < 0.0;
                            }
                            if (_9416)
                            {
                                _9416 = true;
                            }
                            else
                            {
                                _9416 = _9415.z > 1.0;
                            }
                            if (_9416)
                            {
                                _9414 = 1.0;
                                break;
                            }
                            vec3 _9470 = _9415;
                            vec2 _9474 = (_9470.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10545 = _9470;
                            _10545.x = _9474.x;
                            _10545.y = _9474.y;
                            _9415 = _10545;
                        }
                        if (draw.boundShadow.data[_4600].z == 3.0)
                        {
                            _9417 = 1;
                        }
                        else
                        {
                            _9417 = 0;
                        }
                        int _9494 = -_9417;
                        int _9418 = _9494;
                        float _9419 = 0.0;
                        for (;;)
                        {
                            if (!(_9418 <= _9417))
                            {
                                break;
                            }
                            int _9420 = _9494;
                            for (;;)
                            {
                                if (!(_9420 <= _9417))
                                {
                                    break;
                                }
                                vec2 _9527 = draw.boundShadow.data[_4634].xy + (clamp((_9415.xy * _9427) + vec2(float(_9420), float(_9418)), vec2(0.5), _9427 - vec2(0.5)) / _9412);
                                float _9529 = _9527.y;
                                _9527.y = mix(_9529, 1.0 - _9529, draw.options.z);
                                if ((_9415.z - draw.boundShadow.data[_4600].x) > dot(textureLod(garnet_sampler1, _9527, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9422 = 1.0;
                                }
                                else
                                {
                                    _9422 = 0.0;
                                }
                                _9420++;
                                _9419 += _9422;
                                continue;
                            }
                            _9418++;
                            continue;
                        }
                        float _9562 = _9419;
                        if (_9417 == 1)
                        {
                            _9419 = 9.0;
                        }
                        else
                        {
                            _9419 = 1.0;
                        }
                        _9414 = 1.0 - ((draw.boundShadow.data[_4600].y * _9562) / _9419);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9414;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_4513].xyz * gain) * gain) * occlusion_1;
            vec3 direction = sunDir / vec3(_4496);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10268 = max(dot(normal, direction), 0.0);
                    if (_10268 <= 0.0)
                    {
                        _10263 = vec3(0.0);
                        break;
                    }
                    float _10273 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _10274 = eye + direction;
                    vec3 _10278 = _10274 * inversesqrt(max(dot(_10274, _10274), 9.9999999747524270787835121154785e-07));
                    float _10280 = max(dot(normal, _10278), 0.0);
                    float _10283 = max(roughness, 0.0900000035762786865234375);
                    float _10286 = ((_10283 * _10283) * _10283) * _10283;
                    float _10290 = ((_10280 * _10280) * (_10286 - 1.0)) + 1.0;
                    float _10295 = 1.0 - _10286;
                    vec3 _10309 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _10314 = _10309 + ((vec3(1.0) - _10309) * pow(1.0 - clamp(dot(eye, _10278), 0.0, 1.0), 5.0));
                    _10263 = (((((vec3(1.0) - _10314) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10314 * (_10286 / ((3.1415927410125732421875 * _10290) * _10290))) * (0.5 / max((_10268 * sqrt(((_10273 * _10273) * _10295) + _10286)) + (_10273 * sqrt(((_10268 * _10268) * _10295) + _10286)), 9.9999997473787516355514526367188e-06)))) * _10268;
                    break;
                } while(false);
                reflected += (radiance * _10263);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4994 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_4994 > 0)
        {
            int _5019 = max(int(vec2(_10574, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5030 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5035 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5040 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5040))), 0, _5040 - 1) * (_5030 * _5035)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5035))), 0, _5035 - 1) * _5030)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5030))), 0, _5030 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_10574, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5128 = y;
                y = min(int(texelFetch(garnet_sampler15, ivec2(0, _5128), 0).x + 0.5), 64);
                x = _5128;
            }
            else
            {
                y = _4994;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            vec3 light_1;
            float _10355;
            vec3 _10368;
            for (;;)
            {
                bool _269_ladder_break = false;
                do
                {
                    if (!(k < 248))
                    {
                        _269_ladder_break = true;
                        break;
                    }
                    if (k >= y)
                    {
                        _269_ladder_break = true;
                        break;
                    }
                    if (useCluster)
                    {
                        vec4 _sampled_4 = texelFetch(garnet_sampler15, ivec2(1 + (k >> 2), x), 0);
                        int lane = k & 3;
                        if (lane == 0)
                        {
                            rawIdx = _sampled_4.x;
                        }
                        else
                        {
                            if (lane == 1)
                            {
                                ambientOcclusion = _sampled_4.y;
                            }
                            else
                            {
                                if (lane == 2)
                                {
                                    ambientOcclusion = _sampled_4.z;
                                }
                                else
                                {
                                    ambientOcclusion = _sampled_4.w;
                                }
                            }
                            rawIdx = ambientOcclusion;
                        }
                        int e_1 = int(rawIdx + 0.5);
                        if (e_1 < 0)
                        {
                            directionalShadow = true;
                        }
                        else
                        {
                            directionalShadow = e_1 >= _4994;
                        }
                        if (directionalShadow)
                        {
                            break;
                        }
                        e = e_1;
                    }
                    else
                    {
                        e = k;
                    }
                    if (draw.clusterParams.y > 0.5)
                    {
                        row = (_5019 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(0, row), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(1, row), 0);
                    vec4 _sampled_7 = texelFetch(garnet_sampler12, ivec2(2, row), 0);
                    float _5237 = _sampled_5.w;
                    bool _5238 = _5237 > 0.0;
                    if (_5238)
                    {
                        sunDir = _sampled_5.xyz - garnet_varying0;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5249 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5238)
                    {
                        directionalShadow = _5249 >= _5237;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5238)
                    {
                        rawIdx = max(1.0 - (_5249 / _5237), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    vec3 direction_1 = sunDir / vec3(_5249);
                    vec3 _5270 = _sampled_7.xyz;
                    if (dot(_5270, _5270) > 0.0)
                    {
                        _10355 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5270));
                    }
                    else
                    {
                        _10355 = 1.0;
                    }
                    float gain_1 = rawIdx * _10355;
                    vec3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10373 = max(dot(normal, direction_1), 0.0);
                            if (_10373 <= 0.0)
                            {
                                _10368 = vec3(0.0);
                                break;
                            }
                            float _10378 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _10379 = eye + direction_1;
                            vec3 _10383 = _10379 * inversesqrt(max(dot(_10379, _10379), 9.9999999747524270787835121154785e-07));
                            float _10385 = max(dot(normal, _10383), 0.0);
                            float _10388 = max(roughness, 0.0900000035762786865234375);
                            float _10391 = ((_10388 * _10388) * _10388) * _10388;
                            float _10395 = ((_10385 * _10385) * (_10391 - 1.0)) + 1.0;
                            float _10400 = 1.0 - _10391;
                            vec3 _10414 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _10419 = _10414 + ((vec3(1.0) - _10414) * pow(1.0 - clamp(dot(eye, _10383), 0.0, 1.0), 5.0));
                            _10368 = (((((vec3(1.0) - _10419) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10419 * (_10391 / ((3.1415927410125732421875 * _10395) * _10395))) * (0.5 / max((_10373 * sqrt(((_10378 * _10378) * _10400) + _10391)) + (_10378 * sqrt(((_10373 * _10373) * _10400) + _10391)), 9.9999997473787516355514526367188e-06)))) * _10373;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10368);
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
                if (_269_ladder_break)
                {
                    break;
                }
                k++;
                continue;
            }
        }
        if (draw.material.z > 0.0)
        {
            sunDir = albedo;
        }
        else
        {
            if (draw.physical.x > 0.0)
            {
                geomNormal = reflected + mappedEmission;
            }
            else
            {
                geomNormal = albedo * light;
            }
            sunDir = geomNormal;
        }
        float fog = (draw.environment.data[1].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        vec3 fogOffset = garnet_varying0 - draw.environment.data[2].xyz;
        vec3 _5366 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _323_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _323_ladder_break = true;
                        break;
                    }
                    int _5381 = 2 * radius;
                    int _5382 = 4 + _5381;
                    if (draw.environment.data[_5382].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5382].xyz;
                    }
                    float _5420 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5381].xyz * draw.environment.data[3].y) * (1.0 - _5420)) / vec3(pow(max((1.0 + _5420) - ((2.0 * draw.environment.data[3].z) * dot(_5366, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _323_ladder_break = true;
                    break;
                } while(false);
                if (_323_ladder_break)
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
        vec3 _5473 = mix(mix(sunDir, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _5473, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_5473 * alpha, alpha);
        break;
    } while(false);
}

