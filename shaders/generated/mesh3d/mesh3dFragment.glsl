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

float _10592;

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
    bool _6067 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _10452 = garnet_varying2;
        vec2 _10453 = garnet_varying5;
        vec2 _10454 = garnet_varying6;
        vec2 _10455 = garnet_varying7;
        vec2 _5579;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5579 = _10455;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5579 = _10454;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5579 = _10453;
                break;
            }
            _5579 = _10452;
            break;
        } while(false);
        vec3 _5605 = vec3(_5579, 1.0);
        float _5609 = dot(draw.uvU.xyz, _5605);
        float _5613 = dot(draw.uvV.xyz, _5605);
        vec2 _5602;
        if (draw.options.y > 0.0)
        {
            _5602 = vec2(_5609, 1.0 - _5613);
        }
        else
        {
            _5602 = vec2(_5609, _5613);
        }
        vec4 _sampled = texture(garnet_sampler0, _5602);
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
            vec3 _10514 = _542;
            _10514.x = _548.x;
            _10514.y = _548.y;
            entryPointParam_mesh3dFragment = vec4(_10514, 1.0);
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
            uvec2 _5631 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_5631.x), float(_5631.y))) - ivec2(1)), 0).xy, 0);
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
            vec4 _10520 = texel;
            _10520.x = geomNormal.x;
            _10520.y = geomNormal.y;
            _10520.z = geomNormal.z;
            texel = _10520;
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
            float _5657 = abs(draw.mapFlags.x) - 1.0;
            vec2 _10460 = garnet_varying2;
            vec2 _10461 = garnet_varying5;
            vec2 _10462 = garnet_varying6;
            vec2 _10463 = garnet_varying7;
            vec2 _5659;
            do
            {
                if (_5657 > 2.5)
                {
                    _5659 = _10463;
                    break;
                }
                if (_5657 > 1.5)
                {
                    _5659 = _10462;
                    break;
                }
                if (_5657 > 0.5)
                {
                    _5659 = _10461;
                    break;
                }
                _5659 = _10460;
                break;
            } while(false);
            vec2 _5682;
            if (draw.mapFlags.x < 0.0)
            {
                _5682 = vec2(_5659.x, 1.0 - _5659.y);
            }
            else
            {
                _5682 = _5659;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _5682);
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
            float _5697 = abs(draw.mapFlags.y) - 1.0;
            vec2 _10468 = garnet_varying2;
            vec2 _10469 = garnet_varying5;
            vec2 _10470 = garnet_varying6;
            vec2 _10471 = garnet_varying7;
            vec2 _5699;
            do
            {
                if (_5697 > 2.5)
                {
                    _5699 = _10471;
                    break;
                }
                if (_5697 > 1.5)
                {
                    _5699 = _10470;
                    break;
                }
                if (_5697 > 0.5)
                {
                    _5699 = _10469;
                    break;
                }
                _5699 = _10468;
                break;
            } while(false);
            vec2 _5722;
            if (draw.mapFlags.y < 0.0)
            {
                _5722 = vec2(_5699.x, 1.0 - _5699.y);
            }
            else
            {
                _5722 = _5699;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _5722);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _5831;
                do
                {
                    vec3 _5840 = garnet_varying8.xyz - (geomNormal * dot(geomNormal, garnet_varying8.xyz));
                    float _5841 = dot(_5840, _5840);
                    if (_5841 < 9.9999999600419720025001879548654e-13)
                    {
                        _5831 = geomNormal;
                        break;
                    }
                    vec3 _5846 = _5840 * inversesqrt(_5841);
                    float _5832;
                    if (garnet_varying8.w < 0.0)
                    {
                        _5832 = -1.0;
                    }
                    else
                    {
                        _5832 = 1.0;
                    }
                    vec3 _5857 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5867 = ((_5846 * (_5857.x * draw.physical.w)) + ((cross(geomNormal, _5846) * _5832) * (_5857.y * draw.physical.w))) + (geomNormal * _5857.z);
                    vec3 _5833;
                    if (dot(_5867, _5867) > 9.9999999600419720025001879548654e-13)
                    {
                        _5833 = normalize(_5867);
                    }
                    else
                    {
                        _5833 = geomNormal;
                    }
                    _5831 = _5833;
                    break;
                } while(false);
                normal = _5831;
            }
            else
            {
                vec3 _5736 = dFdx(garnet_varying0);
                vec3 _5742 = dFdy(garnet_varying0);
                vec2 _5745 = dFdx(_5699);
                vec2 _5751 = dFdy(_5699);
                vec3 _5753;
                do
                {
                    float _5759 = _5745.x;
                    float _5760 = _5751.y;
                    float _5762 = _5745.y;
                    float _5763 = _5751.x;
                    float _5765 = (_5759 * _5760) - (_5762 * _5763);
                    if (abs(_5765) < 9.999999717180685365747194737196e-10)
                    {
                        _5753 = geomNormal;
                        break;
                    }
                    float _5818;
                    if (_5765 > 0.0)
                    {
                        _5818 = 1.0;
                    }
                    else
                    {
                        if (_5765 < 0.0)
                        {
                            _5818 = -1.0;
                        }
                        else
                        {
                            _5818 = 0.0;
                        }
                    }
                    vec3 _5774 = ((_5736 * _5760) - (_5742 * _5762)) * _5818;
                    vec3 _5777 = _5774 - (geomNormal * dot(geomNormal, _5774));
                    float _5778 = dot(_5777, _5777);
                    if (_5778 < 9.9999999600419720025001879548654e-13)
                    {
                        _5753 = geomNormal;
                        break;
                    }
                    vec3 _5783 = _5777 * inversesqrt(_5778);
                    vec3 _5784 = cross(geomNormal, _5783);
                    float _5754;
                    if (dot(_5784, ((_5742 * _5759) - (_5736 * _5763)) * _5818) < 0.0)
                    {
                        _5754 = -1.0;
                    }
                    else
                    {
                        _5754 = 1.0;
                    }
                    vec3 _5798 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5808 = ((_5783 * (_5798.x * draw.physical.w)) + ((_5784 * _5754) * (_5798.y * draw.physical.w))) + (geomNormal * _5798.z);
                    vec3 _5755;
                    if (dot(_5808, _5808) > 9.9999999600419720025001879548654e-13)
                    {
                        _5755 = normalize(_5808);
                    }
                    else
                    {
                        _5755 = geomNormal;
                    }
                    _5753 = _5755;
                    break;
                } while(false);
                normal = _5753;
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
            float _5880 = abs(draw.mapFlags.z) - 1.0;
            vec2 _10476 = garnet_varying2;
            vec2 _10477 = garnet_varying5;
            vec2 _10478 = garnet_varying6;
            vec2 _10479 = garnet_varying7;
            vec2 _5882;
            do
            {
                if (_5880 > 2.5)
                {
                    _5882 = _10479;
                    break;
                }
                if (_5880 > 1.5)
                {
                    _5882 = _10478;
                    break;
                }
                if (_5880 > 0.5)
                {
                    _5882 = _10477;
                    break;
                }
                _5882 = _10476;
                break;
            } while(false);
            vec2 _5905;
            if (draw.mapFlags.z < 0.0)
            {
                _5905 = vec2(_5882.x, 1.0 - _5882.y);
            }
            else
            {
                _5905 = _5882;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _5905).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5920 = abs(draw.mapFlags.w) - 1.0;
            vec2 _10484 = garnet_varying2;
            vec2 _10485 = garnet_varying5;
            vec2 _10486 = garnet_varying6;
            vec2 _10487 = garnet_varying7;
            vec2 _5922;
            do
            {
                if (_5920 > 2.5)
                {
                    _5922 = _10487;
                    break;
                }
                if (_5920 > 1.5)
                {
                    _5922 = _10486;
                    break;
                }
                if (_5920 > 0.5)
                {
                    _5922 = _10485;
                    break;
                }
                _5922 = _10484;
                break;
            } while(false);
            vec2 _5945;
            if (draw.mapFlags.w < 0.0)
            {
                _5945 = vec2(_5922.x, 1.0 - _5922.y);
            }
            else
            {
                _5945 = _5922;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _5945).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _5958;
            do
            {
                if (debugView == 1)
                {
                    _5958 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5958 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5958 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5989 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5958 = vec4(_5989, _5989, _5989, 1.0);
                    break;
                }
                if (debugView == 7)
                {
                    _5958 = vec4(draw.tint.xyz * alpha, alpha);
                    break;
                }
                if (debugView == 5)
                {
                    _5958 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _6058 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _6062 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _6066 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6067 = false;
                int _6068;
                do
                {
                    int _6079 = int(draw.cascadeShadow.data[13].x);
                    if (_6079 < 2)
                    {
                        _6067 = true;
                        _6068 = -1;
                        break;
                    }
                    int _6069 = 0;
                    mat4 _6070;
                    bool _6071;
                    bool _6072;
                    bool _6073;
                    bool _6074;
                    for (;;)
                    {
                        if (!(_6069 < 3))
                        {
                            break;
                        }
                        if (_6069 >= _6079)
                        {
                            break;
                        }
                        if (_6069 == 0)
                        {
                            _6070 = _6058;
                        }
                        else
                        {
                            if (_6069 == 1)
                            {
                                _6070 = _6062;
                            }
                            else
                            {
                                _6070 = _6066;
                            }
                        }
                        vec4 _6107 = vec4(garnet_varying0, 1.0) * _6070;
                        float _6109 = _6107.w;
                        vec3 _6111 = _6107.xyz / vec3(_6109);
                        if (_6109 > 0.0)
                        {
                            _6071 = abs(_6111.x) <= 1.0;
                        }
                        else
                        {
                            _6071 = false;
                        }
                        if (_6071)
                        {
                            _6072 = abs(_6111.y) <= 1.0;
                        }
                        else
                        {
                            _6072 = false;
                        }
                        if (_6072)
                        {
                            _6073 = _6111.z >= 0.0;
                        }
                        else
                        {
                            _6073 = false;
                        }
                        if (_6073)
                        {
                            _6074 = _6111.z <= 1.0;
                        }
                        else
                        {
                            _6074 = false;
                        }
                        if (_6074)
                        {
                            _6067 = true;
                            _6068 = _6069;
                            break;
                        }
                        _6069++;
                        continue;
                    }
                    if (_6067)
                    {
                        break;
                    }
                    _6067 = true;
                    _6068 = -1;
                    break;
                } while(false);
                vec3 _5959;
                if (_6068 == 0)
                {
                    _5959 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6068 == 1)
                    {
                        _5959 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6068 == 2)
                        {
                            _5959 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5959 = vec3(0.5);
                        }
                    }
                }
                _5958 = vec4(_5959 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5958;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _6155 = normal * normal;
        vec3 _6152;
        if (normal.x >= 0.0)
        {
            _6152 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6152 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _6162 = _6152;
        if (normal.y >= 0.0)
        {
            _6152 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6152 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _6170 = _6152;
        if (normal.z >= 0.0)
        {
            _6152 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6152 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _10492 = garnet_varying2;
            vec2 _10493 = garnet_varying5;
            vec2 _10494 = garnet_varying6;
            vec2 _10495 = garnet_varying7;
            float _7256 = abs(draw.lightmap.x) - 1.0;
            vec2 _7258;
            do
            {
                if (_7256 > 2.5)
                {
                    _7258 = _10495;
                    break;
                }
                if (_7256 > 1.5)
                {
                    _7258 = _10494;
                    break;
                }
                if (_7256 > 0.5)
                {
                    _7258 = _10493;
                    break;
                }
                _7258 = _10492;
                break;
            } while(false);
            vec2 _7242 = (_7258 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _7281;
            if (draw.lightmap.x < 0.0)
            {
                _7281 = vec2(_7242.x, 1.0 - _7242.y);
            }
            else
            {
                _7281 = _7242;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _7281).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6212 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6216 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6225 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6227 = _6212 - 1;
                int _6229 = _6216 - 1;
                vec3 _6232 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_6225), float(_6227), float(_6229));
                int _6236 = clamp(int(floor(_6232.x)), 0, _6225);
                int _6240 = clamp(int(floor(_6232.y)), 0, _6227);
                int _6244 = clamp(int(floor(_6232.z)), 0, _6229);
                int _6246 = min((_6236 + 1), _6225);
                int _6248 = min((_6240 + 1), _6227);
                int _6250 = min((_6244 + 1), _6229);
                vec3 _6255 = _6232 - vec3(float(_6236), float(_6240), float(_6244));
                int _6281 = (_6244 * _6212) + _6240;
                int _6277;
                if (draw.probeGrid.z > 0.5)
                {
                    _6277 = ((_6212 * _6216) - 1) - _6281;
                }
                else
                {
                    _6277 = _6281;
                }
                int _6289 = _6236 * 7;
                vec4 _6294 = texelFetch(garnet_sampler11, ivec2(_6289, _6277), 0);
                vec4 _6301 = texelFetch(garnet_sampler11, ivec2(_6289 + 1, _6277), 0);
                vec4 _6308 = texelFetch(garnet_sampler11, ivec2(_6289 + 2, _6277), 0);
                vec4 _6315 = texelFetch(garnet_sampler11, ivec2(_6289 + 3, _6277), 0);
                vec4 _6322 = texelFetch(garnet_sampler11, ivec2(_6289 + 4, _6277), 0);
                vec4 _6329 = texelFetch(garnet_sampler11, ivec2(_6289 + 5, _6277), 0);
                float _6365 = 1.09254801273345947265625 * normal.x;
                vec3 _6395 = max(((((((((_6294.xyz * 0.2820949852466583251953125) + (vec3(_6294.w, _6301.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6301.zw, _6308.x) * (0.48860299587249755859375 * normal.z))) + (_6308.yzw * (0.48860299587249755859375 * normal.x))) + (_6315.xyz * (_6365 * normal.y))) + (vec3(_6315.w, _6322.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6322.zw, _6329.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6329.yzw * (_6365 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6289 + 6, _6277), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6400 = (_6244 * _6212) + _6240;
                int _6396;
                if (draw.probeGrid.z > 0.5)
                {
                    _6396 = ((_6212 * _6216) - 1) - _6400;
                }
                else
                {
                    _6396 = _6400;
                }
                int _6408 = _6246 * 7;
                vec4 _6413 = texelFetch(garnet_sampler11, ivec2(_6408, _6396), 0);
                vec4 _6420 = texelFetch(garnet_sampler11, ivec2(_6408 + 1, _6396), 0);
                vec4 _6427 = texelFetch(garnet_sampler11, ivec2(_6408 + 2, _6396), 0);
                vec4 _6434 = texelFetch(garnet_sampler11, ivec2(_6408 + 3, _6396), 0);
                vec4 _6441 = texelFetch(garnet_sampler11, ivec2(_6408 + 4, _6396), 0);
                vec4 _6448 = texelFetch(garnet_sampler11, ivec2(_6408 + 5, _6396), 0);
                float _6484 = 1.09254801273345947265625 * normal.x;
                vec3 _6514 = max(((((((((_6413.xyz * 0.2820949852466583251953125) + (vec3(_6413.w, _6420.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6420.zw, _6427.x) * (0.48860299587249755859375 * normal.z))) + (_6427.yzw * (0.48860299587249755859375 * normal.x))) + (_6434.xyz * (_6484 * normal.y))) + (vec3(_6434.w, _6441.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6441.zw, _6448.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6448.yzw * (_6484 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6408 + 6, _6396), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6519 = (_6244 * _6212) + _6248;
                int _6515;
                if (draw.probeGrid.z > 0.5)
                {
                    _6515 = ((_6212 * _6216) - 1) - _6519;
                }
                else
                {
                    _6515 = _6519;
                }
                int _6527 = _6236 * 7;
                vec4 _6532 = texelFetch(garnet_sampler11, ivec2(_6527, _6515), 0);
                vec4 _6539 = texelFetch(garnet_sampler11, ivec2(_6527 + 1, _6515), 0);
                vec4 _6546 = texelFetch(garnet_sampler11, ivec2(_6527 + 2, _6515), 0);
                vec4 _6553 = texelFetch(garnet_sampler11, ivec2(_6527 + 3, _6515), 0);
                vec4 _6560 = texelFetch(garnet_sampler11, ivec2(_6527 + 4, _6515), 0);
                vec4 _6567 = texelFetch(garnet_sampler11, ivec2(_6527 + 5, _6515), 0);
                float _6603 = 1.09254801273345947265625 * normal.x;
                vec3 _6633 = max(((((((((_6532.xyz * 0.2820949852466583251953125) + (vec3(_6532.w, _6539.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6539.zw, _6546.x) * (0.48860299587249755859375 * normal.z))) + (_6546.yzw * (0.48860299587249755859375 * normal.x))) + (_6553.xyz * (_6603 * normal.y))) + (vec3(_6553.w, _6560.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6560.zw, _6567.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6567.yzw * (_6603 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6527 + 6, _6515), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6638 = (_6244 * _6212) + _6248;
                int _6634;
                if (draw.probeGrid.z > 0.5)
                {
                    _6634 = ((_6212 * _6216) - 1) - _6638;
                }
                else
                {
                    _6634 = _6638;
                }
                int _6646 = _6246 * 7;
                vec4 _6651 = texelFetch(garnet_sampler11, ivec2(_6646, _6634), 0);
                vec4 _6658 = texelFetch(garnet_sampler11, ivec2(_6646 + 1, _6634), 0);
                vec4 _6665 = texelFetch(garnet_sampler11, ivec2(_6646 + 2, _6634), 0);
                vec4 _6672 = texelFetch(garnet_sampler11, ivec2(_6646 + 3, _6634), 0);
                vec4 _6679 = texelFetch(garnet_sampler11, ivec2(_6646 + 4, _6634), 0);
                vec4 _6686 = texelFetch(garnet_sampler11, ivec2(_6646 + 5, _6634), 0);
                float _6722 = 1.09254801273345947265625 * normal.x;
                vec3 _6752 = max(((((((((_6651.xyz * 0.2820949852466583251953125) + (vec3(_6651.w, _6658.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6658.zw, _6665.x) * (0.48860299587249755859375 * normal.z))) + (_6665.yzw * (0.48860299587249755859375 * normal.x))) + (_6672.xyz * (_6722 * normal.y))) + (vec3(_6672.w, _6679.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6679.zw, _6686.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6686.yzw * (_6722 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6646 + 6, _6634), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6757 = (_6250 * _6212) + _6240;
                int _6753;
                if (draw.probeGrid.z > 0.5)
                {
                    _6753 = ((_6212 * _6216) - 1) - _6757;
                }
                else
                {
                    _6753 = _6757;
                }
                int _6765 = _6236 * 7;
                vec4 _6770 = texelFetch(garnet_sampler11, ivec2(_6765, _6753), 0);
                vec4 _6777 = texelFetch(garnet_sampler11, ivec2(_6765 + 1, _6753), 0);
                vec4 _6784 = texelFetch(garnet_sampler11, ivec2(_6765 + 2, _6753), 0);
                vec4 _6791 = texelFetch(garnet_sampler11, ivec2(_6765 + 3, _6753), 0);
                vec4 _6798 = texelFetch(garnet_sampler11, ivec2(_6765 + 4, _6753), 0);
                vec4 _6805 = texelFetch(garnet_sampler11, ivec2(_6765 + 5, _6753), 0);
                float _6841 = 1.09254801273345947265625 * normal.x;
                vec3 _6871 = max(((((((((_6770.xyz * 0.2820949852466583251953125) + (vec3(_6770.w, _6777.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6777.zw, _6784.x) * (0.48860299587249755859375 * normal.z))) + (_6784.yzw * (0.48860299587249755859375 * normal.x))) + (_6791.xyz * (_6841 * normal.y))) + (vec3(_6791.w, _6798.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6798.zw, _6805.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6805.yzw * (_6841 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6765 + 6, _6753), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6876 = (_6250 * _6212) + _6240;
                int _6872;
                if (draw.probeGrid.z > 0.5)
                {
                    _6872 = ((_6212 * _6216) - 1) - _6876;
                }
                else
                {
                    _6872 = _6876;
                }
                int _6884 = _6246 * 7;
                vec4 _6889 = texelFetch(garnet_sampler11, ivec2(_6884, _6872), 0);
                vec4 _6896 = texelFetch(garnet_sampler11, ivec2(_6884 + 1, _6872), 0);
                vec4 _6903 = texelFetch(garnet_sampler11, ivec2(_6884 + 2, _6872), 0);
                vec4 _6910 = texelFetch(garnet_sampler11, ivec2(_6884 + 3, _6872), 0);
                vec4 _6917 = texelFetch(garnet_sampler11, ivec2(_6884 + 4, _6872), 0);
                vec4 _6924 = texelFetch(garnet_sampler11, ivec2(_6884 + 5, _6872), 0);
                float _6960 = 1.09254801273345947265625 * normal.x;
                vec3 _6990 = max(((((((((_6889.xyz * 0.2820949852466583251953125) + (vec3(_6889.w, _6896.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6896.zw, _6903.x) * (0.48860299587249755859375 * normal.z))) + (_6903.yzw * (0.48860299587249755859375 * normal.x))) + (_6910.xyz * (_6960 * normal.y))) + (vec3(_6910.w, _6917.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6917.zw, _6924.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6924.yzw * (_6960 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6884 + 6, _6872), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6995 = (_6250 * _6212) + _6248;
                int _6991;
                if (draw.probeGrid.z > 0.5)
                {
                    _6991 = ((_6212 * _6216) - 1) - _6995;
                }
                else
                {
                    _6991 = _6995;
                }
                int _7003 = _6236 * 7;
                vec4 _7008 = texelFetch(garnet_sampler11, ivec2(_7003, _6991), 0);
                vec4 _7015 = texelFetch(garnet_sampler11, ivec2(_7003 + 1, _6991), 0);
                vec4 _7022 = texelFetch(garnet_sampler11, ivec2(_7003 + 2, _6991), 0);
                vec4 _7029 = texelFetch(garnet_sampler11, ivec2(_7003 + 3, _6991), 0);
                vec4 _7036 = texelFetch(garnet_sampler11, ivec2(_7003 + 4, _6991), 0);
                vec4 _7043 = texelFetch(garnet_sampler11, ivec2(_7003 + 5, _6991), 0);
                float _7079 = 1.09254801273345947265625 * normal.x;
                vec3 _7109 = max(((((((((_7008.xyz * 0.2820949852466583251953125) + (vec3(_7008.w, _7015.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7015.zw, _7022.x) * (0.48860299587249755859375 * normal.z))) + (_7022.yzw * (0.48860299587249755859375 * normal.x))) + (_7029.xyz * (_7079 * normal.y))) + (vec3(_7029.w, _7036.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7036.zw, _7043.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7043.yzw * (_7079 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7003 + 6, _6991), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _7114 = (_6250 * _6212) + _6248;
                int _7110;
                if (draw.probeGrid.z > 0.5)
                {
                    _7110 = ((_6212 * _6216) - 1) - _7114;
                }
                else
                {
                    _7110 = _7114;
                }
                int _7122 = _6246 * 7;
                vec4 _7127 = texelFetch(garnet_sampler11, ivec2(_7122, _7110), 0);
                vec4 _7134 = texelFetch(garnet_sampler11, ivec2(_7122 + 1, _7110), 0);
                vec4 _7141 = texelFetch(garnet_sampler11, ivec2(_7122 + 2, _7110), 0);
                vec4 _7148 = texelFetch(garnet_sampler11, ivec2(_7122 + 3, _7110), 0);
                vec4 _7155 = texelFetch(garnet_sampler11, ivec2(_7122 + 4, _7110), 0);
                vec4 _7162 = texelFetch(garnet_sampler11, ivec2(_7122 + 5, _7110), 0);
                float _7198 = 1.09254801273345947265625 * normal.x;
                vec3 _7228 = max(((((((((_7127.xyz * 0.2820949852466583251953125) + (vec3(_7127.w, _7134.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7134.zw, _7141.x) * (0.48860299587249755859375 * normal.z))) + (_7141.yzw * (0.48860299587249755859375 * normal.x))) + (_7148.xyz * (_7198 * normal.y))) + (vec3(_7148.w, _7155.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7155.zw, _7162.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7162.yzw * (_7198 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7122 + 6, _7110), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _6265 = vec3(_6255.x);
                vec3 _6271 = vec3(_6255.y);
                probe = mix(mix(mix(_6395, _6514, _6265), mix(_6633, _6752, _6265), _6271), mix(mix(_6871, _6990, _6265), mix(_7109, _7228, _6265), _6271), vec3(_6255.z));
            }
            else
            {
                probe = ((_6162 * _6155.x) + (_6170 * _6155.y)) + (_6152 * _6155.z);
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
                float _7294;
                do
                {
                    vec3 _7300 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _7305 = min(min(_7300.x, _7300.y), _7300.z);
                    if (_7305 <= 0.0)
                    {
                        _7294 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7294 = 1.0;
                        break;
                    }
                    _7294 = clamp(_7305 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7294 > 0.0)
                {
                    uvec2 _7322 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _7329 = vec2(float(_7322.x), float(_7322.y));
                    vec3 _7330;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7330 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7330 = normal;
                    }
                    vec3 _7331;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _7444;
                        do
                        {
                            float _7445;
                            if (abs(_7330.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7330.x < 0.0)
                                {
                                    _7445 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7445 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7445 = _7330.x;
                            }
                            float _7446;
                            if (abs(_7330.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7330.y < 0.0)
                                {
                                    _7446 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7446 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7446 = _7330.y;
                            }
                            float _7447;
                            if (abs(_7330.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7330.z < 0.0)
                                {
                                    _7447 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7447 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7447 = _7330.z;
                            }
                            vec3 _7485 = vec3(_7445, _7446, _7447);
                            vec3 _7490 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _7485, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _7485);
                            float _7495 = min(min(_7490.x, _7490.y), _7490.z);
                            if (_7495 <= 0.0)
                            {
                                _7444 = _7330;
                                break;
                            }
                            vec3 _7501 = (garnet_varying0 + (_7330 * _7495)) - draw.reflectionOrigin.xyz;
                            vec3 _7448;
                            if (dot(_7501, _7501) > 1.0000000133514319600180897396058e-10)
                            {
                                _7448 = normalize(_7501);
                            }
                            else
                            {
                                _7448 = _7330;
                            }
                            _7444 = _7448;
                            break;
                        } while(false);
                        _7331 = _7444;
                    }
                    else
                    {
                        _7331 = _7330;
                    }
                    vec3 _7332;
                    if (abs(_7331.y) < 0.89999997615814208984375)
                    {
                        _7332 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7332 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7371 = normalize(cross(_7332, _7331));
                    vec3 _7373 = cross(_7331, _7371);
                    float _7374 = roughness * roughness;
                    vec3 _7333 = vec3(0.0);
                    int _7335 = 0;
                    vec3 _7334 = vec3(0.0);
                    vec3 _7336;
                    float _7337;
                    vec3 _7338;
                    vec3 _7339;
                    vec2 _7511;
                    bool _7539;
                    int _7540;
                    float _7541;
                    vec2 _7542;
                    SPIRV_CROSS_LOOP
                    for (;;)
                    {
                        if (!(_7335 < 5))
                        {
                            break;
                        }
                        if (_7335 < 2)
                        {
                            _7336 = _7371;
                        }
                        else
                        {
                            _7336 = _7373;
                        }
                        if ((_7335 & 1) == 0)
                        {
                            _7337 = _7374;
                        }
                        else
                        {
                            _7337 = -_7374;
                        }
                        bool _7396 = _7335 == 4;
                        if (_7396)
                        {
                            _7338 = _7331;
                        }
                        else
                        {
                            _7338 = normalize(_7331 + (_7336 * _7337));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            vec3 _7545 = abs(_7338);
                            float _7546 = _7545.x;
                            float _7547 = _7545.y;
                            if (_7546 >= _7547)
                            {
                                _7539 = _7546 >= _7545.z;
                            }
                            else
                            {
                                _7539 = false;
                            }
                            if (_7539)
                            {
                                bool _7598 = _7338.x >= 0.0;
                                if (_7598)
                                {
                                    _7540 = 0;
                                }
                                else
                                {
                                    _7540 = 1;
                                }
                                if (_7598)
                                {
                                    _7541 = -_7338.z;
                                }
                                else
                                {
                                    _7541 = _7338.z;
                                }
                                _7542 = vec2(_7541, -_7338.y) / vec2(max(_7546, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7556 = _7545.z;
                                if (_7547 >= _7556)
                                {
                                    bool _7579 = _7338.y >= 0.0;
                                    if (_7579)
                                    {
                                        _7540 = 2;
                                    }
                                    else
                                    {
                                        _7540 = 3;
                                    }
                                    if (_7579)
                                    {
                                        _7541 = _7338.z;
                                    }
                                    else
                                    {
                                        _7541 = -_7338.z;
                                    }
                                    _7542 = vec2(_7338.x, _7541) / vec2(max(_7547, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7560 = _7338.z >= 0.0;
                                    if (_7560)
                                    {
                                        _7540 = 4;
                                    }
                                    else
                                    {
                                        _7540 = 5;
                                    }
                                    if (_7560)
                                    {
                                        _7541 = _7338.x;
                                    }
                                    else
                                    {
                                        _7541 = -_7338.x;
                                    }
                                    _7542 = vec2(_7541, -_7338.y) / vec2(max(_7556, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            vec2 _7618 = vec2(0.5) / max(_7329 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                            vec2 _7634 = (clamp((_7542 * 0.5) + vec2(0.5), _7618, vec2(1.0) - _7618) + vec2(float(_7540 - 3 * (_7540 / 3)), float(_7540 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                            float _7636 = _7634.y;
                            _7511 = vec2(_7634.x, mix(_7636, 1.0 - _7636, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7535 = acos(clamp(_7338.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7511 = vec2(fract(atan(_7338.z, _7338.x) * 0.15915493667125701904296875), mix(_7535, 1.0 - _7535, draw.clusterDepthParams.w));
                        }
                        vec3 _7524 = textureLod(garnet_sampler14, _7511, 0.0).xyz;
                        if (_7396)
                        {
                            _7339 = _7524;
                        }
                        else
                        {
                            _7339 = _7333;
                            _7334 += _7524;
                        }
                        _7333 = _7339;
                        _7335++;
                        continue;
                    }
                    vec3 _7423 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(_7333, _7334 * 0.25, vec3(_7374 * 0.800000011920928955078125)) * (_7423 + ((max(vec3(1.0 - roughness), _7423) - _7423) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7294));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7294;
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
                vec3 _7640;
                if (dot(eye, eye) > 0.0)
                {
                    _7640 = normalize(reflect(-eye, normal));
                }
                else
                {
                    _7640 = normal;
                }
                vec3 _7641;
                if (abs(_7640.y) < 0.89999997615814208984375)
                {
                    _7641 = vec3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7641 = vec3(1.0, 0.0, 0.0);
                }
                vec3 _7666 = normalize(cross(_7641, _7640));
                vec3 _7668 = cross(_7640, _7666);
                float _7669 = roughness * roughness;
                float _7670 = _7669 * 5.0;
                float _7750 = acos(clamp(_7640.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7643 = 0;
                vec3 _7642 = vec3(0.0);
                vec3 _7644;
                float _7645;
                SPIRV_CROSS_LOOP
                for (;;)
                {
                    if (!(_7643 < 4))
                    {
                        break;
                    }
                    if (_7643 < 2)
                    {
                        _7644 = _7666;
                    }
                    else
                    {
                        _7644 = _7668;
                    }
                    if ((_7643 & 1) == 0)
                    {
                        _7645 = _7669;
                    }
                    else
                    {
                        _7645 = -_7669;
                    }
                    vec3 _7702 = normalize(_7640 + (_7644 * _7645));
                    float _7764 = acos(clamp(_7702.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7643++;
                    _7642 += textureLod(garnet_sampler7, vec2(fract(atan(_7702.z, _7702.x) * 0.15915493667125701904296875), mix(_7764, 1.0 - _7764, draw.environment.data[21].w)), _7670).xyz;
                    continue;
                }
                vec3 _7719 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                reflected += ((((mix(textureLod(garnet_sampler7, vec2(fract(atan(_7640.z, _7640.x) * 0.15915493667125701904296875), mix(_7750, 1.0 - _7750, draw.environment.data[21].w)), _7670).xyz, _7642 * 0.25, vec3(_7669 * 0.800000011920928955078125)) * (_7719 + ((max(vec3(1.0 - roughness), _7719) - _7719) * pow(1.0 - clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (vec3(1.0) + (_7719 * ((_7669 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
            vec3 _2748 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10592).xyz;
            uvec2 _9221 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _9230;
            do
            {
                vec3 _9238 = abs(_2748);
                float _9239 = _9238.x;
                float _9240 = _9238.y;
                bool _9231;
                if (_9239 >= _9240)
                {
                    _9231 = _9239 >= _9238.z;
                }
                else
                {
                    _9231 = false;
                }
                int _9232;
                float _9233;
                vec3 _9234;
                if (_9231)
                {
                    bool _9285 = _2748.x >= 0.0;
                    if (_9285)
                    {
                        _9232 = 0;
                    }
                    else
                    {
                        _9232 = 1;
                    }
                    if (_9285)
                    {
                        _9233 = _2748.z;
                    }
                    else
                    {
                        _9233 = -_2748.z;
                    }
                    _9234 = vec3(_9233, _2748.y, _9239);
                }
                else
                {
                    float _9249 = _9238.z;
                    if (_9240 >= _9249)
                    {
                        bool _9268 = _2748.y >= 0.0;
                        if (_9268)
                        {
                            _9232 = 2;
                        }
                        else
                        {
                            _9232 = 3;
                        }
                        if (_9268)
                        {
                            _9233 = -_2748.z;
                        }
                        else
                        {
                            _9233 = _2748.z;
                        }
                        _9234 = vec3(-_2748.x, _9233, _9240);
                    }
                    else
                    {
                        bool _9253 = _2748.z >= 0.0;
                        if (_9253)
                        {
                            _9232 = 4;
                        }
                        else
                        {
                            _9232 = 5;
                        }
                        if (_9253)
                        {
                            _9233 = -_2748.x;
                        }
                        else
                        {
                            _9233 = _2748.x;
                        }
                        _9234 = vec3(_9233, _2748.y, _9249);
                    }
                }
                vec4 _9359 = vec4(_10592, _10592, _10592, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _9300 = _9359.w;
                vec4 _9378 = vec4(_10592, _10592, _10592, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _9302 = _9378.w;
                if (_9234.z < _9300)
                {
                    _9231 = true;
                }
                else
                {
                    _9231 = _9234.z > _9302;
                }
                if (_9231)
                {
                    _9230 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _9313 = vec2(1.5, 1.0) / vec2(float(_9221.x), float(_9221.y));
                _9230 = vec3((clamp(((_9234.xy * vec2(0.5, -0.5)) / vec2(_9234.z)) + vec2(0.5), _9313, vec2(1.0) - _9313) + vec2(float(_9232 - 3 * (_9232 / 3)), float(_9232 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9302 / (_9302 - _9300)) * (1.0 - (_9300 / _9234.z)));
                break;
            } while(false);
            vec2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = vec2(_9230.x, 1.0 - _9230.y);
            }
            else
            {
                _45 = _9230.xy;
            }
            if ((_9230.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _45, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                    int _2994 = 4 + (2 * radius);
                    if (draw.environment.data[_2994].w == 0.0)
                    {
                        sunDir = normalize(draw.environment.data[_2994].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8320;
                do
                {
                    float _8336 = clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8338 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8321;
                    if (draw.shadow.w == 4.0)
                    {
                        _8321 = true;
                    }
                    else
                    {
                        _8321 = draw.shadow.w == 5.0;
                    }
                    int _8322;
                    int _8323;
                    float _8324;
                    float _8325;
                    if (_8321)
                    {
                        int _8356 = int(draw.cascadeShadow.data[13].x);
                        if (_8356 < 2)
                        {
                            _8320 = 1.0;
                            break;
                        }
                        mat4 _8717 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        mat4 _8721 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        mat4 _8725 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8387 = 1.0 - _8336;
                        vec3 _8391 = garnet_varying0 + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8387)));
                        _8322 = 0;
                        mat4 _8326;
                        bool _8327;
                        bool _8328;
                        bool _8329;
                        for (;;)
                        {
                            if (!(_8322 < 3))
                            {
                                _8323 = -1;
                                _8324 = 0.0;
                                break;
                            }
                            if (_8322 >= _8356)
                            {
                                _8323 = -1;
                                _8324 = 0.0;
                                break;
                            }
                            if (_8322 == 0)
                            {
                                _8326 = _8717;
                            }
                            else
                            {
                                if (_8322 == 1)
                                {
                                    _8326 = _8721;
                                }
                                else
                                {
                                    _8326 = _8725;
                                }
                            }
                            vec4 _8416 = vec4(_8391, 1.0) * _8326;
                            float _8418 = _8416.w;
                            vec3 _8420 = _8416.xyz / vec3(_8418);
                            if (_8418 > 0.0)
                            {
                                _8321 = abs(_8420.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8321 = false;
                            }
                            if (_8321)
                            {
                                _8327 = abs(_8420.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8327 = false;
                            }
                            if (_8327)
                            {
                                _8328 = _8420.z >= 0.0;
                            }
                            else
                            {
                                _8328 = false;
                            }
                            if (_8328)
                            {
                                _8329 = _8420.z <= 1.0;
                            }
                            else
                            {
                                _8329 = false;
                            }
                            if (_8329)
                            {
                                _8323 = _8322;
                                _8324 = max(abs(_8420.x), abs(_8420.y));
                                break;
                            }
                            _8322++;
                            continue;
                        }
                        if (_8323 < 0)
                        {
                            _8320 = 1.0;
                            break;
                        }
                        float _8470 = draw.cascadeShadow.data[14].z / float(_8356);
                        float _8475 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8387));
                        bool _8479 = _8323 == 0;
                        if (_8479)
                        {
                            _8325 = 1.0;
                        }
                        else
                        {
                            if (_8323 == 1)
                            {
                                _8325 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8325 = 3.0;
                            }
                        }
                        float _8489 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8387);
                        if (_8479)
                        {
                            _8326 = _8717;
                        }
                        else
                        {
                            if (_8323 == 1)
                            {
                                _8326 = _8721;
                            }
                            else
                            {
                                _8326 = _8725;
                            }
                        }
                        vec4 _8509 = vec4(draw.cascadeShadow.data[14].x + (float(_8323) * _8470), draw.cascadeShadow.data[14].y, _8470, draw.cascadeShadow.data[14].w);
                        float _8511 = _8475 * _8325;
                        float _8727;
                        do
                        {
                            vec4 _8739 = vec4(garnet_varying0 + (geomNormal * (_8489 * _8325)), 1.0) * _8326;
                            float _8741 = _8739.w;
                            vec3 _8743 = _8739.xyz / vec3(_8741);
                            bool _8728;
                            if (_8741 <= 0.0)
                            {
                                _8728 = true;
                            }
                            else
                            {
                                _8728 = any(greaterThan(abs(_8743.xy), vec2(0.99500000476837158203125)));
                            }
                            if (_8728)
                            {
                                _8728 = true;
                            }
                            else
                            {
                                _8728 = _8743.z < 0.0;
                            }
                            if (_8728)
                            {
                                _8728 = true;
                            }
                            else
                            {
                                _8728 = _8743.z > 1.0;
                            }
                            if (_8728)
                            {
                                _8727 = 1.0;
                                break;
                            }
                            uvec2 _8889 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _8896 = vec2(float(_8889.x), float(_8889.y));
                            vec2 _8769 = _8509.zw * _8896;
                            vec2 _8774 = ((_8743.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _8769;
                            int _8729 = 0;
                            float _8731 = 0.0;
                            int _8730 = 0;
                            for (;;)
                            {
                                if (!(_8729 < 8))
                                {
                                    break;
                                }
                                float _8899 = float(_8729);
                                float _8905 = (_8899 * 2.3999631404876708984375) + _8338;
                                vec2 _8795 = _8509.xy + (clamp(_8774 + ((vec2(cos(_8905), sin(_8905)) * sqrt((_8899 + 0.5) * 0.125)) * 5.5), vec2(0.5), _8769 - vec2(0.5)) / _8896);
                                float _8797 = _8795.y;
                                _8795.y = mix(_8797, 1.0 - _8797, draw.options.z);
                                float _8912 = dot(textureLod(garnet_sampler1, _8795, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_8912 < (_8743.z - _8511))
                                {
                                    _8731 += _8912;
                                    _8730++;
                                }
                                _8729++;
                                continue;
                            }
                            if (_8730 == 0)
                            {
                                _8727 = 1.0;
                                break;
                            }
                            float _8829 = _8743.z;
                            float _8834 = clamp(1.14999997615814208984375 + (max(_8829 - (_8731 / float(_8730)), 0.0) * (130.0 / _8325)), 1.14999997615814208984375, 7.5);
                            _8729 = 0;
                            float _8733 = 0.0;
                            for (;;)
                            {
                                if (!(_8729 < 16))
                                {
                                    break;
                                }
                                float _8915 = float(_8729);
                                float _8921 = (_8915 * 2.3999631404876708984375) + _8338;
                                vec2 _8852 = _8509.xy + (clamp(_8774 + ((vec2(cos(_8921), sin(_8921)) * sqrt((_8915 + 0.5) * 0.0625)) * _8834), vec2(0.5), _8769 - vec2(0.5)) / _8896);
                                float _8854 = _8852.y;
                                _8852.y = mix(_8854, 1.0 - _8854, draw.options.z);
                                if ((_8829 - _8511) > dot(textureLod(garnet_sampler1, _8852, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8731 = 1.0;
                                }
                                else
                                {
                                    _8731 = 0.0;
                                }
                                _8729++;
                                _8733 += _8731;
                                continue;
                            }
                            _8727 = 1.0 - (draw.cascadeShadow.data[13].z * (_8733 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8321 = (_8323 + 1) < _8356;
                        }
                        else
                        {
                            _8321 = false;
                        }
                        if (_8321)
                        {
                            float _8530 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8324);
                            if (_8530 > 0.0)
                            {
                                int _8534 = _8323 + 1;
                                bool _8535 = _8534 == 1;
                                float _8330;
                                if (_8535)
                                {
                                    _8330 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8330 = 3.0;
                                }
                                mat4 _8331;
                                if (_8535)
                                {
                                    _8331 = _8721;
                                }
                                else
                                {
                                    _8331 = _8725;
                                }
                                vec4 _8549 = vec4(draw.cascadeShadow.data[14].x + (float(_8534) * _8470), draw.cascadeShadow.data[14].y, _8470, draw.cascadeShadow.data[14].w);
                                float _8551 = _8475 * _8330;
                                float _8930;
                                do
                                {
                                    vec4 _8942 = vec4(garnet_varying0 + (geomNormal * (_8489 * _8330)), 1.0) * _8331;
                                    float _8944 = _8942.w;
                                    vec3 _8946 = _8942.xyz / vec3(_8944);
                                    bool _8931;
                                    if (_8944 <= 0.0)
                                    {
                                        _8931 = true;
                                    }
                                    else
                                    {
                                        _8931 = any(greaterThan(abs(_8946.xy), vec2(0.99500000476837158203125)));
                                    }
                                    if (_8931)
                                    {
                                        _8931 = true;
                                    }
                                    else
                                    {
                                        _8931 = _8946.z < 0.0;
                                    }
                                    if (_8931)
                                    {
                                        _8931 = true;
                                    }
                                    else
                                    {
                                        _8931 = _8946.z > 1.0;
                                    }
                                    if (_8931)
                                    {
                                        _8930 = 1.0;
                                        break;
                                    }
                                    uvec2 _9092 = uvec2(textureSize(garnet_sampler1, 0));
                                    vec2 _9099 = vec2(float(_9092.x), float(_9092.y));
                                    vec2 _8972 = _8549.zw * _9099;
                                    vec2 _8977 = ((_8946.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _8972;
                                    int _8932 = 0;
                                    float _8934 = 0.0;
                                    int _8933 = 0;
                                    for (;;)
                                    {
                                        if (!(_8932 < 8))
                                        {
                                            break;
                                        }
                                        float _9102 = float(_8932);
                                        float _9108 = (_9102 * 2.3999631404876708984375) + _8338;
                                        vec2 _8998 = _8549.xy + (clamp(_8977 + ((vec2(cos(_9108), sin(_9108)) * sqrt((_9102 + 0.5) * 0.125)) * 5.5), vec2(0.5), _8972 - vec2(0.5)) / _9099);
                                        float _9000 = _8998.y;
                                        _8998.y = mix(_9000, 1.0 - _9000, draw.options.z);
                                        float _9115 = dot(textureLod(garnet_sampler1, _8998, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9115 < (_8946.z - _8551))
                                        {
                                            _8934 += _9115;
                                            _8933++;
                                        }
                                        _8932++;
                                        continue;
                                    }
                                    if (_8933 == 0)
                                    {
                                        _8930 = 1.0;
                                        break;
                                    }
                                    float _9032 = _8946.z;
                                    float _9037 = clamp(1.14999997615814208984375 + (max(_9032 - (_8934 / float(_8933)), 0.0) * (130.0 / _8330)), 1.14999997615814208984375, 7.5);
                                    _8932 = 0;
                                    float _8936 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_8932 < 16))
                                        {
                                            break;
                                        }
                                        float _9118 = float(_8932);
                                        float _9124 = (_9118 * 2.3999631404876708984375) + _8338;
                                        vec2 _9055 = _8549.xy + (clamp(_8977 + ((vec2(cos(_9124), sin(_9124)) * sqrt((_9118 + 0.5) * 0.0625)) * _9037), vec2(0.5), _8972 - vec2(0.5)) / _9099);
                                        float _9057 = _9055.y;
                                        _9055.y = mix(_9057, 1.0 - _9057, draw.options.z);
                                        if ((_9032 - _8551) > dot(textureLod(garnet_sampler1, _9055, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8934 = 1.0;
                                        }
                                        else
                                        {
                                            _8934 = 0.0;
                                        }
                                        _8932++;
                                        _8936 += _8934;
                                        continue;
                                    }
                                    _8930 = 1.0 - (draw.cascadeShadow.data[13].z * (_8936 * 0.0625));
                                    break;
                                } while(false);
                                _8320 = mix(_8727, _8930, _8530);
                                break;
                            }
                        }
                        _8320 = _8727;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8321 = true;
                    }
                    else
                    {
                        _8321 = draw.shadow.w == 3.0;
                    }
                    if (!_8321)
                    {
                        _8320 = 1.0;
                        break;
                    }
                    float _8573 = 1.0 - _8336;
                    float _8582 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8573));
                    vec4 _8586 = vec4(garnet_varying0 + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8573))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _8588 = _8586.w;
                    vec3 _8590 = _8586.xyz / vec3(_8588);
                    if (_8588 <= 0.0)
                    {
                        _8321 = true;
                    }
                    else
                    {
                        _8321 = any(greaterThan(abs(_8590.xy), vec2(0.99500000476837158203125)));
                    }
                    if (_8321)
                    {
                        _8321 = true;
                    }
                    else
                    {
                        _8321 = _8590.z < 0.0;
                    }
                    if (_8321)
                    {
                        _8321 = true;
                    }
                    else
                    {
                        _8321 = _8590.z > 1.0;
                    }
                    if (_8321)
                    {
                        _8320 = 1.0;
                        break;
                    }
                    vec2 _9137 = (_8590.xy * vec2(0.5, -0.5)) + vec2(0.5);
                    vec2 _9132;
                    if (draw.options.z > 0.0)
                    {
                        _9132 = vec2(_9137.x, 1.0 - _9137.y);
                    }
                    else
                    {
                        _9132 = _9137;
                    }
                    uvec2 _9156 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8618 = vec2(1.0) / vec2(float(_9156.x), float(_9156.y));
                    _8322 = 0;
                    _8324 = 0.0;
                    _8323 = 0;
                    for (;;)
                    {
                        if (!(_8322 < 8))
                        {
                            break;
                        }
                        float _9166 = float(_8322);
                        float _9172 = (_9166 * 2.3999631404876708984375) + _8338;
                        float _9179 = dot(textureLod(garnet_sampler1, clamp(_9132 + (((vec2(cos(_9172), sin(_9172)) * sqrt((_9166 + 0.5) * 0.125)) * 6.5) * _8618), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9179 < (_8590.z - _8582))
                        {
                            _8324 += _9179;
                            _8323++;
                        }
                        _8322++;
                        continue;
                    }
                    if (_8323 == 0)
                    {
                        _8320 = 1.0;
                        break;
                    }
                    float _8657 = _8590.z;
                    float _8666 = clamp(1.25 + (max(_8657 - (_8324 / float(_8323)), 0.0) * 140.0), 1.25, 8.5);
                    _8322 = 0;
                    _8325 = 0.0;
                    for (;;)
                    {
                        if (!(_8322 < 16))
                        {
                            break;
                        }
                        float _9182 = float(_8322);
                        float _9188 = (_9182 * 2.3999631404876708984375) + _8338;
                        if ((_8657 - _8582) > dot(textureLod(garnet_sampler1, clamp(_9132 + (((vec2(cos(_9188), sin(_9188)) * sqrt((_9182 + 0.5) * 0.0625)) * _8666) * _8618), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8324 = 1.0;
                        }
                        else
                        {
                            _8324 = 0.0;
                        }
                        _8322++;
                        _8325 += _8324;
                        continue;
                    }
                    _8320 = 1.0 - (draw.shadow.y * (_8325 * 0.0625));
                    break;
                } while(false);
                probeW = _8320;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    mat4 _7848 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _7852 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _7856 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uvec2 _7863 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _7870 = vec2(float(_7863.x), float(_7863.y));
                    float _7872;
                    do
                    {
                        int _7886 = int(draw.cascadeShadow.data[13].x);
                        if (_7886 < 2)
                        {
                            _7872 = 1.0;
                            break;
                        }
                        int _7873 = 0;
                        int _7874;
                        mat4 _7875;
                        bool _7876;
                        float _7877;
                        bool _7878;
                        bool _7879;
                        bool _7880;
                        for (;;)
                        {
                            if (!(_7873 < 3))
                            {
                                _7874 = -1;
                                _7877 = 0.0;
                                break;
                            }
                            if (_7873 >= _7886)
                            {
                                _7874 = -1;
                                _7877 = 0.0;
                                break;
                            }
                            if (_7873 == 0)
                            {
                                _7875 = _7848;
                            }
                            else
                            {
                                if (_7873 == 1)
                                {
                                    _7875 = _7852;
                                }
                                else
                                {
                                    _7875 = _7856;
                                }
                            }
                            vec4 _7914 = vec4(garnet_varying0, 1.0) * _7875;
                            float _7916 = _7914.w;
                            vec3 _7918 = _7914.xyz / vec3(_7916);
                            if (_7916 > 0.0)
                            {
                                _7876 = abs(_7918.x) <= 1.0;
                            }
                            else
                            {
                                _7876 = false;
                            }
                            if (_7876)
                            {
                                _7878 = abs(_7918.y) <= 1.0;
                            }
                            else
                            {
                                _7878 = false;
                            }
                            if (_7878)
                            {
                                _7879 = _7918.z >= 0.0;
                            }
                            else
                            {
                                _7879 = false;
                            }
                            if (_7879)
                            {
                                _7880 = _7918.z <= 1.0;
                            }
                            else
                            {
                                _7880 = false;
                            }
                            if (_7880)
                            {
                                _7874 = _7873;
                                _7877 = max(abs(_7918.x), abs(_7918.y));
                                break;
                            }
                            _7873++;
                            continue;
                        }
                        if (_7874 < 0)
                        {
                            _7872 = 1.0;
                            break;
                        }
                        float _7966 = draw.cascadeShadow.data[14].z / float(_7886);
                        bool _7968 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7874 == 0)
                        {
                            _7875 = _7848;
                        }
                        else
                        {
                            if (_7874 == 1)
                            {
                                _7875 = _7852;
                            }
                            else
                            {
                                _7875 = _7856;
                            }
                        }
                        vec4 _7986 = vec4(draw.cascadeShadow.data[14].x + (float(_7874) * _7966), draw.cascadeShadow.data[14].y, _7966, draw.cascadeShadow.data[14].w);
                        float _8024;
                        do
                        {
                            vec4 _8037 = vec4(garnet_varying0, 1.0) * _7875;
                            float _8039 = _8037.w;
                            vec3 _8025 = _8037.xyz / vec3(_8039);
                            bool _8026;
                            if (_8039 <= 0.0)
                            {
                                _8026 = true;
                            }
                            else
                            {
                                _8026 = abs(_8025.x) > 1.0;
                            }
                            if (_8026)
                            {
                                _8026 = true;
                            }
                            else
                            {
                                _8026 = abs(_8025.y) > 1.0;
                            }
                            if (_8026)
                            {
                                _8026 = true;
                            }
                            else
                            {
                                _8026 = _8025.z < 0.0;
                            }
                            if (_8026)
                            {
                                _8026 = true;
                            }
                            else
                            {
                                _8026 = _8025.z > 1.0;
                            }
                            if (_8026)
                            {
                                _8024 = 1.0;
                                break;
                            }
                            vec3 _8075 = _8025;
                            vec2 _8079 = (_8075.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10527 = _8075;
                            _10527.x = _8079.x;
                            _10527.y = _8079.y;
                            _8025 = _10527;
                            vec2 _8085 = _7986.zw * _7870;
                            int _8027;
                            if (_7968)
                            {
                                _8027 = 1;
                            }
                            else
                            {
                                _8027 = 0;
                            }
                            int _8090 = -_8027;
                            int _8028 = _8090;
                            float _8029 = 0.0;
                            float _8032;
                            for (;;)
                            {
                                if (!(_8028 <= _8027))
                                {
                                    break;
                                }
                                int _8030 = _8090;
                                for (;;)
                                {
                                    if (!(_8030 <= _8027))
                                    {
                                        break;
                                    }
                                    vec2 _8123 = _7986.xy + (clamp((_8025.xy * _8085) + vec2(float(_8030), float(_8028)), vec2(0.5), _8085 - vec2(0.5)) / _7870);
                                    float _8125 = _8123.y;
                                    _8123.y = mix(_8125, 1.0 - _8125, draw.options.z);
                                    if ((_8025.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8123, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8032 = 1.0;
                                    }
                                    else
                                    {
                                        _8032 = 0.0;
                                    }
                                    _8030++;
                                    _8029 += _8032;
                                    continue;
                                }
                                _8028++;
                                continue;
                            }
                            float _8156 = _8029;
                            if (_8027 == 1)
                            {
                                _8029 = 9.0;
                            }
                            else
                            {
                                _8029 = 1.0;
                            }
                            _8024 = 1.0 - ((draw.cascadeShadow.data[13].z * _8156) / _8029);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7876 = (_7874 + 1) < _7886;
                        }
                        else
                        {
                            _7876 = false;
                        }
                        if (_7876)
                        {
                            float _8003 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7877);
                            if (_8003 > 0.0)
                            {
                                int _8007 = _7874 + 1;
                                mat4 _7881;
                                if (_8007 == 1)
                                {
                                    _7881 = _7852;
                                }
                                else
                                {
                                    _7881 = _7856;
                                }
                                vec4 _8015 = vec4(draw.cascadeShadow.data[14].x + (float(_8007) * _7966), draw.cascadeShadow.data[14].y, _7966, draw.cascadeShadow.data[14].w);
                                float _8172;
                                do
                                {
                                    vec4 _8185 = vec4(garnet_varying0, 1.0) * _7881;
                                    float _8187 = _8185.w;
                                    vec3 _8173 = _8185.xyz / vec3(_8187);
                                    bool _8174;
                                    if (_8187 <= 0.0)
                                    {
                                        _8174 = true;
                                    }
                                    else
                                    {
                                        _8174 = abs(_8173.x) > 1.0;
                                    }
                                    if (_8174)
                                    {
                                        _8174 = true;
                                    }
                                    else
                                    {
                                        _8174 = abs(_8173.y) > 1.0;
                                    }
                                    if (_8174)
                                    {
                                        _8174 = true;
                                    }
                                    else
                                    {
                                        _8174 = _8173.z < 0.0;
                                    }
                                    if (_8174)
                                    {
                                        _8174 = true;
                                    }
                                    else
                                    {
                                        _8174 = _8173.z > 1.0;
                                    }
                                    if (_8174)
                                    {
                                        _8172 = 1.0;
                                        break;
                                    }
                                    vec3 _8223 = _8173;
                                    vec2 _8227 = (_8223.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                    vec3 _10533 = _8223;
                                    _10533.x = _8227.x;
                                    _10533.y = _8227.y;
                                    _8173 = _10533;
                                    vec2 _8233 = _8015.zw * _7870;
                                    int _8175;
                                    if (_7968)
                                    {
                                        _8175 = 1;
                                    }
                                    else
                                    {
                                        _8175 = 0;
                                    }
                                    int _8238 = -_8175;
                                    int _8176 = _8238;
                                    float _8177 = 0.0;
                                    float _8180;
                                    for (;;)
                                    {
                                        if (!(_8176 <= _8175))
                                        {
                                            break;
                                        }
                                        int _8178 = _8238;
                                        for (;;)
                                        {
                                            if (!(_8178 <= _8175))
                                            {
                                                break;
                                            }
                                            vec2 _8271 = _8015.xy + (clamp((_8173.xy * _8233) + vec2(float(_8178), float(_8176)), vec2(0.5), _8233 - vec2(0.5)) / _7870);
                                            float _8273 = _8271.y;
                                            _8271.y = mix(_8273, 1.0 - _8273, draw.options.z);
                                            if ((_8173.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8271, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8180 = 1.0;
                                            }
                                            else
                                            {
                                                _8180 = 0.0;
                                            }
                                            _8178++;
                                            _8177 += _8180;
                                            continue;
                                        }
                                        _8176++;
                                        continue;
                                    }
                                    float _8304 = _8177;
                                    if (_8175 == 1)
                                    {
                                        _8177 = 9.0;
                                    }
                                    else
                                    {
                                        _8177 = 1.0;
                                    }
                                    _8172 = 1.0 - ((draw.cascadeShadow.data[13].z * _8304) / _8177);
                                    break;
                                } while(false);
                                _7872 = mix(_8024, _8172, _8003);
                                break;
                            }
                        }
                        _7872 = _8024;
                        break;
                    } while(false);
                    probeW = _7872;
                }
                else
                {
                    if (directionalShadow)
                    {
                        vec4 _4358 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                        float _4360 = _4358.w;
                        vec3 q = _4358.xyz / vec3(_4360);
                        if (_4360 > 0.0)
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
                            vec2 _7773 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec2 _7768;
                            if (draw.options.z > 0.0)
                            {
                                _7768 = vec2(_7773.x, 1.0 - _7773.y);
                            }
                            else
                            {
                                _7768 = _7773;
                            }
                            uvec2 _7792 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _4396 = vec2(1.0) / vec2(float(_7792.x), float(_7792.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4406 = -radius;
                            y = _4406;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4406;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7768 + (vec2(float(x), float(y)) * _4396), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _9382;
        float _9432;
        vec3 _9433;
        bool _9434;
        int _9435;
        float _9440;
        vec3 _9612;
        bool _9613;
        int _9614;
        float _9615;
        vec3 _9616;
        float _9833;
        int _9835;
        mat4 _9836;
        bool _9837;
        float _9838;
        bool _9839;
        bool _9840;
        bool _9841;
        mat4 _9842;
        float _9985;
        bool _9987;
        int _9988;
        float _9993;
        float _10133;
        bool _10135;
        int _10136;
        float _10141;
        vec3 _10281;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4490 = 2 * radius;
            int _4491 = 4 + _4490;
            bool _4495 = draw.environment.data[_4491].w > 0.0;
            if (_4495)
            {
                sunDir = draw.environment.data[_4491].xyz - garnet_varying0;
            }
            else
            {
                sunDir = draw.environment.data[_4491].xyz;
            }
            float _4506 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4495)
            {
                rawIdx = max(1.0 - (_4506 / draw.environment.data[_4491].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4523 = 5 + _4490;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9382 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4523].w, dot(-(sunDir / vec3(_4506)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9382 = 1.0;
            }
            float gain = rawIdx * _9382;
            if (directionalShadow)
            {
                _38 = draw.environment.data[_4491].w == 0.0;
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
                    caster = _4495;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4491].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10592).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _4610 = slot + 5;
            if (draw.boundShadow.data[_4610].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4610].z == 5.0;
            }
            if (_48)
            {
                mat4 _9809 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _9813 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _9817 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _9824 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _9831 = vec2(float(_9824.x), float(_9824.y));
                do
                {
                    int _9847 = int(draw.cascadeShadow.data[13].x);
                    if (_9847 < 2)
                    {
                        _9833 = 1.0;
                        break;
                    }
                    int _9834 = 0;
                    for (;;)
                    {
                        if (!(_9834 < 3))
                        {
                            _9835 = -1;
                            _9838 = 0.0;
                            break;
                        }
                        if (_9834 >= _9847)
                        {
                            _9835 = -1;
                            _9838 = 0.0;
                            break;
                        }
                        if (_9834 == 0)
                        {
                            _9836 = _9809;
                        }
                        else
                        {
                            if (_9834 == 1)
                            {
                                _9836 = _9813;
                            }
                            else
                            {
                                _9836 = _9817;
                            }
                        }
                        vec4 _9875 = vec4(garnet_varying0, 1.0) * _9836;
                        float _9877 = _9875.w;
                        vec3 _9879 = _9875.xyz / vec3(_9877);
                        if (_9877 > 0.0)
                        {
                            _9837 = abs(_9879.x) <= 1.0;
                        }
                        else
                        {
                            _9837 = false;
                        }
                        if (_9837)
                        {
                            _9839 = abs(_9879.y) <= 1.0;
                        }
                        else
                        {
                            _9839 = false;
                        }
                        if (_9839)
                        {
                            _9840 = _9879.z >= 0.0;
                        }
                        else
                        {
                            _9840 = false;
                        }
                        if (_9840)
                        {
                            _9841 = _9879.z <= 1.0;
                        }
                        else
                        {
                            _9841 = false;
                        }
                        if (_9841)
                        {
                            _9835 = _9834;
                            _9838 = max(abs(_9879.x), abs(_9879.y));
                            break;
                        }
                        _9834++;
                        continue;
                    }
                    if (_9835 < 0)
                    {
                        _9833 = 1.0;
                        break;
                    }
                    float _9927 = draw.cascadeShadow.data[14].z / float(_9847);
                    bool _9929 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9835 == 0)
                    {
                        _9836 = _9809;
                    }
                    else
                    {
                        if (_9835 == 1)
                        {
                            _9836 = _9813;
                        }
                        else
                        {
                            _9836 = _9817;
                        }
                    }
                    vec4 _9947 = vec4(draw.cascadeShadow.data[14].x + (float(_9835) * _9927), draw.cascadeShadow.data[14].y, _9927, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _9998 = vec4(garnet_varying0, 1.0) * _9836;
                        float _10000 = _9998.w;
                        vec3 _9986 = _9998.xyz / vec3(_10000);
                        if (_10000 <= 0.0)
                        {
                            _9987 = true;
                        }
                        else
                        {
                            _9987 = abs(_9986.x) > 1.0;
                        }
                        if (_9987)
                        {
                            _9987 = true;
                        }
                        else
                        {
                            _9987 = abs(_9986.y) > 1.0;
                        }
                        if (_9987)
                        {
                            _9987 = true;
                        }
                        else
                        {
                            _9987 = _9986.z < 0.0;
                        }
                        if (_9987)
                        {
                            _9987 = true;
                        }
                        else
                        {
                            _9987 = _9986.z > 1.0;
                        }
                        if (_9987)
                        {
                            _9985 = 1.0;
                            break;
                        }
                        vec3 _10036 = _9986;
                        vec2 _10040 = (_10036.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _10581 = _10036;
                        _10581.x = _10040.x;
                        _10581.y = _10040.y;
                        _9986 = _10581;
                        vec2 _10046 = _9947.zw * _9831;
                        if (_9929)
                        {
                            _9988 = 1;
                        }
                        else
                        {
                            _9988 = 0;
                        }
                        int _10051 = -_9988;
                        int _9989 = _10051;
                        float _9990 = 0.0;
                        for (;;)
                        {
                            if (!(_9989 <= _9988))
                            {
                                break;
                            }
                            int _9991 = _10051;
                            for (;;)
                            {
                                if (!(_9991 <= _9988))
                                {
                                    break;
                                }
                                vec2 _10084 = _9947.xy + (clamp((_9986.xy * _10046) + vec2(float(_9991), float(_9989)), vec2(0.5), _10046 - vec2(0.5)) / _9831);
                                float _10086 = _10084.y;
                                _10084.y = mix(_10086, 1.0 - _10086, draw.options.z);
                                if ((_9986.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10084, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9993 = 1.0;
                                }
                                else
                                {
                                    _9993 = 0.0;
                                }
                                _9991++;
                                _9990 += _9993;
                                continue;
                            }
                            _9989++;
                            continue;
                        }
                        float _10117 = _9990;
                        if (_9988 == 1)
                        {
                            _9990 = 9.0;
                        }
                        else
                        {
                            _9990 = 1.0;
                        }
                        _9985 = 1.0 - ((draw.cascadeShadow.data[13].z * _10117) / _9990);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9837 = (_9835 + 1) < _9847;
                    }
                    else
                    {
                        _9837 = false;
                    }
                    if (_9837)
                    {
                        float _9964 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9838);
                        if (_9964 > 0.0)
                        {
                            int _9968 = _9835 + 1;
                            if (_9968 == 1)
                            {
                                _9842 = _9813;
                            }
                            else
                            {
                                _9842 = _9817;
                            }
                            vec4 _9976 = vec4(draw.cascadeShadow.data[14].x + (float(_9968) * _9927), draw.cascadeShadow.data[14].y, _9927, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _10146 = vec4(garnet_varying0, 1.0) * _9842;
                                float _10148 = _10146.w;
                                vec3 _10134 = _10146.xyz / vec3(_10148);
                                if (_10148 <= 0.0)
                                {
                                    _10135 = true;
                                }
                                else
                                {
                                    _10135 = abs(_10134.x) > 1.0;
                                }
                                if (_10135)
                                {
                                    _10135 = true;
                                }
                                else
                                {
                                    _10135 = abs(_10134.y) > 1.0;
                                }
                                if (_10135)
                                {
                                    _10135 = true;
                                }
                                else
                                {
                                    _10135 = _10134.z < 0.0;
                                }
                                if (_10135)
                                {
                                    _10135 = true;
                                }
                                else
                                {
                                    _10135 = _10134.z > 1.0;
                                }
                                if (_10135)
                                {
                                    _10133 = 1.0;
                                    break;
                                }
                                vec3 _10184 = _10134;
                                vec2 _10188 = (_10184.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _10587 = _10184;
                                _10587.x = _10188.x;
                                _10587.y = _10188.y;
                                _10134 = _10587;
                                vec2 _10194 = _9976.zw * _9831;
                                if (_9929)
                                {
                                    _10136 = 1;
                                }
                                else
                                {
                                    _10136 = 0;
                                }
                                int _10199 = -_10136;
                                int _10137 = _10199;
                                float _10138 = 0.0;
                                for (;;)
                                {
                                    if (!(_10137 <= _10136))
                                    {
                                        break;
                                    }
                                    int _10139 = _10199;
                                    for (;;)
                                    {
                                        if (!(_10139 <= _10136))
                                        {
                                            break;
                                        }
                                        vec2 _10232 = _9976.xy + (clamp((_10134.xy * _10194) + vec2(float(_10139), float(_10137)), vec2(0.5), _10194 - vec2(0.5)) / _9831);
                                        float _10234 = _10232.y;
                                        _10232.y = mix(_10234, 1.0 - _10234, draw.options.z);
                                        if ((_10134.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10232, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10141 = 1.0;
                                        }
                                        else
                                        {
                                            _10141 = 0.0;
                                        }
                                        _10139++;
                                        _10138 += _10141;
                                        continue;
                                    }
                                    _10137++;
                                    continue;
                                }
                                float _10265 = _10138;
                                if (_10136 == 1)
                                {
                                    _10138 = 9.0;
                                }
                                else
                                {
                                    _10138 = 1.0;
                                }
                                _10133 = 1.0 - ((draw.cascadeShadow.data[13].z * _10265) / _10138);
                                break;
                            } while(false);
                            _9833 = mix(_9985, _10133, _9964);
                            break;
                        }
                    }
                    _9833 = _9985;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9833;
            }
            else
            {
                if (draw.boundShadow.data[_4610].z > 0.0)
                {
                    mat4 _9416 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4644 = slot + 4;
                    uvec2 _9423 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _9430 = vec2(float(_9423.x), float(_9423.y));
                    do
                    {
                        vec2 _9445 = draw.boundShadow.data[_4644].zw * _9430;
                        if (draw.boundShadow.data[_4610].z == 2.0)
                        {
                            vec3 _9500 = garnet_varying0 - vec4(_9416[0].w, _9416[1].w, _9416[2].w, _10592).xyz;
                            do
                            {
                                vec3 _9620 = abs(_9500);
                                float _9621 = _9620.x;
                                float _9622 = _9620.y;
                                if (_9621 >= _9622)
                                {
                                    _9613 = _9621 >= _9620.z;
                                }
                                else
                                {
                                    _9613 = false;
                                }
                                if (_9613)
                                {
                                    bool _9667 = _9500.x >= 0.0;
                                    if (_9667)
                                    {
                                        _9614 = 0;
                                    }
                                    else
                                    {
                                        _9614 = 1;
                                    }
                                    if (_9667)
                                    {
                                        _9615 = _9500.z;
                                    }
                                    else
                                    {
                                        _9615 = -_9500.z;
                                    }
                                    _9616 = vec3(_9615, _9500.y, _9621);
                                }
                                else
                                {
                                    float _9631 = _9620.z;
                                    if (_9622 >= _9631)
                                    {
                                        bool _9650 = _9500.y >= 0.0;
                                        if (_9650)
                                        {
                                            _9614 = 2;
                                        }
                                        else
                                        {
                                            _9614 = 3;
                                        }
                                        if (_9650)
                                        {
                                            _9615 = -_9500.z;
                                        }
                                        else
                                        {
                                            _9615 = _9500.z;
                                        }
                                        _9616 = vec3(-_9500.x, _9615, _9622);
                                    }
                                    else
                                    {
                                        bool _9635 = _9500.z >= 0.0;
                                        if (_9635)
                                        {
                                            _9614 = 4;
                                        }
                                        else
                                        {
                                            _9614 = 5;
                                        }
                                        if (_9635)
                                        {
                                            _9615 = -_9500.x;
                                        }
                                        else
                                        {
                                            _9615 = _9500.x;
                                        }
                                        _9616 = vec3(_9615, _9500.y, _9631);
                                    }
                                }
                                vec4 _9741 = vec4(_10592, _10592, _10592, _9416[3].x);
                                float _9682 = _9741.w;
                                vec4 _9760 = vec4(_10592, _10592, _10592, _9416[3].y);
                                float _9684 = _9760.w;
                                if (_9616.z < _9682)
                                {
                                    _9613 = true;
                                }
                                else
                                {
                                    _9613 = _9616.z > _9684;
                                }
                                if (_9613)
                                {
                                    _9612 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _9695 = vec2(1.5, 1.0) / _9445;
                                _9612 = vec3((clamp(((_9616.xy * vec2(0.5, -0.5)) / vec2(_9616.z)) + vec2(0.5), _9695, vec2(1.0) - _9695) + vec2(float(_9614 - 3 * (_9614 / 3)), float(_9614 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9684 / (_9684 - _9682)) * (1.0 - (_9682 / _9616.z)));
                                break;
                            } while(false);
                            _9433 = _9612;
                            if (_9612.z < 0.0)
                            {
                                _9432 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _9450 = vec4(garnet_varying0, 1.0) * _9416;
                            float _9452 = _9450.w;
                            _9433 = _9450.xyz / vec3(_9452);
                            if (_9452 <= 0.0)
                            {
                                _9434 = true;
                            }
                            else
                            {
                                _9434 = abs(_9433.x) > 1.0;
                            }
                            if (_9434)
                            {
                                _9434 = true;
                            }
                            else
                            {
                                _9434 = abs(_9433.y) > 1.0;
                            }
                            if (_9434)
                            {
                                _9434 = true;
                            }
                            else
                            {
                                _9434 = _9433.z < 0.0;
                            }
                            if (_9434)
                            {
                                _9434 = true;
                            }
                            else
                            {
                                _9434 = _9433.z > 1.0;
                            }
                            if (_9434)
                            {
                                _9432 = 1.0;
                                break;
                            }
                            vec3 _9488 = _9433;
                            vec2 _9492 = (_9488.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10563 = _9488;
                            _10563.x = _9492.x;
                            _10563.y = _9492.y;
                            _9433 = _10563;
                        }
                        if (draw.boundShadow.data[_4610].z == 3.0)
                        {
                            _9435 = 1;
                        }
                        else
                        {
                            _9435 = 0;
                        }
                        int _9512 = -_9435;
                        int _9436 = _9512;
                        float _9437 = 0.0;
                        for (;;)
                        {
                            if (!(_9436 <= _9435))
                            {
                                break;
                            }
                            int _9438 = _9512;
                            for (;;)
                            {
                                if (!(_9438 <= _9435))
                                {
                                    break;
                                }
                                vec2 _9545 = draw.boundShadow.data[_4644].xy + (clamp((_9433.xy * _9445) + vec2(float(_9438), float(_9436)), vec2(0.5), _9445 - vec2(0.5)) / _9430);
                                float _9547 = _9545.y;
                                _9545.y = mix(_9547, 1.0 - _9547, draw.options.z);
                                if ((_9433.z - draw.boundShadow.data[_4610].x) > dot(textureLod(garnet_sampler1, _9545, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9440 = 1.0;
                                }
                                else
                                {
                                    _9440 = 0.0;
                                }
                                _9438++;
                                _9437 += _9440;
                                continue;
                            }
                            _9436++;
                            continue;
                        }
                        float _9580 = _9437;
                        if (_9435 == 1)
                        {
                            _9437 = 9.0;
                        }
                        else
                        {
                            _9437 = 1.0;
                        }
                        _9432 = 1.0 - ((draw.boundShadow.data[_4610].y * _9580) / _9437);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9432;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_4523].xyz * gain) * gain) * occlusion_1;
            vec3 direction = sunDir / vec3(_4506);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10286 = max(dot(normal, direction), 0.0);
                    if (_10286 <= 0.0)
                    {
                        _10281 = vec3(0.0);
                        break;
                    }
                    float _10291 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _10292 = eye + direction;
                    vec3 _10296 = _10292 * inversesqrt(max(dot(_10292, _10292), 9.9999999747524270787835121154785e-07));
                    float _10298 = max(dot(normal, _10296), 0.0);
                    float _10301 = max(roughness, 0.0900000035762786865234375);
                    float _10304 = ((_10301 * _10301) * _10301) * _10301;
                    float _10308 = ((_10298 * _10298) * (_10304 - 1.0)) + 1.0;
                    float _10313 = 1.0 - _10304;
                    vec3 _10327 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _10332 = _10327 + ((vec3(1.0) - _10327) * pow(1.0 - clamp(dot(eye, _10296), 0.0, 1.0), 5.0));
                    _10281 = (((((vec3(1.0) - _10332) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10332 * (_10304 / ((3.1415927410125732421875 * _10308) * _10308))) * (0.5 / max((_10286 * sqrt(((_10291 * _10291) * _10313) + _10304)) + (_10291 * sqrt(((_10286 * _10286) * _10313) + _10304)), 9.9999997473787516355514526367188e-06)))) * _10286;
                    break;
                } while(false);
                reflected += (radiance * _10281);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _5004 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_5004 > 0)
        {
            int _5029 = max(int(vec2(_10592, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5040 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5045 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5050 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5050))), 0, _5050 - 1) * (_5040 * _5045)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5045))), 0, _5045 - 1) * _5040)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5040))), 0, _5040 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_10592, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5138 = y;
                y = min(int(texelFetch(garnet_sampler15, ivec2(0, _5138), 0).x + 0.5), 64);
                x = _5138;
            }
            else
            {
                y = _5004;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            vec3 light_1;
            float _10373;
            vec3 _10386;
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
                            directionalShadow = e_1 >= _5004;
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
                        row = (_5029 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(0, row), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(1, row), 0);
                    vec4 _sampled_7 = texelFetch(garnet_sampler12, ivec2(2, row), 0);
                    float _5247 = _sampled_5.w;
                    bool _5248 = _5247 > 0.0;
                    if (_5248)
                    {
                        sunDir = _sampled_5.xyz - garnet_varying0;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5259 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5248)
                    {
                        directionalShadow = _5259 >= _5247;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5248)
                    {
                        rawIdx = max(1.0 - (_5259 / _5247), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    vec3 direction_1 = sunDir / vec3(_5259);
                    vec3 _5280 = _sampled_7.xyz;
                    if (dot(_5280, _5280) > 0.0)
                    {
                        _10373 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5280));
                    }
                    else
                    {
                        _10373 = 1.0;
                    }
                    float gain_1 = rawIdx * _10373;
                    vec3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10391 = max(dot(normal, direction_1), 0.0);
                            if (_10391 <= 0.0)
                            {
                                _10386 = vec3(0.0);
                                break;
                            }
                            float _10396 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _10397 = eye + direction_1;
                            vec3 _10401 = _10397 * inversesqrt(max(dot(_10397, _10397), 9.9999999747524270787835121154785e-07));
                            float _10403 = max(dot(normal, _10401), 0.0);
                            float _10406 = max(roughness, 0.0900000035762786865234375);
                            float _10409 = ((_10406 * _10406) * _10406) * _10406;
                            float _10413 = ((_10403 * _10403) * (_10409 - 1.0)) + 1.0;
                            float _10418 = 1.0 - _10409;
                            vec3 _10432 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _10437 = _10432 + ((vec3(1.0) - _10432) * pow(1.0 - clamp(dot(eye, _10401), 0.0, 1.0), 5.0));
                            _10386 = (((((vec3(1.0) - _10437) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10437 * (_10409 / ((3.1415927410125732421875 * _10413) * _10413))) * (0.5 / max((_10391 * sqrt(((_10396 * _10396) * _10418) + _10409)) + (_10396 * sqrt(((_10391 * _10391) * _10418) + _10409)), 9.9999997473787516355514526367188e-06)))) * _10391;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10386);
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
        vec3 _5376 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _5391 = 2 * radius;
                    int _5392 = 4 + _5391;
                    if (draw.environment.data[_5392].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5392].xyz;
                    }
                    float _5430 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5391].xyz * draw.environment.data[3].y) * (1.0 - _5430)) / vec3(pow(max((1.0 + _5430) - ((2.0 * draw.environment.data[3].z) * dot(_5376, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        vec3 _5483 = mix(mix(sunDir, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _5483, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_5483 * alpha, alpha);
        break;
    } while(false);
}

