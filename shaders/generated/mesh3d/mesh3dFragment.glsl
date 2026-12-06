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

float _9404;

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
    bool _5098 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _9275 = garnet_varying2;
        vec2 _9276 = garnet_varying5;
        vec2 _9277 = garnet_varying6;
        vec2 _9278 = garnet_varying7;
        vec2 _4618;
        do
        {
            if (draw.material.w > 2.5)
            {
                _4618 = _9278;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _4618 = _9277;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _4618 = _9276;
                break;
            }
            _4618 = _9275;
            break;
        } while(false);
        vec3 _4644 = vec3(_4618, 1.0);
        float _4648 = dot(draw.uvU.xyz, _4644);
        float _4652 = dot(draw.uvV.xyz, _4644);
        vec2 _4641;
        if (draw.options.y > 0.0)
        {
            _4641 = vec2(_4648, 1.0 - _4652);
        }
        else
        {
            _4641 = vec2(_4648, _4652);
        }
        vec4 _sampled = texture(garnet_sampler0, _4641);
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
            vec3 _531 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _537 = _531.xy - (_531.yz * vec2(0.0039215688593685626983642578125));
            vec3 _9334 = _531;
            _9334.x = _537.x;
            _9334.y = _537.y;
            entryPointParam_mesh3dFragment = vec4(_9334, 1.0);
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
            uvec2 _4670 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_4670.x), float(_4670.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _681 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _681.y = _681.y * draw.sceneDepthParams.w;
                vec4 _695 = vec4(_681, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_695.xyz / vec3(_695.w)) - garnet_varying0));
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
            vec4 _9340 = texel;
            _9340.x = normal.x;
            _9340.y = normal.y;
            _9340.z = normal.z;
            texel = _9340;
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
            float _4696 = abs(draw.mapFlags.x) - 1.0;
            vec2 _9283 = garnet_varying2;
            vec2 _9284 = garnet_varying5;
            vec2 _9285 = garnet_varying6;
            vec2 _9286 = garnet_varying7;
            vec2 _4698;
            do
            {
                if (_4696 > 2.5)
                {
                    _4698 = _9286;
                    break;
                }
                if (_4696 > 1.5)
                {
                    _4698 = _9285;
                    break;
                }
                if (_4696 > 0.5)
                {
                    _4698 = _9284;
                    break;
                }
                _4698 = _9283;
                break;
            } while(false);
            vec2 _4721;
            if (draw.mapFlags.x < 0.0)
            {
                _4721 = vec2(_4698.x, 1.0 - _4698.y);
            }
            else
            {
                _4721 = _4698;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _4721);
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
            float _4736 = abs(draw.mapFlags.y) - 1.0;
            vec2 _9291 = garnet_varying2;
            vec2 _9292 = garnet_varying5;
            vec2 _9293 = garnet_varying6;
            vec2 _9294 = garnet_varying7;
            vec2 _4738;
            do
            {
                if (_4736 > 2.5)
                {
                    _4738 = _9294;
                    break;
                }
                if (_4736 > 1.5)
                {
                    _4738 = _9293;
                    break;
                }
                if (_4736 > 0.5)
                {
                    _4738 = _9292;
                    break;
                }
                _4738 = _9291;
                break;
            } while(false);
            vec2 _4761;
            if (draw.mapFlags.y < 0.0)
            {
                _4761 = vec2(_4738.x, 1.0 - _4738.y);
            }
            else
            {
                _4761 = _4738;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _4761);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _4870;
                do
                {
                    vec3 _4879 = garnet_varying8.xyz - (normal * dot(normal, garnet_varying8.xyz));
                    float _4880 = dot(_4879, _4879);
                    if (_4880 < 9.9999999600419720025001879548654e-13)
                    {
                        _4870 = normal;
                        break;
                    }
                    vec3 _4885 = _4879 * inversesqrt(_4880);
                    float _4871;
                    if (garnet_varying8.w < 0.0)
                    {
                        _4871 = -1.0;
                    }
                    else
                    {
                        _4871 = 1.0;
                    }
                    vec3 _4896 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4906 = ((_4885 * (_4896.x * draw.physical.w)) + ((cross(normal, _4885) * _4871) * (_4896.y * draw.physical.w))) + (normal * _4896.z);
                    vec3 _4872;
                    if (dot(_4906, _4906) > 9.9999999600419720025001879548654e-13)
                    {
                        _4872 = normalize(_4906);
                    }
                    else
                    {
                        _4872 = normal;
                    }
                    _4870 = _4872;
                    break;
                } while(false);
                normal = _4870;
            }
            else
            {
                vec3 _4775 = dFdx(garnet_varying0);
                vec3 _4781 = dFdy(garnet_varying0);
                vec2 _4784 = dFdx(_4738);
                vec2 _4790 = dFdy(_4738);
                vec3 _4792;
                do
                {
                    float _4798 = _4784.x;
                    float _4799 = _4790.y;
                    float _4801 = _4784.y;
                    float _4802 = _4790.x;
                    float _4804 = (_4798 * _4799) - (_4801 * _4802);
                    if (abs(_4804) < 9.999999717180685365747194737196e-10)
                    {
                        _4792 = normal;
                        break;
                    }
                    float _4857;
                    if (_4804 > 0.0)
                    {
                        _4857 = 1.0;
                    }
                    else
                    {
                        if (_4804 < 0.0)
                        {
                            _4857 = -1.0;
                        }
                        else
                        {
                            _4857 = 0.0;
                        }
                    }
                    vec3 _4813 = ((_4775 * _4799) - (_4781 * _4801)) * _4857;
                    vec3 _4816 = _4813 - (normal * dot(normal, _4813));
                    float _4817 = dot(_4816, _4816);
                    if (_4817 < 9.9999999600419720025001879548654e-13)
                    {
                        _4792 = normal;
                        break;
                    }
                    vec3 _4822 = _4816 * inversesqrt(_4817);
                    vec3 _4823 = cross(normal, _4822);
                    float _4793;
                    if (dot(_4823, ((_4781 * _4798) - (_4775 * _4802)) * _4857) < 0.0)
                    {
                        _4793 = -1.0;
                    }
                    else
                    {
                        _4793 = 1.0;
                    }
                    vec3 _4837 = (encoded * 2.0) - vec3(1.0);
                    vec3 _4847 = ((_4822 * (_4837.x * draw.physical.w)) + ((_4823 * _4793) * (_4837.y * draw.physical.w))) + (normal * _4837.z);
                    vec3 _4794;
                    if (dot(_4847, _4847) > 9.9999999600419720025001879548654e-13)
                    {
                        _4794 = normalize(_4847);
                    }
                    else
                    {
                        _4794 = normal;
                    }
                    _4792 = _4794;
                    break;
                } while(false);
                normal = _4792;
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
            float _4919 = abs(draw.mapFlags.z) - 1.0;
            vec2 _9299 = garnet_varying2;
            vec2 _9300 = garnet_varying5;
            vec2 _9301 = garnet_varying6;
            vec2 _9302 = garnet_varying7;
            vec2 _4921;
            do
            {
                if (_4919 > 2.5)
                {
                    _4921 = _9302;
                    break;
                }
                if (_4919 > 1.5)
                {
                    _4921 = _9301;
                    break;
                }
                if (_4919 > 0.5)
                {
                    _4921 = _9300;
                    break;
                }
                _4921 = _9299;
                break;
            } while(false);
            vec2 _4944;
            if (draw.mapFlags.z < 0.0)
            {
                _4944 = vec2(_4921.x, 1.0 - _4921.y);
            }
            else
            {
                _4944 = _4921;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _4944).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4959 = abs(draw.mapFlags.w) - 1.0;
            vec2 _9307 = garnet_varying2;
            vec2 _9308 = garnet_varying5;
            vec2 _9309 = garnet_varying6;
            vec2 _9310 = garnet_varying7;
            vec2 _4961;
            do
            {
                if (_4959 > 2.5)
                {
                    _4961 = _9310;
                    break;
                }
                if (_4959 > 1.5)
                {
                    _4961 = _9309;
                    break;
                }
                if (_4959 > 0.5)
                {
                    _4961 = _9308;
                    break;
                }
                _4961 = _9307;
                break;
            } while(false);
            vec2 _4984;
            if (draw.mapFlags.w < 0.0)
            {
                _4984 = vec2(_4961.x, 1.0 - _4961.y);
            }
            else
            {
                _4984 = _4961;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _4984).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _4997;
            do
            {
                if (debugView == 1)
                {
                    _4997 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _4997 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _4997 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5028 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _4997 = vec4(_5028, _5028, _5028, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _4997 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _5089 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5093 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5097 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _5098 = false;
                int _5099;
                do
                {
                    int _5110 = int(draw.cascadeShadow.data[13].x);
                    if (_5110 < 2)
                    {
                        _5098 = true;
                        _5099 = -1;
                        break;
                    }
                    int _5100 = 0;
                    mat4 _5101;
                    bool _5102;
                    bool _5103;
                    bool _5104;
                    bool _5105;
                    for (;;)
                    {
                        if (!(_5100 < 3))
                        {
                            break;
                        }
                        if (_5100 >= _5110)
                        {
                            break;
                        }
                        if (_5100 == 0)
                        {
                            _5101 = _5089;
                        }
                        else
                        {
                            if (_5100 == 1)
                            {
                                _5101 = _5093;
                            }
                            else
                            {
                                _5101 = _5097;
                            }
                        }
                        vec4 _5138 = vec4(garnet_varying0, 1.0) * _5101;
                        float _5140 = _5138.w;
                        vec3 _5142 = _5138.xyz / vec3(_5140);
                        if (_5140 > 0.0)
                        {
                            _5102 = abs(_5142.x) <= 1.0;
                        }
                        else
                        {
                            _5102 = false;
                        }
                        if (_5102)
                        {
                            _5103 = abs(_5142.y) <= 1.0;
                        }
                        else
                        {
                            _5103 = false;
                        }
                        if (_5103)
                        {
                            _5104 = _5142.z >= 0.0;
                        }
                        else
                        {
                            _5104 = false;
                        }
                        if (_5104)
                        {
                            _5105 = _5142.z <= 1.0;
                        }
                        else
                        {
                            _5105 = false;
                        }
                        if (_5105)
                        {
                            _5098 = true;
                            _5099 = _5100;
                            break;
                        }
                        _5100++;
                        continue;
                    }
                    if (_5098)
                    {
                        break;
                    }
                    _5098 = true;
                    _5099 = -1;
                    break;
                } while(false);
                vec3 _4998;
                if (_5099 == 0)
                {
                    _4998 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_5099 == 1)
                    {
                        _4998 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_5099 == 2)
                        {
                            _4998 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _4998 = vec3(0.5);
                        }
                    }
                }
                _4997 = vec4(_4998 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _4997;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _5186 = normal * normal;
        vec3 _5183;
        if (normal.x >= 0.0)
        {
            _5183 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _5183 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _5193 = _5183;
        if (normal.y >= 0.0)
        {
            _5183 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _5183 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _5201 = _5183;
        if (normal.z >= 0.0)
        {
            _5183 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _5183 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _9315 = garnet_varying2;
            vec2 _9316 = garnet_varying5;
            vec2 _9317 = garnet_varying6;
            vec2 _9318 = garnet_varying7;
            float _6287 = abs(draw.lightmap.x) - 1.0;
            vec2 _6289;
            do
            {
                if (_6287 > 2.5)
                {
                    _6289 = _9318;
                    break;
                }
                if (_6287 > 1.5)
                {
                    _6289 = _9317;
                    break;
                }
                if (_6287 > 0.5)
                {
                    _6289 = _9316;
                    break;
                }
                _6289 = _9315;
                break;
            } while(false);
            vec2 _6273 = (_6289 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _6312;
            if (draw.lightmap.x < 0.0)
            {
                _6312 = vec2(_6273.x, 1.0 - _6273.y);
            }
            else
            {
                _6312 = _6273;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _6312).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _5243 = max(int(draw.probeGrid.x + 0.5), 1);
                int _5247 = max(int(draw.probeGrid.y + 0.5), 1);
                int _5256 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _5258 = _5243 - 1;
                int _5260 = _5247 - 1;
                vec3 _5263 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_5256), float(_5258), float(_5260));
                int _5267 = clamp(int(floor(_5263.x)), 0, _5256);
                int _5271 = clamp(int(floor(_5263.y)), 0, _5258);
                int _5275 = clamp(int(floor(_5263.z)), 0, _5260);
                int _5277 = min((_5267 + 1), _5256);
                int _5279 = min((_5271 + 1), _5258);
                int _5281 = min((_5275 + 1), _5260);
                vec3 _5286 = _5263 - vec3(float(_5267), float(_5271), float(_5275));
                int _5312 = (_5275 * _5243) + _5271;
                int _5308;
                if (draw.probeGrid.z > 0.5)
                {
                    _5308 = ((_5243 * _5247) - 1) - _5312;
                }
                else
                {
                    _5308 = _5312;
                }
                int _5320 = _5267 * 7;
                vec4 _5325 = texelFetch(garnet_sampler11, ivec2(_5320, _5308), 0);
                vec4 _5332 = texelFetch(garnet_sampler11, ivec2(_5320 + 1, _5308), 0);
                vec4 _5339 = texelFetch(garnet_sampler11, ivec2(_5320 + 2, _5308), 0);
                vec4 _5346 = texelFetch(garnet_sampler11, ivec2(_5320 + 3, _5308), 0);
                vec4 _5353 = texelFetch(garnet_sampler11, ivec2(_5320 + 4, _5308), 0);
                vec4 _5360 = texelFetch(garnet_sampler11, ivec2(_5320 + 5, _5308), 0);
                float _5396 = 1.09254801273345947265625 * normal.x;
                vec3 _5426 = max(((((((((_5325.xyz * 0.2820949852466583251953125) + (vec3(_5325.w, _5332.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5332.zw, _5339.x) * (0.48860299587249755859375 * normal.z))) + (_5339.yzw * (0.48860299587249755859375 * normal.x))) + (_5346.xyz * (_5396 * normal.y))) + (vec3(_5346.w, _5353.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5353.zw, _5360.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5360.yzw * (_5396 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5320 + 6, _5308), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5431 = (_5275 * _5243) + _5271;
                int _5427;
                if (draw.probeGrid.z > 0.5)
                {
                    _5427 = ((_5243 * _5247) - 1) - _5431;
                }
                else
                {
                    _5427 = _5431;
                }
                int _5439 = _5277 * 7;
                vec4 _5444 = texelFetch(garnet_sampler11, ivec2(_5439, _5427), 0);
                vec4 _5451 = texelFetch(garnet_sampler11, ivec2(_5439 + 1, _5427), 0);
                vec4 _5458 = texelFetch(garnet_sampler11, ivec2(_5439 + 2, _5427), 0);
                vec4 _5465 = texelFetch(garnet_sampler11, ivec2(_5439 + 3, _5427), 0);
                vec4 _5472 = texelFetch(garnet_sampler11, ivec2(_5439 + 4, _5427), 0);
                vec4 _5479 = texelFetch(garnet_sampler11, ivec2(_5439 + 5, _5427), 0);
                float _5515 = 1.09254801273345947265625 * normal.x;
                vec3 _5545 = max(((((((((_5444.xyz * 0.2820949852466583251953125) + (vec3(_5444.w, _5451.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5451.zw, _5458.x) * (0.48860299587249755859375 * normal.z))) + (_5458.yzw * (0.48860299587249755859375 * normal.x))) + (_5465.xyz * (_5515 * normal.y))) + (vec3(_5465.w, _5472.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5472.zw, _5479.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5479.yzw * (_5515 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5439 + 6, _5427), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5550 = (_5275 * _5243) + _5279;
                int _5546;
                if (draw.probeGrid.z > 0.5)
                {
                    _5546 = ((_5243 * _5247) - 1) - _5550;
                }
                else
                {
                    _5546 = _5550;
                }
                int _5558 = _5267 * 7;
                vec4 _5563 = texelFetch(garnet_sampler11, ivec2(_5558, _5546), 0);
                vec4 _5570 = texelFetch(garnet_sampler11, ivec2(_5558 + 1, _5546), 0);
                vec4 _5577 = texelFetch(garnet_sampler11, ivec2(_5558 + 2, _5546), 0);
                vec4 _5584 = texelFetch(garnet_sampler11, ivec2(_5558 + 3, _5546), 0);
                vec4 _5591 = texelFetch(garnet_sampler11, ivec2(_5558 + 4, _5546), 0);
                vec4 _5598 = texelFetch(garnet_sampler11, ivec2(_5558 + 5, _5546), 0);
                float _5634 = 1.09254801273345947265625 * normal.x;
                vec3 _5664 = max(((((((((_5563.xyz * 0.2820949852466583251953125) + (vec3(_5563.w, _5570.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5570.zw, _5577.x) * (0.48860299587249755859375 * normal.z))) + (_5577.yzw * (0.48860299587249755859375 * normal.x))) + (_5584.xyz * (_5634 * normal.y))) + (vec3(_5584.w, _5591.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5591.zw, _5598.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5598.yzw * (_5634 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5558 + 6, _5546), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5669 = (_5275 * _5243) + _5279;
                int _5665;
                if (draw.probeGrid.z > 0.5)
                {
                    _5665 = ((_5243 * _5247) - 1) - _5669;
                }
                else
                {
                    _5665 = _5669;
                }
                int _5677 = _5277 * 7;
                vec4 _5682 = texelFetch(garnet_sampler11, ivec2(_5677, _5665), 0);
                vec4 _5689 = texelFetch(garnet_sampler11, ivec2(_5677 + 1, _5665), 0);
                vec4 _5696 = texelFetch(garnet_sampler11, ivec2(_5677 + 2, _5665), 0);
                vec4 _5703 = texelFetch(garnet_sampler11, ivec2(_5677 + 3, _5665), 0);
                vec4 _5710 = texelFetch(garnet_sampler11, ivec2(_5677 + 4, _5665), 0);
                vec4 _5717 = texelFetch(garnet_sampler11, ivec2(_5677 + 5, _5665), 0);
                float _5753 = 1.09254801273345947265625 * normal.x;
                vec3 _5783 = max(((((((((_5682.xyz * 0.2820949852466583251953125) + (vec3(_5682.w, _5689.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5689.zw, _5696.x) * (0.48860299587249755859375 * normal.z))) + (_5696.yzw * (0.48860299587249755859375 * normal.x))) + (_5703.xyz * (_5753 * normal.y))) + (vec3(_5703.w, _5710.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5710.zw, _5717.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5717.yzw * (_5753 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5677 + 6, _5665), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5788 = (_5281 * _5243) + _5271;
                int _5784;
                if (draw.probeGrid.z > 0.5)
                {
                    _5784 = ((_5243 * _5247) - 1) - _5788;
                }
                else
                {
                    _5784 = _5788;
                }
                int _5796 = _5267 * 7;
                vec4 _5801 = texelFetch(garnet_sampler11, ivec2(_5796, _5784), 0);
                vec4 _5808 = texelFetch(garnet_sampler11, ivec2(_5796 + 1, _5784), 0);
                vec4 _5815 = texelFetch(garnet_sampler11, ivec2(_5796 + 2, _5784), 0);
                vec4 _5822 = texelFetch(garnet_sampler11, ivec2(_5796 + 3, _5784), 0);
                vec4 _5829 = texelFetch(garnet_sampler11, ivec2(_5796 + 4, _5784), 0);
                vec4 _5836 = texelFetch(garnet_sampler11, ivec2(_5796 + 5, _5784), 0);
                float _5872 = 1.09254801273345947265625 * normal.x;
                vec3 _5902 = max(((((((((_5801.xyz * 0.2820949852466583251953125) + (vec3(_5801.w, _5808.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5808.zw, _5815.x) * (0.48860299587249755859375 * normal.z))) + (_5815.yzw * (0.48860299587249755859375 * normal.x))) + (_5822.xyz * (_5872 * normal.y))) + (vec3(_5822.w, _5829.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5829.zw, _5836.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5836.yzw * (_5872 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5796 + 6, _5784), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _5907 = (_5281 * _5243) + _5271;
                int _5903;
                if (draw.probeGrid.z > 0.5)
                {
                    _5903 = ((_5243 * _5247) - 1) - _5907;
                }
                else
                {
                    _5903 = _5907;
                }
                int _5915 = _5277 * 7;
                vec4 _5920 = texelFetch(garnet_sampler11, ivec2(_5915, _5903), 0);
                vec4 _5927 = texelFetch(garnet_sampler11, ivec2(_5915 + 1, _5903), 0);
                vec4 _5934 = texelFetch(garnet_sampler11, ivec2(_5915 + 2, _5903), 0);
                vec4 _5941 = texelFetch(garnet_sampler11, ivec2(_5915 + 3, _5903), 0);
                vec4 _5948 = texelFetch(garnet_sampler11, ivec2(_5915 + 4, _5903), 0);
                vec4 _5955 = texelFetch(garnet_sampler11, ivec2(_5915 + 5, _5903), 0);
                float _5991 = 1.09254801273345947265625 * normal.x;
                vec3 _6021 = max(((((((((_5920.xyz * 0.2820949852466583251953125) + (vec3(_5920.w, _5927.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_5927.zw, _5934.x) * (0.48860299587249755859375 * normal.z))) + (_5934.yzw * (0.48860299587249755859375 * normal.x))) + (_5941.xyz * (_5991 * normal.y))) + (vec3(_5941.w, _5948.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_5948.zw, _5955.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5955.yzw * (_5991 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_5915 + 6, _5903), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6026 = (_5281 * _5243) + _5279;
                int _6022;
                if (draw.probeGrid.z > 0.5)
                {
                    _6022 = ((_5243 * _5247) - 1) - _6026;
                }
                else
                {
                    _6022 = _6026;
                }
                int _6034 = _5267 * 7;
                vec4 _6039 = texelFetch(garnet_sampler11, ivec2(_6034, _6022), 0);
                vec4 _6046 = texelFetch(garnet_sampler11, ivec2(_6034 + 1, _6022), 0);
                vec4 _6053 = texelFetch(garnet_sampler11, ivec2(_6034 + 2, _6022), 0);
                vec4 _6060 = texelFetch(garnet_sampler11, ivec2(_6034 + 3, _6022), 0);
                vec4 _6067 = texelFetch(garnet_sampler11, ivec2(_6034 + 4, _6022), 0);
                vec4 _6074 = texelFetch(garnet_sampler11, ivec2(_6034 + 5, _6022), 0);
                float _6110 = 1.09254801273345947265625 * normal.x;
                vec3 _6140 = max(((((((((_6039.xyz * 0.2820949852466583251953125) + (vec3(_6039.w, _6046.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6046.zw, _6053.x) * (0.48860299587249755859375 * normal.z))) + (_6053.yzw * (0.48860299587249755859375 * normal.x))) + (_6060.xyz * (_6110 * normal.y))) + (vec3(_6060.w, _6067.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6067.zw, _6074.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6074.yzw * (_6110 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6034 + 6, _6022), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6145 = (_5281 * _5243) + _5279;
                int _6141;
                if (draw.probeGrid.z > 0.5)
                {
                    _6141 = ((_5243 * _5247) - 1) - _6145;
                }
                else
                {
                    _6141 = _6145;
                }
                int _6153 = _5277 * 7;
                vec4 _6158 = texelFetch(garnet_sampler11, ivec2(_6153, _6141), 0);
                vec4 _6165 = texelFetch(garnet_sampler11, ivec2(_6153 + 1, _6141), 0);
                vec4 _6172 = texelFetch(garnet_sampler11, ivec2(_6153 + 2, _6141), 0);
                vec4 _6179 = texelFetch(garnet_sampler11, ivec2(_6153 + 3, _6141), 0);
                vec4 _6186 = texelFetch(garnet_sampler11, ivec2(_6153 + 4, _6141), 0);
                vec4 _6193 = texelFetch(garnet_sampler11, ivec2(_6153 + 5, _6141), 0);
                float _6229 = 1.09254801273345947265625 * normal.x;
                vec3 _6259 = max(((((((((_6158.xyz * 0.2820949852466583251953125) + (vec3(_6158.w, _6165.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6165.zw, _6172.x) * (0.48860299587249755859375 * normal.z))) + (_6172.yzw * (0.48860299587249755859375 * normal.x))) + (_6179.xyz * (_6229 * normal.y))) + (vec3(_6179.w, _6186.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6186.zw, _6193.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6193.yzw * (_6229 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6153 + 6, _6141), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _5296 = vec3(_5286.x);
                vec3 _5302 = vec3(_5286.y);
                probe = mix(mix(mix(_5426, _5545, _5296), mix(_5664, _5783, _5296), _5302), mix(mix(_5902, _6021, _5296), mix(_6140, _6259, _5296), _5302), vec3(_5286.z));
            }
            else
            {
                probe = ((_5193 * _5186.x) + (_5201 * _5186.y)) + (_5183 * _5186.z);
            }
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        vec3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _6482;
                do
                {
                    vec3 _6488 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _6493 = min(min(_6488.x, _6488.y), _6488.z);
                    if (_6493 <= 0.0)
                    {
                        _6482 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _6482 = 1.0;
                        break;
                    }
                    _6482 = clamp(_6493 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_6482 > 0.0)
                {
                    uvec2 _6510 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _6517 = vec2(float(_6510.x), float(_6510.y));
                    vec3 _6518;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6518 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6518 = normal;
                    }
                    vec3 _6519;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _6599;
                        do
                        {
                            float _6600;
                            if (abs(_6518.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6518.x < 0.0)
                                {
                                    _6600 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6600 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6600 = _6518.x;
                            }
                            float _6601;
                            if (abs(_6518.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6518.y < 0.0)
                                {
                                    _6601 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6601 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6601 = _6518.y;
                            }
                            float _6602;
                            if (abs(_6518.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6518.z < 0.0)
                                {
                                    _6602 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6602 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6602 = _6518.z;
                            }
                            vec3 _6640 = vec3(_6600, _6601, _6602);
                            vec3 _6645 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _6640, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _6640);
                            float _6650 = min(min(_6645.x, _6645.y), _6645.z);
                            if (_6650 <= 0.0)
                            {
                                _6599 = _6518;
                                break;
                            }
                            vec3 _6656 = (garnet_varying0 + (_6518 * _6650)) - draw.reflectionOrigin.xyz;
                            vec3 _6603;
                            if (dot(_6656, _6656) > 1.0000000133514319600180897396058e-10)
                            {
                                _6603 = normalize(_6656);
                            }
                            else
                            {
                                _6603 = _6518;
                            }
                            _6599 = _6603;
                            break;
                        } while(false);
                        _6519 = _6599;
                    }
                    else
                    {
                        _6519 = _6518;
                    }
                    vec3 _6520;
                    if (abs(_6519.y) < 0.89999997615814208984375)
                    {
                        _6520 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6520 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6552 = normalize(cross(_6520, _6519));
                    float _6555 = roughness * roughness;
                    vec2 _6666;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6700 = abs(_6519);
                        float _6701 = _6700.x;
                        float _6702 = _6700.y;
                        bool _6694;
                        if (_6701 >= _6702)
                        {
                            _6694 = _6701 >= _6700.z;
                        }
                        else
                        {
                            _6694 = false;
                        }
                        int _6695;
                        float _6696;
                        vec2 _6697;
                        if (_6694)
                        {
                            bool _6753 = _6519.x >= 0.0;
                            if (_6753)
                            {
                                _6695 = 0;
                            }
                            else
                            {
                                _6695 = 1;
                            }
                            if (_6753)
                            {
                                _6696 = -_6519.z;
                            }
                            else
                            {
                                _6696 = _6519.z;
                            }
                            _6697 = vec2(_6696, -_6519.y) / vec2(max(_6701, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6711 = _6700.z;
                            if (_6702 >= _6711)
                            {
                                bool _6734 = _6519.y >= 0.0;
                                if (_6734)
                                {
                                    _6695 = 2;
                                }
                                else
                                {
                                    _6695 = 3;
                                }
                                if (_6734)
                                {
                                    _6696 = _6519.z;
                                }
                                else
                                {
                                    _6696 = -_6519.z;
                                }
                                _6697 = vec2(_6519.x, _6696) / vec2(max(_6702, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6715 = _6519.z >= 0.0;
                                if (_6715)
                                {
                                    _6695 = 4;
                                }
                                else
                                {
                                    _6695 = 5;
                                }
                                if (_6715)
                                {
                                    _6696 = _6519.x;
                                }
                                else
                                {
                                    _6696 = -_6519.x;
                                }
                                _6697 = vec2(_6696, -_6519.y) / vec2(max(_6711, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6773 = vec2(0.5) / max(_6517 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6789 = (clamp((_6697 * 0.5) + vec2(0.5), _6773, vec2(1.0) - _6773) + vec2(float(_6695 - 3 * (_6695 / 3)), float(_6695 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6791 = _6789.y;
                        _6666 = vec2(_6789.x, mix(_6791, 1.0 - _6791, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6690 = acos(clamp(_6519.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6666 = vec2(fract(atan(_6519.z, _6519.x) * 0.15915493667125701904296875), mix(_6690, 1.0 - _6690, draw.clusterDepthParams.w));
                    }
                    vec3 _6558 = _6552 * _6555;
                    vec3 _6561 = normalize(_6519 + _6558);
                    vec2 _6795;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6829 = abs(_6561);
                        float _6830 = _6829.x;
                        float _6831 = _6829.y;
                        bool _6823;
                        if (_6830 >= _6831)
                        {
                            _6823 = _6830 >= _6829.z;
                        }
                        else
                        {
                            _6823 = false;
                        }
                        int _6824;
                        float _6825;
                        vec2 _6826;
                        if (_6823)
                        {
                            bool _6882 = _6561.x >= 0.0;
                            if (_6882)
                            {
                                _6824 = 0;
                            }
                            else
                            {
                                _6824 = 1;
                            }
                            if (_6882)
                            {
                                _6825 = -_6561.z;
                            }
                            else
                            {
                                _6825 = _6561.z;
                            }
                            _6826 = vec2(_6825, -_6561.y) / vec2(max(_6830, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6840 = _6829.z;
                            if (_6831 >= _6840)
                            {
                                bool _6863 = _6561.y >= 0.0;
                                if (_6863)
                                {
                                    _6824 = 2;
                                }
                                else
                                {
                                    _6824 = 3;
                                }
                                if (_6863)
                                {
                                    _6825 = _6561.z;
                                }
                                else
                                {
                                    _6825 = -_6561.z;
                                }
                                _6826 = vec2(_6561.x, _6825) / vec2(max(_6831, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6844 = _6561.z >= 0.0;
                                if (_6844)
                                {
                                    _6824 = 4;
                                }
                                else
                                {
                                    _6824 = 5;
                                }
                                if (_6844)
                                {
                                    _6825 = _6561.x;
                                }
                                else
                                {
                                    _6825 = -_6561.x;
                                }
                                _6826 = vec2(_6825, -_6561.y) / vec2(max(_6840, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _6902 = vec2(0.5) / max(_6517 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _6918 = (clamp((_6826 * 0.5) + vec2(0.5), _6902, vec2(1.0) - _6902) + vec2(float(_6824 - 3 * (_6824 / 3)), float(_6824 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _6920 = _6918.y;
                        _6795 = vec2(_6918.x, mix(_6920, 1.0 - _6920, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6819 = acos(clamp(_6561.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6795 = vec2(fract(atan(_6561.z, _6561.x) * 0.15915493667125701904296875), mix(_6819, 1.0 - _6819, draw.clusterDepthParams.w));
                    }
                    vec3 _6565 = normalize(_6519 - _6558);
                    vec2 _6924;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _6958 = abs(_6565);
                        float _6959 = _6958.x;
                        float _6960 = _6958.y;
                        bool _6952;
                        if (_6959 >= _6960)
                        {
                            _6952 = _6959 >= _6958.z;
                        }
                        else
                        {
                            _6952 = false;
                        }
                        int _6953;
                        float _6954;
                        vec2 _6955;
                        if (_6952)
                        {
                            bool _7011 = _6565.x >= 0.0;
                            if (_7011)
                            {
                                _6953 = 0;
                            }
                            else
                            {
                                _6953 = 1;
                            }
                            if (_7011)
                            {
                                _6954 = -_6565.z;
                            }
                            else
                            {
                                _6954 = _6565.z;
                            }
                            _6955 = vec2(_6954, -_6565.y) / vec2(max(_6959, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6969 = _6958.z;
                            if (_6960 >= _6969)
                            {
                                bool _6992 = _6565.y >= 0.0;
                                if (_6992)
                                {
                                    _6953 = 2;
                                }
                                else
                                {
                                    _6953 = 3;
                                }
                                if (_6992)
                                {
                                    _6954 = _6565.z;
                                }
                                else
                                {
                                    _6954 = -_6565.z;
                                }
                                _6955 = vec2(_6565.x, _6954) / vec2(max(_6960, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6973 = _6565.z >= 0.0;
                                if (_6973)
                                {
                                    _6953 = 4;
                                }
                                else
                                {
                                    _6953 = 5;
                                }
                                if (_6973)
                                {
                                    _6954 = _6565.x;
                                }
                                else
                                {
                                    _6954 = -_6565.x;
                                }
                                _6955 = vec2(_6954, -_6565.y) / vec2(max(_6969, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7031 = vec2(0.5) / max(_6517 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7047 = (clamp((_6955 * 0.5) + vec2(0.5), _7031, vec2(1.0) - _7031) + vec2(float(_6953 - 3 * (_6953 / 3)), float(_6953 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7049 = _7047.y;
                        _6924 = vec2(_7047.x, mix(_7049, 1.0 - _7049, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6948 = acos(clamp(_6565.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6924 = vec2(fract(atan(_6565.z, _6565.x) * 0.15915493667125701904296875), mix(_6948, 1.0 - _6948, draw.clusterDepthParams.w));
                    }
                    vec3 _6568 = cross(_6519, _6552) * _6555;
                    vec3 _6571 = normalize(_6519 + _6568);
                    vec2 _7053;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7087 = abs(_6571);
                        float _7088 = _7087.x;
                        float _7089 = _7087.y;
                        bool _7081;
                        if (_7088 >= _7089)
                        {
                            _7081 = _7088 >= _7087.z;
                        }
                        else
                        {
                            _7081 = false;
                        }
                        int _7082;
                        float _7083;
                        vec2 _7084;
                        if (_7081)
                        {
                            bool _7140 = _6571.x >= 0.0;
                            if (_7140)
                            {
                                _7082 = 0;
                            }
                            else
                            {
                                _7082 = 1;
                            }
                            if (_7140)
                            {
                                _7083 = -_6571.z;
                            }
                            else
                            {
                                _7083 = _6571.z;
                            }
                            _7084 = vec2(_7083, -_6571.y) / vec2(max(_7088, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7098 = _7087.z;
                            if (_7089 >= _7098)
                            {
                                bool _7121 = _6571.y >= 0.0;
                                if (_7121)
                                {
                                    _7082 = 2;
                                }
                                else
                                {
                                    _7082 = 3;
                                }
                                if (_7121)
                                {
                                    _7083 = _6571.z;
                                }
                                else
                                {
                                    _7083 = -_6571.z;
                                }
                                _7084 = vec2(_6571.x, _7083) / vec2(max(_7089, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7102 = _6571.z >= 0.0;
                                if (_7102)
                                {
                                    _7082 = 4;
                                }
                                else
                                {
                                    _7082 = 5;
                                }
                                if (_7102)
                                {
                                    _7083 = _6571.x;
                                }
                                else
                                {
                                    _7083 = -_6571.x;
                                }
                                _7084 = vec2(_7083, -_6571.y) / vec2(max(_7098, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7160 = vec2(0.5) / max(_6517 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7176 = (clamp((_7084 * 0.5) + vec2(0.5), _7160, vec2(1.0) - _7160) + vec2(float(_7082 - 3 * (_7082 / 3)), float(_7082 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7178 = _7176.y;
                        _7053 = vec2(_7176.x, mix(_7178, 1.0 - _7178, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7077 = acos(clamp(_6571.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7053 = vec2(fract(atan(_6571.z, _6571.x) * 0.15915493667125701904296875), mix(_7077, 1.0 - _7077, draw.clusterDepthParams.w));
                    }
                    vec3 _6576 = normalize(_6519 - _6568);
                    vec2 _7182;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7216 = abs(_6576);
                        float _7217 = _7216.x;
                        float _7218 = _7216.y;
                        bool _7210;
                        if (_7217 >= _7218)
                        {
                            _7210 = _7217 >= _7216.z;
                        }
                        else
                        {
                            _7210 = false;
                        }
                        int _7211;
                        float _7212;
                        vec2 _7213;
                        if (_7210)
                        {
                            bool _7269 = _6576.x >= 0.0;
                            if (_7269)
                            {
                                _7211 = 0;
                            }
                            else
                            {
                                _7211 = 1;
                            }
                            if (_7269)
                            {
                                _7212 = -_6576.z;
                            }
                            else
                            {
                                _7212 = _6576.z;
                            }
                            _7213 = vec2(_7212, -_6576.y) / vec2(max(_7217, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7227 = _7216.z;
                            if (_7218 >= _7227)
                            {
                                bool _7250 = _6576.y >= 0.0;
                                if (_7250)
                                {
                                    _7211 = 2;
                                }
                                else
                                {
                                    _7211 = 3;
                                }
                                if (_7250)
                                {
                                    _7212 = _6576.z;
                                }
                                else
                                {
                                    _7212 = -_6576.z;
                                }
                                _7213 = vec2(_6576.x, _7212) / vec2(max(_7218, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7231 = _6576.z >= 0.0;
                                if (_7231)
                                {
                                    _7211 = 4;
                                }
                                else
                                {
                                    _7211 = 5;
                                }
                                if (_7231)
                                {
                                    _7212 = _6576.x;
                                }
                                else
                                {
                                    _7212 = -_6576.x;
                                }
                                _7213 = vec2(_7212, -_6576.y) / vec2(max(_7227, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7289 = vec2(0.5) / max(_6517 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7305 = (clamp((_7213 * 0.5) + vec2(0.5), _7289, vec2(1.0) - _7289) + vec2(float(_7211 - 3 * (_7211 / 3)), float(_7211 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7307 = _7305.y;
                        _7182 = vec2(_7305.x, mix(_7307, 1.0 - _7307, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7206 = acos(clamp(_6576.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7182 = vec2(fract(atan(_6576.z, _6576.x) * 0.15915493667125701904296875), mix(_7206, 1.0 - _7206, draw.clusterDepthParams.w));
                    }
                    vec3 _6580 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(textureLod(garnet_sampler14, _6666, 0.0).xyz, (((textureLod(garnet_sampler14, _6795, 0.0).xyz + textureLod(garnet_sampler14, _6924, 0.0).xyz) + textureLod(garnet_sampler14, _7053, 0.0).xyz) + textureLod(garnet_sampler14, _7182, 0.0).xyz) * 0.25, vec3(_6555 * 0.800000011920928955078125)) * (_6580 + ((max(vec3(1.0 - roughness), _6580) - _6580) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _6482));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_6482 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    vec3 _7311;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7311 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7311 = normal;
                    }
                    vec3 _7312;
                    if (abs(_7311.y) < 0.89999997615814208984375)
                    {
                        _7312 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7312 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7333 = normalize(cross(_7312, _7311));
                    float _7336 = roughness * roughness;
                    float _7408 = acos(clamp(_7311.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7343 = _7333 * _7336;
                    vec3 _7346 = normalize(_7311 + _7343);
                    float _7422 = acos(clamp(_7346.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7354 = normalize(_7311 - _7343);
                    float _7436 = acos(clamp(_7354.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7361 = cross(_7311, _7333) * _7336;
                    vec3 _7364 = normalize(_7311 + _7361);
                    float _7450 = acos(clamp(_7364.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7373 = normalize(_7311 - _7361);
                    float _7464 = acos(clamp(_7373.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7381 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _7396 = mix(texture(garnet_sampler7, vec2(fract(atan(_7311.z, _7311.x) * 0.15915493667125701904296875), mix(_7408, 1.0 - _7408, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_7346.z, _7346.x) * 0.15915493667125701904296875), mix(_7422, 1.0 - _7422, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_7354.z, _7354.x) * 0.15915493667125701904296875), mix(_7436, 1.0 - _7436, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7364.z, _7364.x) * 0.15915493667125701904296875), mix(_7450, 1.0 - _7450, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_7373.z, _7373.x) * 0.15915493667125701904296875), mix(_7464, 1.0 - _7464, draw.environment.data[21].w))).xyz) * 0.25, vec3(_7336 * 0.800000011920928955078125)) * (_7381 + ((max(vec3(1.0 - roughness), _7381) - _7381) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_7396 * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _6482)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    vec3 _6324;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6324 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6324 = normal;
                    }
                    vec3 _6325;
                    if (abs(_6324.y) < 0.89999997615814208984375)
                    {
                        _6325 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6325 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6346 = normalize(cross(_6325, _6324));
                    float _6349 = roughness * roughness;
                    float _6421 = acos(clamp(_6324.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6356 = _6346 * _6349;
                    vec3 _6359 = normalize(_6324 + _6356);
                    float _6435 = acos(clamp(_6359.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6367 = normalize(_6324 - _6356);
                    float _6449 = acos(clamp(_6367.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6374 = cross(_6324, _6346) * _6349;
                    vec3 _6377 = normalize(_6324 + _6374);
                    float _6463 = acos(clamp(_6377.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6386 = normalize(_6324 - _6374);
                    float _6477 = acos(clamp(_6386.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _6394 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _6409 = mix(texture(garnet_sampler7, vec2(fract(atan(_6324.z, _6324.x) * 0.15915493667125701904296875), mix(_6421, 1.0 - _6421, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_6359.z, _6359.x) * 0.15915493667125701904296875), mix(_6435, 1.0 - _6435, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_6367.z, _6367.x) * 0.15915493667125701904296875), mix(_6449, 1.0 - _6449, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6377.z, _6377.x) * 0.15915493667125701904296875), mix(_6463, 1.0 - _6463, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_6386.z, _6386.x) * 0.15915493667125701904296875), mix(_6477, 1.0 - _6477, draw.environment.data[21].w))).xyz) * 0.25, vec3(_6349 * 0.800000011920928955078125)) * (_6394 + ((max(vec3(1.0 - roughness), _6394) - _6394) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
                    reflected = reflected_2 + ((_6409 * draw.environment.data[21].z) * ambientOcclusion);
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
            vec3 _2640 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9404).xyz;
            uvec2 _8044 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _8053;
            do
            {
                vec3 _8061 = abs(_2640);
                float _8062 = _8061.x;
                float _8063 = _8061.y;
                bool _8054;
                if (_8062 >= _8063)
                {
                    _8054 = _8062 >= _8061.z;
                }
                else
                {
                    _8054 = false;
                }
                int _8055;
                float _8056;
                vec3 _8057;
                if (_8054)
                {
                    bool _8108 = _2640.x >= 0.0;
                    if (_8108)
                    {
                        _8055 = 0;
                    }
                    else
                    {
                        _8055 = 1;
                    }
                    if (_8108)
                    {
                        _8056 = _2640.z;
                    }
                    else
                    {
                        _8056 = -_2640.z;
                    }
                    _8057 = vec3(_8056, _2640.y, _8062);
                }
                else
                {
                    float _8072 = _8061.z;
                    if (_8063 >= _8072)
                    {
                        bool _8091 = _2640.y >= 0.0;
                        if (_8091)
                        {
                            _8055 = 2;
                        }
                        else
                        {
                            _8055 = 3;
                        }
                        if (_8091)
                        {
                            _8056 = -_2640.z;
                        }
                        else
                        {
                            _8056 = _2640.z;
                        }
                        _8057 = vec3(-_2640.x, _8056, _8063);
                    }
                    else
                    {
                        bool _8076 = _2640.z >= 0.0;
                        if (_8076)
                        {
                            _8055 = 4;
                        }
                        else
                        {
                            _8055 = 5;
                        }
                        if (_8076)
                        {
                            _8056 = -_2640.x;
                        }
                        else
                        {
                            _8056 = _2640.x;
                        }
                        _8057 = vec3(_8056, _2640.y, _8072);
                    }
                }
                vec4 _8182 = vec4(_9404, _9404, _9404, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _8123 = _8182.w;
                vec4 _8201 = vec4(_9404, _9404, _9404, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _8125 = _8201.w;
                if (_8057.z < _8123)
                {
                    _8054 = true;
                }
                else
                {
                    _8054 = _8057.z > _8125;
                }
                if (_8054)
                {
                    _8053 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _8136 = vec2(1.5, 1.0) / vec2(float(_8044.x), float(_8044.y));
                _8053 = vec3((clamp(((_8057.xy * vec2(0.5, -0.5)) / vec2(_8057.z)) + vec2(0.5), _8136, vec2(1.0) - _8136) + vec2(float(_8055 - 3 * (_8055 / 3)), float(_8055 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_8125 / (_8125 - _8123)) * (1.0 - (_8123 / _8057.z)));
                break;
            } while(false);
            vec2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = vec2(_8053.x, 1.0 - _8053.y);
            }
            else
            {
                _43 = _8053.xy;
            }
            if ((_8053.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _43, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _7548 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _7552 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _7556 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _7563 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _7570 = vec2(float(_7563.x), float(_7563.y));
                float _7572;
                do
                {
                    int _7586 = int(draw.cascadeShadow.data[13].x);
                    if (_7586 < 2)
                    {
                        _7572 = 1.0;
                        break;
                    }
                    int _7573 = 0;
                    int _7574;
                    mat4 _7575;
                    bool _7576;
                    float _7577;
                    bool _7578;
                    bool _7579;
                    bool _7580;
                    for (;;)
                    {
                        if (!(_7573 < 3))
                        {
                            _7574 = -1;
                            _7577 = 0.0;
                            break;
                        }
                        if (_7573 >= _7586)
                        {
                            _7574 = -1;
                            _7577 = 0.0;
                            break;
                        }
                        if (_7573 == 0)
                        {
                            _7575 = _7548;
                        }
                        else
                        {
                            if (_7573 == 1)
                            {
                                _7575 = _7552;
                            }
                            else
                            {
                                _7575 = _7556;
                            }
                        }
                        vec4 _7614 = vec4(garnet_varying0, 1.0) * _7575;
                        float _7616 = _7614.w;
                        vec3 _7618 = _7614.xyz / vec3(_7616);
                        if (_7616 > 0.0)
                        {
                            _7576 = abs(_7618.x) <= 1.0;
                        }
                        else
                        {
                            _7576 = false;
                        }
                        if (_7576)
                        {
                            _7578 = abs(_7618.y) <= 1.0;
                        }
                        else
                        {
                            _7578 = false;
                        }
                        if (_7578)
                        {
                            _7579 = _7618.z >= 0.0;
                        }
                        else
                        {
                            _7579 = false;
                        }
                        if (_7579)
                        {
                            _7580 = _7618.z <= 1.0;
                        }
                        else
                        {
                            _7580 = false;
                        }
                        if (_7580)
                        {
                            _7574 = _7573;
                            _7577 = max(abs(_7618.x), abs(_7618.y));
                            break;
                        }
                        _7573++;
                        continue;
                    }
                    if (_7574 < 0)
                    {
                        _7572 = 1.0;
                        break;
                    }
                    float _7666 = draw.cascadeShadow.data[14].z / float(_7586);
                    bool _7668 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_7574 == 0)
                    {
                        _7575 = _7548;
                    }
                    else
                    {
                        if (_7574 == 1)
                        {
                            _7575 = _7552;
                        }
                        else
                        {
                            _7575 = _7556;
                        }
                    }
                    vec4 _7686 = vec4(draw.cascadeShadow.data[14].x + (float(_7574) * _7666), draw.cascadeShadow.data[14].y, _7666, draw.cascadeShadow.data[14].w);
                    float _7724;
                    do
                    {
                        vec4 _7737 = vec4(garnet_varying0, 1.0) * _7575;
                        float _7739 = _7737.w;
                        vec3 _7725 = _7737.xyz / vec3(_7739);
                        bool _7726;
                        if (_7739 <= 0.0)
                        {
                            _7726 = true;
                        }
                        else
                        {
                            _7726 = abs(_7725.x) > 1.0;
                        }
                        if (_7726)
                        {
                            _7726 = true;
                        }
                        else
                        {
                            _7726 = abs(_7725.y) > 1.0;
                        }
                        if (_7726)
                        {
                            _7726 = true;
                        }
                        else
                        {
                            _7726 = _7725.z < 0.0;
                        }
                        if (_7726)
                        {
                            _7726 = true;
                        }
                        else
                        {
                            _7726 = _7725.z > 1.0;
                        }
                        if (_7726)
                        {
                            _7724 = 1.0;
                            break;
                        }
                        vec3 _7775 = _7725;
                        vec2 _7779 = (_7775.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9347 = _7775;
                        _9347.x = _7779.x;
                        _9347.y = _7779.y;
                        _7725 = _9347;
                        vec2 _7785 = _7686.zw * _7570;
                        int _7727;
                        if (_7668)
                        {
                            _7727 = 1;
                        }
                        else
                        {
                            _7727 = 0;
                        }
                        int _7790 = -_7727;
                        int _7728 = _7790;
                        float _7729 = 0.0;
                        float _7732;
                        for (;;)
                        {
                            if (!(_7728 <= _7727))
                            {
                                break;
                            }
                            int _7730 = _7790;
                            for (;;)
                            {
                                if (!(_7730 <= _7727))
                                {
                                    break;
                                }
                                vec2 _7823 = _7686.xy + (clamp((_7725.xy * _7785) + vec2(float(_7730), float(_7728)), vec2(0.5), _7785 - vec2(0.5)) / _7570);
                                float _7825 = _7823.y;
                                _7823.y = mix(_7825, 1.0 - _7825, draw.options.z);
                                if ((_7725.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7823, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7732 = 1.0;
                                }
                                else
                                {
                                    _7732 = 0.0;
                                }
                                _7730++;
                                _7729 += _7732;
                                continue;
                            }
                            _7728++;
                            continue;
                        }
                        float _7856 = _7729;
                        if (_7727 == 1)
                        {
                            _7729 = 9.0;
                        }
                        else
                        {
                            _7729 = 1.0;
                        }
                        _7724 = 1.0 - ((draw.cascadeShadow.data[13].z * _7856) / _7729);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _7576 = (_7574 + 1) < _7586;
                    }
                    else
                    {
                        _7576 = false;
                    }
                    if (_7576)
                    {
                        float _7703 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7577);
                        if (_7703 > 0.0)
                        {
                            int _7707 = _7574 + 1;
                            mat4 _7581;
                            if (_7707 == 1)
                            {
                                _7581 = _7552;
                            }
                            else
                            {
                                _7581 = _7556;
                            }
                            vec4 _7715 = vec4(draw.cascadeShadow.data[14].x + (float(_7707) * _7666), draw.cascadeShadow.data[14].y, _7666, draw.cascadeShadow.data[14].w);
                            float _7872;
                            do
                            {
                                vec4 _7885 = vec4(garnet_varying0, 1.0) * _7581;
                                float _7887 = _7885.w;
                                vec3 _7873 = _7885.xyz / vec3(_7887);
                                bool _7874;
                                if (_7887 <= 0.0)
                                {
                                    _7874 = true;
                                }
                                else
                                {
                                    _7874 = abs(_7873.x) > 1.0;
                                }
                                if (_7874)
                                {
                                    _7874 = true;
                                }
                                else
                                {
                                    _7874 = abs(_7873.y) > 1.0;
                                }
                                if (_7874)
                                {
                                    _7874 = true;
                                }
                                else
                                {
                                    _7874 = _7873.z < 0.0;
                                }
                                if (_7874)
                                {
                                    _7874 = true;
                                }
                                else
                                {
                                    _7874 = _7873.z > 1.0;
                                }
                                if (_7874)
                                {
                                    _7872 = 1.0;
                                    break;
                                }
                                vec3 _7923 = _7873;
                                vec2 _7927 = (_7923.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9353 = _7923;
                                _9353.x = _7927.x;
                                _9353.y = _7927.y;
                                _7873 = _9353;
                                vec2 _7933 = _7715.zw * _7570;
                                int _7875;
                                if (_7668)
                                {
                                    _7875 = 1;
                                }
                                else
                                {
                                    _7875 = 0;
                                }
                                int _7938 = -_7875;
                                int _7876 = _7938;
                                float _7877 = 0.0;
                                float _7880;
                                for (;;)
                                {
                                    if (!(_7876 <= _7875))
                                    {
                                        break;
                                    }
                                    int _7878 = _7938;
                                    for (;;)
                                    {
                                        if (!(_7878 <= _7875))
                                        {
                                            break;
                                        }
                                        vec2 _7971 = _7715.xy + (clamp((_7873.xy * _7933) + vec2(float(_7878), float(_7876)), vec2(0.5), _7933 - vec2(0.5)) / _7570);
                                        float _7973 = _7971.y;
                                        _7971.y = mix(_7973, 1.0 - _7973, draw.options.z);
                                        if ((_7873.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _7971, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7880 = 1.0;
                                        }
                                        else
                                        {
                                            _7880 = 0.0;
                                        }
                                        _7878++;
                                        _7877 += _7880;
                                        continue;
                                    }
                                    _7876++;
                                    continue;
                                }
                                float _8004 = _7877;
                                if (_7875 == 1)
                                {
                                    _7877 = 9.0;
                                }
                                else
                                {
                                    _7877 = 1.0;
                                }
                                _7872 = 1.0 - ((draw.cascadeShadow.data[13].z * _8004) / _7877);
                                break;
                            } while(false);
                            _7572 = mix(_7724, _7872, _7703);
                            break;
                        }
                    }
                    _7572 = _7724;
                    break;
                } while(false);
                blocked = _7572;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _3379 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _3381 = _3379.w;
                    vec3 q = _3379.xyz / vec3(_3381);
                    if (_3381 > 0.0)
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
                        vec2 _7473 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _7468;
                        if (draw.options.z > 0.0)
                        {
                            _7468 = vec2(_7473.x, 1.0 - _7473.y);
                        }
                        else
                        {
                            _7468 = _7473;
                        }
                        uvec2 _7492 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _3444 = vec2(1.0) / vec2(float(_7492.x), float(_7492.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3454 = -radius;
                        y = _3454;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3454;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _7468 + (vec2(float(x), float(y)) * _3444), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        vec3 toLight;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _8205;
        float _8255;
        vec3 _8256;
        bool _8257;
        int _8258;
        float _8263;
        vec3 _8435;
        bool _8436;
        int _8437;
        float _8438;
        vec3 _8439;
        float _8656;
        int _8658;
        mat4 _8659;
        bool _8660;
        float _8661;
        bool _8662;
        bool _8663;
        bool _8664;
        mat4 _8665;
        float _8808;
        bool _8810;
        int _8811;
        float _8816;
        float _8956;
        bool _8958;
        int _8959;
        float _8964;
        vec3 _9104;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _3537 = 2 * radius;
            int _3538 = 4 + _3537;
            bool _3542 = draw.environment.data[_3538].w > 0.0;
            if (_3542)
            {
                toLight = draw.environment.data[_3538].xyz - garnet_varying0;
            }
            else
            {
                toLight = draw.environment.data[_3538].xyz;
            }
            float _3553 = max(length(toLight), 9.9999999747524270787835121154785e-07);
            if (_3542)
            {
                rawIdx = max(1.0 - (_3553 / draw.environment.data[_3538].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _3571 = 5 + _3537;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _8205 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3571].w, dot(-(toLight / vec3(_3553)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _8205 = 1.0;
            }
            float gain = rawIdx * _8205;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_3538].w == 0.0;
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
                    caster = _3542;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_3538].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _9404).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _3658 = slot + 5;
            if (draw.boundShadow.data[_3658].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3658].z == 5.0;
            }
            if (_47)
            {
                mat4 _8632 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _8636 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _8640 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _8647 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _8654 = vec2(float(_8647.x), float(_8647.y));
                do
                {
                    int _8670 = int(draw.cascadeShadow.data[13].x);
                    if (_8670 < 2)
                    {
                        _8656 = 1.0;
                        break;
                    }
                    int _8657 = 0;
                    for (;;)
                    {
                        if (!(_8657 < 3))
                        {
                            _8658 = -1;
                            _8661 = 0.0;
                            break;
                        }
                        if (_8657 >= _8670)
                        {
                            _8658 = -1;
                            _8661 = 0.0;
                            break;
                        }
                        if (_8657 == 0)
                        {
                            _8659 = _8632;
                        }
                        else
                        {
                            if (_8657 == 1)
                            {
                                _8659 = _8636;
                            }
                            else
                            {
                                _8659 = _8640;
                            }
                        }
                        vec4 _8698 = vec4(garnet_varying0, 1.0) * _8659;
                        float _8700 = _8698.w;
                        vec3 _8702 = _8698.xyz / vec3(_8700);
                        if (_8700 > 0.0)
                        {
                            _8660 = abs(_8702.x) <= 1.0;
                        }
                        else
                        {
                            _8660 = false;
                        }
                        if (_8660)
                        {
                            _8662 = abs(_8702.y) <= 1.0;
                        }
                        else
                        {
                            _8662 = false;
                        }
                        if (_8662)
                        {
                            _8663 = _8702.z >= 0.0;
                        }
                        else
                        {
                            _8663 = false;
                        }
                        if (_8663)
                        {
                            _8664 = _8702.z <= 1.0;
                        }
                        else
                        {
                            _8664 = false;
                        }
                        if (_8664)
                        {
                            _8658 = _8657;
                            _8661 = max(abs(_8702.x), abs(_8702.y));
                            break;
                        }
                        _8657++;
                        continue;
                    }
                    if (_8658 < 0)
                    {
                        _8656 = 1.0;
                        break;
                    }
                    float _8750 = draw.cascadeShadow.data[14].z / float(_8670);
                    bool _8752 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_8658 == 0)
                    {
                        _8659 = _8632;
                    }
                    else
                    {
                        if (_8658 == 1)
                        {
                            _8659 = _8636;
                        }
                        else
                        {
                            _8659 = _8640;
                        }
                    }
                    vec4 _8770 = vec4(draw.cascadeShadow.data[14].x + (float(_8658) * _8750), draw.cascadeShadow.data[14].y, _8750, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _8821 = vec4(garnet_varying0, 1.0) * _8659;
                        float _8823 = _8821.w;
                        vec3 _8809 = _8821.xyz / vec3(_8823);
                        if (_8823 <= 0.0)
                        {
                            _8810 = true;
                        }
                        else
                        {
                            _8810 = abs(_8809.x) > 1.0;
                        }
                        if (_8810)
                        {
                            _8810 = true;
                        }
                        else
                        {
                            _8810 = abs(_8809.y) > 1.0;
                        }
                        if (_8810)
                        {
                            _8810 = true;
                        }
                        else
                        {
                            _8810 = _8809.z < 0.0;
                        }
                        if (_8810)
                        {
                            _8810 = true;
                        }
                        else
                        {
                            _8810 = _8809.z > 1.0;
                        }
                        if (_8810)
                        {
                            _8808 = 1.0;
                            break;
                        }
                        vec3 _8859 = _8809;
                        vec2 _8863 = (_8859.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _9393 = _8859;
                        _9393.x = _8863.x;
                        _9393.y = _8863.y;
                        _8809 = _9393;
                        vec2 _8869 = _8770.zw * _8654;
                        if (_8752)
                        {
                            _8811 = 1;
                        }
                        else
                        {
                            _8811 = 0;
                        }
                        int _8874 = -_8811;
                        int _8812 = _8874;
                        float _8813 = 0.0;
                        for (;;)
                        {
                            if (!(_8812 <= _8811))
                            {
                                break;
                            }
                            int _8814 = _8874;
                            for (;;)
                            {
                                if (!(_8814 <= _8811))
                                {
                                    break;
                                }
                                vec2 _8907 = _8770.xy + (clamp((_8809.xy * _8869) + vec2(float(_8814), float(_8812)), vec2(0.5), _8869 - vec2(0.5)) / _8654);
                                float _8909 = _8907.y;
                                _8907.y = mix(_8909, 1.0 - _8909, draw.options.z);
                                if ((_8809.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8907, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8816 = 1.0;
                                }
                                else
                                {
                                    _8816 = 0.0;
                                }
                                _8814++;
                                _8813 += _8816;
                                continue;
                            }
                            _8812++;
                            continue;
                        }
                        float _8940 = _8813;
                        if (_8811 == 1)
                        {
                            _8813 = 9.0;
                        }
                        else
                        {
                            _8813 = 1.0;
                        }
                        _8808 = 1.0 - ((draw.cascadeShadow.data[13].z * _8940) / _8813);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _8660 = (_8658 + 1) < _8670;
                    }
                    else
                    {
                        _8660 = false;
                    }
                    if (_8660)
                    {
                        float _8787 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8661);
                        if (_8787 > 0.0)
                        {
                            int _8791 = _8658 + 1;
                            if (_8791 == 1)
                            {
                                _8665 = _8636;
                            }
                            else
                            {
                                _8665 = _8640;
                            }
                            vec4 _8799 = vec4(draw.cascadeShadow.data[14].x + (float(_8791) * _8750), draw.cascadeShadow.data[14].y, _8750, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _8969 = vec4(garnet_varying0, 1.0) * _8665;
                                float _8971 = _8969.w;
                                vec3 _8957 = _8969.xyz / vec3(_8971);
                                if (_8971 <= 0.0)
                                {
                                    _8958 = true;
                                }
                                else
                                {
                                    _8958 = abs(_8957.x) > 1.0;
                                }
                                if (_8958)
                                {
                                    _8958 = true;
                                }
                                else
                                {
                                    _8958 = abs(_8957.y) > 1.0;
                                }
                                if (_8958)
                                {
                                    _8958 = true;
                                }
                                else
                                {
                                    _8958 = _8957.z < 0.0;
                                }
                                if (_8958)
                                {
                                    _8958 = true;
                                }
                                else
                                {
                                    _8958 = _8957.z > 1.0;
                                }
                                if (_8958)
                                {
                                    _8956 = 1.0;
                                    break;
                                }
                                vec3 _9007 = _8957;
                                vec2 _9011 = (_9007.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _9399 = _9007;
                                _9399.x = _9011.x;
                                _9399.y = _9011.y;
                                _8957 = _9399;
                                vec2 _9017 = _8799.zw * _8654;
                                if (_8752)
                                {
                                    _8959 = 1;
                                }
                                else
                                {
                                    _8959 = 0;
                                }
                                int _9022 = -_8959;
                                int _8960 = _9022;
                                float _8961 = 0.0;
                                for (;;)
                                {
                                    if (!(_8960 <= _8959))
                                    {
                                        break;
                                    }
                                    int _8962 = _9022;
                                    for (;;)
                                    {
                                        if (!(_8962 <= _8959))
                                        {
                                            break;
                                        }
                                        vec2 _9055 = _8799.xy + (clamp((_8957.xy * _9017) + vec2(float(_8962), float(_8960)), vec2(0.5), _9017 - vec2(0.5)) / _8654);
                                        float _9057 = _9055.y;
                                        _9055.y = mix(_9057, 1.0 - _9057, draw.options.z);
                                        if ((_8957.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _9055, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8964 = 1.0;
                                        }
                                        else
                                        {
                                            _8964 = 0.0;
                                        }
                                        _8962++;
                                        _8961 += _8964;
                                        continue;
                                    }
                                    _8960++;
                                    continue;
                                }
                                float _9088 = _8961;
                                if (_8959 == 1)
                                {
                                    _8961 = 9.0;
                                }
                                else
                                {
                                    _8961 = 1.0;
                                }
                                _8956 = 1.0 - ((draw.cascadeShadow.data[13].z * _9088) / _8961);
                                break;
                            } while(false);
                            _8656 = mix(_8808, _8956, _8787);
                            break;
                        }
                    }
                    _8656 = _8808;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8656;
            }
            else
            {
                if (draw.boundShadow.data[_3658].z > 0.0)
                {
                    mat4 _8239 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3692 = slot + 4;
                    uvec2 _8246 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8253 = vec2(float(_8246.x), float(_8246.y));
                    do
                    {
                        vec2 _8268 = draw.boundShadow.data[_3692].zw * _8253;
                        if (draw.boundShadow.data[_3658].z == 2.0)
                        {
                            vec3 _8323 = garnet_varying0 - vec4(_8239[0].w, _8239[1].w, _8239[2].w, _9404).xyz;
                            do
                            {
                                vec3 _8443 = abs(_8323);
                                float _8444 = _8443.x;
                                float _8445 = _8443.y;
                                if (_8444 >= _8445)
                                {
                                    _8436 = _8444 >= _8443.z;
                                }
                                else
                                {
                                    _8436 = false;
                                }
                                if (_8436)
                                {
                                    bool _8490 = _8323.x >= 0.0;
                                    if (_8490)
                                    {
                                        _8437 = 0;
                                    }
                                    else
                                    {
                                        _8437 = 1;
                                    }
                                    if (_8490)
                                    {
                                        _8438 = _8323.z;
                                    }
                                    else
                                    {
                                        _8438 = -_8323.z;
                                    }
                                    _8439 = vec3(_8438, _8323.y, _8444);
                                }
                                else
                                {
                                    float _8454 = _8443.z;
                                    if (_8445 >= _8454)
                                    {
                                        bool _8473 = _8323.y >= 0.0;
                                        if (_8473)
                                        {
                                            _8437 = 2;
                                        }
                                        else
                                        {
                                            _8437 = 3;
                                        }
                                        if (_8473)
                                        {
                                            _8438 = -_8323.z;
                                        }
                                        else
                                        {
                                            _8438 = _8323.z;
                                        }
                                        _8439 = vec3(-_8323.x, _8438, _8445);
                                    }
                                    else
                                    {
                                        bool _8458 = _8323.z >= 0.0;
                                        if (_8458)
                                        {
                                            _8437 = 4;
                                        }
                                        else
                                        {
                                            _8437 = 5;
                                        }
                                        if (_8458)
                                        {
                                            _8438 = -_8323.x;
                                        }
                                        else
                                        {
                                            _8438 = _8323.x;
                                        }
                                        _8439 = vec3(_8438, _8323.y, _8454);
                                    }
                                }
                                vec4 _8564 = vec4(_9404, _9404, _9404, _8239[3].x);
                                float _8505 = _8564.w;
                                vec4 _8583 = vec4(_9404, _9404, _9404, _8239[3].y);
                                float _8507 = _8583.w;
                                if (_8439.z < _8505)
                                {
                                    _8436 = true;
                                }
                                else
                                {
                                    _8436 = _8439.z > _8507;
                                }
                                if (_8436)
                                {
                                    _8435 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _8518 = vec2(1.5, 1.0) / _8268;
                                _8435 = vec3((clamp(((_8439.xy * vec2(0.5, -0.5)) / vec2(_8439.z)) + vec2(0.5), _8518, vec2(1.0) - _8518) + vec2(float(_8437 - 3 * (_8437 / 3)), float(_8437 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_8507 / (_8507 - _8505)) * (1.0 - (_8505 / _8439.z)));
                                break;
                            } while(false);
                            _8256 = _8435;
                            if (_8435.z < 0.0)
                            {
                                _8255 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _8273 = vec4(garnet_varying0, 1.0) * _8239;
                            float _8275 = _8273.w;
                            _8256 = _8273.xyz / vec3(_8275);
                            if (_8275 <= 0.0)
                            {
                                _8257 = true;
                            }
                            else
                            {
                                _8257 = abs(_8256.x) > 1.0;
                            }
                            if (_8257)
                            {
                                _8257 = true;
                            }
                            else
                            {
                                _8257 = abs(_8256.y) > 1.0;
                            }
                            if (_8257)
                            {
                                _8257 = true;
                            }
                            else
                            {
                                _8257 = _8256.z < 0.0;
                            }
                            if (_8257)
                            {
                                _8257 = true;
                            }
                            else
                            {
                                _8257 = _8256.z > 1.0;
                            }
                            if (_8257)
                            {
                                _8255 = 1.0;
                                break;
                            }
                            vec3 _8311 = _8256;
                            vec2 _8315 = (_8311.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _9375 = _8311;
                            _9375.x = _8315.x;
                            _9375.y = _8315.y;
                            _8256 = _9375;
                        }
                        if (draw.boundShadow.data[_3658].z == 3.0)
                        {
                            _8258 = 1;
                        }
                        else
                        {
                            _8258 = 0;
                        }
                        int _8335 = -_8258;
                        int _8259 = _8335;
                        float _8260 = 0.0;
                        for (;;)
                        {
                            if (!(_8259 <= _8258))
                            {
                                break;
                            }
                            int _8261 = _8335;
                            for (;;)
                            {
                                if (!(_8261 <= _8258))
                                {
                                    break;
                                }
                                vec2 _8368 = draw.boundShadow.data[_3692].xy + (clamp((_8256.xy * _8268) + vec2(float(_8261), float(_8259)), vec2(0.5), _8268 - vec2(0.5)) / _8253);
                                float _8370 = _8368.y;
                                _8368.y = mix(_8370, 1.0 - _8370, draw.options.z);
                                if ((_8256.z - draw.boundShadow.data[_3658].x) > dot(textureLod(garnet_sampler1, _8368, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8263 = 1.0;
                                }
                                else
                                {
                                    _8263 = 0.0;
                                }
                                _8261++;
                                _8260 += _8263;
                                continue;
                            }
                            _8259++;
                            continue;
                        }
                        float _8403 = _8260;
                        if (_8258 == 1)
                        {
                            _8260 = 9.0;
                        }
                        else
                        {
                            _8260 = 1.0;
                        }
                        _8255 = 1.0 - ((draw.boundShadow.data[_3658].y * _8403) / _8260);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8255;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_3571].xyz * gain) * gain) * occlusion_1;
            vec3 direction = toLight / vec3(_3553);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _9109 = max(dot(normal, direction), 0.0);
                    if (_9109 <= 0.0)
                    {
                        _9104 = vec3(0.0);
                        break;
                    }
                    float _9114 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _9115 = eye + direction;
                    vec3 _9119 = _9115 * inversesqrt(max(dot(_9115, _9115), 9.9999999747524270787835121154785e-07));
                    float _9121 = max(dot(normal, _9119), 0.0);
                    float _9124 = max(roughness, 0.0900000035762786865234375);
                    float _9127 = ((_9124 * _9124) * _9124) * _9124;
                    float _9131 = ((_9121 * _9121) * (_9127 - 1.0)) + 1.0;
                    float _9136 = 1.0 - _9127;
                    vec3 _9150 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _9155 = _9150 + ((vec3(1.0) - _9150) * pow(1.0 - clamp(dot(eye, _9119), 0.0, 1.0), 5.0));
                    _9104 = (((((vec3(1.0) - _9155) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9155 * (_9127 / ((3.1415927410125732421875 * _9131) * _9131))) * (0.5 / max((_9109 * sqrt(((_9114 * _9114) * _9136) + _9127)) + (_9114 * sqrt(((_9109 * _9109) * _9136) + _9127)), 9.9999997473787516355514526367188e-06)))) * _9109;
                    break;
                } while(false);
                reflected += (radiance * _9104);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4053 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_4053 > 0)
        {
            int _4078 = max(int(vec2(_9404, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _4089 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _4094 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _4099 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_4099))), 0, _4099 - 1) * (_4089 * _4094)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_4094))), 0, _4094 - 1) * _4089)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_4089))), 0, _4089 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_9404, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _4187 = y;
                y = min(int(texelFetch(garnet_sampler15, ivec2(0, _4187), 0).x + 0.5), 64);
                x = _4187;
            }
            else
            {
                y = _4053;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            vec3 light_1;
            float _9196;
            vec3 _9209;
            for (;;)
            {
                bool _258_ladder_break = false;
                do
                {
                    if (!(k < 248))
                    {
                        _258_ladder_break = true;
                        break;
                    }
                    if (k >= y)
                    {
                        _258_ladder_break = true;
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
                            directionalShadow = e_1 >= _4053;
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
                        row = (_4078 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(0, row), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(1, row), 0);
                    vec4 _sampled_7 = texelFetch(garnet_sampler12, ivec2(2, row), 0);
                    float _4296 = _sampled_5.w;
                    bool _4297 = _4296 > 0.0;
                    if (_4297)
                    {
                        toLight = _sampled_5.xyz - garnet_varying0;
                    }
                    else
                    {
                        toLight = _sampled_5.xyz;
                    }
                    float _4308 = max(length(toLight), 9.9999999747524270787835121154785e-07);
                    if (_4297)
                    {
                        directionalShadow = _4308 >= _4296;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_4297)
                    {
                        rawIdx = max(1.0 - (_4308 / _4296), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    vec3 direction_1 = toLight / vec3(_4308);
                    vec3 _4329 = _sampled_7.xyz;
                    if (dot(_4329, _4329) > 0.0)
                    {
                        _9196 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _4329));
                    }
                    else
                    {
                        _9196 = 1.0;
                    }
                    float gain_1 = rawIdx * _9196;
                    vec3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _9214 = max(dot(normal, direction_1), 0.0);
                            if (_9214 <= 0.0)
                            {
                                _9209 = vec3(0.0);
                                break;
                            }
                            float _9219 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _9220 = eye + direction_1;
                            vec3 _9224 = _9220 * inversesqrt(max(dot(_9220, _9220), 9.9999999747524270787835121154785e-07));
                            float _9226 = max(dot(normal, _9224), 0.0);
                            float _9229 = max(roughness, 0.0900000035762786865234375);
                            float _9232 = ((_9229 * _9229) * _9229) * _9229;
                            float _9236 = ((_9226 * _9226) * (_9232 - 1.0)) + 1.0;
                            float _9241 = 1.0 - _9232;
                            vec3 _9255 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _9260 = _9255 + ((vec3(1.0) - _9255) * pow(1.0 - clamp(dot(eye, _9224), 0.0, 1.0), 5.0));
                            _9209 = (((((vec3(1.0) - _9260) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_9260 * (_9232 / ((3.1415927410125732421875 * _9236) * _9236))) * (0.5 / max((_9214 * sqrt(((_9219 * _9219) * _9241) + _9232)) + (_9219 * sqrt(((_9214 * _9214) * _9241) + _9232)), 9.9999997473787516355514526367188e-06)))) * _9214;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _9209);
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
                if (_258_ladder_break)
                {
                    break;
                }
                k++;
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
        vec3 _4425 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _312_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _312_ladder_break = true;
                        break;
                    }
                    int _4440 = 2 * radius;
                    int _4441 = 4 + _4440;
                    if (draw.environment.data[_4441].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_4441].xyz;
                    }
                    float _4479 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _4440].xyz * draw.environment.data[3].y) * (1.0 - _4479)) / vec3(pow(max((1.0 + _4479) - ((2.0 * draw.environment.data[3].z) * dot(_4425, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _312_ladder_break = true;
                    break;
                } while(false);
                if (_312_ladder_break)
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
        vec3 _4532 = mix(mix(toLight, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _4532, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_4532 * alpha, alpha);
        break;
    } while(false);
}

