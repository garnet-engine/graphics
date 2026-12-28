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

float _10701;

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
    bool _6168 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _10553 = garnet_varying2;
        vec2 _10554 = garnet_varying5;
        vec2 _10555 = garnet_varying6;
        vec2 _10556 = garnet_varying7;
        vec2 _5656;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5656 = _10556;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5656 = _10555;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5656 = _10554;
                break;
            }
            _5656 = _10553;
            break;
        } while(false);
        vec3 _5682 = vec3(_5656, 1.0);
        float _5686 = dot(draw.uvU.xyz, _5682);
        float _5690 = dot(draw.uvV.xyz, _5682);
        vec2 _5679;
        if (draw.options.y > 0.0)
        {
            _5679 = vec2(_5686, 1.0 - _5690);
        }
        else
        {
            _5679 = vec2(_5686, _5690);
        }
        vec4 _sampled = texture(garnet_sampler0, _5679);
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
            vec3 _553 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _559 = _553.xy - (_553.yz * vec2(0.0039215688593685626983642578125));
            vec3 _10623 = _553;
            _10623.x = _559.x;
            _10623.y = _559.y;
            entryPointParam_mesh3dFragment = vec4(_10623, 1.0);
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
            uvec2 _5708 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_5708.x), float(_5708.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _703 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _703.y = _703.y * draw.sceneDepthParams.w;
                vec4 _717 = vec4(_703, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_717.xyz / vec3(_717.w)) - garnet_varying0));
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
            vec4 _10629 = texel;
            _10629.x = geomNormal.x;
            _10629.y = geomNormal.y;
            _10629.z = geomNormal.z;
            texel = _10629;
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
            float _5734 = abs(draw.mapFlags.x) - 1.0;
            vec2 _10561 = garnet_varying2;
            vec2 _10562 = garnet_varying5;
            vec2 _10563 = garnet_varying6;
            vec2 _10564 = garnet_varying7;
            vec2 _5736;
            do
            {
                if (_5734 > 2.5)
                {
                    _5736 = _10564;
                    break;
                }
                if (_5734 > 1.5)
                {
                    _5736 = _10563;
                    break;
                }
                if (_5734 > 0.5)
                {
                    _5736 = _10562;
                    break;
                }
                _5736 = _10561;
                break;
            } while(false);
            vec2 _5759;
            if (draw.mapFlags.x < 0.0)
            {
                _5759 = vec2(_5736.x, 1.0 - _5736.y);
            }
            else
            {
                _5759 = _5736;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _5759);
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
            float _5774 = abs(draw.mapFlags.y) - 1.0;
            vec2 _10569 = garnet_varying2;
            vec2 _10570 = garnet_varying5;
            vec2 _10571 = garnet_varying6;
            vec2 _10572 = garnet_varying7;
            vec2 _5776;
            do
            {
                if (_5774 > 2.5)
                {
                    _5776 = _10572;
                    break;
                }
                if (_5774 > 1.5)
                {
                    _5776 = _10571;
                    break;
                }
                if (_5774 > 0.5)
                {
                    _5776 = _10570;
                    break;
                }
                _5776 = _10569;
                break;
            } while(false);
            vec2 _5799;
            if (draw.mapFlags.y < 0.0)
            {
                _5799 = vec2(_5776.x, 1.0 - _5776.y);
            }
            else
            {
                _5799 = _5776;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _5799);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _5908;
                do
                {
                    vec3 _5917 = garnet_varying8.xyz - (geomNormal * dot(geomNormal, garnet_varying8.xyz));
                    float _5918 = dot(_5917, _5917);
                    if (_5918 < 9.9999999600419720025001879548654e-13)
                    {
                        _5908 = geomNormal;
                        break;
                    }
                    vec3 _5923 = _5917 * inversesqrt(_5918);
                    float _5909;
                    if (garnet_varying8.w < 0.0)
                    {
                        _5909 = -1.0;
                    }
                    else
                    {
                        _5909 = 1.0;
                    }
                    vec3 _5934 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5944 = ((_5923 * (_5934.x * draw.physical.w)) + ((cross(geomNormal, _5923) * _5909) * (_5934.y * draw.physical.w))) + (geomNormal * _5934.z);
                    vec3 _5910;
                    if (dot(_5944, _5944) > 9.9999999600419720025001879548654e-13)
                    {
                        _5910 = normalize(_5944);
                    }
                    else
                    {
                        _5910 = geomNormal;
                    }
                    _5908 = _5910;
                    break;
                } while(false);
                normal = _5908;
            }
            else
            {
                vec3 _5813 = dFdx(garnet_varying0);
                vec3 _5819 = dFdy(garnet_varying0);
                vec2 _5822 = dFdx(_5776);
                vec2 _5828 = dFdy(_5776);
                vec3 _5830;
                do
                {
                    float _5836 = _5822.x;
                    float _5837 = _5828.y;
                    float _5839 = _5822.y;
                    float _5840 = _5828.x;
                    float _5842 = (_5836 * _5837) - (_5839 * _5840);
                    if (abs(_5842) < 9.999999717180685365747194737196e-10)
                    {
                        _5830 = geomNormal;
                        break;
                    }
                    float _5895;
                    if (_5842 > 0.0)
                    {
                        _5895 = 1.0;
                    }
                    else
                    {
                        if (_5842 < 0.0)
                        {
                            _5895 = -1.0;
                        }
                        else
                        {
                            _5895 = 0.0;
                        }
                    }
                    vec3 _5851 = ((_5813 * _5837) - (_5819 * _5839)) * _5895;
                    vec3 _5854 = _5851 - (geomNormal * dot(geomNormal, _5851));
                    float _5855 = dot(_5854, _5854);
                    if (_5855 < 9.9999999600419720025001879548654e-13)
                    {
                        _5830 = geomNormal;
                        break;
                    }
                    vec3 _5860 = _5854 * inversesqrt(_5855);
                    vec3 _5861 = cross(geomNormal, _5860);
                    float _5831;
                    if (dot(_5861, ((_5819 * _5836) - (_5813 * _5840)) * _5895) < 0.0)
                    {
                        _5831 = -1.0;
                    }
                    else
                    {
                        _5831 = 1.0;
                    }
                    vec3 _5875 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5885 = ((_5860 * (_5875.x * draw.physical.w)) + ((_5861 * _5831) * (_5875.y * draw.physical.w))) + (geomNormal * _5875.z);
                    vec3 _5832;
                    if (dot(_5885, _5885) > 9.9999999600419720025001879548654e-13)
                    {
                        _5832 = normalize(_5885);
                    }
                    else
                    {
                        _5832 = geomNormal;
                    }
                    _5830 = _5832;
                    break;
                } while(false);
                normal = _5830;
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
            float _5957 = abs(draw.mapFlags.z) - 1.0;
            vec2 _10577 = garnet_varying2;
            vec2 _10578 = garnet_varying5;
            vec2 _10579 = garnet_varying6;
            vec2 _10580 = garnet_varying7;
            vec2 _5959;
            do
            {
                if (_5957 > 2.5)
                {
                    _5959 = _10580;
                    break;
                }
                if (_5957 > 1.5)
                {
                    _5959 = _10579;
                    break;
                }
                if (_5957 > 0.5)
                {
                    _5959 = _10578;
                    break;
                }
                _5959 = _10577;
                break;
            } while(false);
            vec2 _5982;
            if (draw.mapFlags.z < 0.0)
            {
                _5982 = vec2(_5959.x, 1.0 - _5959.y);
            }
            else
            {
                _5982 = _5959;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _5982).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5997 = abs(draw.mapFlags.w) - 1.0;
            vec2 _10585 = garnet_varying2;
            vec2 _10586 = garnet_varying5;
            vec2 _10587 = garnet_varying6;
            vec2 _10588 = garnet_varying7;
            vec2 _5999;
            do
            {
                if (_5997 > 2.5)
                {
                    _5999 = _10588;
                    break;
                }
                if (_5997 > 1.5)
                {
                    _5999 = _10587;
                    break;
                }
                if (_5997 > 0.5)
                {
                    _5999 = _10586;
                    break;
                }
                _5999 = _10585;
                break;
            } while(false);
            vec2 _6022;
            if (draw.mapFlags.w < 0.0)
            {
                _6022 = vec2(_5999.x, 1.0 - _5999.y);
            }
            else
            {
                _6022 = _5999;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _6022).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            if (debugView == 8)
            {
                entryPointParam_mesh3dFragment = vec4(vec3(roughness * alpha), alpha);
                break;
            }
            if (debugView == 9)
            {
                entryPointParam_mesh3dFragment = vec4(vec3(metallic * alpha), alpha);
                break;
            }
            if (debugView == 10)
            {
                vec2 _10593 = garnet_varying2;
                vec2 _10594 = garnet_varying5;
                vec2 _10595 = garnet_varying6;
                vec2 _10596 = garnet_varying7;
                vec2 _6035;
                do
                {
                    if (draw.material.w > 2.5)
                    {
                        _6035 = _10596;
                        break;
                    }
                    if (draw.material.w > 1.5)
                    {
                        _6035 = _10595;
                        break;
                    }
                    if (draw.material.w > 0.5)
                    {
                        _6035 = _10594;
                        break;
                    }
                    _6035 = _10593;
                    break;
                } while(false);
                entryPointParam_mesh3dFragment = vec4(vec3(fract(_6035), 0.20000000298023223876953125) * alpha, alpha);
                break;
            }
            if (debugView == 11)
            {
                entryPointParam_mesh3dFragment = vec4(vec3(ambientOcclusion * alpha), alpha);
                break;
            }
            if (debugView == 12)
            {
                entryPointParam_mesh3dFragment = vec4(mappedEmission * alpha, alpha);
                break;
            }
            vec4 _6059;
            do
            {
                if (debugView == 1)
                {
                    _6059 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _6059 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _6059 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _6090 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _6059 = vec4(_6090, _6090, _6090, 1.0);
                    break;
                }
                if (debugView == 7)
                {
                    _6059 = vec4(draw.tint.xyz * alpha, alpha);
                    break;
                }
                if (debugView == 5)
                {
                    _6059 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _6159 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _6163 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _6167 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6168 = false;
                int _6169;
                do
                {
                    int _6180 = int(draw.cascadeShadow.data[13].x);
                    if (_6180 < 2)
                    {
                        _6168 = true;
                        _6169 = -1;
                        break;
                    }
                    int _6170 = 0;
                    mat4 _6171;
                    bool _6172;
                    bool _6173;
                    bool _6174;
                    bool _6175;
                    for (;;)
                    {
                        if (!(_6170 < 3))
                        {
                            break;
                        }
                        if (_6170 >= _6180)
                        {
                            break;
                        }
                        if (_6170 == 0)
                        {
                            _6171 = _6159;
                        }
                        else
                        {
                            if (_6170 == 1)
                            {
                                _6171 = _6163;
                            }
                            else
                            {
                                _6171 = _6167;
                            }
                        }
                        vec4 _6208 = vec4(garnet_varying0, 1.0) * _6171;
                        float _6210 = _6208.w;
                        vec3 _6212 = _6208.xyz / vec3(_6210);
                        if (_6210 > 0.0)
                        {
                            _6172 = abs(_6212.x) <= 1.0;
                        }
                        else
                        {
                            _6172 = false;
                        }
                        if (_6172)
                        {
                            _6173 = abs(_6212.y) <= 1.0;
                        }
                        else
                        {
                            _6173 = false;
                        }
                        if (_6173)
                        {
                            _6174 = _6212.z >= 0.0;
                        }
                        else
                        {
                            _6174 = false;
                        }
                        if (_6174)
                        {
                            _6175 = _6212.z <= 1.0;
                        }
                        else
                        {
                            _6175 = false;
                        }
                        if (_6175)
                        {
                            _6168 = true;
                            _6169 = _6170;
                            break;
                        }
                        _6170++;
                        continue;
                    }
                    if (_6168)
                    {
                        break;
                    }
                    _6168 = true;
                    _6169 = -1;
                    break;
                } while(false);
                vec3 _6060;
                if (_6169 == 0)
                {
                    _6060 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6169 == 1)
                    {
                        _6060 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6169 == 2)
                        {
                            _6060 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _6060 = vec3(0.5);
                        }
                    }
                }
                _6059 = vec4(_6060 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _6059;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _6256 = normal * normal;
        vec3 _6253;
        if (normal.x >= 0.0)
        {
            _6253 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6253 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _6263 = _6253;
        if (normal.y >= 0.0)
        {
            _6253 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6253 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _6271 = _6253;
        if (normal.z >= 0.0)
        {
            _6253 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6253 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _10601 = garnet_varying2;
            vec2 _10602 = garnet_varying5;
            vec2 _10603 = garnet_varying6;
            vec2 _10604 = garnet_varying7;
            float _7357 = abs(draw.lightmap.x) - 1.0;
            vec2 _7359;
            do
            {
                if (_7357 > 2.5)
                {
                    _7359 = _10604;
                    break;
                }
                if (_7357 > 1.5)
                {
                    _7359 = _10603;
                    break;
                }
                if (_7357 > 0.5)
                {
                    _7359 = _10602;
                    break;
                }
                _7359 = _10601;
                break;
            } while(false);
            vec2 _7343 = (_7359 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _7382;
            if (draw.lightmap.x < 0.0)
            {
                _7382 = vec2(_7343.x, 1.0 - _7343.y);
            }
            else
            {
                _7382 = _7343;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _7382).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6313 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6317 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6326 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6328 = _6313 - 1;
                int _6330 = _6317 - 1;
                vec3 _6333 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_6326), float(_6328), float(_6330));
                int _6337 = clamp(int(floor(_6333.x)), 0, _6326);
                int _6341 = clamp(int(floor(_6333.y)), 0, _6328);
                int _6345 = clamp(int(floor(_6333.z)), 0, _6330);
                int _6347 = min((_6337 + 1), _6326);
                int _6349 = min((_6341 + 1), _6328);
                int _6351 = min((_6345 + 1), _6330);
                vec3 _6356 = _6333 - vec3(float(_6337), float(_6341), float(_6345));
                int _6382 = (_6345 * _6313) + _6341;
                int _6378;
                if (draw.probeGrid.z > 0.5)
                {
                    _6378 = ((_6313 * _6317) - 1) - _6382;
                }
                else
                {
                    _6378 = _6382;
                }
                int _6390 = _6337 * 7;
                vec4 _6395 = texelFetch(garnet_sampler11, ivec2(_6390, _6378), 0);
                vec4 _6402 = texelFetch(garnet_sampler11, ivec2(_6390 + 1, _6378), 0);
                vec4 _6409 = texelFetch(garnet_sampler11, ivec2(_6390 + 2, _6378), 0);
                vec4 _6416 = texelFetch(garnet_sampler11, ivec2(_6390 + 3, _6378), 0);
                vec4 _6423 = texelFetch(garnet_sampler11, ivec2(_6390 + 4, _6378), 0);
                vec4 _6430 = texelFetch(garnet_sampler11, ivec2(_6390 + 5, _6378), 0);
                float _6466 = 1.09254801273345947265625 * normal.x;
                vec3 _6496 = max(((((((((_6395.xyz * 0.2820949852466583251953125) + (vec3(_6395.w, _6402.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6402.zw, _6409.x) * (0.48860299587249755859375 * normal.z))) + (_6409.yzw * (0.48860299587249755859375 * normal.x))) + (_6416.xyz * (_6466 * normal.y))) + (vec3(_6416.w, _6423.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6423.zw, _6430.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6430.yzw * (_6466 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6390 + 6, _6378), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6501 = (_6345 * _6313) + _6341;
                int _6497;
                if (draw.probeGrid.z > 0.5)
                {
                    _6497 = ((_6313 * _6317) - 1) - _6501;
                }
                else
                {
                    _6497 = _6501;
                }
                int _6509 = _6347 * 7;
                vec4 _6514 = texelFetch(garnet_sampler11, ivec2(_6509, _6497), 0);
                vec4 _6521 = texelFetch(garnet_sampler11, ivec2(_6509 + 1, _6497), 0);
                vec4 _6528 = texelFetch(garnet_sampler11, ivec2(_6509 + 2, _6497), 0);
                vec4 _6535 = texelFetch(garnet_sampler11, ivec2(_6509 + 3, _6497), 0);
                vec4 _6542 = texelFetch(garnet_sampler11, ivec2(_6509 + 4, _6497), 0);
                vec4 _6549 = texelFetch(garnet_sampler11, ivec2(_6509 + 5, _6497), 0);
                float _6585 = 1.09254801273345947265625 * normal.x;
                vec3 _6615 = max(((((((((_6514.xyz * 0.2820949852466583251953125) + (vec3(_6514.w, _6521.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6521.zw, _6528.x) * (0.48860299587249755859375 * normal.z))) + (_6528.yzw * (0.48860299587249755859375 * normal.x))) + (_6535.xyz * (_6585 * normal.y))) + (vec3(_6535.w, _6542.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6542.zw, _6549.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6549.yzw * (_6585 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6509 + 6, _6497), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6620 = (_6345 * _6313) + _6349;
                int _6616;
                if (draw.probeGrid.z > 0.5)
                {
                    _6616 = ((_6313 * _6317) - 1) - _6620;
                }
                else
                {
                    _6616 = _6620;
                }
                int _6628 = _6337 * 7;
                vec4 _6633 = texelFetch(garnet_sampler11, ivec2(_6628, _6616), 0);
                vec4 _6640 = texelFetch(garnet_sampler11, ivec2(_6628 + 1, _6616), 0);
                vec4 _6647 = texelFetch(garnet_sampler11, ivec2(_6628 + 2, _6616), 0);
                vec4 _6654 = texelFetch(garnet_sampler11, ivec2(_6628 + 3, _6616), 0);
                vec4 _6661 = texelFetch(garnet_sampler11, ivec2(_6628 + 4, _6616), 0);
                vec4 _6668 = texelFetch(garnet_sampler11, ivec2(_6628 + 5, _6616), 0);
                float _6704 = 1.09254801273345947265625 * normal.x;
                vec3 _6734 = max(((((((((_6633.xyz * 0.2820949852466583251953125) + (vec3(_6633.w, _6640.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6640.zw, _6647.x) * (0.48860299587249755859375 * normal.z))) + (_6647.yzw * (0.48860299587249755859375 * normal.x))) + (_6654.xyz * (_6704 * normal.y))) + (vec3(_6654.w, _6661.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6661.zw, _6668.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6668.yzw * (_6704 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6628 + 6, _6616), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6739 = (_6345 * _6313) + _6349;
                int _6735;
                if (draw.probeGrid.z > 0.5)
                {
                    _6735 = ((_6313 * _6317) - 1) - _6739;
                }
                else
                {
                    _6735 = _6739;
                }
                int _6747 = _6347 * 7;
                vec4 _6752 = texelFetch(garnet_sampler11, ivec2(_6747, _6735), 0);
                vec4 _6759 = texelFetch(garnet_sampler11, ivec2(_6747 + 1, _6735), 0);
                vec4 _6766 = texelFetch(garnet_sampler11, ivec2(_6747 + 2, _6735), 0);
                vec4 _6773 = texelFetch(garnet_sampler11, ivec2(_6747 + 3, _6735), 0);
                vec4 _6780 = texelFetch(garnet_sampler11, ivec2(_6747 + 4, _6735), 0);
                vec4 _6787 = texelFetch(garnet_sampler11, ivec2(_6747 + 5, _6735), 0);
                float _6823 = 1.09254801273345947265625 * normal.x;
                vec3 _6853 = max(((((((((_6752.xyz * 0.2820949852466583251953125) + (vec3(_6752.w, _6759.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6759.zw, _6766.x) * (0.48860299587249755859375 * normal.z))) + (_6766.yzw * (0.48860299587249755859375 * normal.x))) + (_6773.xyz * (_6823 * normal.y))) + (vec3(_6773.w, _6780.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6780.zw, _6787.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6787.yzw * (_6823 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6747 + 6, _6735), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6858 = (_6351 * _6313) + _6341;
                int _6854;
                if (draw.probeGrid.z > 0.5)
                {
                    _6854 = ((_6313 * _6317) - 1) - _6858;
                }
                else
                {
                    _6854 = _6858;
                }
                int _6866 = _6337 * 7;
                vec4 _6871 = texelFetch(garnet_sampler11, ivec2(_6866, _6854), 0);
                vec4 _6878 = texelFetch(garnet_sampler11, ivec2(_6866 + 1, _6854), 0);
                vec4 _6885 = texelFetch(garnet_sampler11, ivec2(_6866 + 2, _6854), 0);
                vec4 _6892 = texelFetch(garnet_sampler11, ivec2(_6866 + 3, _6854), 0);
                vec4 _6899 = texelFetch(garnet_sampler11, ivec2(_6866 + 4, _6854), 0);
                vec4 _6906 = texelFetch(garnet_sampler11, ivec2(_6866 + 5, _6854), 0);
                float _6942 = 1.09254801273345947265625 * normal.x;
                vec3 _6972 = max(((((((((_6871.xyz * 0.2820949852466583251953125) + (vec3(_6871.w, _6878.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6878.zw, _6885.x) * (0.48860299587249755859375 * normal.z))) + (_6885.yzw * (0.48860299587249755859375 * normal.x))) + (_6892.xyz * (_6942 * normal.y))) + (vec3(_6892.w, _6899.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6899.zw, _6906.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6906.yzw * (_6942 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6866 + 6, _6854), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6977 = (_6351 * _6313) + _6341;
                int _6973;
                if (draw.probeGrid.z > 0.5)
                {
                    _6973 = ((_6313 * _6317) - 1) - _6977;
                }
                else
                {
                    _6973 = _6977;
                }
                int _6985 = _6347 * 7;
                vec4 _6990 = texelFetch(garnet_sampler11, ivec2(_6985, _6973), 0);
                vec4 _6997 = texelFetch(garnet_sampler11, ivec2(_6985 + 1, _6973), 0);
                vec4 _7004 = texelFetch(garnet_sampler11, ivec2(_6985 + 2, _6973), 0);
                vec4 _7011 = texelFetch(garnet_sampler11, ivec2(_6985 + 3, _6973), 0);
                vec4 _7018 = texelFetch(garnet_sampler11, ivec2(_6985 + 4, _6973), 0);
                vec4 _7025 = texelFetch(garnet_sampler11, ivec2(_6985 + 5, _6973), 0);
                float _7061 = 1.09254801273345947265625 * normal.x;
                vec3 _7091 = max(((((((((_6990.xyz * 0.2820949852466583251953125) + (vec3(_6990.w, _6997.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6997.zw, _7004.x) * (0.48860299587249755859375 * normal.z))) + (_7004.yzw * (0.48860299587249755859375 * normal.x))) + (_7011.xyz * (_7061 * normal.y))) + (vec3(_7011.w, _7018.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7018.zw, _7025.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7025.yzw * (_7061 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6985 + 6, _6973), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _7096 = (_6351 * _6313) + _6349;
                int _7092;
                if (draw.probeGrid.z > 0.5)
                {
                    _7092 = ((_6313 * _6317) - 1) - _7096;
                }
                else
                {
                    _7092 = _7096;
                }
                int _7104 = _6337 * 7;
                vec4 _7109 = texelFetch(garnet_sampler11, ivec2(_7104, _7092), 0);
                vec4 _7116 = texelFetch(garnet_sampler11, ivec2(_7104 + 1, _7092), 0);
                vec4 _7123 = texelFetch(garnet_sampler11, ivec2(_7104 + 2, _7092), 0);
                vec4 _7130 = texelFetch(garnet_sampler11, ivec2(_7104 + 3, _7092), 0);
                vec4 _7137 = texelFetch(garnet_sampler11, ivec2(_7104 + 4, _7092), 0);
                vec4 _7144 = texelFetch(garnet_sampler11, ivec2(_7104 + 5, _7092), 0);
                float _7180 = 1.09254801273345947265625 * normal.x;
                vec3 _7210 = max(((((((((_7109.xyz * 0.2820949852466583251953125) + (vec3(_7109.w, _7116.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7116.zw, _7123.x) * (0.48860299587249755859375 * normal.z))) + (_7123.yzw * (0.48860299587249755859375 * normal.x))) + (_7130.xyz * (_7180 * normal.y))) + (vec3(_7130.w, _7137.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7137.zw, _7144.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7144.yzw * (_7180 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7104 + 6, _7092), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _7215 = (_6351 * _6313) + _6349;
                int _7211;
                if (draw.probeGrid.z > 0.5)
                {
                    _7211 = ((_6313 * _6317) - 1) - _7215;
                }
                else
                {
                    _7211 = _7215;
                }
                int _7223 = _6347 * 7;
                vec4 _7228 = texelFetch(garnet_sampler11, ivec2(_7223, _7211), 0);
                vec4 _7235 = texelFetch(garnet_sampler11, ivec2(_7223 + 1, _7211), 0);
                vec4 _7242 = texelFetch(garnet_sampler11, ivec2(_7223 + 2, _7211), 0);
                vec4 _7249 = texelFetch(garnet_sampler11, ivec2(_7223 + 3, _7211), 0);
                vec4 _7256 = texelFetch(garnet_sampler11, ivec2(_7223 + 4, _7211), 0);
                vec4 _7263 = texelFetch(garnet_sampler11, ivec2(_7223 + 5, _7211), 0);
                float _7299 = 1.09254801273345947265625 * normal.x;
                vec3 _7329 = max(((((((((_7228.xyz * 0.2820949852466583251953125) + (vec3(_7228.w, _7235.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7235.zw, _7242.x) * (0.48860299587249755859375 * normal.z))) + (_7242.yzw * (0.48860299587249755859375 * normal.x))) + (_7249.xyz * (_7299 * normal.y))) + (vec3(_7249.w, _7256.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7256.zw, _7263.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7263.yzw * (_7299 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7223 + 6, _7211), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _6366 = vec3(_6356.x);
                vec3 _6372 = vec3(_6356.y);
                probe = mix(mix(mix(_6496, _6615, _6366), mix(_6734, _6853, _6366), _6372), mix(mix(_6972, _7091, _6366), mix(_7210, _7329, _6366), _6372), vec3(_6356.z));
            }
            else
            {
                probe = ((_6263 * _6256.x) + (_6271 * _6256.y)) + (_6253 * _6256.z);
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
                float _7395;
                do
                {
                    vec3 _7401 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _7406 = min(min(_7401.x, _7401.y), _7401.z);
                    if (_7406 <= 0.0)
                    {
                        _7395 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7395 = 1.0;
                        break;
                    }
                    _7395 = clamp(_7406 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7395 > 0.0)
                {
                    uvec2 _7423 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _7430 = vec2(float(_7423.x), float(_7423.y));
                    vec3 _7431;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7431 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7431 = normal;
                    }
                    vec3 _7432;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _7545;
                        do
                        {
                            float _7546;
                            if (abs(_7431.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7431.x < 0.0)
                                {
                                    _7546 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7546 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7546 = _7431.x;
                            }
                            float _7547;
                            if (abs(_7431.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7431.y < 0.0)
                                {
                                    _7547 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7547 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7547 = _7431.y;
                            }
                            float _7548;
                            if (abs(_7431.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7431.z < 0.0)
                                {
                                    _7548 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7548 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7548 = _7431.z;
                            }
                            vec3 _7586 = vec3(_7546, _7547, _7548);
                            vec3 _7591 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _7586, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _7586);
                            float _7596 = min(min(_7591.x, _7591.y), _7591.z);
                            if (_7596 <= 0.0)
                            {
                                _7545 = _7431;
                                break;
                            }
                            vec3 _7602 = (garnet_varying0 + (_7431 * _7596)) - draw.reflectionOrigin.xyz;
                            vec3 _7549;
                            if (dot(_7602, _7602) > 1.0000000133514319600180897396058e-10)
                            {
                                _7549 = normalize(_7602);
                            }
                            else
                            {
                                _7549 = _7431;
                            }
                            _7545 = _7549;
                            break;
                        } while(false);
                        _7432 = _7545;
                    }
                    else
                    {
                        _7432 = _7431;
                    }
                    vec3 _7433;
                    if (abs(_7432.y) < 0.89999997615814208984375)
                    {
                        _7433 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7433 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7472 = normalize(cross(_7433, _7432));
                    vec3 _7474 = cross(_7432, _7472);
                    float _7475 = roughness * roughness;
                    vec3 _7434 = vec3(0.0);
                    int _7436 = 0;
                    vec3 _7435 = vec3(0.0);
                    vec3 _7437;
                    float _7438;
                    vec3 _7439;
                    vec3 _7440;
                    vec2 _7612;
                    bool _7640;
                    int _7641;
                    float _7642;
                    vec2 _7643;
                    SPIRV_CROSS_LOOP
                    for (;;)
                    {
                        if (!(_7436 < 5))
                        {
                            break;
                        }
                        if (_7436 < 2)
                        {
                            _7437 = _7472;
                        }
                        else
                        {
                            _7437 = _7474;
                        }
                        if ((_7436 & 1) == 0)
                        {
                            _7438 = _7475;
                        }
                        else
                        {
                            _7438 = -_7475;
                        }
                        bool _7497 = _7436 == 4;
                        if (_7497)
                        {
                            _7439 = _7432;
                        }
                        else
                        {
                            _7439 = normalize(_7432 + (_7437 * _7438));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            vec3 _7646 = abs(_7439);
                            float _7647 = _7646.x;
                            float _7648 = _7646.y;
                            if (_7647 >= _7648)
                            {
                                _7640 = _7647 >= _7646.z;
                            }
                            else
                            {
                                _7640 = false;
                            }
                            if (_7640)
                            {
                                bool _7699 = _7439.x >= 0.0;
                                if (_7699)
                                {
                                    _7641 = 0;
                                }
                                else
                                {
                                    _7641 = 1;
                                }
                                if (_7699)
                                {
                                    _7642 = -_7439.z;
                                }
                                else
                                {
                                    _7642 = _7439.z;
                                }
                                _7643 = vec2(_7642, -_7439.y) / vec2(max(_7647, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7657 = _7646.z;
                                if (_7648 >= _7657)
                                {
                                    bool _7680 = _7439.y >= 0.0;
                                    if (_7680)
                                    {
                                        _7641 = 2;
                                    }
                                    else
                                    {
                                        _7641 = 3;
                                    }
                                    if (_7680)
                                    {
                                        _7642 = _7439.z;
                                    }
                                    else
                                    {
                                        _7642 = -_7439.z;
                                    }
                                    _7643 = vec2(_7439.x, _7642) / vec2(max(_7648, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7661 = _7439.z >= 0.0;
                                    if (_7661)
                                    {
                                        _7641 = 4;
                                    }
                                    else
                                    {
                                        _7641 = 5;
                                    }
                                    if (_7661)
                                    {
                                        _7642 = _7439.x;
                                    }
                                    else
                                    {
                                        _7642 = -_7439.x;
                                    }
                                    _7643 = vec2(_7642, -_7439.y) / vec2(max(_7657, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            vec2 _7719 = vec2(0.5) / max(_7430 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                            vec2 _7735 = (clamp((_7643 * 0.5) + vec2(0.5), _7719, vec2(1.0) - _7719) + vec2(float(_7641 - 3 * (_7641 / 3)), float(_7641 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                            float _7737 = _7735.y;
                            _7612 = vec2(_7735.x, mix(_7737, 1.0 - _7737, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7636 = acos(clamp(_7439.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7612 = vec2(fract(atan(_7439.z, _7439.x) * 0.15915493667125701904296875), mix(_7636, 1.0 - _7636, draw.clusterDepthParams.w));
                        }
                        vec3 _7625 = textureLod(garnet_sampler14, _7612, 0.0).xyz;
                        if (_7497)
                        {
                            _7440 = _7625;
                        }
                        else
                        {
                            _7440 = _7434;
                            _7435 += _7625;
                        }
                        _7434 = _7440;
                        _7436++;
                        continue;
                    }
                    vec3 _7524 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(_7434, _7435 * 0.25, vec3(_7475 * 0.800000011920928955078125)) * (_7524 + ((max(vec3(1.0 - roughness), _7524) - _7524) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7395));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7395;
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
                vec3 _7741;
                if (dot(eye, eye) > 0.0)
                {
                    _7741 = normalize(reflect(-eye, normal));
                }
                else
                {
                    _7741 = normal;
                }
                vec3 _7742;
                if (abs(_7741.y) < 0.89999997615814208984375)
                {
                    _7742 = vec3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7742 = vec3(1.0, 0.0, 0.0);
                }
                vec3 _7767 = normalize(cross(_7742, _7741));
                vec3 _7769 = cross(_7741, _7767);
                float _7770 = roughness * roughness;
                float _7771 = _7770 * 5.0;
                float _7851 = acos(clamp(_7741.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7744 = 0;
                vec3 _7743 = vec3(0.0);
                vec3 _7745;
                float _7746;
                SPIRV_CROSS_LOOP
                for (;;)
                {
                    if (!(_7744 < 4))
                    {
                        break;
                    }
                    if (_7744 < 2)
                    {
                        _7745 = _7767;
                    }
                    else
                    {
                        _7745 = _7769;
                    }
                    if ((_7744 & 1) == 0)
                    {
                        _7746 = _7770;
                    }
                    else
                    {
                        _7746 = -_7770;
                    }
                    vec3 _7803 = normalize(_7741 + (_7745 * _7746));
                    float _7865 = acos(clamp(_7803.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7744++;
                    _7743 += textureLod(garnet_sampler7, vec2(fract(atan(_7803.z, _7803.x) * 0.15915493667125701904296875), mix(_7865, 1.0 - _7865, draw.environment.data[21].w)), _7771).xyz;
                    continue;
                }
                vec3 _7820 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                reflected += ((((mix(textureLod(garnet_sampler7, vec2(fract(atan(_7741.z, _7741.x) * 0.15915493667125701904296875), mix(_7851, 1.0 - _7851, draw.environment.data[21].w)), _7771).xyz, _7743 * 0.25, vec3(_7770 * 0.800000011920928955078125)) * (_7820 + ((max(vec3(1.0 - roughness), _7820) - _7820) * pow(1.0 - clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (vec3(1.0) + (_7820 * ((_7770 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
        bool _39;
        vec3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            vec3 _2825 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10701).xyz;
            uvec2 _9322 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _9331;
            do
            {
                vec3 _9339 = abs(_2825);
                float _9340 = _9339.x;
                float _9341 = _9339.y;
                bool _9332;
                if (_9340 >= _9341)
                {
                    _9332 = _9340 >= _9339.z;
                }
                else
                {
                    _9332 = false;
                }
                int _9333;
                float _9334;
                vec3 _9335;
                if (_9332)
                {
                    bool _9386 = _2825.x >= 0.0;
                    if (_9386)
                    {
                        _9333 = 0;
                    }
                    else
                    {
                        _9333 = 1;
                    }
                    if (_9386)
                    {
                        _9334 = _2825.z;
                    }
                    else
                    {
                        _9334 = -_2825.z;
                    }
                    _9335 = vec3(_9334, _2825.y, _9340);
                }
                else
                {
                    float _9350 = _9339.z;
                    if (_9341 >= _9350)
                    {
                        bool _9369 = _2825.y >= 0.0;
                        if (_9369)
                        {
                            _9333 = 2;
                        }
                        else
                        {
                            _9333 = 3;
                        }
                        if (_9369)
                        {
                            _9334 = -_2825.z;
                        }
                        else
                        {
                            _9334 = _2825.z;
                        }
                        _9335 = vec3(-_2825.x, _9334, _9341);
                    }
                    else
                    {
                        bool _9354 = _2825.z >= 0.0;
                        if (_9354)
                        {
                            _9333 = 4;
                        }
                        else
                        {
                            _9333 = 5;
                        }
                        if (_9354)
                        {
                            _9334 = -_2825.x;
                        }
                        else
                        {
                            _9334 = _2825.x;
                        }
                        _9335 = vec3(_9334, _2825.y, _9350);
                    }
                }
                vec4 _9460 = vec4(_10701, _10701, _10701, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _9401 = _9460.w;
                vec4 _9479 = vec4(_10701, _10701, _10701, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _9403 = _9479.w;
                if (_9335.z < _9401)
                {
                    _9332 = true;
                }
                else
                {
                    _9332 = _9335.z > _9403;
                }
                if (_9332)
                {
                    _9331 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _9414 = vec2(1.5, 1.0) / vec2(float(_9322.x), float(_9322.y));
                _9331 = vec3((clamp(((_9335.xy * vec2(0.5, -0.5)) / vec2(_9335.z)) + vec2(0.5), _9414, vec2(1.0) - _9414) + vec2(float(_9333 - 3 * (_9333 / 3)), float(_9333 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9403 / (_9403 - _9401)) * (1.0 - (_9401 / _9335.z)));
                break;
            } while(false);
            vec2 _46;
            if (draw.options.z > 0.0)
            {
                _46 = vec2(_9331.x, 1.0 - _9331.y);
            }
            else
            {
                _46 = _9331.xy;
            }
            if ((_9331.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _46, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                    int _3071 = 4 + (2 * radius);
                    if (draw.environment.data[_3071].w == 0.0)
                    {
                        sunDir = normalize(draw.environment.data[_3071].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8421;
                do
                {
                    float _8437 = clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8439 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8422;
                    if (draw.shadow.w == 4.0)
                    {
                        _8422 = true;
                    }
                    else
                    {
                        _8422 = draw.shadow.w == 5.0;
                    }
                    int _8423;
                    int _8424;
                    float _8425;
                    float _8426;
                    if (_8422)
                    {
                        int _8457 = int(draw.cascadeShadow.data[13].x);
                        if (_8457 < 2)
                        {
                            _8421 = 1.0;
                            break;
                        }
                        mat4 _8818 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        mat4 _8822 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        mat4 _8826 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8488 = 1.0 - _8437;
                        vec3 _8492 = garnet_varying0 + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8488)));
                        _8423 = 0;
                        mat4 _8427;
                        bool _8428;
                        bool _8429;
                        bool _8430;
                        for (;;)
                        {
                            if (!(_8423 < 3))
                            {
                                _8424 = -1;
                                _8425 = 0.0;
                                break;
                            }
                            if (_8423 >= _8457)
                            {
                                _8424 = -1;
                                _8425 = 0.0;
                                break;
                            }
                            if (_8423 == 0)
                            {
                                _8427 = _8818;
                            }
                            else
                            {
                                if (_8423 == 1)
                                {
                                    _8427 = _8822;
                                }
                                else
                                {
                                    _8427 = _8826;
                                }
                            }
                            vec4 _8517 = vec4(_8492, 1.0) * _8427;
                            float _8519 = _8517.w;
                            vec3 _8521 = _8517.xyz / vec3(_8519);
                            if (_8519 > 0.0)
                            {
                                _8422 = abs(_8521.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8422 = false;
                            }
                            if (_8422)
                            {
                                _8428 = abs(_8521.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8428 = false;
                            }
                            if (_8428)
                            {
                                _8429 = _8521.z >= 0.0;
                            }
                            else
                            {
                                _8429 = false;
                            }
                            if (_8429)
                            {
                                _8430 = _8521.z <= 1.0;
                            }
                            else
                            {
                                _8430 = false;
                            }
                            if (_8430)
                            {
                                _8424 = _8423;
                                _8425 = max(abs(_8521.x), abs(_8521.y));
                                break;
                            }
                            _8423++;
                            continue;
                        }
                        if (_8424 < 0)
                        {
                            _8421 = 1.0;
                            break;
                        }
                        float _8571 = draw.cascadeShadow.data[14].z / float(_8457);
                        float _8576 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8488));
                        bool _8580 = _8424 == 0;
                        if (_8580)
                        {
                            _8426 = 1.0;
                        }
                        else
                        {
                            if (_8424 == 1)
                            {
                                _8426 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8426 = 3.0;
                            }
                        }
                        float _8590 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8488);
                        if (_8580)
                        {
                            _8427 = _8818;
                        }
                        else
                        {
                            if (_8424 == 1)
                            {
                                _8427 = _8822;
                            }
                            else
                            {
                                _8427 = _8826;
                            }
                        }
                        vec4 _8610 = vec4(draw.cascadeShadow.data[14].x + (float(_8424) * _8571), draw.cascadeShadow.data[14].y, _8571, draw.cascadeShadow.data[14].w);
                        float _8612 = _8576 * _8426;
                        float _8828;
                        do
                        {
                            vec4 _8840 = vec4(garnet_varying0 + (geomNormal * (_8590 * _8426)), 1.0) * _8427;
                            float _8842 = _8840.w;
                            vec3 _8844 = _8840.xyz / vec3(_8842);
                            bool _8829;
                            if (_8842 <= 0.0)
                            {
                                _8829 = true;
                            }
                            else
                            {
                                _8829 = any(greaterThan(abs(_8844.xy), vec2(0.99500000476837158203125)));
                            }
                            if (_8829)
                            {
                                _8829 = true;
                            }
                            else
                            {
                                _8829 = _8844.z < 0.0;
                            }
                            if (_8829)
                            {
                                _8829 = true;
                            }
                            else
                            {
                                _8829 = _8844.z > 1.0;
                            }
                            if (_8829)
                            {
                                _8828 = 1.0;
                                break;
                            }
                            uvec2 _8990 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _8997 = vec2(float(_8990.x), float(_8990.y));
                            vec2 _8870 = _8610.zw * _8997;
                            vec2 _8875 = ((_8844.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _8870;
                            int _8830 = 0;
                            float _8832 = 0.0;
                            int _8831 = 0;
                            for (;;)
                            {
                                if (!(_8830 < 8))
                                {
                                    break;
                                }
                                float _9000 = float(_8830);
                                float _9006 = (_9000 * 2.3999631404876708984375) + _8439;
                                vec2 _8896 = _8610.xy + (clamp(_8875 + ((vec2(cos(_9006), sin(_9006)) * sqrt((_9000 + 0.5) * 0.125)) * 5.5), vec2(0.5), _8870 - vec2(0.5)) / _8997);
                                float _8898 = _8896.y;
                                _8896.y = mix(_8898, 1.0 - _8898, draw.options.z);
                                float _9013 = dot(textureLod(garnet_sampler1, _8896, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_9013 < (_8844.z - _8612))
                                {
                                    _8832 += _9013;
                                    _8831++;
                                }
                                _8830++;
                                continue;
                            }
                            if (_8831 == 0)
                            {
                                _8828 = 1.0;
                                break;
                            }
                            float _8930 = _8844.z;
                            float _8935 = clamp(1.14999997615814208984375 + (max(_8930 - (_8832 / float(_8831)), 0.0) * (130.0 / _8426)), 1.14999997615814208984375, 7.5);
                            _8830 = 0;
                            float _8834 = 0.0;
                            for (;;)
                            {
                                if (!(_8830 < 16))
                                {
                                    break;
                                }
                                float _9016 = float(_8830);
                                float _9022 = (_9016 * 2.3999631404876708984375) + _8439;
                                vec2 _8953 = _8610.xy + (clamp(_8875 + ((vec2(cos(_9022), sin(_9022)) * sqrt((_9016 + 0.5) * 0.0625)) * _8935), vec2(0.5), _8870 - vec2(0.5)) / _8997);
                                float _8955 = _8953.y;
                                _8953.y = mix(_8955, 1.0 - _8955, draw.options.z);
                                if ((_8930 - _8612) > dot(textureLod(garnet_sampler1, _8953, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8832 = 1.0;
                                }
                                else
                                {
                                    _8832 = 0.0;
                                }
                                _8830++;
                                _8834 += _8832;
                                continue;
                            }
                            _8828 = 1.0 - (draw.cascadeShadow.data[13].z * (_8834 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8422 = (_8424 + 1) < _8457;
                        }
                        else
                        {
                            _8422 = false;
                        }
                        if (_8422)
                        {
                            float _8631 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8425);
                            if (_8631 > 0.0)
                            {
                                int _8635 = _8424 + 1;
                                bool _8636 = _8635 == 1;
                                float _8431;
                                if (_8636)
                                {
                                    _8431 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8431 = 3.0;
                                }
                                mat4 _8432;
                                if (_8636)
                                {
                                    _8432 = _8822;
                                }
                                else
                                {
                                    _8432 = _8826;
                                }
                                vec4 _8650 = vec4(draw.cascadeShadow.data[14].x + (float(_8635) * _8571), draw.cascadeShadow.data[14].y, _8571, draw.cascadeShadow.data[14].w);
                                float _8652 = _8576 * _8431;
                                float _9031;
                                do
                                {
                                    vec4 _9043 = vec4(garnet_varying0 + (geomNormal * (_8590 * _8431)), 1.0) * _8432;
                                    float _9045 = _9043.w;
                                    vec3 _9047 = _9043.xyz / vec3(_9045);
                                    bool _9032;
                                    if (_9045 <= 0.0)
                                    {
                                        _9032 = true;
                                    }
                                    else
                                    {
                                        _9032 = any(greaterThan(abs(_9047.xy), vec2(0.99500000476837158203125)));
                                    }
                                    if (_9032)
                                    {
                                        _9032 = true;
                                    }
                                    else
                                    {
                                        _9032 = _9047.z < 0.0;
                                    }
                                    if (_9032)
                                    {
                                        _9032 = true;
                                    }
                                    else
                                    {
                                        _9032 = _9047.z > 1.0;
                                    }
                                    if (_9032)
                                    {
                                        _9031 = 1.0;
                                        break;
                                    }
                                    uvec2 _9193 = uvec2(textureSize(garnet_sampler1, 0));
                                    vec2 _9200 = vec2(float(_9193.x), float(_9193.y));
                                    vec2 _9073 = _8650.zw * _9200;
                                    vec2 _9078 = ((_9047.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _9073;
                                    int _9033 = 0;
                                    float _9035 = 0.0;
                                    int _9034 = 0;
                                    for (;;)
                                    {
                                        if (!(_9033 < 8))
                                        {
                                            break;
                                        }
                                        float _9203 = float(_9033);
                                        float _9209 = (_9203 * 2.3999631404876708984375) + _8439;
                                        vec2 _9099 = _8650.xy + (clamp(_9078 + ((vec2(cos(_9209), sin(_9209)) * sqrt((_9203 + 0.5) * 0.125)) * 5.5), vec2(0.5), _9073 - vec2(0.5)) / _9200);
                                        float _9101 = _9099.y;
                                        _9099.y = mix(_9101, 1.0 - _9101, draw.options.z);
                                        float _9216 = dot(textureLod(garnet_sampler1, _9099, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9216 < (_9047.z - _8652))
                                        {
                                            _9035 += _9216;
                                            _9034++;
                                        }
                                        _9033++;
                                        continue;
                                    }
                                    if (_9034 == 0)
                                    {
                                        _9031 = 1.0;
                                        break;
                                    }
                                    float _9133 = _9047.z;
                                    float _9138 = clamp(1.14999997615814208984375 + (max(_9133 - (_9035 / float(_9034)), 0.0) * (130.0 / _8431)), 1.14999997615814208984375, 7.5);
                                    _9033 = 0;
                                    float _9037 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_9033 < 16))
                                        {
                                            break;
                                        }
                                        float _9219 = float(_9033);
                                        float _9225 = (_9219 * 2.3999631404876708984375) + _8439;
                                        vec2 _9156 = _8650.xy + (clamp(_9078 + ((vec2(cos(_9225), sin(_9225)) * sqrt((_9219 + 0.5) * 0.0625)) * _9138), vec2(0.5), _9073 - vec2(0.5)) / _9200);
                                        float _9158 = _9156.y;
                                        _9156.y = mix(_9158, 1.0 - _9158, draw.options.z);
                                        if ((_9133 - _8652) > dot(textureLod(garnet_sampler1, _9156, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _9035 = 1.0;
                                        }
                                        else
                                        {
                                            _9035 = 0.0;
                                        }
                                        _9033++;
                                        _9037 += _9035;
                                        continue;
                                    }
                                    _9031 = 1.0 - (draw.cascadeShadow.data[13].z * (_9037 * 0.0625));
                                    break;
                                } while(false);
                                _8421 = mix(_8828, _9031, _8631);
                                break;
                            }
                        }
                        _8421 = _8828;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8422 = true;
                    }
                    else
                    {
                        _8422 = draw.shadow.w == 3.0;
                    }
                    if (!_8422)
                    {
                        _8421 = 1.0;
                        break;
                    }
                    float _8674 = 1.0 - _8437;
                    float _8683 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8674));
                    vec4 _8687 = vec4(garnet_varying0 + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8674))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _8689 = _8687.w;
                    vec3 _8691 = _8687.xyz / vec3(_8689);
                    if (_8689 <= 0.0)
                    {
                        _8422 = true;
                    }
                    else
                    {
                        _8422 = any(greaterThan(abs(_8691.xy), vec2(0.99500000476837158203125)));
                    }
                    if (_8422)
                    {
                        _8422 = true;
                    }
                    else
                    {
                        _8422 = _8691.z < 0.0;
                    }
                    if (_8422)
                    {
                        _8422 = true;
                    }
                    else
                    {
                        _8422 = _8691.z > 1.0;
                    }
                    if (_8422)
                    {
                        _8421 = 1.0;
                        break;
                    }
                    vec2 _9238 = (_8691.xy * vec2(0.5, -0.5)) + vec2(0.5);
                    vec2 _9233;
                    if (draw.options.z > 0.0)
                    {
                        _9233 = vec2(_9238.x, 1.0 - _9238.y);
                    }
                    else
                    {
                        _9233 = _9238;
                    }
                    uvec2 _9257 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8719 = vec2(1.0) / vec2(float(_9257.x), float(_9257.y));
                    _8423 = 0;
                    _8425 = 0.0;
                    _8424 = 0;
                    for (;;)
                    {
                        if (!(_8423 < 8))
                        {
                            break;
                        }
                        float _9267 = float(_8423);
                        float _9273 = (_9267 * 2.3999631404876708984375) + _8439;
                        float _9280 = dot(textureLod(garnet_sampler1, clamp(_9233 + (((vec2(cos(_9273), sin(_9273)) * sqrt((_9267 + 0.5) * 0.125)) * 6.5) * _8719), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9280 < (_8691.z - _8683))
                        {
                            _8425 += _9280;
                            _8424++;
                        }
                        _8423++;
                        continue;
                    }
                    if (_8424 == 0)
                    {
                        _8421 = 1.0;
                        break;
                    }
                    float _8758 = _8691.z;
                    float _8767 = clamp(1.25 + (max(_8758 - (_8425 / float(_8424)), 0.0) * 140.0), 1.25, 8.5);
                    _8423 = 0;
                    _8426 = 0.0;
                    for (;;)
                    {
                        if (!(_8423 < 16))
                        {
                            break;
                        }
                        float _9283 = float(_8423);
                        float _9289 = (_9283 * 2.3999631404876708984375) + _8439;
                        if ((_8758 - _8683) > dot(textureLod(garnet_sampler1, clamp(_9233 + (((vec2(cos(_9289), sin(_9289)) * sqrt((_9283 + 0.5) * 0.0625)) * _8767) * _8719), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8425 = 1.0;
                        }
                        else
                        {
                            _8425 = 0.0;
                        }
                        _8423++;
                        _8426 += _8425;
                        continue;
                    }
                    _8421 = 1.0 - (draw.shadow.y * (_8426 * 0.0625));
                    break;
                } while(false);
                probeW = _8421;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    mat4 _7949 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _7953 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _7957 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uvec2 _7964 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _7971 = vec2(float(_7964.x), float(_7964.y));
                    float _7973;
                    do
                    {
                        int _7987 = int(draw.cascadeShadow.data[13].x);
                        if (_7987 < 2)
                        {
                            _7973 = 1.0;
                            break;
                        }
                        int _7974 = 0;
                        int _7975;
                        mat4 _7976;
                        bool _7977;
                        float _7978;
                        bool _7979;
                        bool _7980;
                        bool _7981;
                        for (;;)
                        {
                            if (!(_7974 < 3))
                            {
                                _7975 = -1;
                                _7978 = 0.0;
                                break;
                            }
                            if (_7974 >= _7987)
                            {
                                _7975 = -1;
                                _7978 = 0.0;
                                break;
                            }
                            if (_7974 == 0)
                            {
                                _7976 = _7949;
                            }
                            else
                            {
                                if (_7974 == 1)
                                {
                                    _7976 = _7953;
                                }
                                else
                                {
                                    _7976 = _7957;
                                }
                            }
                            vec4 _8015 = vec4(garnet_varying0, 1.0) * _7976;
                            float _8017 = _8015.w;
                            vec3 _8019 = _8015.xyz / vec3(_8017);
                            if (_8017 > 0.0)
                            {
                                _7977 = abs(_8019.x) <= 1.0;
                            }
                            else
                            {
                                _7977 = false;
                            }
                            if (_7977)
                            {
                                _7979 = abs(_8019.y) <= 1.0;
                            }
                            else
                            {
                                _7979 = false;
                            }
                            if (_7979)
                            {
                                _7980 = _8019.z >= 0.0;
                            }
                            else
                            {
                                _7980 = false;
                            }
                            if (_7980)
                            {
                                _7981 = _8019.z <= 1.0;
                            }
                            else
                            {
                                _7981 = false;
                            }
                            if (_7981)
                            {
                                _7975 = _7974;
                                _7978 = max(abs(_8019.x), abs(_8019.y));
                                break;
                            }
                            _7974++;
                            continue;
                        }
                        if (_7975 < 0)
                        {
                            _7973 = 1.0;
                            break;
                        }
                        float _8067 = draw.cascadeShadow.data[14].z / float(_7987);
                        bool _8069 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7975 == 0)
                        {
                            _7976 = _7949;
                        }
                        else
                        {
                            if (_7975 == 1)
                            {
                                _7976 = _7953;
                            }
                            else
                            {
                                _7976 = _7957;
                            }
                        }
                        vec4 _8087 = vec4(draw.cascadeShadow.data[14].x + (float(_7975) * _8067), draw.cascadeShadow.data[14].y, _8067, draw.cascadeShadow.data[14].w);
                        float _8125;
                        do
                        {
                            vec4 _8138 = vec4(garnet_varying0, 1.0) * _7976;
                            float _8140 = _8138.w;
                            vec3 _8126 = _8138.xyz / vec3(_8140);
                            bool _8127;
                            if (_8140 <= 0.0)
                            {
                                _8127 = true;
                            }
                            else
                            {
                                _8127 = abs(_8126.x) > 1.0;
                            }
                            if (_8127)
                            {
                                _8127 = true;
                            }
                            else
                            {
                                _8127 = abs(_8126.y) > 1.0;
                            }
                            if (_8127)
                            {
                                _8127 = true;
                            }
                            else
                            {
                                _8127 = _8126.z < 0.0;
                            }
                            if (_8127)
                            {
                                _8127 = true;
                            }
                            else
                            {
                                _8127 = _8126.z > 1.0;
                            }
                            if (_8127)
                            {
                                _8125 = 1.0;
                                break;
                            }
                            vec3 _8176 = _8126;
                            vec2 _8180 = (_8176.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10636 = _8176;
                            _10636.x = _8180.x;
                            _10636.y = _8180.y;
                            _8126 = _10636;
                            vec2 _8186 = _8087.zw * _7971;
                            int _8128;
                            if (_8069)
                            {
                                _8128 = 1;
                            }
                            else
                            {
                                _8128 = 0;
                            }
                            int _8191 = -_8128;
                            int _8129 = _8191;
                            float _8130 = 0.0;
                            float _8133;
                            for (;;)
                            {
                                if (!(_8129 <= _8128))
                                {
                                    break;
                                }
                                int _8131 = _8191;
                                for (;;)
                                {
                                    if (!(_8131 <= _8128))
                                    {
                                        break;
                                    }
                                    vec2 _8224 = _8087.xy + (clamp((_8126.xy * _8186) + vec2(float(_8131), float(_8129)), vec2(0.5), _8186 - vec2(0.5)) / _7971);
                                    float _8226 = _8224.y;
                                    _8224.y = mix(_8226, 1.0 - _8226, draw.options.z);
                                    if ((_8126.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8224, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8133 = 1.0;
                                    }
                                    else
                                    {
                                        _8133 = 0.0;
                                    }
                                    _8131++;
                                    _8130 += _8133;
                                    continue;
                                }
                                _8129++;
                                continue;
                            }
                            float _8257 = _8130;
                            if (_8128 == 1)
                            {
                                _8130 = 9.0;
                            }
                            else
                            {
                                _8130 = 1.0;
                            }
                            _8125 = 1.0 - ((draw.cascadeShadow.data[13].z * _8257) / _8130);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7977 = (_7975 + 1) < _7987;
                        }
                        else
                        {
                            _7977 = false;
                        }
                        if (_7977)
                        {
                            float _8104 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7978);
                            if (_8104 > 0.0)
                            {
                                int _8108 = _7975 + 1;
                                mat4 _7982;
                                if (_8108 == 1)
                                {
                                    _7982 = _7953;
                                }
                                else
                                {
                                    _7982 = _7957;
                                }
                                vec4 _8116 = vec4(draw.cascadeShadow.data[14].x + (float(_8108) * _8067), draw.cascadeShadow.data[14].y, _8067, draw.cascadeShadow.data[14].w);
                                float _8273;
                                do
                                {
                                    vec4 _8286 = vec4(garnet_varying0, 1.0) * _7982;
                                    float _8288 = _8286.w;
                                    vec3 _8274 = _8286.xyz / vec3(_8288);
                                    bool _8275;
                                    if (_8288 <= 0.0)
                                    {
                                        _8275 = true;
                                    }
                                    else
                                    {
                                        _8275 = abs(_8274.x) > 1.0;
                                    }
                                    if (_8275)
                                    {
                                        _8275 = true;
                                    }
                                    else
                                    {
                                        _8275 = abs(_8274.y) > 1.0;
                                    }
                                    if (_8275)
                                    {
                                        _8275 = true;
                                    }
                                    else
                                    {
                                        _8275 = _8274.z < 0.0;
                                    }
                                    if (_8275)
                                    {
                                        _8275 = true;
                                    }
                                    else
                                    {
                                        _8275 = _8274.z > 1.0;
                                    }
                                    if (_8275)
                                    {
                                        _8273 = 1.0;
                                        break;
                                    }
                                    vec3 _8324 = _8274;
                                    vec2 _8328 = (_8324.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                    vec3 _10642 = _8324;
                                    _10642.x = _8328.x;
                                    _10642.y = _8328.y;
                                    _8274 = _10642;
                                    vec2 _8334 = _8116.zw * _7971;
                                    int _8276;
                                    if (_8069)
                                    {
                                        _8276 = 1;
                                    }
                                    else
                                    {
                                        _8276 = 0;
                                    }
                                    int _8339 = -_8276;
                                    int _8277 = _8339;
                                    float _8278 = 0.0;
                                    float _8281;
                                    for (;;)
                                    {
                                        if (!(_8277 <= _8276))
                                        {
                                            break;
                                        }
                                        int _8279 = _8339;
                                        for (;;)
                                        {
                                            if (!(_8279 <= _8276))
                                            {
                                                break;
                                            }
                                            vec2 _8372 = _8116.xy + (clamp((_8274.xy * _8334) + vec2(float(_8279), float(_8277)), vec2(0.5), _8334 - vec2(0.5)) / _7971);
                                            float _8374 = _8372.y;
                                            _8372.y = mix(_8374, 1.0 - _8374, draw.options.z);
                                            if ((_8274.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8372, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8281 = 1.0;
                                            }
                                            else
                                            {
                                                _8281 = 0.0;
                                            }
                                            _8279++;
                                            _8278 += _8281;
                                            continue;
                                        }
                                        _8277++;
                                        continue;
                                    }
                                    float _8405 = _8278;
                                    if (_8276 == 1)
                                    {
                                        _8278 = 9.0;
                                    }
                                    else
                                    {
                                        _8278 = 1.0;
                                    }
                                    _8273 = 1.0 - ((draw.cascadeShadow.data[13].z * _8405) / _8278);
                                    break;
                                } while(false);
                                _7973 = mix(_8125, _8273, _8104);
                                break;
                            }
                        }
                        _7973 = _8125;
                        break;
                    } while(false);
                    probeW = _7973;
                }
                else
                {
                    if (directionalShadow)
                    {
                        vec4 _4435 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                        float _4437 = _4435.w;
                        vec3 q = _4435.xyz / vec3(_4437);
                        if (_4437 > 0.0)
                        {
                            _39 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            _39 = q.z >= 0.0;
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            _39 = q.z <= 1.0;
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            vec2 _7874 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec2 _7869;
                            if (draw.options.z > 0.0)
                            {
                                _7869 = vec2(_7874.x, 1.0 - _7874.y);
                            }
                            else
                            {
                                _7869 = _7874;
                            }
                            uvec2 _7893 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _4473 = vec2(1.0) / vec2(float(_7893.x), float(_7893.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4483 = -radius;
                            y = _4483;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4483;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7869 + (vec2(float(x), float(y)) * _4473), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        bool _49;
        float occlusion;
        float occlusion_1;
        float _9483;
        float _9533;
        vec3 _9534;
        bool _9535;
        int _9536;
        float _9541;
        vec3 _9713;
        bool _9714;
        int _9715;
        float _9716;
        vec3 _9717;
        float _9934;
        int _9936;
        mat4 _9937;
        bool _9938;
        float _9939;
        bool _9940;
        bool _9941;
        bool _9942;
        mat4 _9943;
        float _10086;
        bool _10088;
        int _10089;
        float _10094;
        float _10234;
        bool _10236;
        int _10237;
        float _10242;
        vec3 _10382;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4567 = 2 * radius;
            int _4568 = 4 + _4567;
            bool _4572 = draw.environment.data[_4568].w > 0.0;
            if (_4572)
            {
                sunDir = draw.environment.data[_4568].xyz - garnet_varying0;
            }
            else
            {
                sunDir = draw.environment.data[_4568].xyz;
            }
            float _4583 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4572)
            {
                rawIdx = max(1.0 - (_4583 / draw.environment.data[_4568].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4600 = 5 + _4567;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9483 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4600].w, dot(-(sunDir / vec3(_4583)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9483 = 1.0;
            }
            float gain = rawIdx * _9483;
            if (directionalShadow)
            {
                _39 = draw.environment.data[_4568].w == 0.0;
            }
            else
            {
                _39 = false;
            }
            if (_39)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _4572;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _49 = length(draw.environment.data[_4568].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _10701).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _49 = false;
                }
                caster = _49;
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
            int _4687 = slot + 5;
            if (draw.boundShadow.data[_4687].z == 4.0)
            {
                _49 = true;
            }
            else
            {
                _49 = draw.boundShadow.data[_4687].z == 5.0;
            }
            if (_49)
            {
                mat4 _9910 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _9914 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _9918 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _9925 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _9932 = vec2(float(_9925.x), float(_9925.y));
                do
                {
                    int _9948 = int(draw.cascadeShadow.data[13].x);
                    if (_9948 < 2)
                    {
                        _9934 = 1.0;
                        break;
                    }
                    int _9935 = 0;
                    for (;;)
                    {
                        if (!(_9935 < 3))
                        {
                            _9936 = -1;
                            _9939 = 0.0;
                            break;
                        }
                        if (_9935 >= _9948)
                        {
                            _9936 = -1;
                            _9939 = 0.0;
                            break;
                        }
                        if (_9935 == 0)
                        {
                            _9937 = _9910;
                        }
                        else
                        {
                            if (_9935 == 1)
                            {
                                _9937 = _9914;
                            }
                            else
                            {
                                _9937 = _9918;
                            }
                        }
                        vec4 _9976 = vec4(garnet_varying0, 1.0) * _9937;
                        float _9978 = _9976.w;
                        vec3 _9980 = _9976.xyz / vec3(_9978);
                        if (_9978 > 0.0)
                        {
                            _9938 = abs(_9980.x) <= 1.0;
                        }
                        else
                        {
                            _9938 = false;
                        }
                        if (_9938)
                        {
                            _9940 = abs(_9980.y) <= 1.0;
                        }
                        else
                        {
                            _9940 = false;
                        }
                        if (_9940)
                        {
                            _9941 = _9980.z >= 0.0;
                        }
                        else
                        {
                            _9941 = false;
                        }
                        if (_9941)
                        {
                            _9942 = _9980.z <= 1.0;
                        }
                        else
                        {
                            _9942 = false;
                        }
                        if (_9942)
                        {
                            _9936 = _9935;
                            _9939 = max(abs(_9980.x), abs(_9980.y));
                            break;
                        }
                        _9935++;
                        continue;
                    }
                    if (_9936 < 0)
                    {
                        _9934 = 1.0;
                        break;
                    }
                    float _10028 = draw.cascadeShadow.data[14].z / float(_9948);
                    bool _10030 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9936 == 0)
                    {
                        _9937 = _9910;
                    }
                    else
                    {
                        if (_9936 == 1)
                        {
                            _9937 = _9914;
                        }
                        else
                        {
                            _9937 = _9918;
                        }
                    }
                    vec4 _10048 = vec4(draw.cascadeShadow.data[14].x + (float(_9936) * _10028), draw.cascadeShadow.data[14].y, _10028, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _10099 = vec4(garnet_varying0, 1.0) * _9937;
                        float _10101 = _10099.w;
                        vec3 _10087 = _10099.xyz / vec3(_10101);
                        if (_10101 <= 0.0)
                        {
                            _10088 = true;
                        }
                        else
                        {
                            _10088 = abs(_10087.x) > 1.0;
                        }
                        if (_10088)
                        {
                            _10088 = true;
                        }
                        else
                        {
                            _10088 = abs(_10087.y) > 1.0;
                        }
                        if (_10088)
                        {
                            _10088 = true;
                        }
                        else
                        {
                            _10088 = _10087.z < 0.0;
                        }
                        if (_10088)
                        {
                            _10088 = true;
                        }
                        else
                        {
                            _10088 = _10087.z > 1.0;
                        }
                        if (_10088)
                        {
                            _10086 = 1.0;
                            break;
                        }
                        vec3 _10137 = _10087;
                        vec2 _10141 = (_10137.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _10690 = _10137;
                        _10690.x = _10141.x;
                        _10690.y = _10141.y;
                        _10087 = _10690;
                        vec2 _10147 = _10048.zw * _9932;
                        if (_10030)
                        {
                            _10089 = 1;
                        }
                        else
                        {
                            _10089 = 0;
                        }
                        int _10152 = -_10089;
                        int _10090 = _10152;
                        float _10091 = 0.0;
                        for (;;)
                        {
                            if (!(_10090 <= _10089))
                            {
                                break;
                            }
                            int _10092 = _10152;
                            for (;;)
                            {
                                if (!(_10092 <= _10089))
                                {
                                    break;
                                }
                                vec2 _10185 = _10048.xy + (clamp((_10087.xy * _10147) + vec2(float(_10092), float(_10090)), vec2(0.5), _10147 - vec2(0.5)) / _9932);
                                float _10187 = _10185.y;
                                _10185.y = mix(_10187, 1.0 - _10187, draw.options.z);
                                if ((_10087.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10185, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10094 = 1.0;
                                }
                                else
                                {
                                    _10094 = 0.0;
                                }
                                _10092++;
                                _10091 += _10094;
                                continue;
                            }
                            _10090++;
                            continue;
                        }
                        float _10218 = _10091;
                        if (_10089 == 1)
                        {
                            _10091 = 9.0;
                        }
                        else
                        {
                            _10091 = 1.0;
                        }
                        _10086 = 1.0 - ((draw.cascadeShadow.data[13].z * _10218) / _10091);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9938 = (_9936 + 1) < _9948;
                    }
                    else
                    {
                        _9938 = false;
                    }
                    if (_9938)
                    {
                        float _10065 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9939);
                        if (_10065 > 0.0)
                        {
                            int _10069 = _9936 + 1;
                            if (_10069 == 1)
                            {
                                _9943 = _9914;
                            }
                            else
                            {
                                _9943 = _9918;
                            }
                            vec4 _10077 = vec4(draw.cascadeShadow.data[14].x + (float(_10069) * _10028), draw.cascadeShadow.data[14].y, _10028, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _10247 = vec4(garnet_varying0, 1.0) * _9943;
                                float _10249 = _10247.w;
                                vec3 _10235 = _10247.xyz / vec3(_10249);
                                if (_10249 <= 0.0)
                                {
                                    _10236 = true;
                                }
                                else
                                {
                                    _10236 = abs(_10235.x) > 1.0;
                                }
                                if (_10236)
                                {
                                    _10236 = true;
                                }
                                else
                                {
                                    _10236 = abs(_10235.y) > 1.0;
                                }
                                if (_10236)
                                {
                                    _10236 = true;
                                }
                                else
                                {
                                    _10236 = _10235.z < 0.0;
                                }
                                if (_10236)
                                {
                                    _10236 = true;
                                }
                                else
                                {
                                    _10236 = _10235.z > 1.0;
                                }
                                if (_10236)
                                {
                                    _10234 = 1.0;
                                    break;
                                }
                                vec3 _10285 = _10235;
                                vec2 _10289 = (_10285.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _10696 = _10285;
                                _10696.x = _10289.x;
                                _10696.y = _10289.y;
                                _10235 = _10696;
                                vec2 _10295 = _10077.zw * _9932;
                                if (_10030)
                                {
                                    _10237 = 1;
                                }
                                else
                                {
                                    _10237 = 0;
                                }
                                int _10300 = -_10237;
                                int _10238 = _10300;
                                float _10239 = 0.0;
                                for (;;)
                                {
                                    if (!(_10238 <= _10237))
                                    {
                                        break;
                                    }
                                    int _10240 = _10300;
                                    for (;;)
                                    {
                                        if (!(_10240 <= _10237))
                                        {
                                            break;
                                        }
                                        vec2 _10333 = _10077.xy + (clamp((_10235.xy * _10295) + vec2(float(_10240), float(_10238)), vec2(0.5), _10295 - vec2(0.5)) / _9932);
                                        float _10335 = _10333.y;
                                        _10333.y = mix(_10335, 1.0 - _10335, draw.options.z);
                                        if ((_10235.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10333, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10242 = 1.0;
                                        }
                                        else
                                        {
                                            _10242 = 0.0;
                                        }
                                        _10240++;
                                        _10239 += _10242;
                                        continue;
                                    }
                                    _10238++;
                                    continue;
                                }
                                float _10366 = _10239;
                                if (_10237 == 1)
                                {
                                    _10239 = 9.0;
                                }
                                else
                                {
                                    _10239 = 1.0;
                                }
                                _10234 = 1.0 - ((draw.cascadeShadow.data[13].z * _10366) / _10239);
                                break;
                            } while(false);
                            _9934 = mix(_10086, _10234, _10065);
                            break;
                        }
                    }
                    _9934 = _10086;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9934;
            }
            else
            {
                if (draw.boundShadow.data[_4687].z > 0.0)
                {
                    mat4 _9517 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4721 = slot + 4;
                    uvec2 _9524 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _9531 = vec2(float(_9524.x), float(_9524.y));
                    do
                    {
                        vec2 _9546 = draw.boundShadow.data[_4721].zw * _9531;
                        if (draw.boundShadow.data[_4687].z == 2.0)
                        {
                            vec3 _9601 = garnet_varying0 - vec4(_9517[0].w, _9517[1].w, _9517[2].w, _10701).xyz;
                            do
                            {
                                vec3 _9721 = abs(_9601);
                                float _9722 = _9721.x;
                                float _9723 = _9721.y;
                                if (_9722 >= _9723)
                                {
                                    _9714 = _9722 >= _9721.z;
                                }
                                else
                                {
                                    _9714 = false;
                                }
                                if (_9714)
                                {
                                    bool _9768 = _9601.x >= 0.0;
                                    if (_9768)
                                    {
                                        _9715 = 0;
                                    }
                                    else
                                    {
                                        _9715 = 1;
                                    }
                                    if (_9768)
                                    {
                                        _9716 = _9601.z;
                                    }
                                    else
                                    {
                                        _9716 = -_9601.z;
                                    }
                                    _9717 = vec3(_9716, _9601.y, _9722);
                                }
                                else
                                {
                                    float _9732 = _9721.z;
                                    if (_9723 >= _9732)
                                    {
                                        bool _9751 = _9601.y >= 0.0;
                                        if (_9751)
                                        {
                                            _9715 = 2;
                                        }
                                        else
                                        {
                                            _9715 = 3;
                                        }
                                        if (_9751)
                                        {
                                            _9716 = -_9601.z;
                                        }
                                        else
                                        {
                                            _9716 = _9601.z;
                                        }
                                        _9717 = vec3(-_9601.x, _9716, _9723);
                                    }
                                    else
                                    {
                                        bool _9736 = _9601.z >= 0.0;
                                        if (_9736)
                                        {
                                            _9715 = 4;
                                        }
                                        else
                                        {
                                            _9715 = 5;
                                        }
                                        if (_9736)
                                        {
                                            _9716 = -_9601.x;
                                        }
                                        else
                                        {
                                            _9716 = _9601.x;
                                        }
                                        _9717 = vec3(_9716, _9601.y, _9732);
                                    }
                                }
                                vec4 _9842 = vec4(_10701, _10701, _10701, _9517[3].x);
                                float _9783 = _9842.w;
                                vec4 _9861 = vec4(_10701, _10701, _10701, _9517[3].y);
                                float _9785 = _9861.w;
                                if (_9717.z < _9783)
                                {
                                    _9714 = true;
                                }
                                else
                                {
                                    _9714 = _9717.z > _9785;
                                }
                                if (_9714)
                                {
                                    _9713 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _9796 = vec2(1.5, 1.0) / _9546;
                                _9713 = vec3((clamp(((_9717.xy * vec2(0.5, -0.5)) / vec2(_9717.z)) + vec2(0.5), _9796, vec2(1.0) - _9796) + vec2(float(_9715 - 3 * (_9715 / 3)), float(_9715 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9785 / (_9785 - _9783)) * (1.0 - (_9783 / _9717.z)));
                                break;
                            } while(false);
                            _9534 = _9713;
                            if (_9713.z < 0.0)
                            {
                                _9533 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _9551 = vec4(garnet_varying0, 1.0) * _9517;
                            float _9553 = _9551.w;
                            _9534 = _9551.xyz / vec3(_9553);
                            if (_9553 <= 0.0)
                            {
                                _9535 = true;
                            }
                            else
                            {
                                _9535 = abs(_9534.x) > 1.0;
                            }
                            if (_9535)
                            {
                                _9535 = true;
                            }
                            else
                            {
                                _9535 = abs(_9534.y) > 1.0;
                            }
                            if (_9535)
                            {
                                _9535 = true;
                            }
                            else
                            {
                                _9535 = _9534.z < 0.0;
                            }
                            if (_9535)
                            {
                                _9535 = true;
                            }
                            else
                            {
                                _9535 = _9534.z > 1.0;
                            }
                            if (_9535)
                            {
                                _9533 = 1.0;
                                break;
                            }
                            vec3 _9589 = _9534;
                            vec2 _9593 = (_9589.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _10672 = _9589;
                            _10672.x = _9593.x;
                            _10672.y = _9593.y;
                            _9534 = _10672;
                        }
                        if (draw.boundShadow.data[_4687].z == 3.0)
                        {
                            _9536 = 1;
                        }
                        else
                        {
                            _9536 = 0;
                        }
                        int _9613 = -_9536;
                        int _9537 = _9613;
                        float _9538 = 0.0;
                        for (;;)
                        {
                            if (!(_9537 <= _9536))
                            {
                                break;
                            }
                            int _9539 = _9613;
                            for (;;)
                            {
                                if (!(_9539 <= _9536))
                                {
                                    break;
                                }
                                vec2 _9646 = draw.boundShadow.data[_4721].xy + (clamp((_9534.xy * _9546) + vec2(float(_9539), float(_9537)), vec2(0.5), _9546 - vec2(0.5)) / _9531);
                                float _9648 = _9646.y;
                                _9646.y = mix(_9648, 1.0 - _9648, draw.options.z);
                                if ((_9534.z - draw.boundShadow.data[_4687].x) > dot(textureLod(garnet_sampler1, _9646, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9541 = 1.0;
                                }
                                else
                                {
                                    _9541 = 0.0;
                                }
                                _9539++;
                                _9538 += _9541;
                                continue;
                            }
                            _9537++;
                            continue;
                        }
                        float _9681 = _9538;
                        if (_9536 == 1)
                        {
                            _9538 = 9.0;
                        }
                        else
                        {
                            _9538 = 1.0;
                        }
                        _9533 = 1.0 - ((draw.boundShadow.data[_4687].y * _9681) / _9538);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9533;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_4600].xyz * gain) * gain) * occlusion_1;
            vec3 direction = sunDir / vec3(_4583);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10387 = max(dot(normal, direction), 0.0);
                    if (_10387 <= 0.0)
                    {
                        _10382 = vec3(0.0);
                        break;
                    }
                    float _10392 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _10393 = eye + direction;
                    vec3 _10397 = _10393 * inversesqrt(max(dot(_10393, _10393), 9.9999999747524270787835121154785e-07));
                    float _10399 = max(dot(normal, _10397), 0.0);
                    float _10402 = max(roughness, 0.0900000035762786865234375);
                    float _10405 = ((_10402 * _10402) * _10402) * _10402;
                    float _10409 = ((_10399 * _10399) * (_10405 - 1.0)) + 1.0;
                    float _10414 = 1.0 - _10405;
                    vec3 _10428 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _10433 = _10428 + ((vec3(1.0) - _10428) * pow(1.0 - clamp(dot(eye, _10397), 0.0, 1.0), 5.0));
                    _10382 = (((((vec3(1.0) - _10433) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10433 * (_10405 / ((3.1415927410125732421875 * _10409) * _10409))) * (0.5 / max((_10387 * sqrt(((_10392 * _10392) * _10414) + _10405)) + (_10392 * sqrt(((_10387 * _10387) * _10414) + _10405)), 9.9999997473787516355514526367188e-06)))) * _10387;
                    break;
                } while(false);
                reflected += (radiance * _10382);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _5081 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_5081 > 0)
        {
            int _5106 = max(int(vec2(_10701, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5117 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5122 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5127 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5127))), 0, _5127 - 1) * (_5117 * _5122)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5122))), 0, _5122 - 1) * _5117)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5117))), 0, _5117 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_10701, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5215 = y;
                y = min(int(texelFetch(garnet_sampler15, ivec2(0, _5215), 0).x + 0.5), 64);
                x = _5215;
            }
            else
            {
                y = _5081;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            vec3 light_1;
            float _10474;
            vec3 _10487;
            for (;;)
            {
                bool _280_ladder_break = false;
                do
                {
                    if (!(k < 248))
                    {
                        _280_ladder_break = true;
                        break;
                    }
                    if (k >= y)
                    {
                        _280_ladder_break = true;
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
                            directionalShadow = e_1 >= _5081;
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
                        row = (_5106 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(0, row), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(1, row), 0);
                    vec4 _sampled_7 = texelFetch(garnet_sampler12, ivec2(2, row), 0);
                    float _5324 = _sampled_5.w;
                    bool _5325 = _5324 > 0.0;
                    if (_5325)
                    {
                        sunDir = _sampled_5.xyz - garnet_varying0;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5336 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5325)
                    {
                        directionalShadow = _5336 >= _5324;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5325)
                    {
                        rawIdx = max(1.0 - (_5336 / _5324), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    vec3 direction_1 = sunDir / vec3(_5336);
                    vec3 _5357 = _sampled_7.xyz;
                    if (dot(_5357, _5357) > 0.0)
                    {
                        _10474 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5357));
                    }
                    else
                    {
                        _10474 = 1.0;
                    }
                    float gain_1 = rawIdx * _10474;
                    vec3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10492 = max(dot(normal, direction_1), 0.0);
                            if (_10492 <= 0.0)
                            {
                                _10487 = vec3(0.0);
                                break;
                            }
                            float _10497 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _10498 = eye + direction_1;
                            vec3 _10502 = _10498 * inversesqrt(max(dot(_10498, _10498), 9.9999999747524270787835121154785e-07));
                            float _10504 = max(dot(normal, _10502), 0.0);
                            float _10507 = max(roughness, 0.0900000035762786865234375);
                            float _10510 = ((_10507 * _10507) * _10507) * _10507;
                            float _10514 = ((_10504 * _10504) * (_10510 - 1.0)) + 1.0;
                            float _10519 = 1.0 - _10510;
                            vec3 _10533 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _10538 = _10533 + ((vec3(1.0) - _10533) * pow(1.0 - clamp(dot(eye, _10502), 0.0, 1.0), 5.0));
                            _10487 = (((((vec3(1.0) - _10538) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10538 * (_10510 / ((3.1415927410125732421875 * _10514) * _10514))) * (0.5 / max((_10492 * sqrt(((_10497 * _10497) * _10519) + _10510)) + (_10497 * sqrt(((_10492 * _10492) * _10519) + _10510)), 9.9999997473787516355514526367188e-06)))) * _10492;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10487);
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
                if (_280_ladder_break)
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
        vec3 _5453 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _334_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _334_ladder_break = true;
                        break;
                    }
                    int _5468 = 2 * radius;
                    int _5469 = 4 + _5468;
                    if (draw.environment.data[_5469].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5469].xyz;
                    }
                    float _5507 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5468].xyz * draw.environment.data[3].y) * (1.0 - _5507)) / vec3(pow(max((1.0 + _5507) - ((2.0 * draw.environment.data[3].z) * dot(_5453, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _334_ladder_break = true;
                    break;
                } while(false);
                if (_334_ladder_break)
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
        vec3 _5560 = mix(mix(sunDir, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _5560, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_5560 * alpha, alpha);
        break;
    } while(false);
}

