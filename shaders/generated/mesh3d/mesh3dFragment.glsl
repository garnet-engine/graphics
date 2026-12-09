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

float _11181;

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
    bool _5975 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _11041 = garnet_varying2;
        vec2 _11042 = garnet_varying5;
        vec2 _11043 = garnet_varying6;
        vec2 _11044 = garnet_varying7;
        vec2 _5495;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5495 = _11044;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5495 = _11043;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5495 = _11042;
                break;
            }
            _5495 = _11041;
            break;
        } while(false);
        vec3 _5521 = vec3(_5495, 1.0);
        float _5525 = dot(draw.uvU.xyz, _5521);
        float _5529 = dot(draw.uvV.xyz, _5521);
        vec2 _5518;
        if (draw.options.y > 0.0)
        {
            _5518 = vec2(_5525, 1.0 - _5529);
        }
        else
        {
            _5518 = vec2(_5525, _5529);
        }
        vec4 _sampled = texture(garnet_sampler0, _5518);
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
            vec3 _545 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _551 = _545.xy - (_545.yz * vec2(0.0039215688593685626983642578125));
            vec3 _11103 = _545;
            _11103.x = _551.x;
            _11103.y = _551.y;
            entryPointParam_mesh3dFragment = vec4(_11103, 1.0);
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
            uvec2 _5547 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_5547.x), float(_5547.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _695 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _695.y = _695.y * draw.sceneDepthParams.w;
                vec4 _709 = vec4(_695, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_709.xyz / vec3(_709.w)) - garnet_varying0));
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
            vec4 _11109 = texel;
            _11109.x = geomNormal.x;
            _11109.y = geomNormal.y;
            _11109.z = geomNormal.z;
            texel = _11109;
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
            float _5573 = abs(draw.mapFlags.x) - 1.0;
            vec2 _11049 = garnet_varying2;
            vec2 _11050 = garnet_varying5;
            vec2 _11051 = garnet_varying6;
            vec2 _11052 = garnet_varying7;
            vec2 _5575;
            do
            {
                if (_5573 > 2.5)
                {
                    _5575 = _11052;
                    break;
                }
                if (_5573 > 1.5)
                {
                    _5575 = _11051;
                    break;
                }
                if (_5573 > 0.5)
                {
                    _5575 = _11050;
                    break;
                }
                _5575 = _11049;
                break;
            } while(false);
            vec2 _5598;
            if (draw.mapFlags.x < 0.0)
            {
                _5598 = vec2(_5575.x, 1.0 - _5575.y);
            }
            else
            {
                _5598 = _5575;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _5598);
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
            float _5613 = abs(draw.mapFlags.y) - 1.0;
            vec2 _11057 = garnet_varying2;
            vec2 _11058 = garnet_varying5;
            vec2 _11059 = garnet_varying6;
            vec2 _11060 = garnet_varying7;
            vec2 _5615;
            do
            {
                if (_5613 > 2.5)
                {
                    _5615 = _11060;
                    break;
                }
                if (_5613 > 1.5)
                {
                    _5615 = _11059;
                    break;
                }
                if (_5613 > 0.5)
                {
                    _5615 = _11058;
                    break;
                }
                _5615 = _11057;
                break;
            } while(false);
            vec2 _5638;
            if (draw.mapFlags.y < 0.0)
            {
                _5638 = vec2(_5615.x, 1.0 - _5615.y);
            }
            else
            {
                _5638 = _5615;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _5638);
            vec3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                vec3 _5747;
                do
                {
                    vec3 _5756 = garnet_varying8.xyz - (geomNormal * dot(geomNormal, garnet_varying8.xyz));
                    float _5757 = dot(_5756, _5756);
                    if (_5757 < 9.9999999600419720025001879548654e-13)
                    {
                        _5747 = geomNormal;
                        break;
                    }
                    vec3 _5762 = _5756 * inversesqrt(_5757);
                    float _5748;
                    if (garnet_varying8.w < 0.0)
                    {
                        _5748 = -1.0;
                    }
                    else
                    {
                        _5748 = 1.0;
                    }
                    vec3 _5773 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5783 = ((_5762 * (_5773.x * draw.physical.w)) + ((cross(geomNormal, _5762) * _5748) * (_5773.y * draw.physical.w))) + (geomNormal * _5773.z);
                    vec3 _5749;
                    if (dot(_5783, _5783) > 9.9999999600419720025001879548654e-13)
                    {
                        _5749 = normalize(_5783);
                    }
                    else
                    {
                        _5749 = geomNormal;
                    }
                    _5747 = _5749;
                    break;
                } while(false);
                normal = _5747;
            }
            else
            {
                vec3 _5652 = dFdx(garnet_varying0);
                vec3 _5658 = dFdy(garnet_varying0);
                vec2 _5661 = dFdx(_5615);
                vec2 _5667 = dFdy(_5615);
                vec3 _5669;
                do
                {
                    float _5675 = _5661.x;
                    float _5676 = _5667.y;
                    float _5678 = _5661.y;
                    float _5679 = _5667.x;
                    float _5681 = (_5675 * _5676) - (_5678 * _5679);
                    if (abs(_5681) < 9.999999717180685365747194737196e-10)
                    {
                        _5669 = geomNormal;
                        break;
                    }
                    float _5734;
                    if (_5681 > 0.0)
                    {
                        _5734 = 1.0;
                    }
                    else
                    {
                        if (_5681 < 0.0)
                        {
                            _5734 = -1.0;
                        }
                        else
                        {
                            _5734 = 0.0;
                        }
                    }
                    vec3 _5690 = ((_5652 * _5676) - (_5658 * _5678)) * _5734;
                    vec3 _5693 = _5690 - (geomNormal * dot(geomNormal, _5690));
                    float _5694 = dot(_5693, _5693);
                    if (_5694 < 9.9999999600419720025001879548654e-13)
                    {
                        _5669 = geomNormal;
                        break;
                    }
                    vec3 _5699 = _5693 * inversesqrt(_5694);
                    vec3 _5700 = cross(geomNormal, _5699);
                    float _5670;
                    if (dot(_5700, ((_5658 * _5675) - (_5652 * _5679)) * _5734) < 0.0)
                    {
                        _5670 = -1.0;
                    }
                    else
                    {
                        _5670 = 1.0;
                    }
                    vec3 _5714 = (encoded * 2.0) - vec3(1.0);
                    vec3 _5724 = ((_5699 * (_5714.x * draw.physical.w)) + ((_5700 * _5670) * (_5714.y * draw.physical.w))) + (geomNormal * _5714.z);
                    vec3 _5671;
                    if (dot(_5724, _5724) > 9.9999999600419720025001879548654e-13)
                    {
                        _5671 = normalize(_5724);
                    }
                    else
                    {
                        _5671 = geomNormal;
                    }
                    _5669 = _5671;
                    break;
                } while(false);
                normal = _5669;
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
            float _5796 = abs(draw.mapFlags.z) - 1.0;
            vec2 _11065 = garnet_varying2;
            vec2 _11066 = garnet_varying5;
            vec2 _11067 = garnet_varying6;
            vec2 _11068 = garnet_varying7;
            vec2 _5798;
            do
            {
                if (_5796 > 2.5)
                {
                    _5798 = _11068;
                    break;
                }
                if (_5796 > 1.5)
                {
                    _5798 = _11067;
                    break;
                }
                if (_5796 > 0.5)
                {
                    _5798 = _11066;
                    break;
                }
                _5798 = _11065;
                break;
            } while(false);
            vec2 _5821;
            if (draw.mapFlags.z < 0.0)
            {
                _5821 = vec2(_5798.x, 1.0 - _5798.y);
            }
            else
            {
                _5821 = _5798;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _5821).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5836 = abs(draw.mapFlags.w) - 1.0;
            vec2 _11073 = garnet_varying2;
            vec2 _11074 = garnet_varying5;
            vec2 _11075 = garnet_varying6;
            vec2 _11076 = garnet_varying7;
            vec2 _5838;
            do
            {
                if (_5836 > 2.5)
                {
                    _5838 = _11076;
                    break;
                }
                if (_5836 > 1.5)
                {
                    _5838 = _11075;
                    break;
                }
                if (_5836 > 0.5)
                {
                    _5838 = _11074;
                    break;
                }
                _5838 = _11073;
                break;
            } while(false);
            vec2 _5861;
            if (draw.mapFlags.w < 0.0)
            {
                _5861 = vec2(_5838.x, 1.0 - _5838.y);
            }
            else
            {
                _5861 = _5838;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _5861).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _5874;
            do
            {
                if (debugView == 1)
                {
                    _5874 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5874 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5874 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5905 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5874 = vec4(_5905, _5905, _5905, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5874 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _5966 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5970 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5974 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _5975 = false;
                int _5976;
                do
                {
                    int _5987 = int(draw.cascadeShadow.data[13].x);
                    if (_5987 < 2)
                    {
                        _5975 = true;
                        _5976 = -1;
                        break;
                    }
                    int _5977 = 0;
                    mat4 _5978;
                    bool _5979;
                    bool _5980;
                    bool _5981;
                    bool _5982;
                    for (;;)
                    {
                        if (!(_5977 < 3))
                        {
                            break;
                        }
                        if (_5977 >= _5987)
                        {
                            break;
                        }
                        if (_5977 == 0)
                        {
                            _5978 = _5966;
                        }
                        else
                        {
                            if (_5977 == 1)
                            {
                                _5978 = _5970;
                            }
                            else
                            {
                                _5978 = _5974;
                            }
                        }
                        vec4 _6015 = vec4(garnet_varying0, 1.0) * _5978;
                        float _6017 = _6015.w;
                        vec3 _6019 = _6015.xyz / vec3(_6017);
                        if (_6017 > 0.0)
                        {
                            _5979 = abs(_6019.x) <= 1.0;
                        }
                        else
                        {
                            _5979 = false;
                        }
                        if (_5979)
                        {
                            _5980 = abs(_6019.y) <= 1.0;
                        }
                        else
                        {
                            _5980 = false;
                        }
                        if (_5980)
                        {
                            _5981 = _6019.z >= 0.0;
                        }
                        else
                        {
                            _5981 = false;
                        }
                        if (_5981)
                        {
                            _5982 = _6019.z <= 1.0;
                        }
                        else
                        {
                            _5982 = false;
                        }
                        if (_5982)
                        {
                            _5975 = true;
                            _5976 = _5977;
                            break;
                        }
                        _5977++;
                        continue;
                    }
                    if (_5975)
                    {
                        break;
                    }
                    _5975 = true;
                    _5976 = -1;
                    break;
                } while(false);
                vec3 _5875;
                if (_5976 == 0)
                {
                    _5875 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_5976 == 1)
                    {
                        _5875 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_5976 == 2)
                        {
                            _5875 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5875 = vec3(0.5);
                        }
                    }
                }
                _5874 = vec4(_5875 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5874;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _6063 = normal * normal;
        vec3 _6060;
        if (normal.x >= 0.0)
        {
            _6060 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6060 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _6070 = _6060;
        if (normal.y >= 0.0)
        {
            _6060 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6060 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _6078 = _6060;
        if (normal.z >= 0.0)
        {
            _6060 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6060 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _11081 = garnet_varying2;
            vec2 _11082 = garnet_varying5;
            vec2 _11083 = garnet_varying6;
            vec2 _11084 = garnet_varying7;
            float _7164 = abs(draw.lightmap.x) - 1.0;
            vec2 _7166;
            do
            {
                if (_7164 > 2.5)
                {
                    _7166 = _11084;
                    break;
                }
                if (_7164 > 1.5)
                {
                    _7166 = _11083;
                    break;
                }
                if (_7164 > 0.5)
                {
                    _7166 = _11082;
                    break;
                }
                _7166 = _11081;
                break;
            } while(false);
            vec2 _7150 = (_7166 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _7189;
            if (draw.lightmap.x < 0.0)
            {
                _7189 = vec2(_7150.x, 1.0 - _7150.y);
            }
            else
            {
                _7189 = _7150;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _7189).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6120 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6124 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6133 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6135 = _6120 - 1;
                int _6137 = _6124 - 1;
                vec3 _6140 = clamp((garnet_varying0 - draw.probeBoundsMin.xyz) / max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, vec3(9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0)) * vec3(float(_6133), float(_6135), float(_6137));
                int _6144 = clamp(int(floor(_6140.x)), 0, _6133);
                int _6148 = clamp(int(floor(_6140.y)), 0, _6135);
                int _6152 = clamp(int(floor(_6140.z)), 0, _6137);
                int _6154 = min((_6144 + 1), _6133);
                int _6156 = min((_6148 + 1), _6135);
                int _6158 = min((_6152 + 1), _6137);
                vec3 _6163 = _6140 - vec3(float(_6144), float(_6148), float(_6152));
                int _6189 = (_6152 * _6120) + _6148;
                int _6185;
                if (draw.probeGrid.z > 0.5)
                {
                    _6185 = ((_6120 * _6124) - 1) - _6189;
                }
                else
                {
                    _6185 = _6189;
                }
                int _6197 = _6144 * 7;
                vec4 _6202 = texelFetch(garnet_sampler11, ivec2(_6197, _6185), 0);
                vec4 _6209 = texelFetch(garnet_sampler11, ivec2(_6197 + 1, _6185), 0);
                vec4 _6216 = texelFetch(garnet_sampler11, ivec2(_6197 + 2, _6185), 0);
                vec4 _6223 = texelFetch(garnet_sampler11, ivec2(_6197 + 3, _6185), 0);
                vec4 _6230 = texelFetch(garnet_sampler11, ivec2(_6197 + 4, _6185), 0);
                vec4 _6237 = texelFetch(garnet_sampler11, ivec2(_6197 + 5, _6185), 0);
                float _6273 = 1.09254801273345947265625 * normal.x;
                vec3 _6303 = max(((((((((_6202.xyz * 0.2820949852466583251953125) + (vec3(_6202.w, _6209.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6209.zw, _6216.x) * (0.48860299587249755859375 * normal.z))) + (_6216.yzw * (0.48860299587249755859375 * normal.x))) + (_6223.xyz * (_6273 * normal.y))) + (vec3(_6223.w, _6230.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6230.zw, _6237.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6237.yzw * (_6273 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6197 + 6, _6185), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6308 = (_6152 * _6120) + _6148;
                int _6304;
                if (draw.probeGrid.z > 0.5)
                {
                    _6304 = ((_6120 * _6124) - 1) - _6308;
                }
                else
                {
                    _6304 = _6308;
                }
                int _6316 = _6154 * 7;
                vec4 _6321 = texelFetch(garnet_sampler11, ivec2(_6316, _6304), 0);
                vec4 _6328 = texelFetch(garnet_sampler11, ivec2(_6316 + 1, _6304), 0);
                vec4 _6335 = texelFetch(garnet_sampler11, ivec2(_6316 + 2, _6304), 0);
                vec4 _6342 = texelFetch(garnet_sampler11, ivec2(_6316 + 3, _6304), 0);
                vec4 _6349 = texelFetch(garnet_sampler11, ivec2(_6316 + 4, _6304), 0);
                vec4 _6356 = texelFetch(garnet_sampler11, ivec2(_6316 + 5, _6304), 0);
                float _6392 = 1.09254801273345947265625 * normal.x;
                vec3 _6422 = max(((((((((_6321.xyz * 0.2820949852466583251953125) + (vec3(_6321.w, _6328.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6328.zw, _6335.x) * (0.48860299587249755859375 * normal.z))) + (_6335.yzw * (0.48860299587249755859375 * normal.x))) + (_6342.xyz * (_6392 * normal.y))) + (vec3(_6342.w, _6349.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6349.zw, _6356.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6356.yzw * (_6392 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6316 + 6, _6304), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6427 = (_6152 * _6120) + _6156;
                int _6423;
                if (draw.probeGrid.z > 0.5)
                {
                    _6423 = ((_6120 * _6124) - 1) - _6427;
                }
                else
                {
                    _6423 = _6427;
                }
                int _6435 = _6144 * 7;
                vec4 _6440 = texelFetch(garnet_sampler11, ivec2(_6435, _6423), 0);
                vec4 _6447 = texelFetch(garnet_sampler11, ivec2(_6435 + 1, _6423), 0);
                vec4 _6454 = texelFetch(garnet_sampler11, ivec2(_6435 + 2, _6423), 0);
                vec4 _6461 = texelFetch(garnet_sampler11, ivec2(_6435 + 3, _6423), 0);
                vec4 _6468 = texelFetch(garnet_sampler11, ivec2(_6435 + 4, _6423), 0);
                vec4 _6475 = texelFetch(garnet_sampler11, ivec2(_6435 + 5, _6423), 0);
                float _6511 = 1.09254801273345947265625 * normal.x;
                vec3 _6541 = max(((((((((_6440.xyz * 0.2820949852466583251953125) + (vec3(_6440.w, _6447.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6447.zw, _6454.x) * (0.48860299587249755859375 * normal.z))) + (_6454.yzw * (0.48860299587249755859375 * normal.x))) + (_6461.xyz * (_6511 * normal.y))) + (vec3(_6461.w, _6468.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6468.zw, _6475.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6475.yzw * (_6511 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6435 + 6, _6423), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6546 = (_6152 * _6120) + _6156;
                int _6542;
                if (draw.probeGrid.z > 0.5)
                {
                    _6542 = ((_6120 * _6124) - 1) - _6546;
                }
                else
                {
                    _6542 = _6546;
                }
                int _6554 = _6154 * 7;
                vec4 _6559 = texelFetch(garnet_sampler11, ivec2(_6554, _6542), 0);
                vec4 _6566 = texelFetch(garnet_sampler11, ivec2(_6554 + 1, _6542), 0);
                vec4 _6573 = texelFetch(garnet_sampler11, ivec2(_6554 + 2, _6542), 0);
                vec4 _6580 = texelFetch(garnet_sampler11, ivec2(_6554 + 3, _6542), 0);
                vec4 _6587 = texelFetch(garnet_sampler11, ivec2(_6554 + 4, _6542), 0);
                vec4 _6594 = texelFetch(garnet_sampler11, ivec2(_6554 + 5, _6542), 0);
                float _6630 = 1.09254801273345947265625 * normal.x;
                vec3 _6660 = max(((((((((_6559.xyz * 0.2820949852466583251953125) + (vec3(_6559.w, _6566.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6566.zw, _6573.x) * (0.48860299587249755859375 * normal.z))) + (_6573.yzw * (0.48860299587249755859375 * normal.x))) + (_6580.xyz * (_6630 * normal.y))) + (vec3(_6580.w, _6587.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6587.zw, _6594.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6594.yzw * (_6630 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6554 + 6, _6542), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6665 = (_6158 * _6120) + _6148;
                int _6661;
                if (draw.probeGrid.z > 0.5)
                {
                    _6661 = ((_6120 * _6124) - 1) - _6665;
                }
                else
                {
                    _6661 = _6665;
                }
                int _6673 = _6144 * 7;
                vec4 _6678 = texelFetch(garnet_sampler11, ivec2(_6673, _6661), 0);
                vec4 _6685 = texelFetch(garnet_sampler11, ivec2(_6673 + 1, _6661), 0);
                vec4 _6692 = texelFetch(garnet_sampler11, ivec2(_6673 + 2, _6661), 0);
                vec4 _6699 = texelFetch(garnet_sampler11, ivec2(_6673 + 3, _6661), 0);
                vec4 _6706 = texelFetch(garnet_sampler11, ivec2(_6673 + 4, _6661), 0);
                vec4 _6713 = texelFetch(garnet_sampler11, ivec2(_6673 + 5, _6661), 0);
                float _6749 = 1.09254801273345947265625 * normal.x;
                vec3 _6779 = max(((((((((_6678.xyz * 0.2820949852466583251953125) + (vec3(_6678.w, _6685.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6685.zw, _6692.x) * (0.48860299587249755859375 * normal.z))) + (_6692.yzw * (0.48860299587249755859375 * normal.x))) + (_6699.xyz * (_6749 * normal.y))) + (vec3(_6699.w, _6706.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6706.zw, _6713.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6713.yzw * (_6749 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6673 + 6, _6661), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6784 = (_6158 * _6120) + _6148;
                int _6780;
                if (draw.probeGrid.z > 0.5)
                {
                    _6780 = ((_6120 * _6124) - 1) - _6784;
                }
                else
                {
                    _6780 = _6784;
                }
                int _6792 = _6154 * 7;
                vec4 _6797 = texelFetch(garnet_sampler11, ivec2(_6792, _6780), 0);
                vec4 _6804 = texelFetch(garnet_sampler11, ivec2(_6792 + 1, _6780), 0);
                vec4 _6811 = texelFetch(garnet_sampler11, ivec2(_6792 + 2, _6780), 0);
                vec4 _6818 = texelFetch(garnet_sampler11, ivec2(_6792 + 3, _6780), 0);
                vec4 _6825 = texelFetch(garnet_sampler11, ivec2(_6792 + 4, _6780), 0);
                vec4 _6832 = texelFetch(garnet_sampler11, ivec2(_6792 + 5, _6780), 0);
                float _6868 = 1.09254801273345947265625 * normal.x;
                vec3 _6898 = max(((((((((_6797.xyz * 0.2820949852466583251953125) + (vec3(_6797.w, _6804.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6804.zw, _6811.x) * (0.48860299587249755859375 * normal.z))) + (_6811.yzw * (0.48860299587249755859375 * normal.x))) + (_6818.xyz * (_6868 * normal.y))) + (vec3(_6818.w, _6825.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6825.zw, _6832.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6832.yzw * (_6868 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6792 + 6, _6780), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _6903 = (_6158 * _6120) + _6156;
                int _6899;
                if (draw.probeGrid.z > 0.5)
                {
                    _6899 = ((_6120 * _6124) - 1) - _6903;
                }
                else
                {
                    _6899 = _6903;
                }
                int _6911 = _6144 * 7;
                vec4 _6916 = texelFetch(garnet_sampler11, ivec2(_6911, _6899), 0);
                vec4 _6923 = texelFetch(garnet_sampler11, ivec2(_6911 + 1, _6899), 0);
                vec4 _6930 = texelFetch(garnet_sampler11, ivec2(_6911 + 2, _6899), 0);
                vec4 _6937 = texelFetch(garnet_sampler11, ivec2(_6911 + 3, _6899), 0);
                vec4 _6944 = texelFetch(garnet_sampler11, ivec2(_6911 + 4, _6899), 0);
                vec4 _6951 = texelFetch(garnet_sampler11, ivec2(_6911 + 5, _6899), 0);
                float _6987 = 1.09254801273345947265625 * normal.x;
                vec3 _7017 = max(((((((((_6916.xyz * 0.2820949852466583251953125) + (vec3(_6916.w, _6923.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_6923.zw, _6930.x) * (0.48860299587249755859375 * normal.z))) + (_6930.yzw * (0.48860299587249755859375 * normal.x))) + (_6937.xyz * (_6987 * normal.y))) + (vec3(_6937.w, _6944.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_6944.zw, _6951.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6951.yzw * (_6987 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_6911 + 6, _6899), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                int _7022 = (_6158 * _6120) + _6156;
                int _7018;
                if (draw.probeGrid.z > 0.5)
                {
                    _7018 = ((_6120 * _6124) - 1) - _7022;
                }
                else
                {
                    _7018 = _7022;
                }
                int _7030 = _6154 * 7;
                vec4 _7035 = texelFetch(garnet_sampler11, ivec2(_7030, _7018), 0);
                vec4 _7042 = texelFetch(garnet_sampler11, ivec2(_7030 + 1, _7018), 0);
                vec4 _7049 = texelFetch(garnet_sampler11, ivec2(_7030 + 2, _7018), 0);
                vec4 _7056 = texelFetch(garnet_sampler11, ivec2(_7030 + 3, _7018), 0);
                vec4 _7063 = texelFetch(garnet_sampler11, ivec2(_7030 + 4, _7018), 0);
                vec4 _7070 = texelFetch(garnet_sampler11, ivec2(_7030 + 5, _7018), 0);
                float _7106 = 1.09254801273345947265625 * normal.x;
                vec3 _7136 = max(((((((((_7035.xyz * 0.2820949852466583251953125) + (vec3(_7035.w, _7042.xy) * (0.48860299587249755859375 * normal.y))) + (vec3(_7042.zw, _7049.x) * (0.48860299587249755859375 * normal.z))) + (_7049.yzw * (0.48860299587249755859375 * normal.x))) + (_7056.xyz * (_7106 * normal.y))) + (vec3(_7056.w, _7063.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (vec3(_7063.zw, _7070.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7070.yzw * (_7106 * normal.z))) + (texelFetch(garnet_sampler11, ivec2(_7030 + 6, _7018), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), vec3(0.0));
                vec3 _6173 = vec3(_6163.x);
                vec3 _6179 = vec3(_6163.y);
                probe = mix(mix(mix(_6303, _6422, _6173), mix(_6541, _6660, _6173), _6179), mix(mix(_6779, _6898, _6173), mix(_7017, _7136, _6173), _6179), vec3(_6163.z));
            }
            else
            {
                probe = ((_6070 * _6063.x) + (_6078 * _6063.y)) + (_6060 * _6063.z);
            }
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        vec3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _7365;
                do
                {
                    vec3 _7371 = min(garnet_varying0 - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - garnet_varying0);
                    float _7376 = min(min(_7371.x, _7371.y), _7371.z);
                    if (_7376 <= 0.0)
                    {
                        _7365 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7365 = 1.0;
                        break;
                    }
                    _7365 = clamp(_7376 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7365 > 0.0)
                {
                    uvec2 _7393 = uvec2(textureSize(garnet_sampler14, 0));
                    vec2 _7400 = vec2(float(_7393.x), float(_7393.y));
                    vec3 _7401;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7401 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7401 = normal;
                    }
                    vec3 _7402;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        vec3 _7482;
                        do
                        {
                            float _7483;
                            if (abs(_7401.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7401.x < 0.0)
                                {
                                    _7483 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7483 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7483 = _7401.x;
                            }
                            float _7484;
                            if (abs(_7401.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7401.y < 0.0)
                                {
                                    _7484 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7484 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7484 = _7401.y;
                            }
                            float _7485;
                            if (abs(_7401.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7401.z < 0.0)
                                {
                                    _7485 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7485 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7485 = _7401.z;
                            }
                            vec3 _7523 = vec3(_7483, _7484, _7485);
                            vec3 _7528 = max((draw.reflectionBoundsMin.xyz - garnet_varying0) / _7523, (draw.reflectionBoundsMax.xyz - garnet_varying0) / _7523);
                            float _7533 = min(min(_7528.x, _7528.y), _7528.z);
                            if (_7533 <= 0.0)
                            {
                                _7482 = _7401;
                                break;
                            }
                            vec3 _7539 = (garnet_varying0 + (_7401 * _7533)) - draw.reflectionOrigin.xyz;
                            vec3 _7486;
                            if (dot(_7539, _7539) > 1.0000000133514319600180897396058e-10)
                            {
                                _7486 = normalize(_7539);
                            }
                            else
                            {
                                _7486 = _7401;
                            }
                            _7482 = _7486;
                            break;
                        } while(false);
                        _7402 = _7482;
                    }
                    else
                    {
                        _7402 = _7401;
                    }
                    vec3 _7403;
                    if (abs(_7402.y) < 0.89999997615814208984375)
                    {
                        _7403 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7403 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7435 = normalize(cross(_7403, _7402));
                    float _7438 = roughness * roughness;
                    vec2 _7549;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7583 = abs(_7402);
                        float _7584 = _7583.x;
                        float _7585 = _7583.y;
                        bool _7577;
                        if (_7584 >= _7585)
                        {
                            _7577 = _7584 >= _7583.z;
                        }
                        else
                        {
                            _7577 = false;
                        }
                        int _7578;
                        float _7579;
                        vec2 _7580;
                        if (_7577)
                        {
                            bool _7636 = _7402.x >= 0.0;
                            if (_7636)
                            {
                                _7578 = 0;
                            }
                            else
                            {
                                _7578 = 1;
                            }
                            if (_7636)
                            {
                                _7579 = -_7402.z;
                            }
                            else
                            {
                                _7579 = _7402.z;
                            }
                            _7580 = vec2(_7579, -_7402.y) / vec2(max(_7584, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7594 = _7583.z;
                            if (_7585 >= _7594)
                            {
                                bool _7617 = _7402.y >= 0.0;
                                if (_7617)
                                {
                                    _7578 = 2;
                                }
                                else
                                {
                                    _7578 = 3;
                                }
                                if (_7617)
                                {
                                    _7579 = _7402.z;
                                }
                                else
                                {
                                    _7579 = -_7402.z;
                                }
                                _7580 = vec2(_7402.x, _7579) / vec2(max(_7585, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7598 = _7402.z >= 0.0;
                                if (_7598)
                                {
                                    _7578 = 4;
                                }
                                else
                                {
                                    _7578 = 5;
                                }
                                if (_7598)
                                {
                                    _7579 = _7402.x;
                                }
                                else
                                {
                                    _7579 = -_7402.x;
                                }
                                _7580 = vec2(_7579, -_7402.y) / vec2(max(_7594, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7656 = vec2(0.5) / max(_7400 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7672 = (clamp((_7580 * 0.5) + vec2(0.5), _7656, vec2(1.0) - _7656) + vec2(float(_7578 - 3 * (_7578 / 3)), float(_7578 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7674 = _7672.y;
                        _7549 = vec2(_7672.x, mix(_7674, 1.0 - _7674, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7573 = acos(clamp(_7402.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7549 = vec2(fract(atan(_7402.z, _7402.x) * 0.15915493667125701904296875), mix(_7573, 1.0 - _7573, draw.clusterDepthParams.w));
                    }
                    vec3 _7441 = _7435 * _7438;
                    vec3 _7444 = normalize(_7402 + _7441);
                    vec2 _7678;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7712 = abs(_7444);
                        float _7713 = _7712.x;
                        float _7714 = _7712.y;
                        bool _7706;
                        if (_7713 >= _7714)
                        {
                            _7706 = _7713 >= _7712.z;
                        }
                        else
                        {
                            _7706 = false;
                        }
                        int _7707;
                        float _7708;
                        vec2 _7709;
                        if (_7706)
                        {
                            bool _7765 = _7444.x >= 0.0;
                            if (_7765)
                            {
                                _7707 = 0;
                            }
                            else
                            {
                                _7707 = 1;
                            }
                            if (_7765)
                            {
                                _7708 = -_7444.z;
                            }
                            else
                            {
                                _7708 = _7444.z;
                            }
                            _7709 = vec2(_7708, -_7444.y) / vec2(max(_7713, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7723 = _7712.z;
                            if (_7714 >= _7723)
                            {
                                bool _7746 = _7444.y >= 0.0;
                                if (_7746)
                                {
                                    _7707 = 2;
                                }
                                else
                                {
                                    _7707 = 3;
                                }
                                if (_7746)
                                {
                                    _7708 = _7444.z;
                                }
                                else
                                {
                                    _7708 = -_7444.z;
                                }
                                _7709 = vec2(_7444.x, _7708) / vec2(max(_7714, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7727 = _7444.z >= 0.0;
                                if (_7727)
                                {
                                    _7707 = 4;
                                }
                                else
                                {
                                    _7707 = 5;
                                }
                                if (_7727)
                                {
                                    _7708 = _7444.x;
                                }
                                else
                                {
                                    _7708 = -_7444.x;
                                }
                                _7709 = vec2(_7708, -_7444.y) / vec2(max(_7723, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7785 = vec2(0.5) / max(_7400 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7801 = (clamp((_7709 * 0.5) + vec2(0.5), _7785, vec2(1.0) - _7785) + vec2(float(_7707 - 3 * (_7707 / 3)), float(_7707 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7803 = _7801.y;
                        _7678 = vec2(_7801.x, mix(_7803, 1.0 - _7803, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7702 = acos(clamp(_7444.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7678 = vec2(fract(atan(_7444.z, _7444.x) * 0.15915493667125701904296875), mix(_7702, 1.0 - _7702, draw.clusterDepthParams.w));
                    }
                    vec3 _7448 = normalize(_7402 - _7441);
                    vec2 _7807;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7841 = abs(_7448);
                        float _7842 = _7841.x;
                        float _7843 = _7841.y;
                        bool _7835;
                        if (_7842 >= _7843)
                        {
                            _7835 = _7842 >= _7841.z;
                        }
                        else
                        {
                            _7835 = false;
                        }
                        int _7836;
                        float _7837;
                        vec2 _7838;
                        if (_7835)
                        {
                            bool _7894 = _7448.x >= 0.0;
                            if (_7894)
                            {
                                _7836 = 0;
                            }
                            else
                            {
                                _7836 = 1;
                            }
                            if (_7894)
                            {
                                _7837 = -_7448.z;
                            }
                            else
                            {
                                _7837 = _7448.z;
                            }
                            _7838 = vec2(_7837, -_7448.y) / vec2(max(_7842, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7852 = _7841.z;
                            if (_7843 >= _7852)
                            {
                                bool _7875 = _7448.y >= 0.0;
                                if (_7875)
                                {
                                    _7836 = 2;
                                }
                                else
                                {
                                    _7836 = 3;
                                }
                                if (_7875)
                                {
                                    _7837 = _7448.z;
                                }
                                else
                                {
                                    _7837 = -_7448.z;
                                }
                                _7838 = vec2(_7448.x, _7837) / vec2(max(_7843, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7856 = _7448.z >= 0.0;
                                if (_7856)
                                {
                                    _7836 = 4;
                                }
                                else
                                {
                                    _7836 = 5;
                                }
                                if (_7856)
                                {
                                    _7837 = _7448.x;
                                }
                                else
                                {
                                    _7837 = -_7448.x;
                                }
                                _7838 = vec2(_7837, -_7448.y) / vec2(max(_7852, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _7914 = vec2(0.5) / max(_7400 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _7930 = (clamp((_7838 * 0.5) + vec2(0.5), _7914, vec2(1.0) - _7914) + vec2(float(_7836 - 3 * (_7836 / 3)), float(_7836 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _7932 = _7930.y;
                        _7807 = vec2(_7930.x, mix(_7932, 1.0 - _7932, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7831 = acos(clamp(_7448.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7807 = vec2(fract(atan(_7448.z, _7448.x) * 0.15915493667125701904296875), mix(_7831, 1.0 - _7831, draw.clusterDepthParams.w));
                    }
                    vec3 _7451 = cross(_7402, _7435) * _7438;
                    vec3 _7454 = normalize(_7402 + _7451);
                    vec2 _7936;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _7970 = abs(_7454);
                        float _7971 = _7970.x;
                        float _7972 = _7970.y;
                        bool _7964;
                        if (_7971 >= _7972)
                        {
                            _7964 = _7971 >= _7970.z;
                        }
                        else
                        {
                            _7964 = false;
                        }
                        int _7965;
                        float _7966;
                        vec2 _7967;
                        if (_7964)
                        {
                            bool _8023 = _7454.x >= 0.0;
                            if (_8023)
                            {
                                _7965 = 0;
                            }
                            else
                            {
                                _7965 = 1;
                            }
                            if (_8023)
                            {
                                _7966 = -_7454.z;
                            }
                            else
                            {
                                _7966 = _7454.z;
                            }
                            _7967 = vec2(_7966, -_7454.y) / vec2(max(_7971, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7981 = _7970.z;
                            if (_7972 >= _7981)
                            {
                                bool _8004 = _7454.y >= 0.0;
                                if (_8004)
                                {
                                    _7965 = 2;
                                }
                                else
                                {
                                    _7965 = 3;
                                }
                                if (_8004)
                                {
                                    _7966 = _7454.z;
                                }
                                else
                                {
                                    _7966 = -_7454.z;
                                }
                                _7967 = vec2(_7454.x, _7966) / vec2(max(_7972, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7985 = _7454.z >= 0.0;
                                if (_7985)
                                {
                                    _7965 = 4;
                                }
                                else
                                {
                                    _7965 = 5;
                                }
                                if (_7985)
                                {
                                    _7966 = _7454.x;
                                }
                                else
                                {
                                    _7966 = -_7454.x;
                                }
                                _7967 = vec2(_7966, -_7454.y) / vec2(max(_7981, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _8043 = vec2(0.5) / max(_7400 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _8059 = (clamp((_7967 * 0.5) + vec2(0.5), _8043, vec2(1.0) - _8043) + vec2(float(_7965 - 3 * (_7965 / 3)), float(_7965 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _8061 = _8059.y;
                        _7936 = vec2(_8059.x, mix(_8061, 1.0 - _8061, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7960 = acos(clamp(_7454.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7936 = vec2(fract(atan(_7454.z, _7454.x) * 0.15915493667125701904296875), mix(_7960, 1.0 - _7960, draw.clusterDepthParams.w));
                    }
                    vec3 _7459 = normalize(_7402 - _7451);
                    vec2 _8065;
                    if (draw.clusterParams.z > 0.5)
                    {
                        vec3 _8099 = abs(_7459);
                        float _8100 = _8099.x;
                        float _8101 = _8099.y;
                        bool _8093;
                        if (_8100 >= _8101)
                        {
                            _8093 = _8100 >= _8099.z;
                        }
                        else
                        {
                            _8093 = false;
                        }
                        int _8094;
                        float _8095;
                        vec2 _8096;
                        if (_8093)
                        {
                            bool _8152 = _7459.x >= 0.0;
                            if (_8152)
                            {
                                _8094 = 0;
                            }
                            else
                            {
                                _8094 = 1;
                            }
                            if (_8152)
                            {
                                _8095 = -_7459.z;
                            }
                            else
                            {
                                _8095 = _7459.z;
                            }
                            _8096 = vec2(_8095, -_7459.y) / vec2(max(_8100, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _8110 = _8099.z;
                            if (_8101 >= _8110)
                            {
                                bool _8133 = _7459.y >= 0.0;
                                if (_8133)
                                {
                                    _8094 = 2;
                                }
                                else
                                {
                                    _8094 = 3;
                                }
                                if (_8133)
                                {
                                    _8095 = _7459.z;
                                }
                                else
                                {
                                    _8095 = -_7459.z;
                                }
                                _8096 = vec2(_7459.x, _8095) / vec2(max(_8101, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _8114 = _7459.z >= 0.0;
                                if (_8114)
                                {
                                    _8094 = 4;
                                }
                                else
                                {
                                    _8094 = 5;
                                }
                                if (_8114)
                                {
                                    _8095 = _7459.x;
                                }
                                else
                                {
                                    _8095 = -_7459.x;
                                }
                                _8096 = vec2(_8095, -_7459.y) / vec2(max(_8110, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        vec2 _8172 = vec2(0.5) / max(_7400 * vec2(0.3333333432674407958984375, 0.5), vec2(1.0));
                        vec2 _8188 = (clamp((_8096 * 0.5) + vec2(0.5), _8172, vec2(1.0) - _8172) + vec2(float(_8094 - 3 * (_8094 / 3)), float(_8094 / 3))) * vec2(0.3333333432674407958984375, 0.5);
                        float _8190 = _8188.y;
                        _8065 = vec2(_8188.x, mix(_8190, 1.0 - _8190, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _8089 = acos(clamp(_7459.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _8065 = vec2(fract(atan(_7459.z, _7459.x) * 0.15915493667125701904296875), mix(_8089, 1.0 - _8089, draw.clusterDepthParams.w));
                    }
                    vec3 _7463 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    reflected = reflected_2 + (((mix(textureLod(garnet_sampler14, _7549, 0.0).xyz, (((textureLod(garnet_sampler14, _7678, 0.0).xyz + textureLod(garnet_sampler14, _7807, 0.0).xyz) + textureLod(garnet_sampler14, _7936, 0.0).xyz) + textureLod(garnet_sampler14, _8065, 0.0).xyz) * 0.25, vec3(_7438 * 0.800000011920928955078125)) * (_7463 + ((max(vec3(1.0 - roughness), _7463) - _7463) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7365));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_7365 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    vec3 _8194;
                    if (dot(eye, eye) > 0.0)
                    {
                        _8194 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _8194 = normal;
                    }
                    vec3 _8195;
                    if (abs(_8194.y) < 0.89999997615814208984375)
                    {
                        _8195 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _8195 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _8216 = normalize(cross(_8195, _8194));
                    float _8219 = roughness * roughness;
                    float _8220 = _8219 * 5.0;
                    float _8297 = acos(clamp(_8194.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _8227 = _8216 * _8219;
                    vec3 _8230 = normalize(_8194 + _8227);
                    float _8311 = acos(clamp(_8230.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _8238 = normalize(_8194 - _8227);
                    float _8325 = acos(clamp(_8238.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _8245 = cross(_8194, _8216) * _8219;
                    vec3 _8248 = normalize(_8194 + _8245);
                    float _8339 = acos(clamp(_8248.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _8257 = normalize(_8194 - _8245);
                    float _8353 = acos(clamp(_8257.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _8267 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _8284 = mix(textureLod(garnet_sampler7, vec2(fract(atan(_8194.z, _8194.x) * 0.15915493667125701904296875), mix(_8297, 1.0 - _8297, draw.environment.data[21].w)), _8220).xyz, (((textureLod(garnet_sampler7, vec2(fract(atan(_8230.z, _8230.x) * 0.15915493667125701904296875), mix(_8311, 1.0 - _8311, draw.environment.data[21].w)), _8220).xyz + textureLod(garnet_sampler7, vec2(fract(atan(_8238.z, _8238.x) * 0.15915493667125701904296875), mix(_8325, 1.0 - _8325, draw.environment.data[21].w)), _8220).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_8248.z, _8248.x) * 0.15915493667125701904296875), mix(_8339, 1.0 - _8339, draw.environment.data[21].w)), _8220).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_8257.z, _8257.x) * 0.15915493667125701904296875), mix(_8353, 1.0 - _8353, draw.environment.data[21].w)), _8220).xyz) * 0.25, vec3(_8219 * 0.800000011920928955078125)) * (_8267 + ((max(vec3(1.0 - roughness), _8267) - _8267) * pow(1.0 - clamp(dot(normal, eye), 0.0, 1.0), 5.0)));
                    reflected += (((_8284 * (vec3(1.0) + (_8267 * ((_8219 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _7365)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    vec3 _7201;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7201 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7201 = normal;
                    }
                    vec3 _7202;
                    if (abs(_7201.y) < 0.89999997615814208984375)
                    {
                        _7202 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7202 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7223 = normalize(cross(_7202, _7201));
                    float _7226 = roughness * roughness;
                    float _7227 = _7226 * 5.0;
                    float _7304 = acos(clamp(_7201.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7234 = _7223 * _7226;
                    vec3 _7237 = normalize(_7201 + _7234);
                    float _7318 = acos(clamp(_7237.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7245 = normalize(_7201 - _7234);
                    float _7332 = acos(clamp(_7245.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7252 = cross(_7201, _7223) * _7226;
                    vec3 _7255 = normalize(_7201 + _7252);
                    float _7346 = acos(clamp(_7255.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7264 = normalize(_7201 - _7252);
                    float _7360 = acos(clamp(_7264.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    vec3 _7274 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _7291 = mix(textureLod(garnet_sampler7, vec2(fract(atan(_7201.z, _7201.x) * 0.15915493667125701904296875), mix(_7304, 1.0 - _7304, draw.environment.data[21].w)), _7227).xyz, (((textureLod(garnet_sampler7, vec2(fract(atan(_7237.z, _7237.x) * 0.15915493667125701904296875), mix(_7318, 1.0 - _7318, draw.environment.data[21].w)), _7227).xyz + textureLod(garnet_sampler7, vec2(fract(atan(_7245.z, _7245.x) * 0.15915493667125701904296875), mix(_7332, 1.0 - _7332, draw.environment.data[21].w)), _7227).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_7255.z, _7255.x) * 0.15915493667125701904296875), mix(_7346, 1.0 - _7346, draw.environment.data[21].w)), _7227).xyz) + textureLod(garnet_sampler7, vec2(fract(atan(_7264.z, _7264.x) * 0.15915493667125701904296875), mix(_7360, 1.0 - _7360, draw.environment.data[21].w)), _7227).xyz) * 0.25, vec3(_7226 * 0.800000011920928955078125)) * (_7274 + ((max(vec3(1.0 - roughness), _7274) - _7274) * pow(1.0 - clamp(dot(normal, eye), 0.0, 1.0), 5.0)));
                    reflected = reflected_2 + (((_7291 * (vec3(1.0) + (_7274 * ((_7226 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion);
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
        bool _37;
        float blocked;
        vec3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            vec3 _2664 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _11181).xyz;
            uvec2 _9810 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _9819;
            do
            {
                vec3 _9827 = abs(_2664);
                float _9828 = _9827.x;
                float _9829 = _9827.y;
                bool _9820;
                if (_9828 >= _9829)
                {
                    _9820 = _9828 >= _9827.z;
                }
                else
                {
                    _9820 = false;
                }
                int _9821;
                float _9822;
                vec3 _9823;
                if (_9820)
                {
                    bool _9874 = _2664.x >= 0.0;
                    if (_9874)
                    {
                        _9821 = 0;
                    }
                    else
                    {
                        _9821 = 1;
                    }
                    if (_9874)
                    {
                        _9822 = _2664.z;
                    }
                    else
                    {
                        _9822 = -_2664.z;
                    }
                    _9823 = vec3(_9822, _2664.y, _9828);
                }
                else
                {
                    float _9838 = _9827.z;
                    if (_9829 >= _9838)
                    {
                        bool _9857 = _2664.y >= 0.0;
                        if (_9857)
                        {
                            _9821 = 2;
                        }
                        else
                        {
                            _9821 = 3;
                        }
                        if (_9857)
                        {
                            _9822 = -_2664.z;
                        }
                        else
                        {
                            _9822 = _2664.z;
                        }
                        _9823 = vec3(-_2664.x, _9822, _9829);
                    }
                    else
                    {
                        bool _9842 = _2664.z >= 0.0;
                        if (_9842)
                        {
                            _9821 = 4;
                        }
                        else
                        {
                            _9821 = 5;
                        }
                        if (_9842)
                        {
                            _9822 = -_2664.x;
                        }
                        else
                        {
                            _9822 = _2664.x;
                        }
                        _9823 = vec3(_9822, _2664.y, _9838);
                    }
                }
                vec4 _9948 = vec4(_11181, _11181, _11181, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _9889 = _9948.w;
                vec4 _9967 = vec4(_11181, _11181, _11181, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _9891 = _9967.w;
                if (_9823.z < _9889)
                {
                    _9820 = true;
                }
                else
                {
                    _9820 = _9823.z > _9891;
                }
                if (_9820)
                {
                    _9819 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _9902 = vec2(1.5, 1.0) / vec2(float(_9810.x), float(_9810.y));
                _9819 = vec3((clamp(((_9823.xy * vec2(0.5, -0.5)) / vec2(_9823.z)) + vec2(0.5), _9902, vec2(1.0) - _9902) + vec2(float(_9821 - 3 * (_9821 / 3)), float(_9821 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_9891 / (_9891 - _9889)) * (1.0 - (_9889 / _9823.z)));
                break;
            } while(false);
            vec2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = vec2(_9819.x, 1.0 - _9819.y);
            }
            else
            {
                _45 = _9819.xy;
            }
            if ((_9819.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _45, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                    int _2910 = 4 + (2 * radius);
                    if (draw.environment.data[_2910].w == 0.0)
                    {
                        sunDir = normalize(draw.environment.data[_2910].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8909;
                do
                {
                    float _8925 = clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8927 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, vec2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8910;
                    if (draw.shadow.w == 4.0)
                    {
                        _8910 = true;
                    }
                    else
                    {
                        _8910 = draw.shadow.w == 5.0;
                    }
                    int _8911;
                    int _8912;
                    float _8913;
                    float _8914;
                    if (_8910)
                    {
                        int _8945 = int(draw.cascadeShadow.data[13].x);
                        if (_8945 < 2)
                        {
                            _8909 = 1.0;
                            break;
                        }
                        mat4 _9306 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        mat4 _9310 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        mat4 _9314 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8976 = 1.0 - _8925;
                        vec3 _8980 = garnet_varying0 + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8976)));
                        _8911 = 0;
                        mat4 _8915;
                        bool _8916;
                        bool _8917;
                        bool _8918;
                        for (;;)
                        {
                            if (!(_8911 < 3))
                            {
                                _8912 = -1;
                                _8913 = 0.0;
                                break;
                            }
                            if (_8911 >= _8945)
                            {
                                _8912 = -1;
                                _8913 = 0.0;
                                break;
                            }
                            if (_8911 == 0)
                            {
                                _8915 = _9306;
                            }
                            else
                            {
                                if (_8911 == 1)
                                {
                                    _8915 = _9310;
                                }
                                else
                                {
                                    _8915 = _9314;
                                }
                            }
                            vec4 _9005 = vec4(_8980, 1.0) * _8915;
                            float _9007 = _9005.w;
                            vec3 _9009 = _9005.xyz / vec3(_9007);
                            if (_9007 > 0.0)
                            {
                                _8910 = abs(_9009.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8910 = false;
                            }
                            if (_8910)
                            {
                                _8916 = abs(_9009.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8916 = false;
                            }
                            if (_8916)
                            {
                                _8917 = _9009.z >= 0.0;
                            }
                            else
                            {
                                _8917 = false;
                            }
                            if (_8917)
                            {
                                _8918 = _9009.z <= 1.0;
                            }
                            else
                            {
                                _8918 = false;
                            }
                            if (_8918)
                            {
                                _8912 = _8911;
                                _8913 = max(abs(_9009.x), abs(_9009.y));
                                break;
                            }
                            _8911++;
                            continue;
                        }
                        if (_8912 < 0)
                        {
                            _8909 = 1.0;
                            break;
                        }
                        float _9059 = draw.cascadeShadow.data[14].z / float(_8945);
                        float _9064 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8976));
                        bool _9068 = _8912 == 0;
                        if (_9068)
                        {
                            _8914 = 1.0;
                        }
                        else
                        {
                            if (_8912 == 1)
                            {
                                _8914 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8914 = 3.0;
                            }
                        }
                        float _9078 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8976);
                        if (_9068)
                        {
                            _8915 = _9306;
                        }
                        else
                        {
                            if (_8912 == 1)
                            {
                                _8915 = _9310;
                            }
                            else
                            {
                                _8915 = _9314;
                            }
                        }
                        vec4 _9098 = vec4(draw.cascadeShadow.data[14].x + (float(_8912) * _9059), draw.cascadeShadow.data[14].y, _9059, draw.cascadeShadow.data[14].w);
                        float _9100 = _9064 * _8914;
                        float _9316;
                        do
                        {
                            vec4 _9328 = vec4(garnet_varying0 + (geomNormal * (_9078 * _8914)), 1.0) * _8915;
                            float _9330 = _9328.w;
                            vec3 _9332 = _9328.xyz / vec3(_9330);
                            bool _9317;
                            if (_9330 <= 0.0)
                            {
                                _9317 = true;
                            }
                            else
                            {
                                _9317 = any(greaterThan(abs(_9332.xy), vec2(0.99500000476837158203125)));
                            }
                            if (_9317)
                            {
                                _9317 = true;
                            }
                            else
                            {
                                _9317 = _9332.z < 0.0;
                            }
                            if (_9317)
                            {
                                _9317 = true;
                            }
                            else
                            {
                                _9317 = _9332.z > 1.0;
                            }
                            if (_9317)
                            {
                                _9316 = 1.0;
                                break;
                            }
                            uvec2 _9478 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _9485 = vec2(float(_9478.x), float(_9478.y));
                            vec2 _9358 = _9098.zw * _9485;
                            vec2 _9363 = ((_9332.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _9358;
                            int _9318 = 0;
                            float _9320 = 0.0;
                            int _9319 = 0;
                            for (;;)
                            {
                                if (!(_9318 < 8))
                                {
                                    break;
                                }
                                float _9488 = float(_9318);
                                float _9494 = (_9488 * 2.3999631404876708984375) + _8927;
                                vec2 _9384 = _9098.xy + (clamp(_9363 + ((vec2(cos(_9494), sin(_9494)) * sqrt((_9488 + 0.5) * 0.125)) * 5.5), vec2(0.5), _9358 - vec2(0.5)) / _9485);
                                float _9386 = _9384.y;
                                _9384.y = mix(_9386, 1.0 - _9386, draw.options.z);
                                float _9501 = dot(textureLod(garnet_sampler1, _9384, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_9501 < (_9332.z - _9100))
                                {
                                    _9320 += _9501;
                                    _9319++;
                                }
                                _9318++;
                                continue;
                            }
                            if (_9319 == 0)
                            {
                                _9316 = 1.0;
                                break;
                            }
                            float _9418 = _9332.z;
                            float _9423 = clamp(1.14999997615814208984375 + (max(_9418 - (_9320 / float(_9319)), 0.0) * (130.0 / _8914)), 1.14999997615814208984375, 7.5);
                            _9318 = 0;
                            float _9322 = 0.0;
                            for (;;)
                            {
                                if (!(_9318 < 16))
                                {
                                    break;
                                }
                                float _9504 = float(_9318);
                                float _9510 = (_9504 * 2.3999631404876708984375) + _8927;
                                vec2 _9441 = _9098.xy + (clamp(_9363 + ((vec2(cos(_9510), sin(_9510)) * sqrt((_9504 + 0.5) * 0.0625)) * _9423), vec2(0.5), _9358 - vec2(0.5)) / _9485);
                                float _9443 = _9441.y;
                                _9441.y = mix(_9443, 1.0 - _9443, draw.options.z);
                                if ((_9418 - _9100) > dot(textureLod(garnet_sampler1, _9441, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9320 = 1.0;
                                }
                                else
                                {
                                    _9320 = 0.0;
                                }
                                _9318++;
                                _9322 += _9320;
                                continue;
                            }
                            _9316 = 1.0 - (draw.cascadeShadow.data[13].z * (_9322 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8910 = (_8912 + 1) < _8945;
                        }
                        else
                        {
                            _8910 = false;
                        }
                        if (_8910)
                        {
                            float _9119 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8913);
                            if (_9119 > 0.0)
                            {
                                int _9123 = _8912 + 1;
                                bool _9124 = _9123 == 1;
                                float _8919;
                                if (_9124)
                                {
                                    _8919 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8919 = 3.0;
                                }
                                mat4 _8920;
                                if (_9124)
                                {
                                    _8920 = _9310;
                                }
                                else
                                {
                                    _8920 = _9314;
                                }
                                vec4 _9138 = vec4(draw.cascadeShadow.data[14].x + (float(_9123) * _9059), draw.cascadeShadow.data[14].y, _9059, draw.cascadeShadow.data[14].w);
                                float _9140 = _9064 * _8919;
                                float _9519;
                                do
                                {
                                    vec4 _9531 = vec4(garnet_varying0 + (geomNormal * (_9078 * _8919)), 1.0) * _8920;
                                    float _9533 = _9531.w;
                                    vec3 _9535 = _9531.xyz / vec3(_9533);
                                    bool _9520;
                                    if (_9533 <= 0.0)
                                    {
                                        _9520 = true;
                                    }
                                    else
                                    {
                                        _9520 = any(greaterThan(abs(_9535.xy), vec2(0.99500000476837158203125)));
                                    }
                                    if (_9520)
                                    {
                                        _9520 = true;
                                    }
                                    else
                                    {
                                        _9520 = _9535.z < 0.0;
                                    }
                                    if (_9520)
                                    {
                                        _9520 = true;
                                    }
                                    else
                                    {
                                        _9520 = _9535.z > 1.0;
                                    }
                                    if (_9520)
                                    {
                                        _9519 = 1.0;
                                        break;
                                    }
                                    uvec2 _9681 = uvec2(textureSize(garnet_sampler1, 0));
                                    vec2 _9688 = vec2(float(_9681.x), float(_9681.y));
                                    vec2 _9561 = _9138.zw * _9688;
                                    vec2 _9566 = ((_9535.xy * vec2(0.5, -0.5)) + vec2(0.5)) * _9561;
                                    int _9521 = 0;
                                    float _9523 = 0.0;
                                    int _9522 = 0;
                                    for (;;)
                                    {
                                        if (!(_9521 < 8))
                                        {
                                            break;
                                        }
                                        float _9691 = float(_9521);
                                        float _9697 = (_9691 * 2.3999631404876708984375) + _8927;
                                        vec2 _9587 = _9138.xy + (clamp(_9566 + ((vec2(cos(_9697), sin(_9697)) * sqrt((_9691 + 0.5) * 0.125)) * 5.5), vec2(0.5), _9561 - vec2(0.5)) / _9688);
                                        float _9589 = _9587.y;
                                        _9587.y = mix(_9589, 1.0 - _9589, draw.options.z);
                                        float _9704 = dot(textureLod(garnet_sampler1, _9587, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9704 < (_9535.z - _9140))
                                        {
                                            _9523 += _9704;
                                            _9522++;
                                        }
                                        _9521++;
                                        continue;
                                    }
                                    if (_9522 == 0)
                                    {
                                        _9519 = 1.0;
                                        break;
                                    }
                                    float _9621 = _9535.z;
                                    float _9626 = clamp(1.14999997615814208984375 + (max(_9621 - (_9523 / float(_9522)), 0.0) * (130.0 / _8919)), 1.14999997615814208984375, 7.5);
                                    _9521 = 0;
                                    float _9525 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_9521 < 16))
                                        {
                                            break;
                                        }
                                        float _9707 = float(_9521);
                                        float _9713 = (_9707 * 2.3999631404876708984375) + _8927;
                                        vec2 _9644 = _9138.xy + (clamp(_9566 + ((vec2(cos(_9713), sin(_9713)) * sqrt((_9707 + 0.5) * 0.0625)) * _9626), vec2(0.5), _9561 - vec2(0.5)) / _9688);
                                        float _9646 = _9644.y;
                                        _9644.y = mix(_9646, 1.0 - _9646, draw.options.z);
                                        if ((_9621 - _9140) > dot(textureLod(garnet_sampler1, _9644, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _9523 = 1.0;
                                        }
                                        else
                                        {
                                            _9523 = 0.0;
                                        }
                                        _9521++;
                                        _9525 += _9523;
                                        continue;
                                    }
                                    _9519 = 1.0 - (draw.cascadeShadow.data[13].z * (_9525 * 0.0625));
                                    break;
                                } while(false);
                                _8909 = mix(_9316, _9519, _9119);
                                break;
                            }
                        }
                        _8909 = _9316;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8910 = true;
                    }
                    else
                    {
                        _8910 = draw.shadow.w == 3.0;
                    }
                    if (!_8910)
                    {
                        _8909 = 1.0;
                        break;
                    }
                    float _9162 = 1.0 - _8925;
                    float _9171 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _9162));
                    vec4 _9175 = vec4(garnet_varying0 + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _9162))), 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _9177 = _9175.w;
                    vec3 _9179 = _9175.xyz / vec3(_9177);
                    if (_9177 <= 0.0)
                    {
                        _8910 = true;
                    }
                    else
                    {
                        _8910 = any(greaterThan(abs(_9179.xy), vec2(0.99500000476837158203125)));
                    }
                    if (_8910)
                    {
                        _8910 = true;
                    }
                    else
                    {
                        _8910 = _9179.z < 0.0;
                    }
                    if (_8910)
                    {
                        _8910 = true;
                    }
                    else
                    {
                        _8910 = _9179.z > 1.0;
                    }
                    if (_8910)
                    {
                        _8909 = 1.0;
                        break;
                    }
                    vec2 _9726 = (_9179.xy * vec2(0.5, -0.5)) + vec2(0.5);
                    vec2 _9721;
                    if (draw.options.z > 0.0)
                    {
                        _9721 = vec2(_9726.x, 1.0 - _9726.y);
                    }
                    else
                    {
                        _9721 = _9726;
                    }
                    uvec2 _9745 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _9207 = vec2(1.0) / vec2(float(_9745.x), float(_9745.y));
                    _8911 = 0;
                    _8913 = 0.0;
                    _8912 = 0;
                    for (;;)
                    {
                        if (!(_8911 < 8))
                        {
                            break;
                        }
                        float _9755 = float(_8911);
                        float _9761 = (_9755 * 2.3999631404876708984375) + _8927;
                        float _9768 = dot(textureLod(garnet_sampler1, clamp(_9721 + (((vec2(cos(_9761), sin(_9761)) * sqrt((_9755 + 0.5) * 0.125)) * 6.5) * _9207), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9768 < (_9179.z - _9171))
                        {
                            _8913 += _9768;
                            _8912++;
                        }
                        _8911++;
                        continue;
                    }
                    if (_8912 == 0)
                    {
                        _8909 = 1.0;
                        break;
                    }
                    float _9246 = _9179.z;
                    float _9255 = clamp(1.25 + (max(_9246 - (_8913 / float(_8912)), 0.0) * 140.0), 1.25, 8.5);
                    _8911 = 0;
                    _8914 = 0.0;
                    for (;;)
                    {
                        if (!(_8911 < 16))
                        {
                            break;
                        }
                        float _9771 = float(_8911);
                        float _9777 = (_9771 * 2.3999631404876708984375) + _8927;
                        if ((_9246 - _9171) > dot(textureLod(garnet_sampler1, clamp(_9721 + (((vec2(cos(_9777), sin(_9777)) * sqrt((_9771 + 0.5) * 0.0625)) * _9255) * _9207), vec2(0.001000000047497451305389404296875), vec2(0.999000012874603271484375)), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8913 = 1.0;
                        }
                        else
                        {
                            _8913 = 0.0;
                        }
                        _8911++;
                        _8914 += _8913;
                        continue;
                    }
                    _8909 = 1.0 - (draw.shadow.y * (_8914 * 0.0625));
                    break;
                } while(false);
                blocked = _8909;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    mat4 _8437 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    mat4 _8441 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    mat4 _8445 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uvec2 _8452 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _8459 = vec2(float(_8452.x), float(_8452.y));
                    float _8461;
                    do
                    {
                        int _8475 = int(draw.cascadeShadow.data[13].x);
                        if (_8475 < 2)
                        {
                            _8461 = 1.0;
                            break;
                        }
                        int _8462 = 0;
                        int _8463;
                        mat4 _8464;
                        bool _8465;
                        float _8466;
                        bool _8467;
                        bool _8468;
                        bool _8469;
                        for (;;)
                        {
                            if (!(_8462 < 3))
                            {
                                _8463 = -1;
                                _8466 = 0.0;
                                break;
                            }
                            if (_8462 >= _8475)
                            {
                                _8463 = -1;
                                _8466 = 0.0;
                                break;
                            }
                            if (_8462 == 0)
                            {
                                _8464 = _8437;
                            }
                            else
                            {
                                if (_8462 == 1)
                                {
                                    _8464 = _8441;
                                }
                                else
                                {
                                    _8464 = _8445;
                                }
                            }
                            vec4 _8503 = vec4(garnet_varying0, 1.0) * _8464;
                            float _8505 = _8503.w;
                            vec3 _8507 = _8503.xyz / vec3(_8505);
                            if (_8505 > 0.0)
                            {
                                _8465 = abs(_8507.x) <= 1.0;
                            }
                            else
                            {
                                _8465 = false;
                            }
                            if (_8465)
                            {
                                _8467 = abs(_8507.y) <= 1.0;
                            }
                            else
                            {
                                _8467 = false;
                            }
                            if (_8467)
                            {
                                _8468 = _8507.z >= 0.0;
                            }
                            else
                            {
                                _8468 = false;
                            }
                            if (_8468)
                            {
                                _8469 = _8507.z <= 1.0;
                            }
                            else
                            {
                                _8469 = false;
                            }
                            if (_8469)
                            {
                                _8463 = _8462;
                                _8466 = max(abs(_8507.x), abs(_8507.y));
                                break;
                            }
                            _8462++;
                            continue;
                        }
                        if (_8463 < 0)
                        {
                            _8461 = 1.0;
                            break;
                        }
                        float _8555 = draw.cascadeShadow.data[14].z / float(_8475);
                        bool _8557 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_8463 == 0)
                        {
                            _8464 = _8437;
                        }
                        else
                        {
                            if (_8463 == 1)
                            {
                                _8464 = _8441;
                            }
                            else
                            {
                                _8464 = _8445;
                            }
                        }
                        vec4 _8575 = vec4(draw.cascadeShadow.data[14].x + (float(_8463) * _8555), draw.cascadeShadow.data[14].y, _8555, draw.cascadeShadow.data[14].w);
                        float _8613;
                        do
                        {
                            vec4 _8626 = vec4(garnet_varying0, 1.0) * _8464;
                            float _8628 = _8626.w;
                            vec3 _8614 = _8626.xyz / vec3(_8628);
                            bool _8615;
                            if (_8628 <= 0.0)
                            {
                                _8615 = true;
                            }
                            else
                            {
                                _8615 = abs(_8614.x) > 1.0;
                            }
                            if (_8615)
                            {
                                _8615 = true;
                            }
                            else
                            {
                                _8615 = abs(_8614.y) > 1.0;
                            }
                            if (_8615)
                            {
                                _8615 = true;
                            }
                            else
                            {
                                _8615 = _8614.z < 0.0;
                            }
                            if (_8615)
                            {
                                _8615 = true;
                            }
                            else
                            {
                                _8615 = _8614.z > 1.0;
                            }
                            if (_8615)
                            {
                                _8613 = 1.0;
                                break;
                            }
                            vec3 _8664 = _8614;
                            vec2 _8668 = (_8664.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _11116 = _8664;
                            _11116.x = _8668.x;
                            _11116.y = _8668.y;
                            _8614 = _11116;
                            vec2 _8674 = _8575.zw * _8459;
                            int _8616;
                            if (_8557)
                            {
                                _8616 = 1;
                            }
                            else
                            {
                                _8616 = 0;
                            }
                            int _8679 = -_8616;
                            int _8617 = _8679;
                            float _8618 = 0.0;
                            float _8621;
                            for (;;)
                            {
                                if (!(_8617 <= _8616))
                                {
                                    break;
                                }
                                int _8619 = _8679;
                                for (;;)
                                {
                                    if (!(_8619 <= _8616))
                                    {
                                        break;
                                    }
                                    vec2 _8712 = _8575.xy + (clamp((_8614.xy * _8674) + vec2(float(_8619), float(_8617)), vec2(0.5), _8674 - vec2(0.5)) / _8459);
                                    float _8714 = _8712.y;
                                    _8712.y = mix(_8714, 1.0 - _8714, draw.options.z);
                                    if ((_8614.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8712, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8621 = 1.0;
                                    }
                                    else
                                    {
                                        _8621 = 0.0;
                                    }
                                    _8619++;
                                    _8618 += _8621;
                                    continue;
                                }
                                _8617++;
                                continue;
                            }
                            float _8745 = _8618;
                            if (_8616 == 1)
                            {
                                _8618 = 9.0;
                            }
                            else
                            {
                                _8618 = 1.0;
                            }
                            _8613 = 1.0 - ((draw.cascadeShadow.data[13].z * _8745) / _8618);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8465 = (_8463 + 1) < _8475;
                        }
                        else
                        {
                            _8465 = false;
                        }
                        if (_8465)
                        {
                            float _8592 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8466);
                            if (_8592 > 0.0)
                            {
                                int _8596 = _8463 + 1;
                                mat4 _8470;
                                if (_8596 == 1)
                                {
                                    _8470 = _8441;
                                }
                                else
                                {
                                    _8470 = _8445;
                                }
                                vec4 _8604 = vec4(draw.cascadeShadow.data[14].x + (float(_8596) * _8555), draw.cascadeShadow.data[14].y, _8555, draw.cascadeShadow.data[14].w);
                                float _8761;
                                do
                                {
                                    vec4 _8774 = vec4(garnet_varying0, 1.0) * _8470;
                                    float _8776 = _8774.w;
                                    vec3 _8762 = _8774.xyz / vec3(_8776);
                                    bool _8763;
                                    if (_8776 <= 0.0)
                                    {
                                        _8763 = true;
                                    }
                                    else
                                    {
                                        _8763 = abs(_8762.x) > 1.0;
                                    }
                                    if (_8763)
                                    {
                                        _8763 = true;
                                    }
                                    else
                                    {
                                        _8763 = abs(_8762.y) > 1.0;
                                    }
                                    if (_8763)
                                    {
                                        _8763 = true;
                                    }
                                    else
                                    {
                                        _8763 = _8762.z < 0.0;
                                    }
                                    if (_8763)
                                    {
                                        _8763 = true;
                                    }
                                    else
                                    {
                                        _8763 = _8762.z > 1.0;
                                    }
                                    if (_8763)
                                    {
                                        _8761 = 1.0;
                                        break;
                                    }
                                    vec3 _8812 = _8762;
                                    vec2 _8816 = (_8812.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                    vec3 _11122 = _8812;
                                    _11122.x = _8816.x;
                                    _11122.y = _8816.y;
                                    _8762 = _11122;
                                    vec2 _8822 = _8604.zw * _8459;
                                    int _8764;
                                    if (_8557)
                                    {
                                        _8764 = 1;
                                    }
                                    else
                                    {
                                        _8764 = 0;
                                    }
                                    int _8827 = -_8764;
                                    int _8765 = _8827;
                                    float _8766 = 0.0;
                                    float _8769;
                                    for (;;)
                                    {
                                        if (!(_8765 <= _8764))
                                        {
                                            break;
                                        }
                                        int _8767 = _8827;
                                        for (;;)
                                        {
                                            if (!(_8767 <= _8764))
                                            {
                                                break;
                                            }
                                            vec2 _8860 = _8604.xy + (clamp((_8762.xy * _8822) + vec2(float(_8767), float(_8765)), vec2(0.5), _8822 - vec2(0.5)) / _8459);
                                            float _8862 = _8860.y;
                                            _8860.y = mix(_8862, 1.0 - _8862, draw.options.z);
                                            if ((_8762.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _8860, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8769 = 1.0;
                                            }
                                            else
                                            {
                                                _8769 = 0.0;
                                            }
                                            _8767++;
                                            _8766 += _8769;
                                            continue;
                                        }
                                        _8765++;
                                        continue;
                                    }
                                    float _8893 = _8766;
                                    if (_8764 == 1)
                                    {
                                        _8766 = 9.0;
                                    }
                                    else
                                    {
                                        _8766 = 1.0;
                                    }
                                    _8761 = 1.0 - ((draw.cascadeShadow.data[13].z * _8893) / _8766);
                                    break;
                                } while(false);
                                _8461 = mix(_8613, _8761, _8592);
                                break;
                            }
                        }
                        _8461 = _8613;
                        break;
                    } while(false);
                    blocked = _8461;
                }
                else
                {
                    if (directionalShadow)
                    {
                        vec4 _4274 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                        float _4276 = _4274.w;
                        vec3 q = _4274.xyz / vec3(_4276);
                        if (_4276 > 0.0)
                        {
                            _37 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
                        }
                        else
                        {
                            _37 = false;
                        }
                        if (_37)
                        {
                            _37 = q.z >= 0.0;
                        }
                        else
                        {
                            _37 = false;
                        }
                        if (_37)
                        {
                            _37 = q.z <= 1.0;
                        }
                        else
                        {
                            _37 = false;
                        }
                        if (_37)
                        {
                            vec2 _8362 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec2 _8357;
                            if (draw.options.z > 0.0)
                            {
                                _8357 = vec2(_8362.x, 1.0 - _8362.y);
                            }
                            else
                            {
                                _8357 = _8362;
                            }
                            uvec2 _8381 = uvec2(textureSize(garnet_sampler1, 0));
                            vec2 _4312 = vec2(1.0) / vec2(float(_8381.x), float(_8381.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4322 = -radius;
                            y = _4322;
                            blocked = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4322;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _8357 + (vec2(float(x), float(y)) * _4312), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        }
        radius = 0;
        float rawIdx;
        bool caster;
        bool _48;
        float occlusion;
        float occlusion_1;
        float _9971;
        float _10021;
        vec3 _10022;
        bool _10023;
        int _10024;
        float _10029;
        vec3 _10201;
        bool _10202;
        int _10203;
        float _10204;
        vec3 _10205;
        float _10422;
        int _10424;
        mat4 _10425;
        bool _10426;
        float _10427;
        bool _10428;
        bool _10429;
        bool _10430;
        mat4 _10431;
        float _10574;
        bool _10576;
        int _10577;
        float _10582;
        float _10722;
        bool _10724;
        int _10725;
        float _10730;
        vec3 _10870;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4406 = 2 * radius;
            int _4407 = 4 + _4406;
            bool _4411 = draw.environment.data[_4407].w > 0.0;
            if (_4411)
            {
                sunDir = draw.environment.data[_4407].xyz - garnet_varying0;
            }
            else
            {
                sunDir = draw.environment.data[_4407].xyz;
            }
            float _4422 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4411)
            {
                rawIdx = max(1.0 - (_4422 / draw.environment.data[_4407].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4439 = 5 + _4406;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9971 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4439].w, dot(-(sunDir / vec3(_4422)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9971 = 1.0;
            }
            float gain = rawIdx * _9971;
            if (directionalShadow)
            {
                _37 = draw.environment.data[_4407].w == 0.0;
            }
            else
            {
                _37 = false;
            }
            if (_37)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _4411;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4407].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _11181).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _48 = false;
                }
                caster = _48;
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
            int _4526 = slot + 5;
            if (draw.boundShadow.data[_4526].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4526].z == 5.0;
            }
            if (_48)
            {
                mat4 _10398 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _10402 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _10406 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _10413 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _10420 = vec2(float(_10413.x), float(_10413.y));
                do
                {
                    int _10436 = int(draw.cascadeShadow.data[13].x);
                    if (_10436 < 2)
                    {
                        _10422 = 1.0;
                        break;
                    }
                    int _10423 = 0;
                    for (;;)
                    {
                        if (!(_10423 < 3))
                        {
                            _10424 = -1;
                            _10427 = 0.0;
                            break;
                        }
                        if (_10423 >= _10436)
                        {
                            _10424 = -1;
                            _10427 = 0.0;
                            break;
                        }
                        if (_10423 == 0)
                        {
                            _10425 = _10398;
                        }
                        else
                        {
                            if (_10423 == 1)
                            {
                                _10425 = _10402;
                            }
                            else
                            {
                                _10425 = _10406;
                            }
                        }
                        vec4 _10464 = vec4(garnet_varying0, 1.0) * _10425;
                        float _10466 = _10464.w;
                        vec3 _10468 = _10464.xyz / vec3(_10466);
                        if (_10466 > 0.0)
                        {
                            _10426 = abs(_10468.x) <= 1.0;
                        }
                        else
                        {
                            _10426 = false;
                        }
                        if (_10426)
                        {
                            _10428 = abs(_10468.y) <= 1.0;
                        }
                        else
                        {
                            _10428 = false;
                        }
                        if (_10428)
                        {
                            _10429 = _10468.z >= 0.0;
                        }
                        else
                        {
                            _10429 = false;
                        }
                        if (_10429)
                        {
                            _10430 = _10468.z <= 1.0;
                        }
                        else
                        {
                            _10430 = false;
                        }
                        if (_10430)
                        {
                            _10424 = _10423;
                            _10427 = max(abs(_10468.x), abs(_10468.y));
                            break;
                        }
                        _10423++;
                        continue;
                    }
                    if (_10424 < 0)
                    {
                        _10422 = 1.0;
                        break;
                    }
                    float _10516 = draw.cascadeShadow.data[14].z / float(_10436);
                    bool _10518 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_10424 == 0)
                    {
                        _10425 = _10398;
                    }
                    else
                    {
                        if (_10424 == 1)
                        {
                            _10425 = _10402;
                        }
                        else
                        {
                            _10425 = _10406;
                        }
                    }
                    vec4 _10536 = vec4(draw.cascadeShadow.data[14].x + (float(_10424) * _10516), draw.cascadeShadow.data[14].y, _10516, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _10587 = vec4(garnet_varying0, 1.0) * _10425;
                        float _10589 = _10587.w;
                        vec3 _10575 = _10587.xyz / vec3(_10589);
                        if (_10589 <= 0.0)
                        {
                            _10576 = true;
                        }
                        else
                        {
                            _10576 = abs(_10575.x) > 1.0;
                        }
                        if (_10576)
                        {
                            _10576 = true;
                        }
                        else
                        {
                            _10576 = abs(_10575.y) > 1.0;
                        }
                        if (_10576)
                        {
                            _10576 = true;
                        }
                        else
                        {
                            _10576 = _10575.z < 0.0;
                        }
                        if (_10576)
                        {
                            _10576 = true;
                        }
                        else
                        {
                            _10576 = _10575.z > 1.0;
                        }
                        if (_10576)
                        {
                            _10574 = 1.0;
                            break;
                        }
                        vec3 _10625 = _10575;
                        vec2 _10629 = (_10625.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _11170 = _10625;
                        _11170.x = _10629.x;
                        _11170.y = _10629.y;
                        _10575 = _11170;
                        vec2 _10635 = _10536.zw * _10420;
                        if (_10518)
                        {
                            _10577 = 1;
                        }
                        else
                        {
                            _10577 = 0;
                        }
                        int _10640 = -_10577;
                        int _10578 = _10640;
                        float _10579 = 0.0;
                        for (;;)
                        {
                            if (!(_10578 <= _10577))
                            {
                                break;
                            }
                            int _10580 = _10640;
                            for (;;)
                            {
                                if (!(_10580 <= _10577))
                                {
                                    break;
                                }
                                vec2 _10673 = _10536.xy + (clamp((_10575.xy * _10635) + vec2(float(_10580), float(_10578)), vec2(0.5), _10635 - vec2(0.5)) / _10420);
                                float _10675 = _10673.y;
                                _10673.y = mix(_10675, 1.0 - _10675, draw.options.z);
                                if ((_10575.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10673, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10582 = 1.0;
                                }
                                else
                                {
                                    _10582 = 0.0;
                                }
                                _10580++;
                                _10579 += _10582;
                                continue;
                            }
                            _10578++;
                            continue;
                        }
                        float _10706 = _10579;
                        if (_10577 == 1)
                        {
                            _10579 = 9.0;
                        }
                        else
                        {
                            _10579 = 1.0;
                        }
                        _10574 = 1.0 - ((draw.cascadeShadow.data[13].z * _10706) / _10579);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _10426 = (_10424 + 1) < _10436;
                    }
                    else
                    {
                        _10426 = false;
                    }
                    if (_10426)
                    {
                        float _10553 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _10427);
                        if (_10553 > 0.0)
                        {
                            int _10557 = _10424 + 1;
                            if (_10557 == 1)
                            {
                                _10431 = _10402;
                            }
                            else
                            {
                                _10431 = _10406;
                            }
                            vec4 _10565 = vec4(draw.cascadeShadow.data[14].x + (float(_10557) * _10516), draw.cascadeShadow.data[14].y, _10516, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _10735 = vec4(garnet_varying0, 1.0) * _10431;
                                float _10737 = _10735.w;
                                vec3 _10723 = _10735.xyz / vec3(_10737);
                                if (_10737 <= 0.0)
                                {
                                    _10724 = true;
                                }
                                else
                                {
                                    _10724 = abs(_10723.x) > 1.0;
                                }
                                if (_10724)
                                {
                                    _10724 = true;
                                }
                                else
                                {
                                    _10724 = abs(_10723.y) > 1.0;
                                }
                                if (_10724)
                                {
                                    _10724 = true;
                                }
                                else
                                {
                                    _10724 = _10723.z < 0.0;
                                }
                                if (_10724)
                                {
                                    _10724 = true;
                                }
                                else
                                {
                                    _10724 = _10723.z > 1.0;
                                }
                                if (_10724)
                                {
                                    _10722 = 1.0;
                                    break;
                                }
                                vec3 _10773 = _10723;
                                vec2 _10777 = (_10773.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _11176 = _10773;
                                _11176.x = _10777.x;
                                _11176.y = _10777.y;
                                _10723 = _11176;
                                vec2 _10783 = _10565.zw * _10420;
                                if (_10518)
                                {
                                    _10725 = 1;
                                }
                                else
                                {
                                    _10725 = 0;
                                }
                                int _10788 = -_10725;
                                int _10726 = _10788;
                                float _10727 = 0.0;
                                for (;;)
                                {
                                    if (!(_10726 <= _10725))
                                    {
                                        break;
                                    }
                                    int _10728 = _10788;
                                    for (;;)
                                    {
                                        if (!(_10728 <= _10725))
                                        {
                                            break;
                                        }
                                        vec2 _10821 = _10565.xy + (clamp((_10723.xy * _10783) + vec2(float(_10728), float(_10726)), vec2(0.5), _10783 - vec2(0.5)) / _10420);
                                        float _10823 = _10821.y;
                                        _10821.y = mix(_10823, 1.0 - _10823, draw.options.z);
                                        if ((_10723.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _10821, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10730 = 1.0;
                                        }
                                        else
                                        {
                                            _10730 = 0.0;
                                        }
                                        _10728++;
                                        _10727 += _10730;
                                        continue;
                                    }
                                    _10726++;
                                    continue;
                                }
                                float _10854 = _10727;
                                if (_10725 == 1)
                                {
                                    _10727 = 9.0;
                                }
                                else
                                {
                                    _10727 = 1.0;
                                }
                                _10722 = 1.0 - ((draw.cascadeShadow.data[13].z * _10854) / _10727);
                                break;
                            } while(false);
                            _10422 = mix(_10574, _10722, _10553);
                            break;
                        }
                    }
                    _10422 = _10574;
                    break;
                } while(false);
                occlusion_1 = occlusion * _10422;
            }
            else
            {
                if (draw.boundShadow.data[_4526].z > 0.0)
                {
                    mat4 _10005 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4560 = slot + 4;
                    uvec2 _10012 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _10019 = vec2(float(_10012.x), float(_10012.y));
                    do
                    {
                        vec2 _10034 = draw.boundShadow.data[_4560].zw * _10019;
                        if (draw.boundShadow.data[_4526].z == 2.0)
                        {
                            vec3 _10089 = garnet_varying0 - vec4(_10005[0].w, _10005[1].w, _10005[2].w, _11181).xyz;
                            do
                            {
                                vec3 _10209 = abs(_10089);
                                float _10210 = _10209.x;
                                float _10211 = _10209.y;
                                if (_10210 >= _10211)
                                {
                                    _10202 = _10210 >= _10209.z;
                                }
                                else
                                {
                                    _10202 = false;
                                }
                                if (_10202)
                                {
                                    bool _10256 = _10089.x >= 0.0;
                                    if (_10256)
                                    {
                                        _10203 = 0;
                                    }
                                    else
                                    {
                                        _10203 = 1;
                                    }
                                    if (_10256)
                                    {
                                        _10204 = _10089.z;
                                    }
                                    else
                                    {
                                        _10204 = -_10089.z;
                                    }
                                    _10205 = vec3(_10204, _10089.y, _10210);
                                }
                                else
                                {
                                    float _10220 = _10209.z;
                                    if (_10211 >= _10220)
                                    {
                                        bool _10239 = _10089.y >= 0.0;
                                        if (_10239)
                                        {
                                            _10203 = 2;
                                        }
                                        else
                                        {
                                            _10203 = 3;
                                        }
                                        if (_10239)
                                        {
                                            _10204 = -_10089.z;
                                        }
                                        else
                                        {
                                            _10204 = _10089.z;
                                        }
                                        _10205 = vec3(-_10089.x, _10204, _10211);
                                    }
                                    else
                                    {
                                        bool _10224 = _10089.z >= 0.0;
                                        if (_10224)
                                        {
                                            _10203 = 4;
                                        }
                                        else
                                        {
                                            _10203 = 5;
                                        }
                                        if (_10224)
                                        {
                                            _10204 = -_10089.x;
                                        }
                                        else
                                        {
                                            _10204 = _10089.x;
                                        }
                                        _10205 = vec3(_10204, _10089.y, _10220);
                                    }
                                }
                                vec4 _10330 = vec4(_11181, _11181, _11181, _10005[3].x);
                                float _10271 = _10330.w;
                                vec4 _10349 = vec4(_11181, _11181, _11181, _10005[3].y);
                                float _10273 = _10349.w;
                                if (_10205.z < _10271)
                                {
                                    _10202 = true;
                                }
                                else
                                {
                                    _10202 = _10205.z > _10273;
                                }
                                if (_10202)
                                {
                                    _10201 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _10284 = vec2(1.5, 1.0) / _10034;
                                _10201 = vec3((clamp(((_10205.xy * vec2(0.5, -0.5)) / vec2(_10205.z)) + vec2(0.5), _10284, vec2(1.0) - _10284) + vec2(float(_10203 - 3 * (_10203 / 3)), float(_10203 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_10273 / (_10273 - _10271)) * (1.0 - (_10271 / _10205.z)));
                                break;
                            } while(false);
                            _10022 = _10201;
                            if (_10201.z < 0.0)
                            {
                                _10021 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _10039 = vec4(garnet_varying0, 1.0) * _10005;
                            float _10041 = _10039.w;
                            _10022 = _10039.xyz / vec3(_10041);
                            if (_10041 <= 0.0)
                            {
                                _10023 = true;
                            }
                            else
                            {
                                _10023 = abs(_10022.x) > 1.0;
                            }
                            if (_10023)
                            {
                                _10023 = true;
                            }
                            else
                            {
                                _10023 = abs(_10022.y) > 1.0;
                            }
                            if (_10023)
                            {
                                _10023 = true;
                            }
                            else
                            {
                                _10023 = _10022.z < 0.0;
                            }
                            if (_10023)
                            {
                                _10023 = true;
                            }
                            else
                            {
                                _10023 = _10022.z > 1.0;
                            }
                            if (_10023)
                            {
                                _10021 = 1.0;
                                break;
                            }
                            vec3 _10077 = _10022;
                            vec2 _10081 = (_10077.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _11152 = _10077;
                            _11152.x = _10081.x;
                            _11152.y = _10081.y;
                            _10022 = _11152;
                        }
                        if (draw.boundShadow.data[_4526].z == 3.0)
                        {
                            _10024 = 1;
                        }
                        else
                        {
                            _10024 = 0;
                        }
                        int _10101 = -_10024;
                        int _10025 = _10101;
                        float _10026 = 0.0;
                        for (;;)
                        {
                            if (!(_10025 <= _10024))
                            {
                                break;
                            }
                            int _10027 = _10101;
                            for (;;)
                            {
                                if (!(_10027 <= _10024))
                                {
                                    break;
                                }
                                vec2 _10134 = draw.boundShadow.data[_4560].xy + (clamp((_10022.xy * _10034) + vec2(float(_10027), float(_10025)), vec2(0.5), _10034 - vec2(0.5)) / _10019);
                                float _10136 = _10134.y;
                                _10134.y = mix(_10136, 1.0 - _10136, draw.options.z);
                                if ((_10022.z - draw.boundShadow.data[_4526].x) > dot(textureLod(garnet_sampler1, _10134, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10029 = 1.0;
                                }
                                else
                                {
                                    _10029 = 0.0;
                                }
                                _10027++;
                                _10026 += _10029;
                                continue;
                            }
                            _10025++;
                            continue;
                        }
                        float _10169 = _10026;
                        if (_10024 == 1)
                        {
                            _10026 = 9.0;
                        }
                        else
                        {
                            _10026 = 1.0;
                        }
                        _10021 = 1.0 - ((draw.boundShadow.data[_4526].y * _10169) / _10026);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _10021;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_4439].xyz * gain) * gain) * occlusion_1;
            vec3 direction = sunDir / vec3(_4422);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10875 = max(dot(normal, direction), 0.0);
                    if (_10875 <= 0.0)
                    {
                        _10870 = vec3(0.0);
                        break;
                    }
                    float _10880 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _10881 = eye + direction;
                    vec3 _10885 = _10881 * inversesqrt(max(dot(_10881, _10881), 9.9999999747524270787835121154785e-07));
                    float _10887 = max(dot(normal, _10885), 0.0);
                    float _10890 = max(roughness, 0.0900000035762786865234375);
                    float _10893 = ((_10890 * _10890) * _10890) * _10890;
                    float _10897 = ((_10887 * _10887) * (_10893 - 1.0)) + 1.0;
                    float _10902 = 1.0 - _10893;
                    vec3 _10916 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _10921 = _10916 + ((vec3(1.0) - _10916) * pow(1.0 - clamp(dot(eye, _10885), 0.0, 1.0), 5.0));
                    _10870 = (((((vec3(1.0) - _10921) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_10921 * (_10893 / ((3.1415927410125732421875 * _10897) * _10897))) * (0.5 / max((_10875 * sqrt(((_10880 * _10880) * _10902) + _10893)) + (_10880 * sqrt(((_10875 * _10875) * _10902) + _10893)), 9.9999997473787516355514526367188e-06)))) * _10875;
                    break;
                } while(false);
                reflected += (radiance * _10870);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4920 = min(int(draw.clusterParams.x + 0.5), 248);
        vec3 reflected_1;
        if (_4920 > 0)
        {
            int _4945 = max(int(vec2(_11181, float(uvec2(textureSize(garnet_sampler12, 0)).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _4956 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _4961 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _4966 = max(int(draw.clusterGridParams.z + 0.5), 1);
                vec2 ndc = garnet_varying9.xy / vec2(max(abs(garnet_varying9.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw.clusterViewZ, vec4(garnet_varying0, 1.0)), draw.clusterDepthParams.x) / max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_4966))), 0, _4966 - 1) * (_4956 * _4961)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_4961))), 0, _4961 - 1) * _4956)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_4956))), 0, _4956 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(vec2(_11181, float(uvec2(textureSize(garnet_sampler15, 0)).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5054 = y;
                y = min(int(texelFetch(garnet_sampler15, ivec2(0, _5054), 0).x + 0.5), 64);
                x = _5054;
            }
            else
            {
                y = _4920;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            vec3 light_1;
            float _10962;
            vec3 _10975;
            for (;;)
            {
                bool _272_ladder_break = false;
                do
                {
                    if (!(k < 248))
                    {
                        _272_ladder_break = true;
                        break;
                    }
                    if (k >= y)
                    {
                        _272_ladder_break = true;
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
                            directionalShadow = e_1 >= _4920;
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
                        row = (_4945 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    vec4 _sampled_5 = texelFetch(garnet_sampler12, ivec2(0, row), 0);
                    vec4 _sampled_6 = texelFetch(garnet_sampler12, ivec2(1, row), 0);
                    vec4 _sampled_7 = texelFetch(garnet_sampler12, ivec2(2, row), 0);
                    float _5163 = _sampled_5.w;
                    bool _5164 = _5163 > 0.0;
                    if (_5164)
                    {
                        sunDir = _sampled_5.xyz - garnet_varying0;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5175 = max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5164)
                    {
                        directionalShadow = _5175 >= _5163;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5164)
                    {
                        rawIdx = max(1.0 - (_5175 / _5163), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    vec3 direction_1 = sunDir / vec3(_5175);
                    vec3 _5196 = _sampled_7.xyz;
                    if (dot(_5196, _5196) > 0.0)
                    {
                        _10962 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5196));
                    }
                    else
                    {
                        _10962 = 1.0;
                    }
                    float gain_1 = rawIdx * _10962;
                    vec3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10980 = max(dot(normal, direction_1), 0.0);
                            if (_10980 <= 0.0)
                            {
                                _10975 = vec3(0.0);
                                break;
                            }
                            float _10985 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                            vec3 _10986 = eye + direction_1;
                            vec3 _10990 = _10986 * inversesqrt(max(dot(_10986, _10986), 9.9999999747524270787835121154785e-07));
                            float _10992 = max(dot(normal, _10990), 0.0);
                            float _10995 = max(roughness, 0.0900000035762786865234375);
                            float _10998 = ((_10995 * _10995) * _10995) * _10995;
                            float _11002 = ((_10992 * _10992) * (_10998 - 1.0)) + 1.0;
                            float _11007 = 1.0 - _10998;
                            vec3 _11021 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                            vec3 _11026 = _11021 + ((vec3(1.0) - _11021) * pow(1.0 - clamp(dot(eye, _10990), 0.0, 1.0), 5.0));
                            _10975 = (((((vec3(1.0) - _11026) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_11026 * (_10998 / ((3.1415927410125732421875 * _11002) * _11002))) * (0.5 / max((_10980 * sqrt(((_10985 * _10985) * _11007) + _10998)) + (_10985 * sqrt(((_10980 * _10980) * _11007) + _10998)), 9.9999997473787516355514526367188e-06)))) * _10980;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10975);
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
                if (_272_ladder_break)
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
        vec3 _5292 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _326_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        reflected_1 = draw.environment.data[1].xyz;
                        _326_ladder_break = true;
                        break;
                    }
                    int _5307 = 2 * radius;
                    int _5308 = 4 + _5307;
                    if (draw.environment.data[_5308].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5308].xyz;
                    }
                    float _5346 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5307].xyz * draw.environment.data[3].y) * (1.0 - _5346)) / vec3(pow(max((1.0 + _5346) - ((2.0 * draw.environment.data[3].z) * dot(_5292, normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _326_ladder_break = true;
                    break;
                } while(false);
                if (_326_ladder_break)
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
        vec3 _5399 = mix(mix(sunDir, reflected_1, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            entryPointParam_mesh3dFragment = vec4(mix(vec3(1.0), _5399, vec3(alpha)), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = vec4(_5399 * alpha, alpha);
        break;
    } while(false);
}

