#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_matrix_float_4_4_32
{
    float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    float4x4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    float4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    float4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    float4 data[2];
};

struct Draw3D_std140
{
    float4x4 viewProjection;
    _Array_std140_matrix_float_4_4_32 models;
    float4 tint;
    float4 material;
    float4 attributes;
    float4 uvU;
    float4 uvV;
    _Array_std140_vector_float_4_23 environment;
    float4 options;
    float4x4 shadowView;
    float4 shadow;
    _Array_std140_matrix_float_4_4_128 joints;
    float4 physical;
    float4 emission;
    float4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    float4 outline;
    float4 clipPlane;
    float4x4 inverseViewProjection;
    float4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    float4 lightmap;
    float4 lightmapRect;
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
};

constant float _11186 = {};

struct mesh3dFragment_out
{
    float4 entryPointParam_mesh3dFragment [[color(0)]];
};

struct mesh3dFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
    float4 input_worldTangent [[user(locn8)]];
    float4 input_currClip [[user(locn9)]];
    float4 input_prevClip [[user(locn10)]];
};

fragment mesh3dFragment_out mesh3dFragment(mesh3dFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> sceneDepthImage [[texture(8)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], texture2d<float> clusterDataImage [[texture(12)]], texture2d<float> reflectionProbeImage [[texture(14)]], texture2d<float> clusterGridImage [[texture(15)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler sceneDepthImageSmplr [[sampler(8)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], sampler clusterDataImageSmplr [[sampler(12)]], sampler reflectionProbeImageSmplr [[sampler(14)]], sampler clusterGridImageSmplr [[sampler(15)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    bool _5980 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _11046 = in.input_texcoord;
        float2 _11047 = in.input_texcoord1;
        float2 _11048 = in.input_texcoord2;
        float2 _11049 = in.input_texcoord3;
        float2 _5497;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5497 = _11049;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5497 = _11048;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5497 = _11047;
                break;
            }
            _5497 = _11046;
            break;
        } while(false);
        float3 _5523 = float3(_5497, 1.0);
        float _5527 = dot(draw.uvU.xyz, _5523);
        float _5531 = dot(draw.uvV.xyz, _5523);
        float2 _5520;
        if (draw.options.y > 0.0)
        {
            _5520 = float2(_5527, 1.0 - _5531);
        }
        else
        {
            _5520 = float2(_5527, _5531);
        }
        float4 _sampled = base.sample(baseSmplr, _5520);
        float4 texel = _sampled;
        float alpha_1 = (draw.tint.w * _sampled.w) * in.input_vertexColor.w;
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
            discard_fragment();
        }
        if (draw.shadow.z == 2.0)
        {
            out.entryPointParam_mesh3dFragment = float4(draw.tint.xyz, 1.0);
            break;
        }
        if (draw.shadow.z == 1.0)
        {
            float3 _545 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _551 = _545.xy - (_545.yz * float2(0.0039215688593685626983642578125));
            float3 _11108 = _545;
            _11108.x = _551.x;
            _11108.y = _551.y;
            out.entryPointParam_mesh3dFragment = float4(_11108, 1.0);
            break;
        }
        if (draw.shadow.z == 3.0)
        {
            float2 currNdc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
            float2 prevNdc = in.input_prevClip.xy / float2(precise::max(abs(in.input_prevClip.w), 9.9999999747524270787835121154785e-07));
            out.entryPointParam_mesh3dFragment = float4(float2((currNdc.x * 0.5) + 0.5, 0.5 - (currNdc.y * 0.5)) - float2((prevNdc.x * 0.5) + 0.5, 0.5 - (prevNdc.y * 0.5)), 0.0, 1.0);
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
            uint2 _5549 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_5549.x), float(_5549.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _695 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _695.y = _695.y * draw.sceneDepthParams.w;
                float4 _709 = draw.inverseViewProjection * float4(_695, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_709.xyz / float3(_709.w)) - in.input_worldPosition));
            }
        }
        float3 geomNormal;
        if (draw.attributes.z > 0.0)
        {
            if (texel.w > 0.0)
            {
                geomNormal = texel.xyz / float3(texel.w);
            }
            else
            {
                geomNormal = float3(0.0);
            }
            float4 _11114 = texel;
            _11114.x = geomNormal.x;
            _11114.y = geomNormal.y;
            _11114.z = geomNormal.z;
            texel = _11114;
        }
        float roughness;
        if (dot(in.input_worldNormal, in.input_worldNormal) > 0.0)
        {
            if (gl_FrontFacing)
            {
                roughness = 1.0;
            }
            else
            {
                roughness = -1.0;
            }
            geomNormal = fast::normalize(in.input_worldNormal) * roughness;
        }
        else
        {
            geomNormal = fast::normalize(cross(dfdx(in.input_worldPosition), -dfdy(in.input_worldPosition)));
        }
        float metallic;
        if (draw.mapFlags.x != 0.0)
        {
            float _5576 = abs(draw.mapFlags.x) - 1.0;
            float2 _11054 = in.input_texcoord;
            float2 _11055 = in.input_texcoord1;
            float2 _11056 = in.input_texcoord2;
            float2 _11057 = in.input_texcoord3;
            float2 _5578;
            do
            {
                if (_5576 > 2.5)
                {
                    _5578 = _11057;
                    break;
                }
                if (_5576 > 1.5)
                {
                    _5578 = _11056;
                    break;
                }
                if (_5576 > 0.5)
                {
                    _5578 = _11055;
                    break;
                }
                _5578 = _11054;
                break;
            } while(false);
            float2 _5601;
            if (draw.mapFlags.x < 0.0)
            {
                _5601 = float2(_5578.x, 1.0 - _5578.y);
            }
            else
            {
                _5601 = _5578;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _5601);
            roughness = draw.physical.z * _sampled_2.y;
            metallic = draw.physical.y * _sampled_2.z;
        }
        else
        {
            roughness = draw.physical.z;
            metallic = draw.physical.y;
        }
        float3 normal;
        if (draw.mapFlags.y != 0.0)
        {
            float _5616 = abs(draw.mapFlags.y) - 1.0;
            float2 _11062 = in.input_texcoord;
            float2 _11063 = in.input_texcoord1;
            float2 _11064 = in.input_texcoord2;
            float2 _11065 = in.input_texcoord3;
            float2 _5618;
            do
            {
                if (_5616 > 2.5)
                {
                    _5618 = _11065;
                    break;
                }
                if (_5616 > 1.5)
                {
                    _5618 = _11064;
                    break;
                }
                if (_5616 > 0.5)
                {
                    _5618 = _11063;
                    break;
                }
                _5618 = _11062;
                break;
            } while(false);
            float2 _5641;
            if (draw.mapFlags.y < 0.0)
            {
                _5641 = float2(_5618.x, 1.0 - _5618.y);
            }
            else
            {
                _5641 = _5618;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _5641);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _5752;
                do
                {
                    float3 _5761 = in.input_worldTangent.xyz - (geomNormal * dot(geomNormal, in.input_worldTangent.xyz));
                    float _5762 = dot(_5761, _5761);
                    if (_5762 < 9.9999999600419720025001879548654e-13)
                    {
                        _5752 = geomNormal;
                        break;
                    }
                    float3 _5767 = _5761 * rsqrt(_5762);
                    float _5753;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _5753 = -1.0;
                    }
                    else
                    {
                        _5753 = 1.0;
                    }
                    float3 _5778 = (encoded * 2.0) - float3(1.0);
                    float3 _5788 = ((_5767 * (_5778.x * draw.physical.w)) + ((cross(geomNormal, _5767) * _5753) * (_5778.y * draw.physical.w))) + (geomNormal * _5778.z);
                    float3 _5754;
                    if (dot(_5788, _5788) > 9.9999999600419720025001879548654e-13)
                    {
                        _5754 = fast::normalize(_5788);
                    }
                    else
                    {
                        _5754 = geomNormal;
                    }
                    _5752 = _5754;
                    break;
                } while(false);
                normal = _5752;
            }
            else
            {
                float3 _5655 = dfdx(in.input_worldPosition);
                float3 _5662 = dfdy(in.input_worldPosition);
                float3 _5659 = -_5662;
                float2 _5665 = dfdx(_5618);
                float2 _5672 = dfdy(_5618);
                float2 _5669 = -_5672;
                float3 _5674;
                do
                {
                    float _5680 = _5665.x;
                    float _5681 = _5669.y;
                    float _5683 = _5665.y;
                    float _5684 = _5669.x;
                    float _5686 = (_5680 * _5681) - (_5683 * _5684);
                    if (abs(_5686) < 9.999999717180685365747194737196e-10)
                    {
                        _5674 = geomNormal;
                        break;
                    }
                    float _5739;
                    if (_5686 > 0.0)
                    {
                        _5739 = 1.0;
                    }
                    else
                    {
                        if (_5686 < 0.0)
                        {
                            _5739 = -1.0;
                        }
                        else
                        {
                            _5739 = 0.0;
                        }
                    }
                    float3 _5695 = ((_5655 * _5681) - (_5659 * _5683)) * _5739;
                    float3 _5698 = _5695 - (geomNormal * dot(geomNormal, _5695));
                    float _5699 = dot(_5698, _5698);
                    if (_5699 < 9.9999999600419720025001879548654e-13)
                    {
                        _5674 = geomNormal;
                        break;
                    }
                    float3 _5704 = _5698 * rsqrt(_5699);
                    float3 _5705 = cross(geomNormal, _5704);
                    float _5675;
                    if (dot(_5705, ((_5659 * _5680) - (_5655 * _5684)) * _5739) < 0.0)
                    {
                        _5675 = -1.0;
                    }
                    else
                    {
                        _5675 = 1.0;
                    }
                    float3 _5719 = (encoded * 2.0) - float3(1.0);
                    float3 _5729 = ((_5704 * (_5719.x * draw.physical.w)) + ((_5705 * _5675) * (_5719.y * draw.physical.w))) + (geomNormal * _5719.z);
                    float3 _5676;
                    if (dot(_5729, _5729) > 9.9999999600419720025001879548654e-13)
                    {
                        _5676 = fast::normalize(_5729);
                    }
                    else
                    {
                        _5676 = geomNormal;
                    }
                    _5674 = _5676;
                    break;
                } while(false);
                normal = _5674;
            }
        }
        else
        {
            normal = geomNormal;
        }
        if (draw.shadow.z == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4((normal * 0.5) + float3(0.5), roughness);
            break;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _5801 = abs(draw.mapFlags.z) - 1.0;
            float2 _11070 = in.input_texcoord;
            float2 _11071 = in.input_texcoord1;
            float2 _11072 = in.input_texcoord2;
            float2 _11073 = in.input_texcoord3;
            float2 _5803;
            do
            {
                if (_5801 > 2.5)
                {
                    _5803 = _11073;
                    break;
                }
                if (_5801 > 1.5)
                {
                    _5803 = _11072;
                    break;
                }
                if (_5801 > 0.5)
                {
                    _5803 = _11071;
                    break;
                }
                _5803 = _11070;
                break;
            } while(false);
            float2 _5826;
            if (draw.mapFlags.z < 0.0)
            {
                _5826 = float2(_5803.x, 1.0 - _5803.y);
            }
            else
            {
                _5826 = _5803;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _5826).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5841 = abs(draw.mapFlags.w) - 1.0;
            float2 _11078 = in.input_texcoord;
            float2 _11079 = in.input_texcoord1;
            float2 _11080 = in.input_texcoord2;
            float2 _11081 = in.input_texcoord3;
            float2 _5843;
            do
            {
                if (_5841 > 2.5)
                {
                    _5843 = _11081;
                    break;
                }
                if (_5841 > 1.5)
                {
                    _5843 = _11080;
                    break;
                }
                if (_5841 > 0.5)
                {
                    _5843 = _11079;
                    break;
                }
                _5843 = _11078;
                break;
            } while(false);
            float2 _5866;
            if (draw.mapFlags.w < 0.0)
            {
                _5866 = float2(_5843.x, 1.0 - _5843.y);
            }
            else
            {
                _5866 = _5843;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _5866).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _5879;
            do
            {
                if (debugView == 1)
                {
                    _5879 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5879 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5879 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5910 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5879 = float4(_5910, _5910, _5910, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5879 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _5971 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _5975 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _5979 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _5980 = false;
                int _5981;
                do
                {
                    int _5992 = int(draw.cascadeShadow.data[13].x);
                    if (_5992 < 2)
                    {
                        _5980 = true;
                        _5981 = -1;
                        break;
                    }
                    int _5982 = 0;
                    float4x4 _5983;
                    bool _5984;
                    bool _5985;
                    bool _5986;
                    bool _5987;
                    for (;;)
                    {
                        if (!(_5982 < 3))
                        {
                            break;
                        }
                        if (_5982 >= _5992)
                        {
                            break;
                        }
                        if (_5982 == 0)
                        {
                            _5983 = _5971;
                        }
                        else
                        {
                            if (_5982 == 1)
                            {
                                _5983 = _5975;
                            }
                            else
                            {
                                _5983 = _5979;
                            }
                        }
                        float4 _6020 = float4(in.input_worldPosition, 1.0) * _5983;
                        float _6022 = _6020.w;
                        float3 _6024 = _6020.xyz / float3(_6022);
                        if (_6022 > 0.0)
                        {
                            _5984 = abs(_6024.x) <= 1.0;
                        }
                        else
                        {
                            _5984 = false;
                        }
                        if (_5984)
                        {
                            _5985 = abs(_6024.y) <= 1.0;
                        }
                        else
                        {
                            _5985 = false;
                        }
                        if (_5985)
                        {
                            _5986 = _6024.z >= 0.0;
                        }
                        else
                        {
                            _5986 = false;
                        }
                        if (_5986)
                        {
                            _5987 = _6024.z <= 1.0;
                        }
                        else
                        {
                            _5987 = false;
                        }
                        if (_5987)
                        {
                            _5980 = true;
                            _5981 = _5982;
                            break;
                        }
                        _5982++;
                        continue;
                    }
                    if (_5980)
                    {
                        break;
                    }
                    _5980 = true;
                    _5981 = -1;
                    break;
                } while(false);
                float3 _5880;
                if (_5981 == 0)
                {
                    _5880 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_5981 == 1)
                    {
                        _5880 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_5981 == 2)
                        {
                            _5880 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5880 = float3(0.5);
                        }
                    }
                }
                _5879 = float4(_5880 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _5879;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _6068 = normal * normal;
        float3 _6065;
        if (normal.x >= 0.0)
        {
            _6065 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6065 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _6075 = _6065;
        if (normal.y >= 0.0)
        {
            _6065 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6065 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _6083 = _6065;
        if (normal.z >= 0.0)
        {
            _6065 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6065 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _11086 = in.input_texcoord;
            float2 _11087 = in.input_texcoord1;
            float2 _11088 = in.input_texcoord2;
            float2 _11089 = in.input_texcoord3;
            float _7169 = abs(draw.lightmap.x) - 1.0;
            float2 _7171;
            do
            {
                if (_7169 > 2.5)
                {
                    _7171 = _11089;
                    break;
                }
                if (_7169 > 1.5)
                {
                    _7171 = _11088;
                    break;
                }
                if (_7169 > 0.5)
                {
                    _7171 = _11087;
                    break;
                }
                _7171 = _11086;
                break;
            } while(false);
            float2 _7155 = (_7171 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _7194;
            if (draw.lightmap.x < 0.0)
            {
                _7194 = float2(_7155.x, 1.0 - _7155.y);
            }
            else
            {
                _7194 = _7155;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _7194).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6125 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6129 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6138 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6140 = _6125 - 1;
                int _6142 = _6129 - 1;
                float3 _6145 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_6138), float(_6140), float(_6142));
                int _6149 = clamp(int(floor(_6145.x)), 0, _6138);
                int _6153 = clamp(int(floor(_6145.y)), 0, _6140);
                int _6157 = clamp(int(floor(_6145.z)), 0, _6142);
                int _6159 = min((_6149 + 1), _6138);
                int _6161 = min((_6153 + 1), _6140);
                int _6163 = min((_6157 + 1), _6142);
                float3 _6168 = _6145 - float3(float(_6149), float(_6153), float(_6157));
                int _6194 = (_6157 * _6125) + _6153;
                int _6190;
                if (draw.probeGrid.z > 0.5)
                {
                    _6190 = ((_6125 * _6129) - 1) - _6194;
                }
                else
                {
                    _6190 = _6194;
                }
                int _6202 = _6149 * 7;
                float4 _6207 = probeVolumeImage.read(uint2(int2(_6202, _6190)), 0);
                float4 _6214 = probeVolumeImage.read(uint2(int2(_6202 + 1, _6190)), 0);
                float4 _6221 = probeVolumeImage.read(uint2(int2(_6202 + 2, _6190)), 0);
                float4 _6228 = probeVolumeImage.read(uint2(int2(_6202 + 3, _6190)), 0);
                float4 _6235 = probeVolumeImage.read(uint2(int2(_6202 + 4, _6190)), 0);
                float4 _6242 = probeVolumeImage.read(uint2(int2(_6202 + 5, _6190)), 0);
                float _6278 = 1.09254801273345947265625 * normal.x;
                float3 _6308 = precise::max(((((((((_6207.xyz * 0.2820949852466583251953125) + (float3(_6207.w, _6214.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6214.zw, _6221.x) * (0.48860299587249755859375 * normal.z))) + (_6221.yzw * (0.48860299587249755859375 * normal.x))) + (_6228.xyz * (_6278 * normal.y))) + (float3(_6228.w, _6235.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6235.zw, _6242.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6242.yzw * (_6278 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6202 + 6, _6190)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6313 = (_6157 * _6125) + _6153;
                int _6309;
                if (draw.probeGrid.z > 0.5)
                {
                    _6309 = ((_6125 * _6129) - 1) - _6313;
                }
                else
                {
                    _6309 = _6313;
                }
                int _6321 = _6159 * 7;
                float4 _6326 = probeVolumeImage.read(uint2(int2(_6321, _6309)), 0);
                float4 _6333 = probeVolumeImage.read(uint2(int2(_6321 + 1, _6309)), 0);
                float4 _6340 = probeVolumeImage.read(uint2(int2(_6321 + 2, _6309)), 0);
                float4 _6347 = probeVolumeImage.read(uint2(int2(_6321 + 3, _6309)), 0);
                float4 _6354 = probeVolumeImage.read(uint2(int2(_6321 + 4, _6309)), 0);
                float4 _6361 = probeVolumeImage.read(uint2(int2(_6321 + 5, _6309)), 0);
                float _6397 = 1.09254801273345947265625 * normal.x;
                float3 _6427 = precise::max(((((((((_6326.xyz * 0.2820949852466583251953125) + (float3(_6326.w, _6333.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6333.zw, _6340.x) * (0.48860299587249755859375 * normal.z))) + (_6340.yzw * (0.48860299587249755859375 * normal.x))) + (_6347.xyz * (_6397 * normal.y))) + (float3(_6347.w, _6354.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6354.zw, _6361.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6361.yzw * (_6397 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6321 + 6, _6309)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6432 = (_6157 * _6125) + _6161;
                int _6428;
                if (draw.probeGrid.z > 0.5)
                {
                    _6428 = ((_6125 * _6129) - 1) - _6432;
                }
                else
                {
                    _6428 = _6432;
                }
                int _6440 = _6149 * 7;
                float4 _6445 = probeVolumeImage.read(uint2(int2(_6440, _6428)), 0);
                float4 _6452 = probeVolumeImage.read(uint2(int2(_6440 + 1, _6428)), 0);
                float4 _6459 = probeVolumeImage.read(uint2(int2(_6440 + 2, _6428)), 0);
                float4 _6466 = probeVolumeImage.read(uint2(int2(_6440 + 3, _6428)), 0);
                float4 _6473 = probeVolumeImage.read(uint2(int2(_6440 + 4, _6428)), 0);
                float4 _6480 = probeVolumeImage.read(uint2(int2(_6440 + 5, _6428)), 0);
                float _6516 = 1.09254801273345947265625 * normal.x;
                float3 _6546 = precise::max(((((((((_6445.xyz * 0.2820949852466583251953125) + (float3(_6445.w, _6452.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6452.zw, _6459.x) * (0.48860299587249755859375 * normal.z))) + (_6459.yzw * (0.48860299587249755859375 * normal.x))) + (_6466.xyz * (_6516 * normal.y))) + (float3(_6466.w, _6473.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6473.zw, _6480.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6480.yzw * (_6516 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6440 + 6, _6428)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6551 = (_6157 * _6125) + _6161;
                int _6547;
                if (draw.probeGrid.z > 0.5)
                {
                    _6547 = ((_6125 * _6129) - 1) - _6551;
                }
                else
                {
                    _6547 = _6551;
                }
                int _6559 = _6159 * 7;
                float4 _6564 = probeVolumeImage.read(uint2(int2(_6559, _6547)), 0);
                float4 _6571 = probeVolumeImage.read(uint2(int2(_6559 + 1, _6547)), 0);
                float4 _6578 = probeVolumeImage.read(uint2(int2(_6559 + 2, _6547)), 0);
                float4 _6585 = probeVolumeImage.read(uint2(int2(_6559 + 3, _6547)), 0);
                float4 _6592 = probeVolumeImage.read(uint2(int2(_6559 + 4, _6547)), 0);
                float4 _6599 = probeVolumeImage.read(uint2(int2(_6559 + 5, _6547)), 0);
                float _6635 = 1.09254801273345947265625 * normal.x;
                float3 _6665 = precise::max(((((((((_6564.xyz * 0.2820949852466583251953125) + (float3(_6564.w, _6571.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6571.zw, _6578.x) * (0.48860299587249755859375 * normal.z))) + (_6578.yzw * (0.48860299587249755859375 * normal.x))) + (_6585.xyz * (_6635 * normal.y))) + (float3(_6585.w, _6592.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6592.zw, _6599.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6599.yzw * (_6635 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6559 + 6, _6547)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6670 = (_6163 * _6125) + _6153;
                int _6666;
                if (draw.probeGrid.z > 0.5)
                {
                    _6666 = ((_6125 * _6129) - 1) - _6670;
                }
                else
                {
                    _6666 = _6670;
                }
                int _6678 = _6149 * 7;
                float4 _6683 = probeVolumeImage.read(uint2(int2(_6678, _6666)), 0);
                float4 _6690 = probeVolumeImage.read(uint2(int2(_6678 + 1, _6666)), 0);
                float4 _6697 = probeVolumeImage.read(uint2(int2(_6678 + 2, _6666)), 0);
                float4 _6704 = probeVolumeImage.read(uint2(int2(_6678 + 3, _6666)), 0);
                float4 _6711 = probeVolumeImage.read(uint2(int2(_6678 + 4, _6666)), 0);
                float4 _6718 = probeVolumeImage.read(uint2(int2(_6678 + 5, _6666)), 0);
                float _6754 = 1.09254801273345947265625 * normal.x;
                float3 _6784 = precise::max(((((((((_6683.xyz * 0.2820949852466583251953125) + (float3(_6683.w, _6690.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6690.zw, _6697.x) * (0.48860299587249755859375 * normal.z))) + (_6697.yzw * (0.48860299587249755859375 * normal.x))) + (_6704.xyz * (_6754 * normal.y))) + (float3(_6704.w, _6711.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6711.zw, _6718.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6718.yzw * (_6754 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6678 + 6, _6666)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6789 = (_6163 * _6125) + _6153;
                int _6785;
                if (draw.probeGrid.z > 0.5)
                {
                    _6785 = ((_6125 * _6129) - 1) - _6789;
                }
                else
                {
                    _6785 = _6789;
                }
                int _6797 = _6159 * 7;
                float4 _6802 = probeVolumeImage.read(uint2(int2(_6797, _6785)), 0);
                float4 _6809 = probeVolumeImage.read(uint2(int2(_6797 + 1, _6785)), 0);
                float4 _6816 = probeVolumeImage.read(uint2(int2(_6797 + 2, _6785)), 0);
                float4 _6823 = probeVolumeImage.read(uint2(int2(_6797 + 3, _6785)), 0);
                float4 _6830 = probeVolumeImage.read(uint2(int2(_6797 + 4, _6785)), 0);
                float4 _6837 = probeVolumeImage.read(uint2(int2(_6797 + 5, _6785)), 0);
                float _6873 = 1.09254801273345947265625 * normal.x;
                float3 _6903 = precise::max(((((((((_6802.xyz * 0.2820949852466583251953125) + (float3(_6802.w, _6809.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6809.zw, _6816.x) * (0.48860299587249755859375 * normal.z))) + (_6816.yzw * (0.48860299587249755859375 * normal.x))) + (_6823.xyz * (_6873 * normal.y))) + (float3(_6823.w, _6830.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6830.zw, _6837.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6837.yzw * (_6873 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6797 + 6, _6785)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6908 = (_6163 * _6125) + _6161;
                int _6904;
                if (draw.probeGrid.z > 0.5)
                {
                    _6904 = ((_6125 * _6129) - 1) - _6908;
                }
                else
                {
                    _6904 = _6908;
                }
                int _6916 = _6149 * 7;
                float4 _6921 = probeVolumeImage.read(uint2(int2(_6916, _6904)), 0);
                float4 _6928 = probeVolumeImage.read(uint2(int2(_6916 + 1, _6904)), 0);
                float4 _6935 = probeVolumeImage.read(uint2(int2(_6916 + 2, _6904)), 0);
                float4 _6942 = probeVolumeImage.read(uint2(int2(_6916 + 3, _6904)), 0);
                float4 _6949 = probeVolumeImage.read(uint2(int2(_6916 + 4, _6904)), 0);
                float4 _6956 = probeVolumeImage.read(uint2(int2(_6916 + 5, _6904)), 0);
                float _6992 = 1.09254801273345947265625 * normal.x;
                float3 _7022 = precise::max(((((((((_6921.xyz * 0.2820949852466583251953125) + (float3(_6921.w, _6928.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6928.zw, _6935.x) * (0.48860299587249755859375 * normal.z))) + (_6935.yzw * (0.48860299587249755859375 * normal.x))) + (_6942.xyz * (_6992 * normal.y))) + (float3(_6942.w, _6949.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6949.zw, _6956.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6956.yzw * (_6992 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6916 + 6, _6904)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7027 = (_6163 * _6125) + _6161;
                int _7023;
                if (draw.probeGrid.z > 0.5)
                {
                    _7023 = ((_6125 * _6129) - 1) - _7027;
                }
                else
                {
                    _7023 = _7027;
                }
                int _7035 = _6159 * 7;
                float4 _7040 = probeVolumeImage.read(uint2(int2(_7035, _7023)), 0);
                float4 _7047 = probeVolumeImage.read(uint2(int2(_7035 + 1, _7023)), 0);
                float4 _7054 = probeVolumeImage.read(uint2(int2(_7035 + 2, _7023)), 0);
                float4 _7061 = probeVolumeImage.read(uint2(int2(_7035 + 3, _7023)), 0);
                float4 _7068 = probeVolumeImage.read(uint2(int2(_7035 + 4, _7023)), 0);
                float4 _7075 = probeVolumeImage.read(uint2(int2(_7035 + 5, _7023)), 0);
                float _7111 = 1.09254801273345947265625 * normal.x;
                float3 _7141 = precise::max(((((((((_7040.xyz * 0.2820949852466583251953125) + (float3(_7040.w, _7047.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7047.zw, _7054.x) * (0.48860299587249755859375 * normal.z))) + (_7054.yzw * (0.48860299587249755859375 * normal.x))) + (_7061.xyz * (_7111 * normal.y))) + (float3(_7061.w, _7068.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7068.zw, _7075.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7075.yzw * (_7111 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7035 + 6, _7023)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _6178 = float3(_6168.x);
                float3 _6184 = float3(_6168.y);
                probe = mix(mix(mix(_6308, _6427, _6178), mix(_6546, _6665, _6178), _6184), mix(mix(_6784, _6903, _6178), mix(_7022, _7141, _6178), _6184), float3(_6168.z));
            }
            else
            {
                probe = ((_6075 * _6068.x) + (_6083 * _6068.y)) + (_6065 * _6068.z);
            }
            light = draw.environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        float3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _7370;
                do
                {
                    float3 _7376 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _7381 = precise::min(precise::min(_7376.x, _7376.y), _7376.z);
                    if (_7381 <= 0.0)
                    {
                        _7370 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7370 = 1.0;
                        break;
                    }
                    _7370 = fast::clamp(_7381 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7370 > 0.0)
                {
                    uint2 _7398 = uint2(reflectionProbeImage.get_width(), reflectionProbeImage.get_height());
                    float2 _7405 = float2(float(_7398.x), float(_7398.y));
                    float3 _7406;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7406 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7406 = normal;
                    }
                    float3 _7407;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _7487;
                        do
                        {
                            float _7488;
                            if (abs(_7406.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7406.x < 0.0)
                                {
                                    _7488 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7488 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7488 = _7406.x;
                            }
                            float _7489;
                            if (abs(_7406.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7406.y < 0.0)
                                {
                                    _7489 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7489 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7489 = _7406.y;
                            }
                            float _7490;
                            if (abs(_7406.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7406.z < 0.0)
                                {
                                    _7490 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7490 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7490 = _7406.z;
                            }
                            float3 _7528 = float3(_7488, _7489, _7490);
                            float3 _7533 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _7528, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _7528);
                            float _7538 = precise::min(precise::min(_7533.x, _7533.y), _7533.z);
                            if (_7538 <= 0.0)
                            {
                                _7487 = _7406;
                                break;
                            }
                            float3 _7544 = (in.input_worldPosition + (_7406 * _7538)) - draw.reflectionOrigin.xyz;
                            float3 _7491;
                            if (dot(_7544, _7544) > 1.0000000133514319600180897396058e-10)
                            {
                                _7491 = fast::normalize(_7544);
                            }
                            else
                            {
                                _7491 = _7406;
                            }
                            _7487 = _7491;
                            break;
                        } while(false);
                        _7407 = _7487;
                    }
                    else
                    {
                        _7407 = _7406;
                    }
                    float3 _7408;
                    if (abs(_7407.y) < 0.89999997615814208984375)
                    {
                        _7408 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7408 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7440 = fast::normalize(cross(_7408, _7407));
                    float _7443 = roughness * roughness;
                    float2 _7554;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7588 = abs(_7407);
                        float _7589 = _7588.x;
                        float _7590 = _7588.y;
                        bool _7582;
                        if (_7589 >= _7590)
                        {
                            _7582 = _7589 >= _7588.z;
                        }
                        else
                        {
                            _7582 = false;
                        }
                        int _7583;
                        float _7584;
                        float2 _7585;
                        if (_7582)
                        {
                            bool _7641 = _7407.x >= 0.0;
                            if (_7641)
                            {
                                _7583 = 0;
                            }
                            else
                            {
                                _7583 = 1;
                            }
                            if (_7641)
                            {
                                _7584 = -_7407.z;
                            }
                            else
                            {
                                _7584 = _7407.z;
                            }
                            _7585 = float2(_7584, -_7407.y) / float2(precise::max(_7589, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7599 = _7588.z;
                            if (_7590 >= _7599)
                            {
                                bool _7622 = _7407.y >= 0.0;
                                if (_7622)
                                {
                                    _7583 = 2;
                                }
                                else
                                {
                                    _7583 = 3;
                                }
                                if (_7622)
                                {
                                    _7584 = _7407.z;
                                }
                                else
                                {
                                    _7584 = -_7407.z;
                                }
                                _7585 = float2(_7407.x, _7584) / float2(precise::max(_7590, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7603 = _7407.z >= 0.0;
                                if (_7603)
                                {
                                    _7583 = 4;
                                }
                                else
                                {
                                    _7583 = 5;
                                }
                                if (_7603)
                                {
                                    _7584 = _7407.x;
                                }
                                else
                                {
                                    _7584 = -_7407.x;
                                }
                                _7585 = float2(_7584, -_7407.y) / float2(precise::max(_7599, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7661 = float2(0.5) / precise::max(_7405 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7677 = (fast::clamp((_7585 * 0.5) + float2(0.5), _7661, float2(1.0) - _7661) + float2(float(_7583 - 3 * (_7583 / 3)), float(_7583 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7679 = _7677.y;
                        _7554 = float2(_7677.x, mix(_7679, 1.0 - _7679, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7578 = acos(fast::clamp(_7407.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7554 = float2(fract(precise::atan2(_7407.z, _7407.x) * 0.15915493667125701904296875), mix(_7578, 1.0 - _7578, draw.clusterDepthParams.w));
                    }
                    float3 _7446 = _7440 * _7443;
                    float3 _7449 = fast::normalize(_7407 + _7446);
                    float2 _7683;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7717 = abs(_7449);
                        float _7718 = _7717.x;
                        float _7719 = _7717.y;
                        bool _7711;
                        if (_7718 >= _7719)
                        {
                            _7711 = _7718 >= _7717.z;
                        }
                        else
                        {
                            _7711 = false;
                        }
                        int _7712;
                        float _7713;
                        float2 _7714;
                        if (_7711)
                        {
                            bool _7770 = _7449.x >= 0.0;
                            if (_7770)
                            {
                                _7712 = 0;
                            }
                            else
                            {
                                _7712 = 1;
                            }
                            if (_7770)
                            {
                                _7713 = -_7449.z;
                            }
                            else
                            {
                                _7713 = _7449.z;
                            }
                            _7714 = float2(_7713, -_7449.y) / float2(precise::max(_7718, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7728 = _7717.z;
                            if (_7719 >= _7728)
                            {
                                bool _7751 = _7449.y >= 0.0;
                                if (_7751)
                                {
                                    _7712 = 2;
                                }
                                else
                                {
                                    _7712 = 3;
                                }
                                if (_7751)
                                {
                                    _7713 = _7449.z;
                                }
                                else
                                {
                                    _7713 = -_7449.z;
                                }
                                _7714 = float2(_7449.x, _7713) / float2(precise::max(_7719, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7732 = _7449.z >= 0.0;
                                if (_7732)
                                {
                                    _7712 = 4;
                                }
                                else
                                {
                                    _7712 = 5;
                                }
                                if (_7732)
                                {
                                    _7713 = _7449.x;
                                }
                                else
                                {
                                    _7713 = -_7449.x;
                                }
                                _7714 = float2(_7713, -_7449.y) / float2(precise::max(_7728, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7790 = float2(0.5) / precise::max(_7405 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7806 = (fast::clamp((_7714 * 0.5) + float2(0.5), _7790, float2(1.0) - _7790) + float2(float(_7712 - 3 * (_7712 / 3)), float(_7712 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7808 = _7806.y;
                        _7683 = float2(_7806.x, mix(_7808, 1.0 - _7808, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7707 = acos(fast::clamp(_7449.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7683 = float2(fract(precise::atan2(_7449.z, _7449.x) * 0.15915493667125701904296875), mix(_7707, 1.0 - _7707, draw.clusterDepthParams.w));
                    }
                    float3 _7453 = fast::normalize(_7407 - _7446);
                    float2 _7812;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7846 = abs(_7453);
                        float _7847 = _7846.x;
                        float _7848 = _7846.y;
                        bool _7840;
                        if (_7847 >= _7848)
                        {
                            _7840 = _7847 >= _7846.z;
                        }
                        else
                        {
                            _7840 = false;
                        }
                        int _7841;
                        float _7842;
                        float2 _7843;
                        if (_7840)
                        {
                            bool _7899 = _7453.x >= 0.0;
                            if (_7899)
                            {
                                _7841 = 0;
                            }
                            else
                            {
                                _7841 = 1;
                            }
                            if (_7899)
                            {
                                _7842 = -_7453.z;
                            }
                            else
                            {
                                _7842 = _7453.z;
                            }
                            _7843 = float2(_7842, -_7453.y) / float2(precise::max(_7847, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7857 = _7846.z;
                            if (_7848 >= _7857)
                            {
                                bool _7880 = _7453.y >= 0.0;
                                if (_7880)
                                {
                                    _7841 = 2;
                                }
                                else
                                {
                                    _7841 = 3;
                                }
                                if (_7880)
                                {
                                    _7842 = _7453.z;
                                }
                                else
                                {
                                    _7842 = -_7453.z;
                                }
                                _7843 = float2(_7453.x, _7842) / float2(precise::max(_7848, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7861 = _7453.z >= 0.0;
                                if (_7861)
                                {
                                    _7841 = 4;
                                }
                                else
                                {
                                    _7841 = 5;
                                }
                                if (_7861)
                                {
                                    _7842 = _7453.x;
                                }
                                else
                                {
                                    _7842 = -_7453.x;
                                }
                                _7843 = float2(_7842, -_7453.y) / float2(precise::max(_7857, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7919 = float2(0.5) / precise::max(_7405 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7935 = (fast::clamp((_7843 * 0.5) + float2(0.5), _7919, float2(1.0) - _7919) + float2(float(_7841 - 3 * (_7841 / 3)), float(_7841 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7937 = _7935.y;
                        _7812 = float2(_7935.x, mix(_7937, 1.0 - _7937, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7836 = acos(fast::clamp(_7453.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7812 = float2(fract(precise::atan2(_7453.z, _7453.x) * 0.15915493667125701904296875), mix(_7836, 1.0 - _7836, draw.clusterDepthParams.w));
                    }
                    float3 _7456 = cross(_7407, _7440) * _7443;
                    float3 _7459 = fast::normalize(_7407 + _7456);
                    float2 _7941;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7975 = abs(_7459);
                        float _7976 = _7975.x;
                        float _7977 = _7975.y;
                        bool _7969;
                        if (_7976 >= _7977)
                        {
                            _7969 = _7976 >= _7975.z;
                        }
                        else
                        {
                            _7969 = false;
                        }
                        int _7970;
                        float _7971;
                        float2 _7972;
                        if (_7969)
                        {
                            bool _8028 = _7459.x >= 0.0;
                            if (_8028)
                            {
                                _7970 = 0;
                            }
                            else
                            {
                                _7970 = 1;
                            }
                            if (_8028)
                            {
                                _7971 = -_7459.z;
                            }
                            else
                            {
                                _7971 = _7459.z;
                            }
                            _7972 = float2(_7971, -_7459.y) / float2(precise::max(_7976, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7986 = _7975.z;
                            if (_7977 >= _7986)
                            {
                                bool _8009 = _7459.y >= 0.0;
                                if (_8009)
                                {
                                    _7970 = 2;
                                }
                                else
                                {
                                    _7970 = 3;
                                }
                                if (_8009)
                                {
                                    _7971 = _7459.z;
                                }
                                else
                                {
                                    _7971 = -_7459.z;
                                }
                                _7972 = float2(_7459.x, _7971) / float2(precise::max(_7977, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7990 = _7459.z >= 0.0;
                                if (_7990)
                                {
                                    _7970 = 4;
                                }
                                else
                                {
                                    _7970 = 5;
                                }
                                if (_7990)
                                {
                                    _7971 = _7459.x;
                                }
                                else
                                {
                                    _7971 = -_7459.x;
                                }
                                _7972 = float2(_7971, -_7459.y) / float2(precise::max(_7986, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _8048 = float2(0.5) / precise::max(_7405 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _8064 = (fast::clamp((_7972 * 0.5) + float2(0.5), _8048, float2(1.0) - _8048) + float2(float(_7970 - 3 * (_7970 / 3)), float(_7970 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _8066 = _8064.y;
                        _7941 = float2(_8064.x, mix(_8066, 1.0 - _8066, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7965 = acos(fast::clamp(_7459.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7941 = float2(fract(precise::atan2(_7459.z, _7459.x) * 0.15915493667125701904296875), mix(_7965, 1.0 - _7965, draw.clusterDepthParams.w));
                    }
                    float3 _7464 = fast::normalize(_7407 - _7456);
                    float2 _8070;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _8104 = abs(_7464);
                        float _8105 = _8104.x;
                        float _8106 = _8104.y;
                        bool _8098;
                        if (_8105 >= _8106)
                        {
                            _8098 = _8105 >= _8104.z;
                        }
                        else
                        {
                            _8098 = false;
                        }
                        int _8099;
                        float _8100;
                        float2 _8101;
                        if (_8098)
                        {
                            bool _8157 = _7464.x >= 0.0;
                            if (_8157)
                            {
                                _8099 = 0;
                            }
                            else
                            {
                                _8099 = 1;
                            }
                            if (_8157)
                            {
                                _8100 = -_7464.z;
                            }
                            else
                            {
                                _8100 = _7464.z;
                            }
                            _8101 = float2(_8100, -_7464.y) / float2(precise::max(_8105, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _8115 = _8104.z;
                            if (_8106 >= _8115)
                            {
                                bool _8138 = _7464.y >= 0.0;
                                if (_8138)
                                {
                                    _8099 = 2;
                                }
                                else
                                {
                                    _8099 = 3;
                                }
                                if (_8138)
                                {
                                    _8100 = _7464.z;
                                }
                                else
                                {
                                    _8100 = -_7464.z;
                                }
                                _8101 = float2(_7464.x, _8100) / float2(precise::max(_8106, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _8119 = _7464.z >= 0.0;
                                if (_8119)
                                {
                                    _8099 = 4;
                                }
                                else
                                {
                                    _8099 = 5;
                                }
                                if (_8119)
                                {
                                    _8100 = _7464.x;
                                }
                                else
                                {
                                    _8100 = -_7464.x;
                                }
                                _8101 = float2(_8100, -_7464.y) / float2(precise::max(_8115, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _8177 = float2(0.5) / precise::max(_7405 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _8193 = (fast::clamp((_8101 * 0.5) + float2(0.5), _8177, float2(1.0) - _8177) + float2(float(_8099 - 3 * (_8099 / 3)), float(_8099 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _8195 = _8193.y;
                        _8070 = float2(_8193.x, mix(_8195, 1.0 - _8195, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _8094 = acos(fast::clamp(_7464.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _8070 = float2(fract(precise::atan2(_7464.z, _7464.x) * 0.15915493667125701904296875), mix(_8094, 1.0 - _8094, draw.clusterDepthParams.w));
                    }
                    float3 _7468 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(reflectionProbeImage.sample(reflectionProbeImageSmplr, _7554, level(0.0)).xyz, (((reflectionProbeImage.sample(reflectionProbeImageSmplr, _7683, level(0.0)).xyz + reflectionProbeImage.sample(reflectionProbeImageSmplr, _7812, level(0.0)).xyz) + reflectionProbeImage.sample(reflectionProbeImageSmplr, _7941, level(0.0)).xyz) + reflectionProbeImage.sample(reflectionProbeImageSmplr, _8070, level(0.0)).xyz) * 0.25, float3(_7443 * 0.800000011920928955078125)) * (_7468 + ((precise::max(float3(1.0 - roughness), _7468) - _7468) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7370));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_7370 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    float3 _8199;
                    if (dot(eye, eye) > 0.0)
                    {
                        _8199 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _8199 = normal;
                    }
                    float3 _8200;
                    if (abs(_8199.y) < 0.89999997615814208984375)
                    {
                        _8200 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _8200 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _8221 = fast::normalize(cross(_8200, _8199));
                    float _8224 = roughness * roughness;
                    float _8225 = _8224 * 5.0;
                    float _8302 = acos(fast::clamp(_8199.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _8232 = _8221 * _8224;
                    float3 _8235 = fast::normalize(_8199 + _8232);
                    float _8316 = acos(fast::clamp(_8235.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _8243 = fast::normalize(_8199 - _8232);
                    float _8330 = acos(fast::clamp(_8243.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _8250 = cross(_8199, _8221) * _8224;
                    float3 _8253 = fast::normalize(_8199 + _8250);
                    float _8344 = acos(fast::clamp(_8253.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _8262 = fast::normalize(_8199 - _8250);
                    float _8358 = acos(fast::clamp(_8262.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _8272 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _8289 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_8199.z, _8199.x) * 0.15915493667125701904296875), mix(_8302, 1.0 - _8302, draw.environment.data[21].w)), level(_8225)).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_8235.z, _8235.x) * 0.15915493667125701904296875), mix(_8316, 1.0 - _8316, draw.environment.data[21].w)), level(_8225)).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_8243.z, _8243.x) * 0.15915493667125701904296875), mix(_8330, 1.0 - _8330, draw.environment.data[21].w)), level(_8225)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_8253.z, _8253.x) * 0.15915493667125701904296875), mix(_8344, 1.0 - _8344, draw.environment.data[21].w)), level(_8225)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_8262.z, _8262.x) * 0.15915493667125701904296875), mix(_8358, 1.0 - _8358, draw.environment.data[21].w)), level(_8225)).xyz) * 0.25, float3(_8224 * 0.800000011920928955078125)) * (_8272 + ((precise::max(float3(1.0 - roughness), _8272) - _8272) * powr(1.0 - fast::clamp(dot(normal, eye), 0.0, 1.0), 5.0)));
                    reflected += (((_8289 * (float3(1.0) + (_8272 * ((_8224 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _7370)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    float3 _7206;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7206 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7206 = normal;
                    }
                    float3 _7207;
                    if (abs(_7206.y) < 0.89999997615814208984375)
                    {
                        _7207 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7207 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7228 = fast::normalize(cross(_7207, _7206));
                    float _7231 = roughness * roughness;
                    float _7232 = _7231 * 5.0;
                    float _7309 = acos(fast::clamp(_7206.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7239 = _7228 * _7231;
                    float3 _7242 = fast::normalize(_7206 + _7239);
                    float _7323 = acos(fast::clamp(_7242.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7250 = fast::normalize(_7206 - _7239);
                    float _7337 = acos(fast::clamp(_7250.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7257 = cross(_7206, _7228) * _7231;
                    float3 _7260 = fast::normalize(_7206 + _7257);
                    float _7351 = acos(fast::clamp(_7260.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7269 = fast::normalize(_7206 - _7257);
                    float _7365 = acos(fast::clamp(_7269.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7279 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _7296 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7206.z, _7206.x) * 0.15915493667125701904296875), mix(_7309, 1.0 - _7309, draw.environment.data[21].w)), level(_7232)).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7242.z, _7242.x) * 0.15915493667125701904296875), mix(_7323, 1.0 - _7323, draw.environment.data[21].w)), level(_7232)).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7250.z, _7250.x) * 0.15915493667125701904296875), mix(_7337, 1.0 - _7337, draw.environment.data[21].w)), level(_7232)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7260.z, _7260.x) * 0.15915493667125701904296875), mix(_7351, 1.0 - _7351, draw.environment.data[21].w)), level(_7232)).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7269.z, _7269.x) * 0.15915493667125701904296875), mix(_7365, 1.0 - _7365, draw.environment.data[21].w)), level(_7232)).xyz) * 0.25, float3(_7231 * 0.800000011920928955078125)) * (_7279 + ((precise::max(float3(1.0 - roughness), _7279) - _7279) * powr(1.0 - fast::clamp(dot(normal, eye), 0.0, 1.0), 5.0)));
                    reflected = reflected_2 + (((_7296 * (float3(1.0) + (_7279 * ((_7231 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * ambientOcclusion);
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
        float3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            float3 _2666 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _11186).xyz;
            uint2 _9815 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _9824;
            do
            {
                float3 _9832 = abs(_2666);
                float _9833 = _9832.x;
                float _9834 = _9832.y;
                bool _9825;
                if (_9833 >= _9834)
                {
                    _9825 = _9833 >= _9832.z;
                }
                else
                {
                    _9825 = false;
                }
                int _9826;
                float _9827;
                float3 _9828;
                if (_9825)
                {
                    bool _9879 = _2666.x >= 0.0;
                    if (_9879)
                    {
                        _9826 = 0;
                    }
                    else
                    {
                        _9826 = 1;
                    }
                    if (_9879)
                    {
                        _9827 = _2666.z;
                    }
                    else
                    {
                        _9827 = -_2666.z;
                    }
                    _9828 = float3(_9827, _2666.y, _9833);
                }
                else
                {
                    float _9843 = _9832.z;
                    if (_9834 >= _9843)
                    {
                        bool _9862 = _2666.y >= 0.0;
                        if (_9862)
                        {
                            _9826 = 2;
                        }
                        else
                        {
                            _9826 = 3;
                        }
                        if (_9862)
                        {
                            _9827 = -_2666.z;
                        }
                        else
                        {
                            _9827 = _2666.z;
                        }
                        _9828 = float3(-_2666.x, _9827, _9834);
                    }
                    else
                    {
                        bool _9847 = _2666.z >= 0.0;
                        if (_9847)
                        {
                            _9826 = 4;
                        }
                        else
                        {
                            _9826 = 5;
                        }
                        if (_9847)
                        {
                            _9827 = -_2666.x;
                        }
                        else
                        {
                            _9827 = _2666.x;
                        }
                        _9828 = float3(_9827, _2666.y, _9843);
                    }
                }
                float4 _9953 = float4(_11186, _11186, _11186, draw.shadowView[0][3]);
                float _9894 = _9953.w;
                float4 _9972 = float4(_11186, _11186, _11186, draw.shadowView[1][3]);
                float _9896 = _9972.w;
                if (_9828.z < _9894)
                {
                    _9825 = true;
                }
                else
                {
                    _9825 = _9828.z > _9896;
                }
                if (_9825)
                {
                    _9824 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _9907 = float2(1.5, 1.0) / float2(float(_9815.x), float(_9815.y));
                _9824 = float3((fast::clamp(((_9828.xy * float2(0.5, -0.5)) / float2(_9828.z)) + float2(0.5), _9907, float2(1.0) - _9907) + float2(float(_9826 - 3 * (_9826 / 3)), float(_9826 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9896 / (_9896 - _9894)) * (1.0 - (_9894 / _9828.z)));
                break;
            } while(false);
            float2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = float2(_9824.x, 1.0 - _9824.y);
            }
            else
            {
                _45 = _9824.xy;
            }
            if ((_9824.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _45, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                        sunDir = float3(0.0, 1.0, 0.0);
                        break;
                    }
                    int _2912 = 4 + (2 * radius);
                    if (draw.environment.data[_2912].w == 0.0)
                    {
                        sunDir = fast::normalize(draw.environment.data[_2912].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8914;
                do
                {
                    float _8930 = fast::clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8932 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8915;
                    if (draw.shadow.w == 4.0)
                    {
                        _8915 = true;
                    }
                    else
                    {
                        _8915 = draw.shadow.w == 5.0;
                    }
                    int _8916;
                    int _8917;
                    float _8918;
                    float _8919;
                    if (_8915)
                    {
                        int _8950 = int(draw.cascadeShadow.data[13].x);
                        if (_8950 < 2)
                        {
                            _8914 = 1.0;
                            break;
                        }
                        float4x4 _9311 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        float4x4 _9315 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        float4x4 _9319 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8981 = 1.0 - _8930;
                        float3 _8985 = in.input_worldPosition + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8981)));
                        _8916 = 0;
                        float4x4 _8920;
                        bool _8921;
                        bool _8922;
                        bool _8923;
                        for (;;)
                        {
                            if (!(_8916 < 3))
                            {
                                _8917 = -1;
                                _8918 = 0.0;
                                break;
                            }
                            if (_8916 >= _8950)
                            {
                                _8917 = -1;
                                _8918 = 0.0;
                                break;
                            }
                            if (_8916 == 0)
                            {
                                _8920 = _9311;
                            }
                            else
                            {
                                if (_8916 == 1)
                                {
                                    _8920 = _9315;
                                }
                                else
                                {
                                    _8920 = _9319;
                                }
                            }
                            float4 _9010 = float4(_8985, 1.0) * _8920;
                            float _9012 = _9010.w;
                            float3 _9014 = _9010.xyz / float3(_9012);
                            if (_9012 > 0.0)
                            {
                                _8915 = abs(_9014.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8915 = false;
                            }
                            if (_8915)
                            {
                                _8921 = abs(_9014.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8921 = false;
                            }
                            if (_8921)
                            {
                                _8922 = _9014.z >= 0.0;
                            }
                            else
                            {
                                _8922 = false;
                            }
                            if (_8922)
                            {
                                _8923 = _9014.z <= 1.0;
                            }
                            else
                            {
                                _8923 = false;
                            }
                            if (_8923)
                            {
                                _8917 = _8916;
                                _8918 = precise::max(abs(_9014.x), abs(_9014.y));
                                break;
                            }
                            _8916++;
                            continue;
                        }
                        if (_8917 < 0)
                        {
                            _8914 = 1.0;
                            break;
                        }
                        float _9064 = draw.cascadeShadow.data[14].z / float(_8950);
                        float _9069 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8981));
                        bool _9073 = _8917 == 0;
                        if (_9073)
                        {
                            _8919 = 1.0;
                        }
                        else
                        {
                            if (_8917 == 1)
                            {
                                _8919 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8919 = 3.0;
                            }
                        }
                        float _9083 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8981);
                        if (_9073)
                        {
                            _8920 = _9311;
                        }
                        else
                        {
                            if (_8917 == 1)
                            {
                                _8920 = _9315;
                            }
                            else
                            {
                                _8920 = _9319;
                            }
                        }
                        float4 _9103 = float4(draw.cascadeShadow.data[14].x + (float(_8917) * _9064), draw.cascadeShadow.data[14].y, _9064, draw.cascadeShadow.data[14].w);
                        float _9105 = _9069 * _8919;
                        float _9321;
                        do
                        {
                            float4 _9333 = float4(in.input_worldPosition + (geomNormal * (_9083 * _8919)), 1.0) * _8920;
                            float _9335 = _9333.w;
                            float3 _9337 = _9333.xyz / float3(_9335);
                            bool _9322;
                            if (_9335 <= 0.0)
                            {
                                _9322 = true;
                            }
                            else
                            {
                                _9322 = any(abs(_9337.xy) > float2(0.99500000476837158203125));
                            }
                            if (_9322)
                            {
                                _9322 = true;
                            }
                            else
                            {
                                _9322 = _9337.z < 0.0;
                            }
                            if (_9322)
                            {
                                _9322 = true;
                            }
                            else
                            {
                                _9322 = _9337.z > 1.0;
                            }
                            if (_9322)
                            {
                                _9321 = 1.0;
                                break;
                            }
                            uint2 _9483 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _9490 = float2(float(_9483.x), float(_9483.y));
                            float2 _9363 = _9103.zw * _9490;
                            float2 _9368 = ((_9337.xy * float2(0.5, -0.5)) + float2(0.5)) * _9363;
                            int _9323 = 0;
                            float _9325 = 0.0;
                            int _9324 = 0;
                            for (;;)
                            {
                                if (!(_9323 < 8))
                                {
                                    break;
                                }
                                float _9493 = float(_9323);
                                float _9499 = (_9493 * 2.3999631404876708984375) + _8932;
                                float2 _9389 = _9103.xy + (fast::clamp(_9368 + ((float2(cos(_9499), sin(_9499)) * sqrt((_9493 + 0.5) * 0.125)) * 5.5), float2(0.5), _9363 - float2(0.5)) / _9490);
                                float _9391 = _9389.y;
                                _9389.y = mix(_9391, 1.0 - _9391, draw.options.z);
                                float _9506 = dot(shadowImage.sample(shadowImageSmplr, _9389, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_9506 < (_9337.z - _9105))
                                {
                                    _9325 += _9506;
                                    _9324++;
                                }
                                _9323++;
                                continue;
                            }
                            if (_9324 == 0)
                            {
                                _9321 = 1.0;
                                break;
                            }
                            float _9423 = _9337.z;
                            float _9428 = fast::clamp(1.14999997615814208984375 + (precise::max(_9423 - (_9325 / float(_9324)), 0.0) * (130.0 / _8919)), 1.14999997615814208984375, 7.5);
                            _9323 = 0;
                            float _9327 = 0.0;
                            for (;;)
                            {
                                if (!(_9323 < 16))
                                {
                                    break;
                                }
                                float _9509 = float(_9323);
                                float _9515 = (_9509 * 2.3999631404876708984375) + _8932;
                                float2 _9446 = _9103.xy + (fast::clamp(_9368 + ((float2(cos(_9515), sin(_9515)) * sqrt((_9509 + 0.5) * 0.0625)) * _9428), float2(0.5), _9363 - float2(0.5)) / _9490);
                                float _9448 = _9446.y;
                                _9446.y = mix(_9448, 1.0 - _9448, draw.options.z);
                                if ((_9423 - _9105) > dot(shadowImage.sample(shadowImageSmplr, _9446, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9325 = 1.0;
                                }
                                else
                                {
                                    _9325 = 0.0;
                                }
                                _9323++;
                                _9327 += _9325;
                                continue;
                            }
                            _9321 = 1.0 - (draw.cascadeShadow.data[13].z * (_9327 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8915 = (_8917 + 1) < _8950;
                        }
                        else
                        {
                            _8915 = false;
                        }
                        if (_8915)
                        {
                            float _9124 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8918);
                            if (_9124 > 0.0)
                            {
                                int _9128 = _8917 + 1;
                                bool _9129 = _9128 == 1;
                                float _8924;
                                if (_9129)
                                {
                                    _8924 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8924 = 3.0;
                                }
                                float4x4 _8925;
                                if (_9129)
                                {
                                    _8925 = _9315;
                                }
                                else
                                {
                                    _8925 = _9319;
                                }
                                float4 _9143 = float4(draw.cascadeShadow.data[14].x + (float(_9128) * _9064), draw.cascadeShadow.data[14].y, _9064, draw.cascadeShadow.data[14].w);
                                float _9145 = _9069 * _8924;
                                float _9524;
                                do
                                {
                                    float4 _9536 = float4(in.input_worldPosition + (geomNormal * (_9083 * _8924)), 1.0) * _8925;
                                    float _9538 = _9536.w;
                                    float3 _9540 = _9536.xyz / float3(_9538);
                                    bool _9525;
                                    if (_9538 <= 0.0)
                                    {
                                        _9525 = true;
                                    }
                                    else
                                    {
                                        _9525 = any(abs(_9540.xy) > float2(0.99500000476837158203125));
                                    }
                                    if (_9525)
                                    {
                                        _9525 = true;
                                    }
                                    else
                                    {
                                        _9525 = _9540.z < 0.0;
                                    }
                                    if (_9525)
                                    {
                                        _9525 = true;
                                    }
                                    else
                                    {
                                        _9525 = _9540.z > 1.0;
                                    }
                                    if (_9525)
                                    {
                                        _9524 = 1.0;
                                        break;
                                    }
                                    uint2 _9686 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                    float2 _9693 = float2(float(_9686.x), float(_9686.y));
                                    float2 _9566 = _9143.zw * _9693;
                                    float2 _9571 = ((_9540.xy * float2(0.5, -0.5)) + float2(0.5)) * _9566;
                                    int _9526 = 0;
                                    float _9528 = 0.0;
                                    int _9527 = 0;
                                    for (;;)
                                    {
                                        if (!(_9526 < 8))
                                        {
                                            break;
                                        }
                                        float _9696 = float(_9526);
                                        float _9702 = (_9696 * 2.3999631404876708984375) + _8932;
                                        float2 _9592 = _9143.xy + (fast::clamp(_9571 + ((float2(cos(_9702), sin(_9702)) * sqrt((_9696 + 0.5) * 0.125)) * 5.5), float2(0.5), _9566 - float2(0.5)) / _9693);
                                        float _9594 = _9592.y;
                                        _9592.y = mix(_9594, 1.0 - _9594, draw.options.z);
                                        float _9709 = dot(shadowImage.sample(shadowImageSmplr, _9592, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9709 < (_9540.z - _9145))
                                        {
                                            _9528 += _9709;
                                            _9527++;
                                        }
                                        _9526++;
                                        continue;
                                    }
                                    if (_9527 == 0)
                                    {
                                        _9524 = 1.0;
                                        break;
                                    }
                                    float _9626 = _9540.z;
                                    float _9631 = fast::clamp(1.14999997615814208984375 + (precise::max(_9626 - (_9528 / float(_9527)), 0.0) * (130.0 / _8924)), 1.14999997615814208984375, 7.5);
                                    _9526 = 0;
                                    float _9530 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_9526 < 16))
                                        {
                                            break;
                                        }
                                        float _9712 = float(_9526);
                                        float _9718 = (_9712 * 2.3999631404876708984375) + _8932;
                                        float2 _9649 = _9143.xy + (fast::clamp(_9571 + ((float2(cos(_9718), sin(_9718)) * sqrt((_9712 + 0.5) * 0.0625)) * _9631), float2(0.5), _9566 - float2(0.5)) / _9693);
                                        float _9651 = _9649.y;
                                        _9649.y = mix(_9651, 1.0 - _9651, draw.options.z);
                                        if ((_9626 - _9145) > dot(shadowImage.sample(shadowImageSmplr, _9649, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _9528 = 1.0;
                                        }
                                        else
                                        {
                                            _9528 = 0.0;
                                        }
                                        _9526++;
                                        _9530 += _9528;
                                        continue;
                                    }
                                    _9524 = 1.0 - (draw.cascadeShadow.data[13].z * (_9530 * 0.0625));
                                    break;
                                } while(false);
                                _8914 = mix(_9321, _9524, _9124);
                                break;
                            }
                        }
                        _8914 = _9321;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8915 = true;
                    }
                    else
                    {
                        _8915 = draw.shadow.w == 3.0;
                    }
                    if (!_8915)
                    {
                        _8914 = 1.0;
                        break;
                    }
                    float _9167 = 1.0 - _8930;
                    float _9176 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _9167));
                    float4 _9180 = draw.shadowView * float4(in.input_worldPosition + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _9167))), 1.0);
                    float _9182 = _9180.w;
                    float3 _9184 = _9180.xyz / float3(_9182);
                    if (_9182 <= 0.0)
                    {
                        _8915 = true;
                    }
                    else
                    {
                        _8915 = any(abs(_9184.xy) > float2(0.99500000476837158203125));
                    }
                    if (_8915)
                    {
                        _8915 = true;
                    }
                    else
                    {
                        _8915 = _9184.z < 0.0;
                    }
                    if (_8915)
                    {
                        _8915 = true;
                    }
                    else
                    {
                        _8915 = _9184.z > 1.0;
                    }
                    if (_8915)
                    {
                        _8914 = 1.0;
                        break;
                    }
                    float2 _9731 = (_9184.xy * float2(0.5, -0.5)) + float2(0.5);
                    float2 _9726;
                    if (draw.options.z > 0.0)
                    {
                        _9726 = float2(_9731.x, 1.0 - _9731.y);
                    }
                    else
                    {
                        _9726 = _9731;
                    }
                    uint2 _9750 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _9212 = float2(1.0) / float2(float(_9750.x), float(_9750.y));
                    _8916 = 0;
                    _8918 = 0.0;
                    _8917 = 0;
                    for (;;)
                    {
                        if (!(_8916 < 8))
                        {
                            break;
                        }
                        float _9760 = float(_8916);
                        float _9766 = (_9760 * 2.3999631404876708984375) + _8932;
                        float _9773 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9726 + (((float2(cos(_9766), sin(_9766)) * sqrt((_9760 + 0.5) * 0.125)) * 6.5) * _9212), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9773 < (_9184.z - _9176))
                        {
                            _8918 += _9773;
                            _8917++;
                        }
                        _8916++;
                        continue;
                    }
                    if (_8917 == 0)
                    {
                        _8914 = 1.0;
                        break;
                    }
                    float _9251 = _9184.z;
                    float _9260 = fast::clamp(1.25 + (precise::max(_9251 - (_8918 / float(_8917)), 0.0) * 140.0), 1.25, 8.5);
                    _8916 = 0;
                    _8919 = 0.0;
                    for (;;)
                    {
                        if (!(_8916 < 16))
                        {
                            break;
                        }
                        float _9776 = float(_8916);
                        float _9782 = (_9776 * 2.3999631404876708984375) + _8932;
                        if ((_9251 - _9176) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9726 + (((float2(cos(_9782), sin(_9782)) * sqrt((_9776 + 0.5) * 0.0625)) * _9260) * _9212), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8918 = 1.0;
                        }
                        else
                        {
                            _8918 = 0.0;
                        }
                        _8916++;
                        _8919 += _8918;
                        continue;
                    }
                    _8914 = 1.0 - (draw.shadow.y * (_8919 * 0.0625));
                    break;
                } while(false);
                blocked = _8914;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    float4x4 _8442 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _8446 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _8450 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uint2 _8457 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8464 = float2(float(_8457.x), float(_8457.y));
                    float _8466;
                    do
                    {
                        int _8480 = int(draw.cascadeShadow.data[13].x);
                        if (_8480 < 2)
                        {
                            _8466 = 1.0;
                            break;
                        }
                        int _8467 = 0;
                        int _8468;
                        float4x4 _8469;
                        bool _8470;
                        float _8471;
                        bool _8472;
                        bool _8473;
                        bool _8474;
                        for (;;)
                        {
                            if (!(_8467 < 3))
                            {
                                _8468 = -1;
                                _8471 = 0.0;
                                break;
                            }
                            if (_8467 >= _8480)
                            {
                                _8468 = -1;
                                _8471 = 0.0;
                                break;
                            }
                            if (_8467 == 0)
                            {
                                _8469 = _8442;
                            }
                            else
                            {
                                if (_8467 == 1)
                                {
                                    _8469 = _8446;
                                }
                                else
                                {
                                    _8469 = _8450;
                                }
                            }
                            float4 _8508 = float4(in.input_worldPosition, 1.0) * _8469;
                            float _8510 = _8508.w;
                            float3 _8512 = _8508.xyz / float3(_8510);
                            if (_8510 > 0.0)
                            {
                                _8470 = abs(_8512.x) <= 1.0;
                            }
                            else
                            {
                                _8470 = false;
                            }
                            if (_8470)
                            {
                                _8472 = abs(_8512.y) <= 1.0;
                            }
                            else
                            {
                                _8472 = false;
                            }
                            if (_8472)
                            {
                                _8473 = _8512.z >= 0.0;
                            }
                            else
                            {
                                _8473 = false;
                            }
                            if (_8473)
                            {
                                _8474 = _8512.z <= 1.0;
                            }
                            else
                            {
                                _8474 = false;
                            }
                            if (_8474)
                            {
                                _8468 = _8467;
                                _8471 = precise::max(abs(_8512.x), abs(_8512.y));
                                break;
                            }
                            _8467++;
                            continue;
                        }
                        if (_8468 < 0)
                        {
                            _8466 = 1.0;
                            break;
                        }
                        float _8560 = draw.cascadeShadow.data[14].z / float(_8480);
                        bool _8562 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_8468 == 0)
                        {
                            _8469 = _8442;
                        }
                        else
                        {
                            if (_8468 == 1)
                            {
                                _8469 = _8446;
                            }
                            else
                            {
                                _8469 = _8450;
                            }
                        }
                        float4 _8580 = float4(draw.cascadeShadow.data[14].x + (float(_8468) * _8560), draw.cascadeShadow.data[14].y, _8560, draw.cascadeShadow.data[14].w);
                        float _8618;
                        do
                        {
                            float4 _8631 = float4(in.input_worldPosition, 1.0) * _8469;
                            float _8633 = _8631.w;
                            float3 _8619 = _8631.xyz / float3(_8633);
                            bool _8620;
                            if (_8633 <= 0.0)
                            {
                                _8620 = true;
                            }
                            else
                            {
                                _8620 = abs(_8619.x) > 1.0;
                            }
                            if (_8620)
                            {
                                _8620 = true;
                            }
                            else
                            {
                                _8620 = abs(_8619.y) > 1.0;
                            }
                            if (_8620)
                            {
                                _8620 = true;
                            }
                            else
                            {
                                _8620 = _8619.z < 0.0;
                            }
                            if (_8620)
                            {
                                _8620 = true;
                            }
                            else
                            {
                                _8620 = _8619.z > 1.0;
                            }
                            if (_8620)
                            {
                                _8618 = 1.0;
                                break;
                            }
                            float3 _8669 = _8619;
                            float2 _8673 = (_8669.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _11121 = _8669;
                            _11121.x = _8673.x;
                            _11121.y = _8673.y;
                            _8619 = _11121;
                            float2 _8679 = _8580.zw * _8464;
                            int _8621;
                            if (_8562)
                            {
                                _8621 = 1;
                            }
                            else
                            {
                                _8621 = 0;
                            }
                            int _8684 = -_8621;
                            int _8622 = _8684;
                            float _8623 = 0.0;
                            float _8626;
                            for (;;)
                            {
                                if (!(_8622 <= _8621))
                                {
                                    break;
                                }
                                int _8624 = _8684;
                                for (;;)
                                {
                                    if (!(_8624 <= _8621))
                                    {
                                        break;
                                    }
                                    float2 _8717 = _8580.xy + (fast::clamp((_8619.xy * _8679) + float2(float(_8624), float(_8622)), float2(0.5), _8679 - float2(0.5)) / _8464);
                                    float _8719 = _8717.y;
                                    _8717.y = mix(_8719, 1.0 - _8719, draw.options.z);
                                    if ((_8619.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8717, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8626 = 1.0;
                                    }
                                    else
                                    {
                                        _8626 = 0.0;
                                    }
                                    _8624++;
                                    _8623 += _8626;
                                    continue;
                                }
                                _8622++;
                                continue;
                            }
                            float _8750 = _8623;
                            if (_8621 == 1)
                            {
                                _8623 = 9.0;
                            }
                            else
                            {
                                _8623 = 1.0;
                            }
                            _8618 = 1.0 - ((draw.cascadeShadow.data[13].z * _8750) / _8623);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8470 = (_8468 + 1) < _8480;
                        }
                        else
                        {
                            _8470 = false;
                        }
                        if (_8470)
                        {
                            float _8597 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8471);
                            if (_8597 > 0.0)
                            {
                                int _8601 = _8468 + 1;
                                float4x4 _8475;
                                if (_8601 == 1)
                                {
                                    _8475 = _8446;
                                }
                                else
                                {
                                    _8475 = _8450;
                                }
                                float4 _8609 = float4(draw.cascadeShadow.data[14].x + (float(_8601) * _8560), draw.cascadeShadow.data[14].y, _8560, draw.cascadeShadow.data[14].w);
                                float _8766;
                                do
                                {
                                    float4 _8779 = float4(in.input_worldPosition, 1.0) * _8475;
                                    float _8781 = _8779.w;
                                    float3 _8767 = _8779.xyz / float3(_8781);
                                    bool _8768;
                                    if (_8781 <= 0.0)
                                    {
                                        _8768 = true;
                                    }
                                    else
                                    {
                                        _8768 = abs(_8767.x) > 1.0;
                                    }
                                    if (_8768)
                                    {
                                        _8768 = true;
                                    }
                                    else
                                    {
                                        _8768 = abs(_8767.y) > 1.0;
                                    }
                                    if (_8768)
                                    {
                                        _8768 = true;
                                    }
                                    else
                                    {
                                        _8768 = _8767.z < 0.0;
                                    }
                                    if (_8768)
                                    {
                                        _8768 = true;
                                    }
                                    else
                                    {
                                        _8768 = _8767.z > 1.0;
                                    }
                                    if (_8768)
                                    {
                                        _8766 = 1.0;
                                        break;
                                    }
                                    float3 _8817 = _8767;
                                    float2 _8821 = (_8817.xy * float2(0.5, -0.5)) + float2(0.5);
                                    float3 _11127 = _8817;
                                    _11127.x = _8821.x;
                                    _11127.y = _8821.y;
                                    _8767 = _11127;
                                    float2 _8827 = _8609.zw * _8464;
                                    int _8769;
                                    if (_8562)
                                    {
                                        _8769 = 1;
                                    }
                                    else
                                    {
                                        _8769 = 0;
                                    }
                                    int _8832 = -_8769;
                                    int _8770 = _8832;
                                    float _8771 = 0.0;
                                    float _8774;
                                    for (;;)
                                    {
                                        if (!(_8770 <= _8769))
                                        {
                                            break;
                                        }
                                        int _8772 = _8832;
                                        for (;;)
                                        {
                                            if (!(_8772 <= _8769))
                                            {
                                                break;
                                            }
                                            float2 _8865 = _8609.xy + (fast::clamp((_8767.xy * _8827) + float2(float(_8772), float(_8770)), float2(0.5), _8827 - float2(0.5)) / _8464);
                                            float _8867 = _8865.y;
                                            _8865.y = mix(_8867, 1.0 - _8867, draw.options.z);
                                            if ((_8767.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8865, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8774 = 1.0;
                                            }
                                            else
                                            {
                                                _8774 = 0.0;
                                            }
                                            _8772++;
                                            _8771 += _8774;
                                            continue;
                                        }
                                        _8770++;
                                        continue;
                                    }
                                    float _8898 = _8771;
                                    if (_8769 == 1)
                                    {
                                        _8771 = 9.0;
                                    }
                                    else
                                    {
                                        _8771 = 1.0;
                                    }
                                    _8766 = 1.0 - ((draw.cascadeShadow.data[13].z * _8898) / _8771);
                                    break;
                                } while(false);
                                _8466 = mix(_8618, _8766, _8597);
                                break;
                            }
                        }
                        _8466 = _8618;
                        break;
                    } while(false);
                    blocked = _8466;
                }
                else
                {
                    if (directionalShadow)
                    {
                        float4 _4276 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                        float _4278 = _4276.w;
                        float3 q = _4276.xyz / float3(_4278);
                        if (_4278 > 0.0)
                        {
                            _37 = all(abs(q.xy) <= float2(1.0));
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
                            float2 _8367 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                            float2 _8362;
                            if (draw.options.z > 0.0)
                            {
                                _8362 = float2(_8367.x, 1.0 - _8367.y);
                            }
                            else
                            {
                                _8362 = _8367;
                            }
                            uint2 _8386 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _4314 = float2(1.0) / float2(float(_8386.x), float(_8386.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4324 = -radius;
                            y = _4324;
                            blocked = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4324;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_8362 + (float2(float(x), float(y)) * _4314)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _9976;
        float _10026;
        float3 _10027;
        bool _10028;
        int _10029;
        float _10034;
        float3 _10206;
        bool _10207;
        int _10208;
        float _10209;
        float3 _10210;
        float _10427;
        int _10429;
        float4x4 _10430;
        bool _10431;
        float _10432;
        bool _10433;
        bool _10434;
        bool _10435;
        float4x4 _10436;
        float _10579;
        bool _10581;
        int _10582;
        float _10587;
        float _10727;
        bool _10729;
        int _10730;
        float _10735;
        float3 _10875;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4408 = 2 * radius;
            int _4409 = 4 + _4408;
            bool _4413 = draw.environment.data[_4409].w > 0.0;
            if (_4413)
            {
                sunDir = draw.environment.data[_4409].xyz - in.input_worldPosition;
            }
            else
            {
                sunDir = draw.environment.data[_4409].xyz;
            }
            float _4424 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4413)
            {
                rawIdx = precise::max(1.0 - (_4424 / draw.environment.data[_4409].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4441 = 5 + _4408;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9976 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4441].w, dot(-(sunDir / float3(_4424)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9976 = 1.0;
            }
            float gain = rawIdx * _9976;
            if (directionalShadow)
            {
                _37 = draw.environment.data[_4409].w == 0.0;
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
                    caster = _4413;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4409].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _11186).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _4528 = slot + 5;
            if (draw.boundShadow.data[_4528].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4528].z == 5.0;
            }
            if (_48)
            {
                float4x4 _10403 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _10407 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _10411 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _10418 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _10425 = float2(float(_10418.x), float(_10418.y));
                do
                {
                    int _10441 = int(draw.cascadeShadow.data[13].x);
                    if (_10441 < 2)
                    {
                        _10427 = 1.0;
                        break;
                    }
                    int _10428 = 0;
                    for (;;)
                    {
                        if (!(_10428 < 3))
                        {
                            _10429 = -1;
                            _10432 = 0.0;
                            break;
                        }
                        if (_10428 >= _10441)
                        {
                            _10429 = -1;
                            _10432 = 0.0;
                            break;
                        }
                        if (_10428 == 0)
                        {
                            _10430 = _10403;
                        }
                        else
                        {
                            if (_10428 == 1)
                            {
                                _10430 = _10407;
                            }
                            else
                            {
                                _10430 = _10411;
                            }
                        }
                        float4 _10469 = float4(in.input_worldPosition, 1.0) * _10430;
                        float _10471 = _10469.w;
                        float3 _10473 = _10469.xyz / float3(_10471);
                        if (_10471 > 0.0)
                        {
                            _10431 = abs(_10473.x) <= 1.0;
                        }
                        else
                        {
                            _10431 = false;
                        }
                        if (_10431)
                        {
                            _10433 = abs(_10473.y) <= 1.0;
                        }
                        else
                        {
                            _10433 = false;
                        }
                        if (_10433)
                        {
                            _10434 = _10473.z >= 0.0;
                        }
                        else
                        {
                            _10434 = false;
                        }
                        if (_10434)
                        {
                            _10435 = _10473.z <= 1.0;
                        }
                        else
                        {
                            _10435 = false;
                        }
                        if (_10435)
                        {
                            _10429 = _10428;
                            _10432 = precise::max(abs(_10473.x), abs(_10473.y));
                            break;
                        }
                        _10428++;
                        continue;
                    }
                    if (_10429 < 0)
                    {
                        _10427 = 1.0;
                        break;
                    }
                    float _10521 = draw.cascadeShadow.data[14].z / float(_10441);
                    bool _10523 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_10429 == 0)
                    {
                        _10430 = _10403;
                    }
                    else
                    {
                        if (_10429 == 1)
                        {
                            _10430 = _10407;
                        }
                        else
                        {
                            _10430 = _10411;
                        }
                    }
                    float4 _10541 = float4(draw.cascadeShadow.data[14].x + (float(_10429) * _10521), draw.cascadeShadow.data[14].y, _10521, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _10592 = float4(in.input_worldPosition, 1.0) * _10430;
                        float _10594 = _10592.w;
                        float3 _10580 = _10592.xyz / float3(_10594);
                        if (_10594 <= 0.0)
                        {
                            _10581 = true;
                        }
                        else
                        {
                            _10581 = abs(_10580.x) > 1.0;
                        }
                        if (_10581)
                        {
                            _10581 = true;
                        }
                        else
                        {
                            _10581 = abs(_10580.y) > 1.0;
                        }
                        if (_10581)
                        {
                            _10581 = true;
                        }
                        else
                        {
                            _10581 = _10580.z < 0.0;
                        }
                        if (_10581)
                        {
                            _10581 = true;
                        }
                        else
                        {
                            _10581 = _10580.z > 1.0;
                        }
                        if (_10581)
                        {
                            _10579 = 1.0;
                            break;
                        }
                        float3 _10630 = _10580;
                        float2 _10634 = (_10630.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _11175 = _10630;
                        _11175.x = _10634.x;
                        _11175.y = _10634.y;
                        _10580 = _11175;
                        float2 _10640 = _10541.zw * _10425;
                        if (_10523)
                        {
                            _10582 = 1;
                        }
                        else
                        {
                            _10582 = 0;
                        }
                        int _10645 = -_10582;
                        int _10583 = _10645;
                        float _10584 = 0.0;
                        for (;;)
                        {
                            if (!(_10583 <= _10582))
                            {
                                break;
                            }
                            int _10585 = _10645;
                            for (;;)
                            {
                                if (!(_10585 <= _10582))
                                {
                                    break;
                                }
                                float2 _10678 = _10541.xy + (fast::clamp((_10580.xy * _10640) + float2(float(_10585), float(_10583)), float2(0.5), _10640 - float2(0.5)) / _10425);
                                float _10680 = _10678.y;
                                _10678.y = mix(_10680, 1.0 - _10680, draw.options.z);
                                if ((_10580.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10678, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10587 = 1.0;
                                }
                                else
                                {
                                    _10587 = 0.0;
                                }
                                _10585++;
                                _10584 += _10587;
                                continue;
                            }
                            _10583++;
                            continue;
                        }
                        float _10711 = _10584;
                        if (_10582 == 1)
                        {
                            _10584 = 9.0;
                        }
                        else
                        {
                            _10584 = 1.0;
                        }
                        _10579 = 1.0 - ((draw.cascadeShadow.data[13].z * _10711) / _10584);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _10431 = (_10429 + 1) < _10441;
                    }
                    else
                    {
                        _10431 = false;
                    }
                    if (_10431)
                    {
                        float _10558 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _10432);
                        if (_10558 > 0.0)
                        {
                            int _10562 = _10429 + 1;
                            if (_10562 == 1)
                            {
                                _10436 = _10407;
                            }
                            else
                            {
                                _10436 = _10411;
                            }
                            float4 _10570 = float4(draw.cascadeShadow.data[14].x + (float(_10562) * _10521), draw.cascadeShadow.data[14].y, _10521, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10740 = float4(in.input_worldPosition, 1.0) * _10436;
                                float _10742 = _10740.w;
                                float3 _10728 = _10740.xyz / float3(_10742);
                                if (_10742 <= 0.0)
                                {
                                    _10729 = true;
                                }
                                else
                                {
                                    _10729 = abs(_10728.x) > 1.0;
                                }
                                if (_10729)
                                {
                                    _10729 = true;
                                }
                                else
                                {
                                    _10729 = abs(_10728.y) > 1.0;
                                }
                                if (_10729)
                                {
                                    _10729 = true;
                                }
                                else
                                {
                                    _10729 = _10728.z < 0.0;
                                }
                                if (_10729)
                                {
                                    _10729 = true;
                                }
                                else
                                {
                                    _10729 = _10728.z > 1.0;
                                }
                                if (_10729)
                                {
                                    _10727 = 1.0;
                                    break;
                                }
                                float3 _10778 = _10728;
                                float2 _10782 = (_10778.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _11181 = _10778;
                                _11181.x = _10782.x;
                                _11181.y = _10782.y;
                                _10728 = _11181;
                                float2 _10788 = _10570.zw * _10425;
                                if (_10523)
                                {
                                    _10730 = 1;
                                }
                                else
                                {
                                    _10730 = 0;
                                }
                                int _10793 = -_10730;
                                int _10731 = _10793;
                                float _10732 = 0.0;
                                for (;;)
                                {
                                    if (!(_10731 <= _10730))
                                    {
                                        break;
                                    }
                                    int _10733 = _10793;
                                    for (;;)
                                    {
                                        if (!(_10733 <= _10730))
                                        {
                                            break;
                                        }
                                        float2 _10826 = _10570.xy + (fast::clamp((_10728.xy * _10788) + float2(float(_10733), float(_10731)), float2(0.5), _10788 - float2(0.5)) / _10425);
                                        float _10828 = _10826.y;
                                        _10826.y = mix(_10828, 1.0 - _10828, draw.options.z);
                                        if ((_10728.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10826, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10735 = 1.0;
                                        }
                                        else
                                        {
                                            _10735 = 0.0;
                                        }
                                        _10733++;
                                        _10732 += _10735;
                                        continue;
                                    }
                                    _10731++;
                                    continue;
                                }
                                float _10859 = _10732;
                                if (_10730 == 1)
                                {
                                    _10732 = 9.0;
                                }
                                else
                                {
                                    _10732 = 1.0;
                                }
                                _10727 = 1.0 - ((draw.cascadeShadow.data[13].z * _10859) / _10732);
                                break;
                            } while(false);
                            _10427 = mix(_10579, _10727, _10558);
                            break;
                        }
                    }
                    _10427 = _10579;
                    break;
                } while(false);
                occlusion_1 = occlusion * _10427;
            }
            else
            {
                if (draw.boundShadow.data[_4528].z > 0.0)
                {
                    float4x4 _10010 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4562 = slot + 4;
                    uint2 _10017 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _10024 = float2(float(_10017.x), float(_10017.y));
                    do
                    {
                        float2 _10039 = draw.boundShadow.data[_4562].zw * _10024;
                        if (draw.boundShadow.data[_4528].z == 2.0)
                        {
                            float3 _10094 = in.input_worldPosition - float4(_10010[0].w, _10010[1].w, _10010[2].w, _11186).xyz;
                            do
                            {
                                float3 _10214 = abs(_10094);
                                float _10215 = _10214.x;
                                float _10216 = _10214.y;
                                if (_10215 >= _10216)
                                {
                                    _10207 = _10215 >= _10214.z;
                                }
                                else
                                {
                                    _10207 = false;
                                }
                                if (_10207)
                                {
                                    bool _10261 = _10094.x >= 0.0;
                                    if (_10261)
                                    {
                                        _10208 = 0;
                                    }
                                    else
                                    {
                                        _10208 = 1;
                                    }
                                    if (_10261)
                                    {
                                        _10209 = _10094.z;
                                    }
                                    else
                                    {
                                        _10209 = -_10094.z;
                                    }
                                    _10210 = float3(_10209, _10094.y, _10215);
                                }
                                else
                                {
                                    float _10225 = _10214.z;
                                    if (_10216 >= _10225)
                                    {
                                        bool _10244 = _10094.y >= 0.0;
                                        if (_10244)
                                        {
                                            _10208 = 2;
                                        }
                                        else
                                        {
                                            _10208 = 3;
                                        }
                                        if (_10244)
                                        {
                                            _10209 = -_10094.z;
                                        }
                                        else
                                        {
                                            _10209 = _10094.z;
                                        }
                                        _10210 = float3(-_10094.x, _10209, _10216);
                                    }
                                    else
                                    {
                                        bool _10229 = _10094.z >= 0.0;
                                        if (_10229)
                                        {
                                            _10208 = 4;
                                        }
                                        else
                                        {
                                            _10208 = 5;
                                        }
                                        if (_10229)
                                        {
                                            _10209 = -_10094.x;
                                        }
                                        else
                                        {
                                            _10209 = _10094.x;
                                        }
                                        _10210 = float3(_10209, _10094.y, _10225);
                                    }
                                }
                                float4 _10335 = float4(_11186, _11186, _11186, _10010[3].x);
                                float _10276 = _10335.w;
                                float4 _10354 = float4(_11186, _11186, _11186, _10010[3].y);
                                float _10278 = _10354.w;
                                if (_10210.z < _10276)
                                {
                                    _10207 = true;
                                }
                                else
                                {
                                    _10207 = _10210.z > _10278;
                                }
                                if (_10207)
                                {
                                    _10206 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _10289 = float2(1.5, 1.0) / _10039;
                                _10206 = float3((fast::clamp(((_10210.xy * float2(0.5, -0.5)) / float2(_10210.z)) + float2(0.5), _10289, float2(1.0) - _10289) + float2(float(_10208 - 3 * (_10208 / 3)), float(_10208 / 3))) * float2(0.3333333432674407958984375, 0.5), (_10278 / (_10278 - _10276)) * (1.0 - (_10276 / _10210.z)));
                                break;
                            } while(false);
                            _10027 = _10206;
                            if (_10206.z < 0.0)
                            {
                                _10026 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _10044 = float4(in.input_worldPosition, 1.0) * _10010;
                            float _10046 = _10044.w;
                            _10027 = _10044.xyz / float3(_10046);
                            if (_10046 <= 0.0)
                            {
                                _10028 = true;
                            }
                            else
                            {
                                _10028 = abs(_10027.x) > 1.0;
                            }
                            if (_10028)
                            {
                                _10028 = true;
                            }
                            else
                            {
                                _10028 = abs(_10027.y) > 1.0;
                            }
                            if (_10028)
                            {
                                _10028 = true;
                            }
                            else
                            {
                                _10028 = _10027.z < 0.0;
                            }
                            if (_10028)
                            {
                                _10028 = true;
                            }
                            else
                            {
                                _10028 = _10027.z > 1.0;
                            }
                            if (_10028)
                            {
                                _10026 = 1.0;
                                break;
                            }
                            float3 _10082 = _10027;
                            float2 _10086 = (_10082.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _11157 = _10082;
                            _11157.x = _10086.x;
                            _11157.y = _10086.y;
                            _10027 = _11157;
                        }
                        if (draw.boundShadow.data[_4528].z == 3.0)
                        {
                            _10029 = 1;
                        }
                        else
                        {
                            _10029 = 0;
                        }
                        int _10106 = -_10029;
                        int _10030 = _10106;
                        float _10031 = 0.0;
                        for (;;)
                        {
                            if (!(_10030 <= _10029))
                            {
                                break;
                            }
                            int _10032 = _10106;
                            for (;;)
                            {
                                if (!(_10032 <= _10029))
                                {
                                    break;
                                }
                                float2 _10139 = draw.boundShadow.data[_4562].xy + (fast::clamp((_10027.xy * _10039) + float2(float(_10032), float(_10030)), float2(0.5), _10039 - float2(0.5)) / _10024);
                                float _10141 = _10139.y;
                                _10139.y = mix(_10141, 1.0 - _10141, draw.options.z);
                                if ((_10027.z - draw.boundShadow.data[_4528].x) > dot(shadowImage.sample(shadowImageSmplr, _10139, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10034 = 1.0;
                                }
                                else
                                {
                                    _10034 = 0.0;
                                }
                                _10032++;
                                _10031 += _10034;
                                continue;
                            }
                            _10030++;
                            continue;
                        }
                        float _10174 = _10031;
                        if (_10029 == 1)
                        {
                            _10031 = 9.0;
                        }
                        else
                        {
                            _10031 = 1.0;
                        }
                        _10026 = 1.0 - ((draw.boundShadow.data[_4528].y * _10174) / _10031);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _10026;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_4441].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / float3(_4424);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10880 = precise::max(dot(normal, direction), 0.0);
                    if (_10880 <= 0.0)
                    {
                        _10875 = float3(0.0);
                        break;
                    }
                    float _10885 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _10886 = eye + direction;
                    float3 _10890 = _10886 * rsqrt(precise::max(dot(_10886, _10886), 9.9999999747524270787835121154785e-07));
                    float _10892 = precise::max(dot(normal, _10890), 0.0);
                    float _10895 = precise::max(roughness, 0.0900000035762786865234375);
                    float _10898 = ((_10895 * _10895) * _10895) * _10895;
                    float _10902 = ((_10892 * _10892) * (_10898 - 1.0)) + 1.0;
                    float _10907 = 1.0 - _10898;
                    float3 _10921 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _10926 = _10921 + ((float3(1.0) - _10921) * powr(1.0 - fast::clamp(dot(eye, _10890), 0.0, 1.0), 5.0));
                    _10875 = (((((float3(1.0) - _10926) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10926 * (_10898 / ((3.1415927410125732421875 * _10902) * _10902))) * (0.5 / precise::max((_10880 * sqrt(((_10885 * _10885) * _10907) + _10898)) + (_10885 * sqrt(((_10880 * _10880) * _10907) + _10898)), 9.9999997473787516355514526367188e-06)))) * _10880;
                    break;
                } while(false);
                reflected += (radiance * _10875);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4922 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_4922 > 0)
        {
            int _4947 = max(int(float2(_11186, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _4958 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _4963 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _4968 = max(int(draw.clusterGridParams.z + 0.5), 1);
                float2 ndc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(precise::max(-dot(draw.clusterViewZ, float4(in.input_worldPosition, 1.0)), draw.clusterDepthParams.x) / precise::max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_4968))), 0, _4968 - 1) * (_4958 * _4963)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_4963))), 0, _4963 - 1) * _4958)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_4958))), 0, _4958 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(float2(_11186, float(uint2(clusterGridImage.get_width(), clusterGridImage.get_height()).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5056 = y;
                y = min(int(clusterGridImage.read(uint2(int2(0, _5056)), 0).x + 0.5), 64);
                x = _5056;
            }
            else
            {
                y = _4922;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            float3 light_1;
            float _10967;
            float3 _10980;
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
                        float4 _sampled_4 = clusterGridImage.read(uint2(int2(1 + (k >> 2), x)), 0);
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
                            directionalShadow = e_1 >= _4922;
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
                        row = (_4947 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(0, row)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(1, row)), 0);
                    float4 _sampled_7 = clusterDataImage.read(uint2(int2(2, row)), 0);
                    float _5165 = _sampled_5.w;
                    bool _5166 = _5165 > 0.0;
                    if (_5166)
                    {
                        sunDir = _sampled_5.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5177 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5166)
                    {
                        directionalShadow = _5177 >= _5165;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5166)
                    {
                        rawIdx = precise::max(1.0 - (_5177 / _5165), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    float3 direction_1 = sunDir / float3(_5177);
                    float3 _5198 = _sampled_7.xyz;
                    if (dot(_5198, _5198) > 0.0)
                    {
                        _10967 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5198));
                    }
                    else
                    {
                        _10967 = 1.0;
                    }
                    float gain_1 = rawIdx * _10967;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10985 = precise::max(dot(normal, direction_1), 0.0);
                            if (_10985 <= 0.0)
                            {
                                _10980 = float3(0.0);
                                break;
                            }
                            float _10990 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _10991 = eye + direction_1;
                            float3 _10995 = _10991 * rsqrt(precise::max(dot(_10991, _10991), 9.9999999747524270787835121154785e-07));
                            float _10997 = precise::max(dot(normal, _10995), 0.0);
                            float _11000 = precise::max(roughness, 0.0900000035762786865234375);
                            float _11003 = ((_11000 * _11000) * _11000) * _11000;
                            float _11007 = ((_10997 * _10997) * (_11003 - 1.0)) + 1.0;
                            float _11012 = 1.0 - _11003;
                            float3 _11026 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _11031 = _11026 + ((float3(1.0) - _11026) * powr(1.0 - fast::clamp(dot(eye, _10995), 0.0, 1.0), 5.0));
                            _10980 = (((((float3(1.0) - _11031) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_11031 * (_11003 / ((3.1415927410125732421875 * _11007) * _11007))) * (0.5 / precise::max((_10985 * sqrt(((_10990 * _10990) * _11012) + _11003)) + (_10990 * sqrt(((_10985 * _10985) * _11012) + _11003)), 9.9999997473787516355514526367188e-06)))) * _10985;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10980);
                        light_1 = light;
                    }
                    else
                    {
                        reflected_1 = reflected;
                        light_1 = light + (radiance_1 * precise::max(dot(normal, direction_1), 0.0));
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
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _5294 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _5309 = 2 * radius;
                    int _5310 = 4 + _5309;
                    if (draw.environment.data[_5310].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5310].xyz;
                    }
                    float _5348 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5309].xyz * draw.environment.data[3].y) * (1.0 - _5348)) / float3(powr(precise::max((1.0 + _5348) - ((2.0 * draw.environment.data[3].z) * dot(_5294, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        float3 _5401 = mix(mix(sunDir, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _5401, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_5401 * alpha, alpha);
        break;
    } while(false);
    return out;
}

