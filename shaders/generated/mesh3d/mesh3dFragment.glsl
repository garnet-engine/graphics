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

float _9675;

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
    bool _5118 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _9546 = garnet_varying2;
        vec2 _9547 = garnet_varying5;
        vec2 _9548 = garnet_varying6;
        vec2 _9549 = garnet_varying7;
        vec2 _4638;
        do
        {
            if (draw.material.w > 2.5)
            {
                _4638 = _9549;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _4638 = _9548;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _4638 = _9547;
                break;
            }
            _4638 = _9546;
            break;
        } while(false);
        vec3 _4664 = vec3(_4638, 1.0);
        float _4668 = dot(draw.uvU.xyz, _4664);
        float _4672 = dot(draw.uvV.xyz, _4664);
        vec2 _4661;
        if (draw.options.y > 0.0)
        {
            _4661 = vec2(_4668, 1.0 - _4672);
        }
        else
        {
            _4661 = vec2(_4668, _4672);
        }
        vec4 _sampled = texture(garnet_sampler0, _4661);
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
            vec3 _516 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _522 = _516.xy - (_516.yz * vec2(0.0039215688593685626983642578125));
            vec3 _9605 = _516;
            _9605.x = _522.x;
            _9605.y = _522.y;
            entryPointParam_mesh3dFragment = vec4(_9605, 1.0);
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
            uvec2 _4690 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_4690.x), float(_4690.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _666 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _666.y = _666.y * draw.sceneDepthParams.w;
                vec4 _680 = vec4(_666, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_680.xyz / vec3(_680.w)) - garnet_varying0));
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
            vec4 _9611 = texel;
            _9611.x = normal.x;
            _9611.y = normal.y;
            _9611.z = normal.z;
            texel = _9611;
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
            float _4716 = abs(draw.mapFlags.x) - 1.0;
            vec2 _9554 = garnet_varying2;
            vec2 _9555 = garnet_varying5;
            vec2 _9556 = garnet_varying6;
            vec2 _9557 = garnet_varying7;
            vec2 _4718;
            do
            {
                if (_4716 > 2.5)
                {
                    _4718 = _9557;
                    break;
                }
                if (_4716 > 1.5)
                {
                    _4718 = _9556;
                    break;
                }
                if (_4716 > 0.5)
                {
                    _4718 = _9555;
                    break;
                }
                _4718 = _9554;
                break;
            } while(false);
            vec2 _4741;
            if (draw.mapFlags.x < 0.0)
            {
                _4741 = vec2(_4718.x, 1.0 - _4718.y);
            }
            else
            {
                _4741 = _4718;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _4741);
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
            float _4756 = abs(draw.mapFlags.y) - 1.0;
            vec2 _9562 = garnet_varying2;
            vec2 _9563 = garnet_varying5;
            vec2 _9564 = garnet_varying6;
            vec2 _9565 = garnet_varying7;
            vec2 _4758;
            do
            {
                if (_4756 > 2.5)
                {
                    _4758 = _9565;
                    break;
                }
                if (_4756 > 1.5)
                {
                    _4758 = _9564;
                    break;
                }
                if (_4756 > 0.5)
                {
                    _4758 = _9563;
                    break;
                }
                _4758 = _9562;
                break;
            } while(false);
            vec2 _4781;
            if (draw.mapFlags.y < 0.0)
            {
                _4781 = vec2(_4758.x, 1.0 - _4758.y);
            }
            else
            {
                _4781 = _4758;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _4781);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _4890;
                do
                {
                    vec3 _4899 = garnet_varying8.xyz - (normal * dot(normal, garnet_varying8.xyz));
                    float _4900 = dot(_4899, _4899);
                    if (_4900 < 9.9999999600419720025001879548654e-13)
                    {
                        _4890 = normal;
                        break;
                    }
                    vec3 _4905 = _4899 * inversesqrt(_4900);
                    float _4891;
                    if (garnet_varying8.w < 0.0)
                    {
                        _4891 = -1.0;
                    }
                    else
                    {
                        _4891 = 1.0;
                    }
                    vec3 _4916 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4926 = ((_4905 * (_4916.x * draw.physical.w)) + ((cross(normal, _4905) * _4891) * (_4916.y * draw.physical.w))) + (normal * _4916.z);
                    vec3 _4892;
                    if (dot(_4926, _4926) > 9.9999999600419720025001879548654e-13)
                    {
                        _4892 = normalize(_4926);
                    }
                    else
                    {
                        _4892 = normal;
                    }
                    _4890 = _4892;
                    break;
                } while(false);
                normal = _4890;
            }
            else
            {
                vec3 _4795 = dFdx(garnet_varying0);
                vec3 _4801 = dFdy(garnet_varying0);
                vec2 _4804 = dFdx(_4758);
                vec2 _4810 = dFdy(_4758);
                vec3 _4812;
                do
                {
                    float _4818 = _4804.x;
                    float _4819 = _4810.y;
                    float _4821 = _4804.y;
                    float _4822 = _4810.x;
                    float _4824 = (_4818 * _4819) - (_4821 * _4822);
                    if (abs(_4824) < 9.999999717180685365747194737196e-10)
                    {
                        _4812 = normal;
                        break;
                    }
                    float _4877;
                    if (_4824 > 0.0)
                    {
                        _4877 = 1.0;
                    }
                    else
                    {
                        if (_4824 < 0.0)
                        {
                            _4877 = -1.0;
                        }
                        else
                        {
                            _4877 = 0.0;
                        }
                    }
                    vec3 _4833 = ((_4795 * _4819) - (_4801 * _4821)) * _4877;
                    vec3 _4836 = _4833 - (normal * dot(normal, _4833));
                    float _4837 = dot(_4836, _4836);
                    if (_4837 < 9.9999999600419720025001879548654e-13)
                    {
                        _4812 = normal;
                        break;
                    }
                    vec3 _4842 = _4836 * inversesqrt(_4837);
                    vec3 _4843 = cross(normal, _4842);
                    float _4813;
                    if (dot(_4843, ((_4801 * _4818) - (_4795 * _4822)) * _4877) < 0.0)
                    {
                        _4813 = -1.0;
                    }
                    else
                    {
                        _4813 = 1.0;
                    }
                    vec3 _4857 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4867 = ((_4842 * (_4857.x * draw.physical.w)) + ((_4843 * _4813) * (_4857.y * draw.physical.w))) + (normal * _4857.z);
                    vec3 _4814;
                    if (dot(_4867, _4867) > 9.9999999600419720025001879548654e-13)
                    {
                        _4814 = normalize(_4867);
                    }
                    else
                    {
                        _4814 = normal;
                    }
                    _4812 = _4814;
                    break;
                } while(false);
                normal = _4812;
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
            float _4939 = abs(draw.mapFlags.z) - 1.0;
            vec2 _9570 = garnet_varying2;
            vec2 _9571 = garnet_varying5;
            vec2 _9572 = garnet_varying6;
            vec2 _9573 = garnet_varying7;
            vec2 _4941;
            do
            {
                if (_4939 > 2.5)
                {
                    _4941 = _9573;
                    break;
                }
                if (_4939 > 1.5)
                {
                    _4941 = _9572;
                    break;
                }
                if (_4939 > 0.5)
                {
                    _4941 = _9571;
                    break;
                }
                _4941 = _9570;
                break;
            } while(false);
            vec2 _4964;
            if (draw.mapFlags.z < 0.0)
            {
                _4964 = vec2(_4941.x, 1.0 - _4941.y);
            }
            else
            {
                _4964 = _4941;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _4964).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4979 = abs(draw.mapFlags.w) - 1.0;
            vec2 _9578 = garnet_varying2;
            vec2 _9579 = garnet_varying5;
            vec2 _9580 = garnet_varying6;
            vec2 _9581 = garnet_varying7;
            vec2 _4981;
            do
            {
                if (_4979 > 2.5)
                {
                    _4981 = _9581;
                    break;
                }
                if (_4979 > 1.5)
                {
                    _4981 = _9580;
                    break;
                }
                if (_4979 > 0.5)
                {
                    _4981 = _9579;
                    break;
                }
                _4981 = _9578;
                break;
            } while(false);
            vec2 _5004;
            if (draw.mapFlags.w < 0.0)
            {
                _5004 = vec2(_4981.x, 1.0 - _4981.y);
            }
            else
            {
                _5004 = _4981;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _5004).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _5017;
            do
            {
                if (debugView == 1)
                {
                    _5017 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5017 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5017 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5048 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5017 = vec4(_5048, _5048, _5048, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5017 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _5109 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5113 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5117 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _5118 = false;
                int _5119;
                do
                {
                    int _5130 = int(draw.cascadeShadow.data[13].x);
                    if (_5130 < 2)
                    {
                        _5118 = true;
                        _5119 = -1;
                        break;
                    }
                    int _5120 = 0;
                    mat4 _5121;
                    bool _5122;
                    bool _5123;
                    bool _5124;
                    bool _5125;
                    for (;;)
                    {
                        if (!(_5120 < 3))
                        {
                            break;
                        }
                        if (_5120 >= _5130)
                        {
                            break;
                        }
                        if (_5120 == 0)
                        {
                            _5121 = _5109;
                        }
                        else
                        {
                            if (_5120 == 1)
                            {
                                _5121 = _5113;
                            }
                            else
                            {
                                _5121 = _5117;
                            }
                        }
                        vec4 _5158 = vec4(garnet_varying0, 1.0) * _5121;
                        float _5160 = _5158.w;
                        vec3 _5162 = _5158.xyz / vec3(_5160);
                        if (_5160 > 0.0)
                        {
                            _5122 = abs(_5162.x) <= 1.0;
                        }
                        else
                        {
                            _5122 = false;
                        }
                        if (_5122)
                        {
                            _5123 = abs(_5162.y) <= 1.0;
                        }
                        else
                        {
                            _5123 = false;
                        }
                        if (_5123)
                        {
                            _5124 = _5162.z >= 0.0;
                        }
                        else
                        {
                            _5124 = false;
                        }
                        if (_5124)
                        {
                            _5125 = _5162.z <= 1.0;
                        }
                        else
                        {
                            _5125 = false;
                        }
                        if (_5125)
                        {
                            _5118 = true;
                            _5119 = _5120;
                            break;
                        }
                        _5120++;
                        continue;
                    }
                    if (_5118)
                    {
                        break;
                    }
                    _5118 = true;
                    _5119 = -1;
                    break;
                } while(false);
                vec3 _5018;
                if (_5119 == 0)
                {
                    _5018 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_5119 == 1)
                    {
                        _5018 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_5119 == 2)
                        {
                            _5018 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5018 = vec3(0.5);
                        }
                    }
                }
                _5017 = vec4(_5018 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5017;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 light = draw.environment.data[0].xyz;
        vec3 _5206 = normal * normal;
        vec3 _5203;
        if (normal.x >= 0.0)
        {
            _5203 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _5203 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _5213 = _5203;
        if (normal.y >= 0.0)
        {
            _5203 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _5203 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _5221 = _5203;
        if (normal.z >= 0.0)
        {
            _5203 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _5203 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _9586 = garnet_varying2;
            vec2 _9587 = garnet_varying5;
            vec2 _9588 = garnet_varying6;
            vec2 _9589 = garnet_varying7;
            float _6307 = abs(draw.lightmap.x) - 1.0;
            vec2 _6309;
            do
            {
                if (_6307 > 2.5)
                {
                    _6309 = _9589;
                    break;
                }
                if (_6307 > 1.5)
                {
                    _6309 = _9588;
                    break;
                }
                if (_6307 > 0.5)
                {
                    _6309 = _9587;
                    break;
                }
                _6309 = _9586;
                break;
            } while(false);
            vec2 _6293 = (_6309 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _6332;
            if (draw.lightmap.x < 0.0)
            {
                _6332 = vec2(_6293.x, 1.0 - _6293.y);
            }
            else
            {
                _6332 = _6293;
            }
            light = texture(garnet_sampler10, _6332).xyz * draw.lightmap.y;
            probe = vec3(0.0);
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _5263 = max(int(draw.probeGrid.x + 0.5), 1);
                int _5267 = max(int(draw.probeGrid.y + 0.5), 1);
                int _5276 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _5278 = _5263 - 1;
                int _5280 = _5267 - 1;
                vec3 _5283 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_5276), float(_5278), float(_5280));
                int _5287 = clamp(int(floor(_5283.x)), 0, _5276);
                int _5291 = clamp(int(floor(_5283.y)), 0, _5278);
                int _5295 = clamp(int(floor(_5283.z)), 0, _5280);
                int _5297 = min((_5287 + 1), _5276);
                int _5299 = min((_5291 + 1), _5278);
                int _5301 = min((_5295 + 1), _5280);
                vec3 _5306 = _5283 - vec3(float(_5287), float(_5291), float(_5295));
                int _5332 = (_5295 * _5263) + _5291;
                int _5328;
                if (draw.probeGrid.z > 0.5)
                {
                    _5328 = ((_5263 * _5267) - 1) - _5332;
                }
                else
                {
                    _5328 = _5332;
                }
                int _5340 = _5287 * 7;
                vec4 _5345 = texelFetch(garnet_sampler11, ivec2(_5340, _5328), 0);
                vec4 _5352 = texelFetch(garnet_sampler11, ivec2(_5340 + 1, _5328), 0);
                vec4 _5359 = texelFetch(garnet_sampler11, ivec2(_5340 + 2, _5328), 0);
                vec4 _5366 = texelFetch(garnet_sampler11, ivec2(_5340 + 3, _5328), 0);
                vec4 _5373 = texelFetch(garnet_sampler11, ivec2(_5340 + 4, _5328), 0);
                vec4 _5380 = texelFetch(garnet_sampler11, ivec2(_5340 + 5, _5328), 0);
                float _5416 = 1.09254801273345947265625 * normal.x;
                vec3 _5446 = max(((((((((_5345.xyz * 0.2820949852466583251953125) + (vec3(_5345.w, _5352.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5352.zw, _5359.x) * (0.48860299587249755859375 * normal.z))) + (_5359.yzw * (0.48860299587249755859375 * normal.x))) + (_5366.xyz * (_5416 * normal.y))) + (vec3(_5366.w, _5373.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5373.zw, _5380.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5380.yzw * (_5416 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5340 + 6, _5328), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5451 = (_5295 * _5263) + _5291;
                int _5447;
                if (draw.probeGrid.z > 0.5)
                {
                    _5447 = ((_5263 * _5267) - 1) - _5451;
                }
                else
                {
                    _5447 = _5451;
                }
                int _5459 = _5297 * 7;
                vec4 _5464 = texelFetch(garnet_sampler11, ivec2(_5459, _5447), 0);
                vec4 _5471 = texelFetch(garnet_sampler11, ivec2(_5459 + 1, _5447), 0);
                vec4 _5478 = texelFetch(garnet_sampler11, ivec2(_5459 + 2, _5447), 0);
                vec4 _5485 = texelFetch(garnet_sampler11, ivec2(_5459 + 3, _5447), 0);
                vec4 _5492 = texelFetch(garnet_sampler11, ivec2(_5459 + 4, _5447), 0);
                vec4 _5499 = texelFetch(garnet_sampler11, ivec2(_5459 + 5, _5447), 0);
                float _5535 = 1.09254801273345947265625 * normal.x;
                vec3 _5565 = max(((((((((_5464.xyz * 0.2820949852466583251953125) + (vec3(_5464.w, _5471.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5471.zw, _5478.x) * (0.48860299587249755859375 * normal.z))) + (_5478.yzw * (0.48860299587249755859375 * normal.x))) + (_5485.xyz * (_5535 * normal.y))) + (vec3(_5485.w, _5492.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5492.zw, _5499.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5499.yzw * (_5535 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5459 + 6, _5447), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5570 = (_5295 * _5263) + _5299;
                int _5566;
                if (draw.probeGrid.z > 0.5)
                {
                    _5566 = ((_5263 * _5267) - 1) - _5570;
                }
                else
                {
                    _5566 = _5570;
                }
                int _5578 = _5287 * 7;
                vec4 _5583 = texelFetch(garnet_sampler11, ivec2(_5578, _5566), 0);
                vec4 _5590 = texelFetch(garnet_sampler11, ivec2(_5578 + 1, _5566), 0);
                vec4 _5597 = texelFetch(garnet_sampler11, ivec2(_5578 + 2, _5566), 0);
                vec4 _5604 = texelFetch(garnet_sampler11, ivec2(_5578 + 3, _5566), 0);
                vec4 _5611 = texelFetch(garnet_sampler11, ivec2(_5578 + 4, _5566), 0);
                vec4 _5618 = texelFetch(garnet_sampler11, ivec2(_5578 + 5, _5566), 0);
                float _5654 = 1.09254801273345947265625 * normal.x;
                vec3 _5684 = max(((((((((_5583.xyz * 0.2820949852466583251953125) + (vec3(_5583.w, _5590.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5590.zw, _5597.x) * (0.48860299587249755859375 * normal.z))) + (_5597.yzw * (0.48860299587249755859375 * normal.x))) + (_5604.xyz * (_5654 * normal.y))) + (vec3(_5604.w, _5611.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5611.zw, _5618.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5618.yzw * (_5654 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5578 + 6, _5566), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5689 = (_5295 * _5263) + _5299;
                int _5685;
                if (draw.probeGrid.z > 0.5)
                {
                    _5685 = ((_5263 * _5267) - 1) - _5689;
                }
                else
                {
                    _5685 = _5689;
                }
                int _5697 = _5297 * 7;
                vec4 _5702 = texelFetch(garnet_sampler11, ivec2(_5697, _5685), 0);
                vec4 _5709 = texelFetch(garnet_sampler11, ivec2(_5697 + 1, _5685), 0);
                vec4 _5716 = texelFetch(garnet_sampler11, ivec2(_5697 + 2, _5685), 0);
                vec4 _5723 = texelFetch(garnet_sampler11, ivec2(_5697 + 3, _5685), 0);
                vec4 _5730 = texelFetch(garnet_sampler11, ivec2(_5697 + 4, _5685), 0);
                vec4 _5737 = texelFetch(garnet_sampler11, ivec2(_5697 + 5, _5685), 0);
                float _5773 = 1.09254801273345947265625 * normal.x;
                vec3 _5803 = max(((((((((_5702.xyz * 0.2820949852466583251953125) + (vec3(_5702.w, _5709.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5709.zw, _5716.x) * (0.48860299587249755859375 * normal.z))) + (_5716.yzw * (0.48860299587249755859375 * normal.x))) + (_5723.xyz * (_5773 * normal.y))) + (vec3(_5723.w, _5730.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5730.zw, _5737.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5737.yzw * (_5773 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5697 + 6, _5685), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5808 = (_5301 * _5263) + _5291;
                int _5804;
                if (draw.probeGrid.z > 0.5)
                {
                    _5804 = ((_5263 * _5267) - 1) - _5808;
                }
                else
                {
                    _5804 = _5808;
                }
                int _5816 = _5287 * 7;
                vec4 _5821 = texelFetch(garnet_sampler11, ivec2(_5816, _5804), 0);
                vec4 _5828 = texelFetch(garnet_sampler11, ivec2(_5816 + 1, _5804), 0);
                vec4 _5835 = texelFetch(garnet_sampler11, ivec2(_5816 + 2, _5804), 0);
                vec4 _5842 = texelFetch(garnet_sampler11, ivec2(_5816 + 3, _5804), 0);
                vec4 _5849 = texelFetch(garnet_sampler11, ivec2(_5816 + 4, _5804), 0);
                vec4 _5856 = texelFetch(garnet_sampler11, ivec2(_5816 + 5, _5804), 0);
                float _5892 = 1.09254801273345947265625 * normal.x;
                vec3 _5922 = max(((((((((_5821.xyz * 0.2820949852466583251953125) + (vec3(_5821.w, _5828.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5828.zw, _5835.x) * (0.48860299587249755859375 * normal.z))) + (_5835.yzw * (0.48860299587249755859375 * normal.x))) + (_5842.xyz * (_5892 * normal.y))) + (vec3(_5842.w, _5849.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5849.zw, _5856.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5856.yzw * (_5892 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5816 + 6, _5804), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5927 = (_5301 * _5263) + _5291;
                int _5923;
                if (draw.probeGrid.z > 0.5)
                {
                    _5923 = ((_5263 * _5267) - 1) - _5927;
                }
                else
                {
                    _5923 = _5927;
                }
                int _5935 = _5297 * 7;
                vec4 _5940 = texelFetch(garnet_sampler11, ivec2(_5935, _5923), 0);
                vec4 _5947 = texelFetch(garnet_sampler11, ivec2(_5935 + 1, _5923), 0);
                vec4 _5954 = texelFetch(garnet_sampler11, ivec2(_5935 + 2, _5923), 0);
                vec4 _5961 = texelFetch(garnet_sampler11, ivec2(_5935 + 3, _5923), 0);
                vec4 _5968 = texelFetch(garnet_sampler11, ivec2(_5935 + 4, _5923), 0);
                vec4 _5975 = texelFetch(garnet_sampler11, ivec2(_5935 + 5, _5923), 0);
                float _6011 = 1.09254801273345947265625 * normal.x;
                vec3 _6041 = max(((((((((_5940.xyz * 0.2820949852466583251953125) + (vec3(_5940.w, _5947.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5947.zw, _5954.x) * (0.48860299587249755859375 * normal.z))) + (_5954.yzw * (0.48860299587249755859375 * normal.x))) + (_5961.xyz * (_6011 * normal.y))) + (vec3(_5961.w, _5968.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5968.zw, _5975.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5975.yzw * (_6011 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5935 + 6, _5923), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6046 = (_5301 * _5263) + _5299;
                int _6042;
                if (draw.probeGrid.z > 0.5)
                {
                    _6042 = ((_5263 * _5267) - 1) - _6046;
                }
                else
                {
                    _6042 = _6046;
                }
                int _6054 = _5287 * 7;
                vec4 _6059 = texelFetch(garnet_sampler11, ivec2(_6054, _6042), 0);
                vec4 _6066 = texelFetch(garnet_sampler11, ivec2(_6054 + 1, _6042), 0);
                vec4 _6073 = texelFetch(garnet_sampler11, ivec2(_6054 + 2, _6042), 0);
                vec4 _6080 = texelFetch(garnet_sampler11, ivec2(_6054 + 3, _6042), 0);
                vec4 _6087 = texelFetch(garnet_sampler11, ivec2(_6054 + 4, _6042), 0);
                vec4 _6094 = texelFetch(garnet_sampler11, ivec2(_6054 + 5, _6042), 0);
                float _6130 = 1.09254801273345947265625 * normal.x;
                vec3 _6160 = max(((((((((_6059.xyz * 0.2820949852466583251953125) + (vec3(_6059.w, _6066.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6066.zw, _6073.x) * (0.48860299587249755859375 * normal.z))) + (_6073.yzw * (0.48860299587249755859375 * normal.x))) + (_6080.xyz * (_6130 * normal.y))) + (vec3(_6080.w, _6087.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6087.zw, _6094.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6094.yzw * (_6130 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6054 + 6, _6042), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6165 = (_5301 * _5263) + _5299;
                int _6161;
                if (draw.probeGrid.z > 0.5)
                {
                    _6161 = ((_5263 * _5267) - 1) - _6165;
                }
                else
                {
                    _6161 = _6165;
                }
                int _6173 = _5297 * 7;
                vec4 _6178 = texelFetch(garnet_sampler11, ivec2(_6173, _6161), 0);
                vec4 _6185 = texelFetch(garnet_sampler11, ivec2(_6173 + 1, _6161), 0);
                vec4 _6192 = texelFetch(garnet_sampler11, ivec2(_6173 + 2, _6161), 0);
                vec4 _6199 = texelFetch(garnet_sampler11, ivec2(_6173 + 3, _6161), 0);
                vec4 _6206 = texelFetch(garnet_sampler11, ivec2(_6173 + 4, _6161), 0);
                vec4 _6213 = texelFetch(garnet_sampler11, ivec2(_6173 + 5, _6161), 0);
                float _6249 = 1.09254801273345947265625 * normal.x;
                vec3 _6279 = max(((((((((_6178.xyz * 0.2820949852466583251953125) + (vec3(_6178.w, _6185.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6185.zw, _6192.x) * (0.48860299587249755859375 * normal.z))) + (_6192.yzw * (0.48860299587249755859375 * normal.x))) + (_6199.xyz * (_6249 * normal.y))) + (vec3(_6199.w, _6206.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6206.zw, _6213.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6213.yzw * (_6249 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6173 + 6, _6161), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _5316 = vec3(_5306.x);
                vec3 _5322 = vec3(_5306.y);
                probe = mix(mix(mix(_5446, _5565, _5316), mix(_5684, _5803, _5316), _5322), mix(mix(_5922, _6041, _5316), mix(_6160, _6279, _5316), _5322), vec3(_5306.z));
            }
            else
            {
                probe = ((_5213 * _5206.x) + (_5221 * _5206.y)) + (_5203 * _5206.z);
            }
        }
        vec3 reflected = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _6502;
                do
                {
                    vec3 _6508 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _6513 = min(min(_6508.x, _6508.y), _6508.z);
                    if (_6513 <= 0.0)
                    {
                        _6502 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _6502 = 1.0;
                        break;
                    }
                    _6502 = clamp(_6513 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_6502 > 0.0)
                {
                    uvec2 _6530 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _6537 = vec2(float(_6530.x), float(_6530.y));
                    vec3 _6538;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6538 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6538 = normal;
                    }
                    vec3 _6539;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _6619;
                        do
                        {
                            float _6620;
                            if (abs(_6538.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6538.x < 0.0)
                                {
                                    _6620 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6620 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6620 = _6538.x;
                            }
                            float _6621;
                            if (abs(_6538.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6538.y < 0.0)
                                {
                                    _6621 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6621 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6621 = _6538.y;
                            }
                            float _6622;
                            if (abs(_6538.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6538.z < 0.0)
                                {
                                    _6622 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6622 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6622 = _6538.z;
                            }
                            vec3 _6660 = vec3(_6620, _6621, _6622);
                            vec3 _6665 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _6660, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _6660);
                            float _6670 = min(min(_6665.x, _6665.y), _6665.z);
                            if (_6670 <= 0.0)
                            {
                                _6619 = _6538;
                                break;
                            }
                            vec3 _6676 = (garnet_varying0 + (_6538 * _6670)) - draw.reflectionOrigin.xyz;
                            vec3 _6623;
                            if (dot(_6676, _6676) > 1.0000000133514319600180897396058e-10)
                            {
                                _6623 = normalize(_6676);
                            }
                            else
                            {
                                _6623 = _6538;
                            }
                            _6619 = _6623;
                            break;
                        } while(false);
                        _6539 = _6619;
                    }
                    else
                    {
                        _6539 = _6538;
                    }
                    vec3 _6540;
                    if (abs(_6539.y) < 0.89999997615814208984375)
                    {
                        _6540 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6540 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6572 = normalize(cross(_6540, _6539));
                    float _6575 = roughness * roughness;
                    vec2 _6686;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6720 = abs(_6539);
                        float _6721 = _6720.x;
                        float _6722 = _6720.y;
                        bool _6714;
                        if (_6721 >= _6722)
                        {
                            _6714 = _6721 >= _6720.z;
                        }
                        else
                        {
                            _6714 = false;
                        }
                        int _6715;
                        float _6716;
                        vec2 _6717;
                        if (_6714)
                        {
                            bool _6773 = _6539.x >= 0.0;
                            if (_6773)
                            {
                                _6715 = 0;
                            }
                            else
                            {
                                _6715 = 1;
                            }
                            if (_6773)
                            {
                                _6716 = -_6539.z;
                            }
                            else
                            {
                                _6716 = _6539.z;
                            }
                            _6717 = vec2(_6716, -_6539.y) / vec2(max(_6721, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6731 = _6720.z;
                            if (_6722 >= _6731)
                            {
                                bool _6754 = _6539.y >= 0.0;
                                if (_6754)
                                {
                                    _6715 = 2;
                                }
                                else
                                {
                                    _6715 = 3;
                                }
                                if (_6754)
                                {
                                    _6716 = _6539.z;
                                }
                                else
                                {
                                    _6716 = -_6539.z;
                                }
                                _6717 = vec2(_6539.x, _6716) / vec2(max(_6722, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6735 = _6539.z >= 0.0;
                                if (_6735)
                                {
                                    _6715 = 4;
                                }
                                else
                                {
                                    _6715 = 5;
                                }
                                if (_6735)
                                {
                                    _6716 = _6539.x;
                                }
                                else
                                {
                                    _6716 = -_6539.x;
                                }
                                _6717 = vec2(_6716, -_6539.y) / vec2(max(_6731, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6793 = vec2(0.5) / max(_6537 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6809 = (clamp((_6717 * 0.5) + vec2(0.5), _6793, vec2(1.0) - _6793) + vec2(float(_6715 - 3 * (_6715 / 3)), float(_6715 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6811 = _6809.y;
                        _6686 = vec2(_6809.x, mix(_6811, 1.0 - _6811, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6710 = acos(clamp(_6539.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6686 = vec2(fract(atan(_6539.z, _6539.x) * 0.15915493667125701904296875), mix(_6710, 1.0 - _6710, draw.clusterDepthParams.w));
                    }
                    vec3 _6578 = _6572 * _6575;
                    vec3 _6581 = normalize(_6539 + _6578);
                    vec2 _6815;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6849 = abs(_6581);
                        float _6850 = _6849.x;
                        float _6851 = _6849.y;
                        bool _6843;
                        if (_6850 >= _6851)
                        {
                            _6843 = _6850 >= _6849.z;
                        }
                        else
                        {
                            _6843 = false;
                        }
                        int _6844;
                        float _6845;
                        vec2 _6846;
                        if (_6843)
                        {
                            bool _6902 = _6581.x >= 0.0;
                            if (_6902)
                            {
                                _6844 = 0;
                            }
                            else
                            {
                                _6844 = 1;
                            }
                            if (_6902)
                            {
                                _6845 = -_6581.z;
                            }
                            else
                            {
                                _6845 = _6581.z;
                            }
                            _6846 = vec2(_6845, -_6581.y) / vec2(max(_6850, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6860 = _6849.z;
                            if (_6851 >= _6860)
                            {
                                bool _6883 = _6581.y >= 0.0;
                                if (_6883)
                                {
                                    _6844 = 2;
                                }
                                else
                                {
                                    _6844 = 3;
                                }
                                if (_6883)
                                {
                                    _6845 = _6581.z;
                                }
                                else
                                {
                                    _6845 = -_6581.z;
                                }
                                _6846 = vec2(_6581.x, _6845) / vec2(max(_6851, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6864 = _6581.z >= 0.0;
                                if (_6864)
                                {
                                    _6844 = 4;
                                }
                                else
                                {
                                    _6844 = 5;
                                }
                                if (_6864)
                                {
                                    _6845 = _6581.x;
                                }
                                else
                                {
                                    _6845 = -_6581.x;
                                }
                                _6846 = vec2(_6845, -_6581.y) / vec2(max(_6860, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6922 = vec2(0.5) / max(_6537 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6938 = (clamp((_6846 * 0.5) + vec2(0.5), _6922, vec2(1.0) - _6922) + vec2(float(_6844 - 3 * (_6844 / 3)), float(_6844 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6940 = _6938.y;
                        _6815 = vec2(_6938.x, mix(_6940, 1.0 - _6940, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6839 = acos(clamp(_6581.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6815 = vec2(fract(atan(_6581.z, _6581.x) * 0.15915493667125701904296875), mix(_6839, 1.0 - _6839, draw.clusterDepthParams.w));
                    }
                    vec3 _6585 = normalize(_6539 - _6578);
                    vec2 _6944;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6978 = abs(_6585);
                        float _6979 = _6978.x;
                        float _6980 = _6978.y;
                        bool _6972;
                        if (_6979 >= _6980)
                        {
                            _6972 = _6979 >= _6978.z;
                        }
                        else
                        {
                            _6972 = false;
                        }
                        int _6973;
                        float _6974;
                        vec2 _6975;
                        if (_6972)
                        {
                            bool _7031 = _6585.x >= 0.0;
                            if (_7031)
                            {
                                _6973 = 0;
                            }
                            else
                            {
                                _6973 = 1;
                            }
                            if (_7031)
                            {
                                _6974 = -_6585.z;
                            }
                            else
                            {
                                _6974 = _6585.z;
                            }
                            _6975 = vec2(_6974, -_6585.y) / vec2(max(_6979, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6989 = _6978.z;
                            if (_6980 >= _6989)
                            {
                                bool _7012 = _6585.y >= 0.0;
                                if (_7012)
                                {
                                    _6973 = 2;
                                }
                                else
                                {
                                    _6973 = 3;
                                }
                                if (_7012)
                                {
                                    _6974 = _6585.z;
                                }
                                else
                                {
                                    _6974 = -_6585.z;
                                }
                                _6975 = vec2(_6585.x, _6974) / vec2(max(_6980, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6993 = _6585.z >= 0.0;
                                if (_6993)
                                {
                                    _6973 = 4;
                                }
                                else
                                {
                                    _6973 = 5;
                                }
                                if (_6993)
                                {
                                    _6974 = _6585.x;
                                }
                                else
                                {
                                    _6974 = -_6585.x;
                                }
                                _6975 = vec2(_6974, -_6585.y) / vec2(max(_6989, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7051 = vec2(0.5) / max(_6537 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7067 = (clamp((_6975 * 0.5) + vec2(0.5), _7051, vec2(1.0) - _7051) + vec2(float(_6973 - 3 * (_6973 / 3)), float(_6973 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7069 = _7067.y;
                        _6944 = vec2(_7067.x, mix(_7069, 1.0 - _7069, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6968 = acos(clamp(_6585.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6944 = vec2(fract(atan(_6585.z, _6585.x) * 0.15915493667125701904296875), mix(_6968, 1.0 - _6968, draw.clusterDepthParams.w));
                    }
                    vec3 _6588 = cross(_6539, _6572) * _6575;
                    vec3 _6591 = normalize(_6539 + _6588);
                    vec2 _7073;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7107 = abs(_6591);
                        float _7108 = _7107.x;
                        float _7109 = _7107.y;
                        bool _7101;
                        if (_7108 >= _7109)
                        {
                            _7101 = _7108 >= _7107.z;
                        }
                        else
                        {
                            _7101 = false;
                        }
                        int _7102;
                        float _7103;
                        vec2 _7104;
                        if (_7101)
                        {
                            bool _7160 = _6591.x >= 0.0;
                            if (_7160)
                            {
                                _7102 = 0;
                            }
                            else
                            {
                                _7102 = 1;
                            }
                            if (_7160)
                            {
                                _7103 = -_6591.z;
                            }
                            else
                            {
                                _7103 = _6591.z;
                            }
                            _7104 = vec2(_7103, -_6591.y) / vec2(max(_7108, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7118 = _7107.z;
                            if (_7109 >= _7118)
                            {
                                bool _7141 = _6591.y >= 0.0;
                                if (_7141)
                                {
                                    _7102 = 2;
                                }
                                else
                                {
                                    _7102 = 3;
                                }
                                if (_7141)
                                {
                                    _7103 = _6591.z;
                                }
                                else
                                {
                                    _7103 = -_6591.z;
                                }
                                _7104 = vec2(_6591.x, _7103) / vec2(max(_7109, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7122 = _6591.z >= 0.0;
                                if (_7122)
                                {
                                    _7102 = 4;
                                }
                                else
                                {
                                    _7102 = 5;
                                }
                                if (_7122)
                                {
                                    _7103 = _6591.x;
                                }
                                else
                                {
                                    _7103 = -_6591.x;
                                }
                                _7104 = vec2(_7103, -_6591.y) / vec2(max(_7118, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7180 = vec2(0.5) / max(_6537 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7196 = (clamp((_7104 * 0.5) + vec2(0.5), _7180, vec2(1.0) - _7180) + vec2(float(_7102 - 3 * (_7102 / 3)), float(_7102 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7198 = _7196.y;
                        _7073 = vec2(_7196.x, mix(_7198, 1.0 - _7198, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7097 = acos(clamp(_6591.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7073 = vec2(fract(atan(_6591.z, _6591.x) * 0.15915493667125701904296875), mix(_7097, 1.0 - _7097, draw.clusterDepthParams.w));
                    }
                    vec3 _6596 = normalize(_6539 - _6588);
                    vec2 _7202;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7236 = abs(_6596);
                        float _7237 = _7236.x;
                        float _7238 = _7236.y;
                        bool _7230;
                        if (_7237 >= _7238)
                        {
                            _7230 = _7237 >= _7236.z;
                        }
                        else
                        {
                            _7230 = false;
                        }
                        int _7231;
                        float _7232;
                        vec2 _7233;
                        if (_7230)
                        {
                            bool _7289 = _6596.x >= 0.0;
                            if (_7289)
                            {
                                _7231 = 0;
                            }
                            else
                            {
                                _7231 = 1;
                            }
                            if (_7289)
                            {
                                _7232 = -_6596.z;
                            }
                            else
                            {
                                _7232 = _6596.z;
                            }
                            _7233 = vec2(_7232, -_6596.y) / vec2(max(_7237, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7247 = _7236.z;
                            if (_7238 >= _7247)
                            {
                                bool _7270 = _6596.y >= 0.0;
                                if (_7270)
                                {
                                    _7231 = 2;
                                }
                                else
                                {
                                    _7231 = 3;
                                }
                                if (_7270)
                                {
                                    _7232 = _6596.z;
                                }
                                else
                                {
                                    _7232 = -_6596.z;
                                }
                                _7233 = vec2(_6596.x, _7232) / vec2(max(_7238, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7251 = _6596.z >= 0.0;
                                if (_7251)
                                {
                                    _7231 = 4;
                                }
                                else
                                {
                                    _7231 = 5;
                                }
                                if (_7251)
                                {
                                    _7232 = _6596.x;
                                }
                                else
                                {
                                    _7232 = -_6596.x;
                                }
                                _7233 = vec2(_7232, -_6596.y) / vec2(max(_7247, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7309 = vec2(0.5) / max(_6537 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7325 = (clamp((_7233 * 0.5) + vec2(0.5), _7309, vec2(1.0) - _7309) + vec2(float(_7231 - 3 * (_7231 / 3)), float(_7231 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7327 = _7325.y;
                        _7202 = vec2(_7325.x, mix(_7327, 1.0 - _7327, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7226 = acos(clamp(_6596.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7202 = vec2(fract(atan(_6596.z, _6596.x) * 0.15915493667125701904296875), mix(_7226, 1.0 - _7226, draw.clusterDepthParams.w));
                    }
                    vec3 _6600 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected += (((mix(textureLod(garnet_sampler14, _6686, 0.0).xyz, (((textureLod(garnet_sampler14, _6815, 0.0).xyz + textureLod(garnet_sampler14, _6944, 0.0).xyz) + textureLod(garnet_sampler14, _7073, 0.0).xyz) + textureLod(garnet_sampler14, _7202, 0.0).xyz) * 0.25, vec3(_6575 * 0.800000011920928955078125)) * (_6600 + ((max(vec3(1.0 - roughness), _6600) - _6600) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _6502));
                }
                if (_6502 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    vec3 _7331;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7331 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7331 = normal;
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
                    vec3 _7353 = normalize(cross(_7332, _7331));
                    float _7356 = roughness * roughness;
                    float _7428 = acos(clamp(_7331.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7363 = _7353 * _7356;
                    vec3 _7366 = normalize(_7331 + _7363);
                    float _7442 = acos(clamp(_7366.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7374 = normalize(_7331 - _7363);
                    float _7456 = acos(clamp(_7374.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7381 = cross(_7331, _7353) * _7356;
                    vec3 _7384 = normalize(_7331 + _7381);
                    float _7470 = acos(clamp(_7384.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7393 = normalize(_7331 - _7381);
                    float _7484 = acos(clamp(_7393.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7401 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _7416 = mix(texture(garnet_sampler7, vec2(fract(atan(_7331.z, _7331.x) * 0.15915493667125701904296875), mix(_7428, 1.0 - _7428, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_7366.z, _7366.x) * 0.15915493667125701904296875), mix(_7442, 1.0 - _7442, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_7374.z, _7374.x) * 0.15915493667125701904296875), mix(_7456, 1.0 - _7456, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7384.z, _7384.x) * 0.15915493667125701904296875), mix(_7470, 1.0 - _7470, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7393.z, _7393.x) * 0.15915493667125701904296875), mix(_7484, 1.0 - _7484, draw.environment.data[21].w))).xyz) * 0.25, vec3(_7356 * 0.800000011920928955078125)) * (_7401 + ((max(vec3(1.0 - roughness), _7401) - _7401) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_7416 * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _6502)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    vec3 _6344;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6344 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6344 = normal;
                    }
                    vec3 _6345;
                    if (abs(_6344.y) < 0.89999997615814208984375)
                    {
                        _6345 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6345 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6366 = normalize(cross(_6345, _6344));
                    float _6369 = roughness * roughness;
                    float _6441 = acos(clamp(_6344.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6376 = _6366 * _6369;
                    vec3 _6379 = normalize(_6344 + _6376);
                    float _6455 = acos(clamp(_6379.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6387 = normalize(_6344 - _6376);
                    float _6469 = acos(clamp(_6387.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6394 = cross(_6344, _6366) * _6369;
                    vec3 _6397 = normalize(_6344 + _6394);
                    float _6483 = acos(clamp(_6397.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6406 = normalize(_6344 - _6394);
                    float _6497 = acos(clamp(_6406.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6414 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _6429 = mix(texture(garnet_sampler7, vec2(fract(atan(_6344.z, _6344.x) * 0.15915493667125701904296875), mix(_6441, 1.0 - _6441, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_6379.z, _6379.x) * 0.15915493667125701904296875), mix(_6455, 1.0 - _6455, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_6387.z, _6387.x) * 0.15915493667125701904296875), mix(_6469, 1.0 - _6469, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6397.z, _6397.x) * 0.15915493667125701904296875), mix(_6483, 1.0 - _6483, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6406.z, _6406.x) * 0.15915493667125701904296875), mix(_6497, 1.0 - _6497, draw.environment.data[21].w))).xyz) * 0.25, vec3(_6369 * 0.800000011920928955078125)) * (_6414 + ((max(vec3(1.0 - roughness), _6414) - _6414) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_6429 * draw.environment.data[21].z) * ambientOcclusion);
                }
            }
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
            vec3 _2622 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9675).xyz;
            uvec2 _8064 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _8073;
            do
            {
                vec3 _8081 = abs(_2622);
                float _8082 = _8081.x;
                float _8083 = _8081.y;
                bool _8074;
                if (_8082 >= _8083)
                {
                    _8074 = _8082 >= _8081.z;
                }
                else
                {
                    _8074 = false;
                }
                int _8075;
                float _8076;
                vec3 _8077;
                if (_8074)
                {
                    bool _8128 = _2622.x >= 0.0;
                    if (_8128)
                    {
                        _8075 = 0;
                    }
                    else
                    {
                        _8075 = 1;
                    }
                    if (_8128)
                    {
                        _8076 = _2622.z;
                    }
                    else
                    {
                        _8076 = -_2622.z;
                    }
                    _8077 = vec3(_8076, _2622.y, _8082);
                }
                else
                {
                    float _8092 = _8081.z;
                    if (_8083 >= _8092)
                    {
                        bool _8111 = _2622.y >= 0.0;
                        if (_8111)
                        {
                            _8075 = 2;
                        }
                        else
                        {
                            _8075 = 3;
                        }
                        if (_8111)
                        {
                            _8076 = -_2622.z;
                        }
                        else
                        {
                            _8076 = _2622.z;
                        }
                        _8077 = vec3(-_2622.x, _8076, _8083);
                    }
                    else
                    {
                        bool _8096 = _2622.z >= 0.0;
                        if (_8096)
                        {
                            _8075 = 4;
                        }
                        else
                        {
                            _8075 = 5;
                        }
                        if (_8096)
                        {
                            _8076 = -_2622.x;
                        }
                        else
                        {
                            _8076 = _2622.x;
                        }
                        _8077 = vec3(_8076, _2622.y, _8092);
                    }
                }
                vec4 _8202 = vec4(_9675, _9675, _9675, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _8143 = _8202.w;
                vec4 _8221 = vec4(_9675, _9675, _9675, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _8145 = _8221.w;
                if (_8077.z < _8143)
                {
                    _8074 = true;
                }
                else
                {
                    _8074 = _8077.z > _8145;
                }
                if (_8074)
                {
                    _8073 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _8156 = vec2(1.5, 1.0) / vec2(float(_8064.x), float(_8064.y));
                _8073 = vec3((clamp(((_8077.xy * vec2(0.5, -0.5)) / vec2(_8077.z)) + vec2(0.5), _8156, vec2(1.0) - _8156) + vec2(float(_8075 - 3 * (_8075 / 3)), float(_8075 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_8145 / (_8145 - _8143)) * (1.0 - (_8143 / _8077.z)));
                break;
            } while(false);
            vec2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = vec2(_8073.x, 1.0 - _8073.y);
            }
            else
            {
                _43 = _8073.xy;
            }
            if ((_8073.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _43, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _7568 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _7572 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _7576 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _7583 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _7590 = vec2(float(_7583.x), float(_7583.y));
                float _7592;
                do
                {
                    int _7606 = int(draw.cascadeShadow.data[13].x);
                    if (_7606 < 2)
                    {
                        _7592 = 1.0;
                        break;
                    }
                    int _7593 = 0;
                    int _7594;
                    mat4 _7595;
                    bool _7596;
                    float _7597;
                    bool _7598;
                    bool _7599;
                    bool _7600;
                    for (;;)
                    {
                        if (!(_7593 < 3))
                        {
                            _7594 = -1;
                            _7597 = 0.0;
                            break;
                        }
                        if (_7593 >= _7606)
                        {
                            _7594 = -1;
                            _7597 = 0.0;
                            break;
                        }
                        if (_7593 == 0)
                        {
                            _7595 = _7568;
                        }
                        else
                        {
                            if (_7593 == 1)
                            {
                                _7595 = _7572;
                            }
                            else
                            {
                                _7595 = _7576;
                            }
                        }
                        vec4 _7634 = vec4(garnet_varying0, 1.0) * _7595;
                        float _7636 = _7634.w;
                        vec3 _7638 = _7634.xyz / vec3(_7636);
                        if (_7636 > 0.0)
                        {
                            _7596 = abs(_7638.x) <= 1.0;
                        }
                        else
                        {
                            _7596 = false;
                        }
                        if (_7596)
                        {
                            _7598 = abs(_7638.y) <= 1.0;
                        }
                        else
                        {
                            _7598 = false;
                        }
                        if (_7598)
                        {
                            _7599 = _7638.z >= 0.0;
                        }
                        else
                        {
                            _7599 = false;
                        }
                        if (_7599)
                        {
                            _7600 = _7638.z <= 1.0;
                        }
                        else
                        {
                            _7600 = false;
                        }
                        if (_7600)
                        {
                            _7594 = _7593;
                            _7597 = max(abs(_7638.x), abs(_7638.y));
                            break;
                        }
                        _7593++;
                        continue;
                    }
                    if (_7594 < 0)
                    {
                        _7592 = 1.0;
                        break;
                    }
                    float _7686 = draw.cascadeShadow.data[14].z / float(_7606);
                    bool _7688 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_7594 == 0)
                    {
                        _7595 = _7568;
                    }
                    else
                    {
                        if (_7594 == 1)
                        {
                            _7595 = _7572;
                        }
                        else
                        {
                            _7595 = _7576;
                        }
                    }
                    vec4 _7706 = vec4(draw.cascadeShadow.data[14].x + (float(_7594) * _7686), draw.cascadeShadow.data[14].y, _7686, draw.cascadeShadow.data[14].w);
                    float _7744;
                    do
                    {
                        vec4 _7757 = vec4(garnet_varying0, 1.0) * _7595;
                        float _7759 = _7757.w;
                        vec3 _7745 = _7757.xyz / vec3(_7759);
                        bool _7746;
                        if (_7759 <= 0.0)
                        {
                            _7746 = true;
                        }
                        else
                        {
                            _7746 = abs(_7745.x) > 1.0;
                        }
                        if (_7746)
                        {
                            _7746 = true;
                        }
                        else
                        {
                            _7746 = abs(_7745.y) > 1.0;
                        }
                        if (_7746)
                        {
                            _7746 = true;
                        }
                        else
                        {
                            _7746 = _7745.z < 0.0;
                        }
                        if (_7746)
                        {
                            _7746 = true;
                        }
                        else
                        {
                            _7746 = _7745.z > 1.0;
                        }
                        if (_7746)
                        {
                            _7744 = 1.0;
                            break;
                        }
                        vec3 _7795 = _7745;
                        vec2 _7799 = (_7795.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9618 = _7795;
                        _9618.x = _7799.x;
                        _9618.y = _7799.y;
                        _7745 = _9618;
                        vec2 _7805 = _7706.zw * _7590;
                        int _7747;
                        if (_7688)
                        {
                            _7747 = 1;
                        }
                        else
                        {
                            _7747 = 0;
                        }
                        int _7810 = -_7747;
                        int _7748 = _7810;
                        float _7749 = 0.0;
                        float _7752;
                        for (;;)
                        {
                            if (!(_7748 <= _7747))
                            {
                                break;
                            }
                            int _7750 = _7810;
                            for (;;)
                            {
                                if (!(_7750 <= _7747))
                                {
                                    break;
                                }
                                vec2 _7843 = _7706.xy + (clamp((_7745.xy * _7805) + vec2(float(_7750), float(_7748)), vec2(0.5), _7805 - vec2(0.5)) / _7590);
                                float _7845 = _7843.y;
                                _7843.y = mix(_7845, 1.0 - _7845, draw.options.z);
                                if ((_7745.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7843, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7752 = 1.0;
                                }
                                else
                                {
                                    _7752 = 0.0;
                                }
                                _7750++;
                                _7749 += _7752;
                                continue;
                            }
                            _7748++;
                            continue;
                        }
                        float _7876 = _7749;
                        if (_7747 == 1)
                        {
                            _7749 = 9.0;
                        }
                        else
                        {
                            _7749 = 1.0;
                        }
                        _7744 = 1.0 - ((draw.cascadeShadow.data[13].z * _7876) / _7749);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _7596 = (_7594 + 1) < _7606;
                    }
                    else
                    {
                        _7596 = false;
                    }
                    if (_7596)
                    {
                        float _7723 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7597);
                        if (_7723 > 0.0)
                        {
                            int _7727 = _7594 + 1;
                            mat4 _7601;
                            if (_7727 == 1)
                            {
                                _7601 = _7572;
                            }
                            else
                            {
                                _7601 = _7576;
                            }
                            vec4 _7735 = vec4(draw.cascadeShadow.data[14].x + (float(_7727) * _7686), draw.cascadeShadow.data[14].y, _7686, draw.cascadeShadow.data[14].w);
                            float _7892;
                            do
                            {
                                vec4 _7905 = vec4(garnet_varying0, 1.0) * _7601;
                                float _7907 = _7905.w;
                                vec3 _7893 = _7905.xyz / vec3(_7907);
                                bool _7894;
                                if (_7907 <= 0.0)
                                {
                                    _7894 = true;
                                }
                                else
                                {
                                    _7894 = abs(_7893.x) > 1.0;
                                }
                                if (_7894)
                                {
                                    _7894 = true;
                                }
                                else
                                {
                                    _7894 = abs(_7893.y) > 1.0;
                                }
                                if (_7894)
                                {
                                    _7894 = true;
                                }
                                else
                                {
                                    _7894 = _7893.z < 0.0;
                                }
                                if (_7894)
                                {
                                    _7894 = true;
                                }
                                else
                                {
                                    _7894 = _7893.z > 1.0;
                                }
                                if (_7894)
                                {
                                    _7892 = 1.0;
                                    break;
                                }
                                vec3 _7943 = _7893;
                                vec2 _7947 = (_7943.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9624 = _7943;
                                _9624.x = _7947.x;
                                _9624.y = _7947.y;
                                _7893 = _9624;
                                vec2 _7953 = _7735.zw * _7590;
                                int _7895;
                                if (_7688)
                                {
                                    _7895 = 1;
                                }
                                else
                                {
                                    _7895 = 0;
                                }
                                int _7958 = -_7895;
                                int _7896 = _7958;
                                float _7897 = 0.0;
                                float _7900;
                                for (;;)
                                {
                                    if (!(_7896 <= _7895))
                                    {
                                        break;
                                    }
                                    int _7898 = _7958;
                                    for (;;)
                                    {
                                        if (!(_7898 <= _7895))
                                        {
                                            break;
                                        }
                                        vec2 _7991 = _7735.xy + (clamp((_7893.xy * _7953) + vec2(float(_7898), float(_7896)), vec2(0.5), _7953 - vec2(0.5)) / _7590);
                                        float _7993 = _7991.y;
                                        _7991.y = mix(_7993, 1.0 - _7993, draw.options.z);
                                        if ((_7893.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7991, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7900 = 1.0;
                                        }
                                        else
                                        {
                                            _7900 = 0.0;
                                        }
                                        _7898++;
                                        _7897 += _7900;
                                        continue;
                                    }
                                    _7896++;
                                    continue;
                                }
                                float _8024 = _7897;
                                if (_7895 == 1)
                                {
                                    _7897 = 9.0;
                                }
                                else
                                {
                                    _7897 = 1.0;
                                }
                                _7892 = 1.0 - ((draw.cascadeShadow.data[13].z * _8024) / _7897);
                                break;
                            } while(false);
                            _7592 = mix(_7744, _7892, _7723);
                            break;
                        }
                    }
                    _7592 = _7744;
                    break;
                } while(false);
                blocked = _7592;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _3361 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _3363 = _3361.w;
                    vec3 q = _3361.xyz / vec3(_3363);
                    if (_3363 > 0.0)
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
                        vec2 _7493 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _7488;
                        if (draw.options.z > 0.0)
                        {
                            _7488 = vec2(_7493.x, 1.0 - _7493.y);
                        }
                        else
                        {
                            _7488 = _7493;
                        }
                        uvec2 _7512 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3426 = vec2(1.0) / vec2(float(_7512.x), float(_7512.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3436 = -radius;
                        y = _3436;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3436;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7488 + (vec2(float(x), float(y)) * _3426), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float rawIdx;
        vec3 rgb;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _8225;
        float _8275;
        vec3 _8276;
        bool _8277;
        int _8278;
        float _8283;
        vec3 _8455;
        bool _8456;
        int _8457;
        float _8458;
        vec3 _8459;
        float _8676;
        int _8678;
        mat4 _8679;
        bool _8680;
        float _8681;
        bool _8682;
        bool _8683;
        bool _8684;
        mat4 _8685;
        float _8828;
        bool _8830;
        int _8831;
        float _8836;
        float _8976;
        bool _8978;
        int _8979;
        float _8984;
        vec3 _9124;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _3519 = 2 * radius;
            int _3520 = 4 + _3519;
            bool _3524 = draw.environment.data[_3520].w > 0.0;
            if (_3524)
            {
                rgb = draw.environment.data[_3520].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_3520].xyz;
            }
            float _3535 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_3524)
            {
                rawIdx = max(1.0 - (_3535 / draw.environment.data[_3520].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _3553 = 5 + _3519;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _8225 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3553].w, dot(-(rgb / vec3(_3535)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _8225 = 1.0;
            }
            float gain = rawIdx * _8225;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_3520].w == 0.0;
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
                    caster = _3524;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_3520].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9675).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _3640 = slot + 5;
            if (draw.boundShadow.data[_3640].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3640].z == 5.0;
            }
            if (_47)
            {
                mat4 _8652 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _8656 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _8660 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _8667 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _8674 = vec2(float(_8667.x), float(_8667.y));
                do
                {
                    int _8690 = int(draw.cascadeShadow.data[13].x);
                    if (_8690 < 2)
                    {
                        _8676 = 1.0;
                        break;
                    }
                    int _8677 = 0;
                    for (;;)
                    {
                        if (!(_8677 < 3))
                        {
                            _8678 = -1;
                            _8681 = 0.0;
                            break;
                        }
                        if (_8677 >= _8690)
                        {
                            _8678 = -1;
                            _8681 = 0.0;
                            break;
                        }
                        if (_8677 == 0)
                        {
                            _8679 = _8652;
                        }
                        else
                        {
                            if (_8677 == 1)
                            {
                                _8679 = _8656;
                            }
                            else
                            {
                                _8679 = _8660;
                            }
                        }
                        vec4 _8718 = vec4(garnet_varying0, 1.0) * _8679;
                        float _8720 = _8718.w;
                        vec3 _8722 = _8718.xyz / vec3(_8720);
                        if (_8720 > 0.0)
                        {
                            _8680 = abs(_8722.x) <= 1.0;
                        }
                        else
                        {
                            _8680 = false;
                        }
                        if (_8680)
                        {
                            _8682 = abs(_8722.y) <= 1.0;
                        }
                        else
                        {
                            _8682 = false;
                        }
                        if (_8682)
                        {
                            _8683 = _8722.z >= 0.0;
                        }
                        else
                        {
                            _8683 = false;
                        }
                        if (_8683)
                        {
                            _8684 = _8722.z <= 1.0;
                        }
                        else
                        {
                            _8684 = false;
                        }
                        if (_8684)
                        {
                            _8678 = _8677;
                            _8681 = max(abs(_8722.x), abs(_8722.y));
                            break;
                        }
                        _8677++;
                        continue;
                    }
                    if (_8678 < 0)
                    {
                        _8676 = 1.0;
                        break;
                    }
                    float _8770 = draw.cascadeShadow.data[14].z / float(_8690);
                    bool _8772 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_8678 == 0)
                    {
                        _8679 = _8652;
                    }
                    else
                    {
                        if (_8678 == 1)
                        {
                            _8679 = _8656;
                        }
                        else
                        {
                            _8679 = _8660;
                        }
                    }
                    vec4 _8790 = vec4(draw.cascadeShadow.data[14].x + (float(_8678) * _8770), draw.cascadeShadow.data[14].y, _8770, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _8841 = vec4(garnet_varying0, 1.0) * _8679;
                        float _8843 = _8841.w;
                        vec3 _8829 = _8841.xyz / vec3(_8843);
                        if (_8843 <= 0.0)
                        {
                            _8830 = true;
                        }
                        else
                        {
                            _8830 = abs(_8829.x) > 1.0;
                        }
                        if (_8830)
                        {
                            _8830 = true;
                        }
                        else
                        {
                            _8830 = abs(_8829.y) > 1.0;
                        }
                        if (_8830)
                        {
                            _8830 = true;
                        }
                        else
                        {
                            _8830 = _8829.z < 0.0;
                        }
                        if (_8830)
                        {
                            _8830 = true;
                        }
                        else
                        {
                            _8830 = _8829.z > 1.0;
                        }
                        if (_8830)
                        {
                            _8828 = 1.0;
                            break;
                        }
                        vec3 _8879 = _8829;
                        vec2 _8883 = (_8879.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9664 = _8879;
                        _9664.x = _8883.x;
                        _9664.y = _8883.y;
                        _8829 = _9664;
                        vec2 _8889 = _8790.zw * _8674;
                        if (_8772)
                        {
                            _8831 = 1;
                        }
                        else
                        {
                            _8831 = 0;
                        }
                        int _8894 = -_8831;
                        int _8832 = _8894;
                        float _8833 = 0.0;
                        for (;;)
                        {
                            if (!(_8832 <= _8831))
                            {
                                break;
                            }
                            int _8834 = _8894;
                            for (;;)
                            {
                                if (!(_8834 <= _8831))
                                {
                                    break;
                                }
                                vec2 _8927 = _8790.xy + (clamp((_8829.xy * _8889) + vec2(float(_8834), float(_8832)), vec2(0.5), _8889 - vec2(0.5)) / _8674);
                                float _8929 = _8927.y;
                                _8927.y = mix(_8929, 1.0 - _8929, draw.options.z);
                                if ((_8829.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8927, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8836 = 1.0;
                                }
                                else
                                {
                                    _8836 = 0.0;
                                }
                                _8834++;
                                _8833 += _8836;
                                continue;
                            }
                            _8832++;
                            continue;
                        }
                        float _8960 = _8833;
                        if (_8831 == 1)
                        {
                            _8833 = 9.0;
                        }
                        else
                        {
                            _8833 = 1.0;
                        }
                        _8828 = 1.0 - ((draw.cascadeShadow.data[13].z * _8960) / _8833);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _8680 = (_8678 + 1) < _8690;
                    }
                    else
                    {
                        _8680 = false;
                    }
                    if (_8680)
                    {
                        float _8807 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8681);
                        if (_8807 > 0.0)
                        {
                            int _8811 = _8678 + 1;
                            if (_8811 == 1)
                            {
                                _8685 = _8656;
                            }
                            else
                            {
                                _8685 = _8660;
                            }
                            vec4 _8819 = vec4(draw.cascadeShadow.data[14].x + (float(_8811) * _8770), draw.cascadeShadow.data[14].y, _8770, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _8989 = vec4(garnet_varying0, 1.0) * _8685;
                                float _8991 = _8989.w;
                                vec3 _8977 = _8989.xyz / vec3(_8991);
                                if (_8991 <= 0.0)
                                {
                                    _8978 = true;
                                }
                                else
                                {
                                    _8978 = abs(_8977.x) > 1.0;
                                }
                                if (_8978)
                                {
                                    _8978 = true;
                                }
                                else
                                {
                                    _8978 = abs(_8977.y) > 1.0;
                                }
                                if (_8978)
                                {
                                    _8978 = true;
                                }
                                else
                                {
                                    _8978 = _8977.z < 0.0;
                                }
                                if (_8978)
                                {
                                    _8978 = true;
                                }
                                else
                                {
                                    _8978 = _8977.z > 1.0;
                                }
                                if (_8978)
                                {
                                    _8976 = 1.0;
                                    break;
                                }
                                vec3 _9027 = _8977;
                                vec2 _9031 = (_9027.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9670 = _9027;
                                _9670.x = _9031.x;
                                _9670.y = _9031.y;
                                _8977 = _9670;
                                vec2 _9037 = _8819.zw * _8674;
                                if (_8772)
                                {
                                    _8979 = 1;
                                }
                                else
                                {
                                    _8979 = 0;
                                }
                                int _9042 = -_8979;
                                int _8980 = _9042;
                                float _8981 = 0.0;
                                for (;;)
                                {
                                    if (!(_8980 <= _8979))
                                    {
                                        break;
                                    }
                                    int _8982 = _9042;
                                    for (;;)
                                    {
                                        if (!(_8982 <= _8979))
                                        {
                                            break;
                                        }
                                        vec2 _9075 = _8819.xy + (clamp((_8977.xy * _9037) + vec2(float(_8982), float(_8980)), vec2(0.5), _9037 - vec2(0.5)) / _8674);
                                        float _9077 = _9075.y;
                                        _9075.y = mix(_9077, 1.0 - _9077, draw.options.z);
                                        if ((_8977.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _9075, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8984 = 1.0;
                                        }
                                        else
                                        {
                                            _8984 = 0.0;
                                        }
                                        _8982++;
                                        _8981 += _8984;
                                        continue;
                                    }
                                    _8980++;
                                    continue;
                                }
                                float _9108 = _8981;
                                if (_8979 == 1)
                                {
                                    _8981 = 9.0;
                                }
                                else
                                {
                                    _8981 = 1.0;
                                }
                                _8976 = 1.0 - ((draw.cascadeShadow.data[13].z * _9108) / _8981);
                                break;
                            } while(false);
                            _8676 = mix(_8828, _8976, _8807);
                            break;
                        }
                    }
                    _8676 = _8828;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8676;
            }
            else
            {
                if (draw.boundShadow.data[_3640].z > 0.0)
                {
                    mat4 _8259 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3674 = slot + 4;
                    uvec2 _8266 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8273 = vec2(float(_8266.x), float(_8266.y));
                    do
                    {
                        vec2 _8288 = draw.boundShadow.data[_3674].zw * _8273;
                        if (draw.boundShadow.data[_3640].z == 2.0)
                        {
                            vec3 _8343 = garnet_varying0 - vec4(_8259[0].w, _8259[1].w, _8259[2].w, _9675).xyz;
                            do
                            {
                                vec3 _8463 = abs(_8343);
                                float _8464 = _8463.x;
                                float _8465 = _8463.y;
                                if (_8464 >= _8465)
                                {
                                    _8456 = _8464 >= _8463.z;
                                }
                                else
                                {
                                    _8456 = false;
                                }
                                if (_8456)
                                {
                                    bool _8510 = _8343.x >= 0.0;
                                    if (_8510)
                                    {
                                        _8457 = 0;
                                    }
                                    else
                                    {
                                        _8457 = 1;
                                    }
                                    if (_8510)
                                    {
                                        _8458 = _8343.z;
                                    }
                                    else
                                    {
                                        _8458 = -_8343.z;
                                    }
                                    _8459 = vec3(_8458, _8343.y, _8464);
                                }
                                else
                                {
                                    float _8474 = _8463.z;
                                    if (_8465 >= _8474)
                                    {
                                        bool _8493 = _8343.y >= 0.0;
                                        if (_8493)
                                        {
                                            _8457 = 2;
                                        }
                                        else
                                        {
                                            _8457 = 3;
                                        }
                                        if (_8493)
                                        {
                                            _8458 = -_8343.z;
                                        }
                                        else
                                        {
                                            _8458 = _8343.z;
                                        }
                                        _8459 = vec3(-_8343.x, _8458, _8465);
                                    }
                                    else
                                    {
                                        bool _8478 = _8343.z >= 0.0;
                                        if (_8478)
                                        {
                                            _8457 = 4;
                                        }
                                        else
                                        {
                                            _8457 = 5;
                                        }
                                        if (_8478)
                                        {
                                            _8458 = -_8343.x;
                                        }
                                        else
                                        {
                                            _8458 = _8343.x;
                                        }
                                        _8459 = vec3(_8458, _8343.y, _8474);
                                    }
                                }
                                vec4 _8584 = vec4(_9675, _9675, _9675, _8259[3].x);
                                float _8525 = _8584.w;
                                vec4 _8603 = vec4(_9675, _9675, _9675, _8259[3].y);
                                float _8527 = _8603.w;
                                if (_8459.z < _8525)
                                {
                                    _8456 = true;
                                }
                                else
                                {
                                    _8456 = _8459.z > _8527;
                                }
                                if (_8456)
                                {
                                    _8455 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _8538 = vec2(1.5, 1.0) / _8288;
                                _8455 = vec3((clamp(((_8459.xy * vec2(0.5, -0.5)) / vec2(_8459.z)) + vec2(0.5), _8538, vec2(1.0) - _8538) + vec2(float(_8457 - 3 * (_8457 / 3)), float(_8457 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_8527 / (_8527 - _8525)) * (1.0 - (_8525 / _8459.z)));
                                break;
                            } while(false);
                            _8276 = _8455;
                            if (_8455.z < 0.0)
                            {
                                _8275 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _8293 = vec4(garnet_varying0, 1.0) * _8259;
                            float _8295 = _8293.w;
                            _8276 = _8293.xyz / vec3(_8295);
                            if (_8295 <= 0.0)
                            {
                                _8277 = true;
                            }
                            else
                            {
                                _8277 = abs(_8276.x) > 1.0;
                            }
                            if (_8277)
                            {
                                _8277 = true;
                            }
                            else
                            {
                                _8277 = abs(_8276.y) > 1.0;
                            }
                            if (_8277)
                            {
                                _8277 = true;
                            }
                            else
                            {
                                _8277 = _8276.z < 0.0;
                            }
                            if (_8277)
                            {
                                _8277 = true;
                            }
                            else
                            {
                                _8277 = _8276.z > 1.0;
                            }
                            if (_8277)
                            {
                                _8275 = 1.0;
                                break;
                            }
                            vec3 _8331 = _8276;
                            vec2 _8335 = (_8331.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _9646 = _8331;
                            _9646.x = _8335.x;
                            _9646.y = _8335.y;
                            _8276 = _9646;
                        }
                        if (draw.boundShadow.data[_3640].z == 3.0)
                        {
                            _8278 = 1;
                        }
                        else
                        {
                            _8278 = 0;
                        }
                        int _8355 = -_8278;
                        int _8279 = _8355;
                        float _8280 = 0.0;
                        for (;;)
                        {
                            if (!(_8279 <= _8278))
                            {
                                break;
                            }
                            int _8281 = _8355;
                            for (;;)
                            {
                                if (!(_8281 <= _8278))
                                {
                                    break;
                                }
                                vec2 _8388 = draw.boundShadow.data[_3674].xy + (clamp((_8276.xy * _8288) + vec2(float(_8281), float(_8279)), vec2(0.5), _8288 - vec2(0.5)) / _8273);
                                float _8390 = _8388.y;
                                _8388.y = mix(_8390, 1.0 - _8390, draw.options.z);
                                if ((_8276.z - draw.boundShadow.data[_3640].x) > dot(textureLod(garnet_sampler1, _8388, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8283 = 1.0;
                                }
                                else
                                {
                                    _8283 = 0.0;
                                }
                                _8281++;
                                _8280 += _8283;
                                continue;
                            }
                            _8279++;
                            continue;
                        }
                        float _8423 = _8280;
                        if (_8278 == 1)
                        {
                            _8280 = 9.0;
                        }
                        else
                        {
                            _8280 = 1.0;
                        }
                        _8275 = 1.0 - ((draw.boundShadow.data[_3640].y * _8423) / _8280);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8275;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_3553].xyz * gain) * gain) * occlusion_1;
            vec3 direction = rgb / vec3(_3535);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _9129 = max(dot(normal, direction), 0.0);
                    if (_9129 <= 0.0)
                    {
                        _9124 = vec3(0.0);
                        break;
                    }
                    float _9134 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _9135 = eye + direction;
                    vec3 _9139 = _9135 * inversesqrt(max(dot(_9135, _9135), 9.9999999747524270787835121154785e-07));
                    float _9141 = max(dot(normal, _9139), 0.0);
                    float _9144 = max(roughness, 0.0900000035762786865234375);
                    float _9147 = ((_9144 * _9144) * _9144) * _9144;
                    float _9151 = ((_9141 * _9141) * (_9147 - 1.0)) + 1.0;
                    float _9156 = 1.0 - _9147;
                    vec3 _9170 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _9175 = _9170 + ((vec3(1.0) - _9170) * pow(1.0 - clamp(dot(eye, _9139), 0.0, 1.0), 5.0));
                    _9124 = (((((vec3(1.0) - _9175) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9175 * (_9147 / ((3.1415927410125732421875 * _9151) * _9151))) * (0.5 / max((_9129 * sqrt(((_9134 * _9134) * _9156) + _9147)) + (_9134 * sqrt(((_9129 * _9129) * _9156) + _9147)), 9.9999997473787516355514526367188e-06)))) * _9129;
                    break;
                } while(false);
                reflected += (radiance * _9124);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4035 = min(int(draw.clusterParams.x + 0.5), 248);
        if (_4035 > 0)
        {
            int _4060 = max(int(vec2(_9675, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            if (draw.clusterGridParams.w > 0.5)
            {
                int _4071 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _4076 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _4081 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_4081))), 0, _4081 - 1) * (_4071 * _4076)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_4076))), 0, _4076 - 1) * _4071)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_4071))), 0, _4071 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_9675, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _4178 = min(int(texelFetch(garnet_sampler15, ivec2(0, y), 0).x + 0.5), 64);
                x = 0;
                int _9381;
                vec3 _9382;
                bool _9383;
                float _9384;
                float _9467;
                vec3 _9480;
                for (;;)
                {
                    if (!(x < 64))
                    {
                        break;
                    }
                    if (x >= _4178)
                    {
                        break;
                    }
                    vec4 _sampled_4 = texelFetch(garnet_sampler15, ivec2(1 + (x >> 2), y), 0);
                    int lane = x & 3;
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
                    int e = int(rawIdx + 0.5);
                    if (e >= 0)
                    {
                        directionalShadow = e < _4035;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        do
                        {
                            if (draw.clusterParams.y > 0.5)
                            {
                                _9381 = (_4060 - 1) - e;
                            }
                            else
                            {
                                _9381 = e;
                            }
                            vec4 _9400 = texelFetch(garnet_sampler12, ivec2(0, _9381), 0);
                            vec4 _9406 = texelFetch(garnet_sampler12, ivec2(1, _9381), 0);
                            vec4 _9412 = texelFetch(garnet_sampler12, ivec2(2, _9381), 0);
                            float _9414 = _9400.w;
                            bool _9415 = _9414 > 0.0;
                            if (_9415)
                            {
                                _9382 = _9400.xyz - garnet_varying0;
                            }
                            else
                            {
                                _9382 = _9400.xyz;
                            }
                            float _9424 = max(length(_9382), 9.9999999747524270787835121154785e-07);
                            if (_9415)
                            {
                                _9383 = _9424 >= _9414;
                            }
                            else
                            {
                                _9383 = false;
                            }
                            if (_9383)
                            {
                                break;
                            }
                            if (_9415)
                            {
                                _9384 = max(1.0 - (_9424 / _9414), 0.0);
                            }
                            else
                            {
                                _9384 = 1.0;
                            }
                            vec3 _9440 = _9382 / vec3(_9424);
                            vec3 _9441 = _9412.xyz;
                            if (dot(_9441, _9441) > 0.0)
                            {
                                _9467 = smoothstep(_9412.w, _9406.w, dot(-_9440, _9441));
                            }
                            else
                            {
                                _9467 = 1.0;
                            }
                            float _9446 = _9384 * _9467;
                            vec3 _9449 = (_9406.xyz * _9446) * _9446;
                            if (draw.physical.x > 0.0)
                            {
                                do
                                {
                                    float _9485 = max(dot(normal, _9440), 0.0);
                                    if (_9485 <= 0.0)
                                    {
                                        _9480 = vec3(0.0);
                                        break;
                                    }
                                    float _9490 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                                    vec3 _9491 = eye + _9440;
                                    vec3 _9495 = _9491 * inversesqrt(max(dot(_9491, _9491), 9.9999999747524270787835121154785e-07));
                                    float _9497 = max(dot(normal, _9495), 0.0);
                                    float _9500 = max(roughness, 0.0900000035762786865234375);
                                    float _9503 = ((_9500 * _9500) * _9500) * _9500;
                                    float _9507 = ((_9497 * _9497) * (_9503 - 1.0)) + 1.0;
                                    float _9512 = 1.0 - _9503;
                                    vec3 _9526 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                                    vec3 _9531 = _9526 + ((vec3(1.0) - _9526) * pow(1.0 - clamp(dot(eye, _9495), 0.0, 1.0), 5.0));
                                    _9480 = (((((vec3(1.0) - _9531) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9531 * (_9503 / ((3.1415927410125732421875 * _9507) * _9507))) * (0.5 / max((_9485 * sqrt(((_9490 * _9490) * _9512) + _9503)) + (_9490 * sqrt(((_9485 * _9485) * _9512) + _9503)), 9.9999997473787516355514526367188e-06)))) * _9485;
                                    break;
                                } while(false);
                                reflected += (_9449 * _9480);
                            }
                            else
                            {
                                light += (_9449 * max(dot(normal, _9440), 0.0));
                            }
                            break;
                        } while(false);
                    }
                    x++;
                    continue;
                }
            }
            else
            {
                y = 0;
                int _9203;
                vec3 _9204;
                bool _9205;
                float _9206;
                float _9289;
                vec3 _9302;
                for (;;)
                {
                    if (!(y < 248))
                    {
                        break;
                    }
                    if (y >= _4035)
                    {
                        break;
                    }
                    do
                    {
                        if (draw.clusterParams.y > 0.5)
                        {
                            _9203 = (_4060 - 1) - y;
                        }
                        else
                        {
                            _9203 = y;
                        }
                        vec4 _9222 = texelFetch(garnet_sampler12, ivec2(0, _9203), 0);
                        vec4 _9228 = texelFetch(garnet_sampler12, ivec2(1, _9203), 0);
                        vec4 _9234 = texelFetch(garnet_sampler12, ivec2(2, _9203), 0);
                        float _9236 = _9222.w;
                        bool _9237 = _9236 > 0.0;
                        if (_9237)
                        {
                            _9204 = _9222.xyz - garnet_varying0;
                        }
                        else
                        {
                            _9204 = _9222.xyz;
                        }
                        float _9246 = max(length(_9204), 9.9999999747524270787835121154785e-07);
                        if (_9237)
                        {
                            _9205 = _9246 >= _9236;
                        }
                        else
                        {
                            _9205 = false;
                        }
                        if (_9205)
                        {
                            break;
                        }
                        if (_9237)
                        {
                            _9206 = max(1.0 - (_9246 / _9236), 0.0);
                        }
                        else
                        {
                            _9206 = 1.0;
                        }
                        vec3 _9262 = _9204 / vec3(_9246);
                        vec3 _9263 = _9234.xyz;
                        if (dot(_9263, _9263) > 0.0)
                        {
                            _9289 = smoothstep(_9234.w, _9228.w, dot(-_9262, _9263));
                        }
                        else
                        {
                            _9289 = 1.0;
                        }
                        float _9268 = _9206 * _9289;
                        vec3 _9271 = (_9228.xyz * _9268) * _9268;
                        if (draw.physical.x > 0.0)
                        {
                            do
                            {
                                float _9307 = max(dot(normal, _9262), 0.0);
                                if (_9307 <= 0.0)
                                {
                                    _9302 = vec3(0.0);
                                    break;
                                }
                                float _9312 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                                vec3 _9313 = eye + _9262;
                                vec3 _9317 = _9313 * inversesqrt(max(dot(_9313, _9313), 9.9999999747524270787835121154785e-07));
                                float _9319 = max(dot(normal, _9317), 0.0);
                                float _9322 = max(roughness, 0.0900000035762786865234375);
                                float _9325 = ((_9322 * _9322) * _9322) * _9322;
                                float _9329 = ((_9319 * _9319) * (_9325 - 1.0)) + 1.0;
                                float _9334 = 1.0 - _9325;
                                vec3 _9348 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                                vec3 _9353 = _9348 + ((vec3(1.0) - _9348) * pow(1.0 - clamp(dot(eye, _9317), 0.0, 1.0), 5.0));
                                _9302 = (((((vec3(1.0) - _9353) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9353 * (_9325 / ((3.1415927410125732421875 * _9329) * _9329))) * (0.5 / max((_9307 * sqrt(((_9312 * _9312) * _9334) + _9325)) + (_9312 * sqrt(((_9307 * _9307) * _9334) + _9325)), 9.9999997473787516355514526367188e-06)))) * _9307;
                                break;
                            } while(false);
                            reflected += (_9271 * _9302);
                        }
                        else
                        {
                            light += (_9271 * max(dot(normal, _9262), 0.0));
                        }
                        break;
                    } while(false);
                    y++;
                    continue;
                }
            }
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
        vec3 _4442 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        vec3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _297_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _297_ladder_break = true;
                        break;
                    }
                    int _4457 = 2 * radius;
                    int _4458 = 4 + _4457;
                    if (draw.environment.data[_4458].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_4458].xyz;
                    }
                    float _4496 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _4457].xyz * draw.environment.data[3].y) * (1.0 - _4496)) / vec3(pow(max((1.0 + _4496) - ((2.0 * draw.environment.data[3].z) * dot(_4442, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _297_ladder_break = true;
                    break;
                } while(false);
                if (_297_ladder_break)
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
        vec3 _4549 = mix(mix(rgb, sun, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _4549, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_4549 * alpha, alpha);
        break;
    } while(false);
}

