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

constant float _10597 = {};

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
    bool _6072 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _10457 = in.input_texcoord;
        float2 _10458 = in.input_texcoord1;
        float2 _10459 = in.input_texcoord2;
        float2 _10460 = in.input_texcoord3;
        float2 _5581;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5581 = _10460;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5581 = _10459;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5581 = _10458;
                break;
            }
            _5581 = _10457;
            break;
        } while(false);
        float3 _5607 = float3(_5581, 1.0);
        float _5611 = dot(draw.uvU.xyz, _5607);
        float _5615 = dot(draw.uvV.xyz, _5607);
        float2 _5604;
        if (draw.options.y > 0.0)
        {
            _5604 = float2(_5611, 1.0 - _5615);
        }
        else
        {
            _5604 = float2(_5611, _5615);
        }
        float4 _sampled = base.sample(baseSmplr, _5604);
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
            float3 _542 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _548 = _542.xy - (_542.yz * float2(0.0039215688593685626983642578125));
            float3 _10519 = _542;
            _10519.x = _548.x;
            _10519.y = _548.y;
            out.entryPointParam_mesh3dFragment = float4(_10519, 1.0);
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
            uint2 _5633 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_5633.x), float(_5633.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _692 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _692.y = _692.y * draw.sceneDepthParams.w;
                float4 _706 = draw.inverseViewProjection * float4(_692, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_706.xyz / float3(_706.w)) - in.input_worldPosition));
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
            float4 _10525 = texel;
            _10525.x = geomNormal.x;
            _10525.y = geomNormal.y;
            _10525.z = geomNormal.z;
            texel = _10525;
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
            float _5660 = abs(draw.mapFlags.x) - 1.0;
            float2 _10465 = in.input_texcoord;
            float2 _10466 = in.input_texcoord1;
            float2 _10467 = in.input_texcoord2;
            float2 _10468 = in.input_texcoord3;
            float2 _5662;
            do
            {
                if (_5660 > 2.5)
                {
                    _5662 = _10468;
                    break;
                }
                if (_5660 > 1.5)
                {
                    _5662 = _10467;
                    break;
                }
                if (_5660 > 0.5)
                {
                    _5662 = _10466;
                    break;
                }
                _5662 = _10465;
                break;
            } while(false);
            float2 _5685;
            if (draw.mapFlags.x < 0.0)
            {
                _5685 = float2(_5662.x, 1.0 - _5662.y);
            }
            else
            {
                _5685 = _5662;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _5685);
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
            float _5700 = abs(draw.mapFlags.y) - 1.0;
            float2 _10473 = in.input_texcoord;
            float2 _10474 = in.input_texcoord1;
            float2 _10475 = in.input_texcoord2;
            float2 _10476 = in.input_texcoord3;
            float2 _5702;
            do
            {
                if (_5700 > 2.5)
                {
                    _5702 = _10476;
                    break;
                }
                if (_5700 > 1.5)
                {
                    _5702 = _10475;
                    break;
                }
                if (_5700 > 0.5)
                {
                    _5702 = _10474;
                    break;
                }
                _5702 = _10473;
                break;
            } while(false);
            float2 _5725;
            if (draw.mapFlags.y < 0.0)
            {
                _5725 = float2(_5702.x, 1.0 - _5702.y);
            }
            else
            {
                _5725 = _5702;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _5725);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _5836;
                do
                {
                    float3 _5845 = in.input_worldTangent.xyz - (geomNormal * dot(geomNormal, in.input_worldTangent.xyz));
                    float _5846 = dot(_5845, _5845);
                    if (_5846 < 9.9999999600419720025001879548654e-13)
                    {
                        _5836 = geomNormal;
                        break;
                    }
                    float3 _5851 = _5845 * rsqrt(_5846);
                    float _5837;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _5837 = -1.0;
                    }
                    else
                    {
                        _5837 = 1.0;
                    }
                    float3 _5862 = (encoded * 2.0) - float3(1.0);
                    float3 _5872 = ((_5851 * (_5862.x * draw.physical.w)) + ((cross(geomNormal, _5851) * _5837) * (_5862.y * draw.physical.w))) + (geomNormal * _5862.z);
                    float3 _5838;
                    if (dot(_5872, _5872) > 9.9999999600419720025001879548654e-13)
                    {
                        _5838 = fast::normalize(_5872);
                    }
                    else
                    {
                        _5838 = geomNormal;
                    }
                    _5836 = _5838;
                    break;
                } while(false);
                normal = _5836;
            }
            else
            {
                float3 _5739 = dfdx(in.input_worldPosition);
                float3 _5746 = dfdy(in.input_worldPosition);
                float3 _5743 = -_5746;
                float2 _5749 = dfdx(_5702);
                float2 _5756 = dfdy(_5702);
                float2 _5753 = -_5756;
                float3 _5758;
                do
                {
                    float _5764 = _5749.x;
                    float _5765 = _5753.y;
                    float _5767 = _5749.y;
                    float _5768 = _5753.x;
                    float _5770 = (_5764 * _5765) - (_5767 * _5768);
                    if (abs(_5770) < 9.999999717180685365747194737196e-10)
                    {
                        _5758 = geomNormal;
                        break;
                    }
                    float _5823;
                    if (_5770 > 0.0)
                    {
                        _5823 = 1.0;
                    }
                    else
                    {
                        if (_5770 < 0.0)
                        {
                            _5823 = -1.0;
                        }
                        else
                        {
                            _5823 = 0.0;
                        }
                    }
                    float3 _5779 = ((_5739 * _5765) - (_5743 * _5767)) * _5823;
                    float3 _5782 = _5779 - (geomNormal * dot(geomNormal, _5779));
                    float _5783 = dot(_5782, _5782);
                    if (_5783 < 9.9999999600419720025001879548654e-13)
                    {
                        _5758 = geomNormal;
                        break;
                    }
                    float3 _5788 = _5782 * rsqrt(_5783);
                    float3 _5789 = cross(geomNormal, _5788);
                    float _5759;
                    if (dot(_5789, ((_5743 * _5764) - (_5739 * _5768)) * _5823) < 0.0)
                    {
                        _5759 = -1.0;
                    }
                    else
                    {
                        _5759 = 1.0;
                    }
                    float3 _5803 = (encoded * 2.0) - float3(1.0);
                    float3 _5813 = ((_5788 * (_5803.x * draw.physical.w)) + ((_5789 * _5759) * (_5803.y * draw.physical.w))) + (geomNormal * _5803.z);
                    float3 _5760;
                    if (dot(_5813, _5813) > 9.9999999600419720025001879548654e-13)
                    {
                        _5760 = fast::normalize(_5813);
                    }
                    else
                    {
                        _5760 = geomNormal;
                    }
                    _5758 = _5760;
                    break;
                } while(false);
                normal = _5758;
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
            float _5885 = abs(draw.mapFlags.z) - 1.0;
            float2 _10481 = in.input_texcoord;
            float2 _10482 = in.input_texcoord1;
            float2 _10483 = in.input_texcoord2;
            float2 _10484 = in.input_texcoord3;
            float2 _5887;
            do
            {
                if (_5885 > 2.5)
                {
                    _5887 = _10484;
                    break;
                }
                if (_5885 > 1.5)
                {
                    _5887 = _10483;
                    break;
                }
                if (_5885 > 0.5)
                {
                    _5887 = _10482;
                    break;
                }
                _5887 = _10481;
                break;
            } while(false);
            float2 _5910;
            if (draw.mapFlags.z < 0.0)
            {
                _5910 = float2(_5887.x, 1.0 - _5887.y);
            }
            else
            {
                _5910 = _5887;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _5910).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5925 = abs(draw.mapFlags.w) - 1.0;
            float2 _10489 = in.input_texcoord;
            float2 _10490 = in.input_texcoord1;
            float2 _10491 = in.input_texcoord2;
            float2 _10492 = in.input_texcoord3;
            float2 _5927;
            do
            {
                if (_5925 > 2.5)
                {
                    _5927 = _10492;
                    break;
                }
                if (_5925 > 1.5)
                {
                    _5927 = _10491;
                    break;
                }
                if (_5925 > 0.5)
                {
                    _5927 = _10490;
                    break;
                }
                _5927 = _10489;
                break;
            } while(false);
            float2 _5950;
            if (draw.mapFlags.w < 0.0)
            {
                _5950 = float2(_5927.x, 1.0 - _5927.y);
            }
            else
            {
                _5950 = _5927;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _5950).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _5963;
            do
            {
                if (debugView == 1)
                {
                    _5963 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5963 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5963 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5994 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5963 = float4(_5994, _5994, _5994, 1.0);
                    break;
                }
                if (debugView == 7)
                {
                    _5963 = float4(draw.tint.xyz * alpha, alpha);
                    break;
                }
                if (debugView == 5)
                {
                    _5963 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _6063 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _6067 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _6071 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6072 = false;
                int _6073;
                do
                {
                    int _6084 = int(draw.cascadeShadow.data[13].x);
                    if (_6084 < 2)
                    {
                        _6072 = true;
                        _6073 = -1;
                        break;
                    }
                    int _6074 = 0;
                    float4x4 _6075;
                    bool _6076;
                    bool _6077;
                    bool _6078;
                    bool _6079;
                    for (;;)
                    {
                        if (!(_6074 < 3))
                        {
                            break;
                        }
                        if (_6074 >= _6084)
                        {
                            break;
                        }
                        if (_6074 == 0)
                        {
                            _6075 = _6063;
                        }
                        else
                        {
                            if (_6074 == 1)
                            {
                                _6075 = _6067;
                            }
                            else
                            {
                                _6075 = _6071;
                            }
                        }
                        float4 _6112 = float4(in.input_worldPosition, 1.0) * _6075;
                        float _6114 = _6112.w;
                        float3 _6116 = _6112.xyz / float3(_6114);
                        if (_6114 > 0.0)
                        {
                            _6076 = abs(_6116.x) <= 1.0;
                        }
                        else
                        {
                            _6076 = false;
                        }
                        if (_6076)
                        {
                            _6077 = abs(_6116.y) <= 1.0;
                        }
                        else
                        {
                            _6077 = false;
                        }
                        if (_6077)
                        {
                            _6078 = _6116.z >= 0.0;
                        }
                        else
                        {
                            _6078 = false;
                        }
                        if (_6078)
                        {
                            _6079 = _6116.z <= 1.0;
                        }
                        else
                        {
                            _6079 = false;
                        }
                        if (_6079)
                        {
                            _6072 = true;
                            _6073 = _6074;
                            break;
                        }
                        _6074++;
                        continue;
                    }
                    if (_6072)
                    {
                        break;
                    }
                    _6072 = true;
                    _6073 = -1;
                    break;
                } while(false);
                float3 _5964;
                if (_6073 == 0)
                {
                    _5964 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6073 == 1)
                    {
                        _5964 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6073 == 2)
                        {
                            _5964 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5964 = float3(0.5);
                        }
                    }
                }
                _5963 = float4(_5964 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _5963;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _6160 = normal * normal;
        float3 _6157;
        if (normal.x >= 0.0)
        {
            _6157 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6157 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _6167 = _6157;
        if (normal.y >= 0.0)
        {
            _6157 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6157 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _6175 = _6157;
        if (normal.z >= 0.0)
        {
            _6157 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6157 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _10497 = in.input_texcoord;
            float2 _10498 = in.input_texcoord1;
            float2 _10499 = in.input_texcoord2;
            float2 _10500 = in.input_texcoord3;
            float _7261 = abs(draw.lightmap.x) - 1.0;
            float2 _7263;
            do
            {
                if (_7261 > 2.5)
                {
                    _7263 = _10500;
                    break;
                }
                if (_7261 > 1.5)
                {
                    _7263 = _10499;
                    break;
                }
                if (_7261 > 0.5)
                {
                    _7263 = _10498;
                    break;
                }
                _7263 = _10497;
                break;
            } while(false);
            float2 _7247 = (_7263 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _7286;
            if (draw.lightmap.x < 0.0)
            {
                _7286 = float2(_7247.x, 1.0 - _7247.y);
            }
            else
            {
                _7286 = _7247;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _7286).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6217 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6221 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6230 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6232 = _6217 - 1;
                int _6234 = _6221 - 1;
                float3 _6237 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_6230), float(_6232), float(_6234));
                int _6241 = clamp(int(floor(_6237.x)), 0, _6230);
                int _6245 = clamp(int(floor(_6237.y)), 0, _6232);
                int _6249 = clamp(int(floor(_6237.z)), 0, _6234);
                int _6251 = min((_6241 + 1), _6230);
                int _6253 = min((_6245 + 1), _6232);
                int _6255 = min((_6249 + 1), _6234);
                float3 _6260 = _6237 - float3(float(_6241), float(_6245), float(_6249));
                int _6286 = (_6249 * _6217) + _6245;
                int _6282;
                if (draw.probeGrid.z > 0.5)
                {
                    _6282 = ((_6217 * _6221) - 1) - _6286;
                }
                else
                {
                    _6282 = _6286;
                }
                int _6294 = _6241 * 7;
                float4 _6299 = probeVolumeImage.read(uint2(int2(_6294, _6282)), 0);
                float4 _6306 = probeVolumeImage.read(uint2(int2(_6294 + 1, _6282)), 0);
                float4 _6313 = probeVolumeImage.read(uint2(int2(_6294 + 2, _6282)), 0);
                float4 _6320 = probeVolumeImage.read(uint2(int2(_6294 + 3, _6282)), 0);
                float4 _6327 = probeVolumeImage.read(uint2(int2(_6294 + 4, _6282)), 0);
                float4 _6334 = probeVolumeImage.read(uint2(int2(_6294 + 5, _6282)), 0);
                float _6370 = 1.09254801273345947265625 * normal.x;
                float3 _6400 = precise::max(((((((((_6299.xyz * 0.2820949852466583251953125) + (float3(_6299.w, _6306.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6306.zw, _6313.x) * (0.48860299587249755859375 * normal.z))) + (_6313.yzw * (0.48860299587249755859375 * normal.x))) + (_6320.xyz * (_6370 * normal.y))) + (float3(_6320.w, _6327.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6327.zw, _6334.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6334.yzw * (_6370 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6294 + 6, _6282)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6405 = (_6249 * _6217) + _6245;
                int _6401;
                if (draw.probeGrid.z > 0.5)
                {
                    _6401 = ((_6217 * _6221) - 1) - _6405;
                }
                else
                {
                    _6401 = _6405;
                }
                int _6413 = _6251 * 7;
                float4 _6418 = probeVolumeImage.read(uint2(int2(_6413, _6401)), 0);
                float4 _6425 = probeVolumeImage.read(uint2(int2(_6413 + 1, _6401)), 0);
                float4 _6432 = probeVolumeImage.read(uint2(int2(_6413 + 2, _6401)), 0);
                float4 _6439 = probeVolumeImage.read(uint2(int2(_6413 + 3, _6401)), 0);
                float4 _6446 = probeVolumeImage.read(uint2(int2(_6413 + 4, _6401)), 0);
                float4 _6453 = probeVolumeImage.read(uint2(int2(_6413 + 5, _6401)), 0);
                float _6489 = 1.09254801273345947265625 * normal.x;
                float3 _6519 = precise::max(((((((((_6418.xyz * 0.2820949852466583251953125) + (float3(_6418.w, _6425.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6425.zw, _6432.x) * (0.48860299587249755859375 * normal.z))) + (_6432.yzw * (0.48860299587249755859375 * normal.x))) + (_6439.xyz * (_6489 * normal.y))) + (float3(_6439.w, _6446.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6446.zw, _6453.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6453.yzw * (_6489 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6413 + 6, _6401)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6524 = (_6249 * _6217) + _6253;
                int _6520;
                if (draw.probeGrid.z > 0.5)
                {
                    _6520 = ((_6217 * _6221) - 1) - _6524;
                }
                else
                {
                    _6520 = _6524;
                }
                int _6532 = _6241 * 7;
                float4 _6537 = probeVolumeImage.read(uint2(int2(_6532, _6520)), 0);
                float4 _6544 = probeVolumeImage.read(uint2(int2(_6532 + 1, _6520)), 0);
                float4 _6551 = probeVolumeImage.read(uint2(int2(_6532 + 2, _6520)), 0);
                float4 _6558 = probeVolumeImage.read(uint2(int2(_6532 + 3, _6520)), 0);
                float4 _6565 = probeVolumeImage.read(uint2(int2(_6532 + 4, _6520)), 0);
                float4 _6572 = probeVolumeImage.read(uint2(int2(_6532 + 5, _6520)), 0);
                float _6608 = 1.09254801273345947265625 * normal.x;
                float3 _6638 = precise::max(((((((((_6537.xyz * 0.2820949852466583251953125) + (float3(_6537.w, _6544.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6544.zw, _6551.x) * (0.48860299587249755859375 * normal.z))) + (_6551.yzw * (0.48860299587249755859375 * normal.x))) + (_6558.xyz * (_6608 * normal.y))) + (float3(_6558.w, _6565.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6565.zw, _6572.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6572.yzw * (_6608 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6532 + 6, _6520)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6643 = (_6249 * _6217) + _6253;
                int _6639;
                if (draw.probeGrid.z > 0.5)
                {
                    _6639 = ((_6217 * _6221) - 1) - _6643;
                }
                else
                {
                    _6639 = _6643;
                }
                int _6651 = _6251 * 7;
                float4 _6656 = probeVolumeImage.read(uint2(int2(_6651, _6639)), 0);
                float4 _6663 = probeVolumeImage.read(uint2(int2(_6651 + 1, _6639)), 0);
                float4 _6670 = probeVolumeImage.read(uint2(int2(_6651 + 2, _6639)), 0);
                float4 _6677 = probeVolumeImage.read(uint2(int2(_6651 + 3, _6639)), 0);
                float4 _6684 = probeVolumeImage.read(uint2(int2(_6651 + 4, _6639)), 0);
                float4 _6691 = probeVolumeImage.read(uint2(int2(_6651 + 5, _6639)), 0);
                float _6727 = 1.09254801273345947265625 * normal.x;
                float3 _6757 = precise::max(((((((((_6656.xyz * 0.2820949852466583251953125) + (float3(_6656.w, _6663.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6663.zw, _6670.x) * (0.48860299587249755859375 * normal.z))) + (_6670.yzw * (0.48860299587249755859375 * normal.x))) + (_6677.xyz * (_6727 * normal.y))) + (float3(_6677.w, _6684.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6684.zw, _6691.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6691.yzw * (_6727 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6651 + 6, _6639)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6762 = (_6255 * _6217) + _6245;
                int _6758;
                if (draw.probeGrid.z > 0.5)
                {
                    _6758 = ((_6217 * _6221) - 1) - _6762;
                }
                else
                {
                    _6758 = _6762;
                }
                int _6770 = _6241 * 7;
                float4 _6775 = probeVolumeImage.read(uint2(int2(_6770, _6758)), 0);
                float4 _6782 = probeVolumeImage.read(uint2(int2(_6770 + 1, _6758)), 0);
                float4 _6789 = probeVolumeImage.read(uint2(int2(_6770 + 2, _6758)), 0);
                float4 _6796 = probeVolumeImage.read(uint2(int2(_6770 + 3, _6758)), 0);
                float4 _6803 = probeVolumeImage.read(uint2(int2(_6770 + 4, _6758)), 0);
                float4 _6810 = probeVolumeImage.read(uint2(int2(_6770 + 5, _6758)), 0);
                float _6846 = 1.09254801273345947265625 * normal.x;
                float3 _6876 = precise::max(((((((((_6775.xyz * 0.2820949852466583251953125) + (float3(_6775.w, _6782.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6782.zw, _6789.x) * (0.48860299587249755859375 * normal.z))) + (_6789.yzw * (0.48860299587249755859375 * normal.x))) + (_6796.xyz * (_6846 * normal.y))) + (float3(_6796.w, _6803.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6803.zw, _6810.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6810.yzw * (_6846 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6770 + 6, _6758)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6881 = (_6255 * _6217) + _6245;
                int _6877;
                if (draw.probeGrid.z > 0.5)
                {
                    _6877 = ((_6217 * _6221) - 1) - _6881;
                }
                else
                {
                    _6877 = _6881;
                }
                int _6889 = _6251 * 7;
                float4 _6894 = probeVolumeImage.read(uint2(int2(_6889, _6877)), 0);
                float4 _6901 = probeVolumeImage.read(uint2(int2(_6889 + 1, _6877)), 0);
                float4 _6908 = probeVolumeImage.read(uint2(int2(_6889 + 2, _6877)), 0);
                float4 _6915 = probeVolumeImage.read(uint2(int2(_6889 + 3, _6877)), 0);
                float4 _6922 = probeVolumeImage.read(uint2(int2(_6889 + 4, _6877)), 0);
                float4 _6929 = probeVolumeImage.read(uint2(int2(_6889 + 5, _6877)), 0);
                float _6965 = 1.09254801273345947265625 * normal.x;
                float3 _6995 = precise::max(((((((((_6894.xyz * 0.2820949852466583251953125) + (float3(_6894.w, _6901.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6901.zw, _6908.x) * (0.48860299587249755859375 * normal.z))) + (_6908.yzw * (0.48860299587249755859375 * normal.x))) + (_6915.xyz * (_6965 * normal.y))) + (float3(_6915.w, _6922.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6922.zw, _6929.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6929.yzw * (_6965 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6889 + 6, _6877)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7000 = (_6255 * _6217) + _6253;
                int _6996;
                if (draw.probeGrid.z > 0.5)
                {
                    _6996 = ((_6217 * _6221) - 1) - _7000;
                }
                else
                {
                    _6996 = _7000;
                }
                int _7008 = _6241 * 7;
                float4 _7013 = probeVolumeImage.read(uint2(int2(_7008, _6996)), 0);
                float4 _7020 = probeVolumeImage.read(uint2(int2(_7008 + 1, _6996)), 0);
                float4 _7027 = probeVolumeImage.read(uint2(int2(_7008 + 2, _6996)), 0);
                float4 _7034 = probeVolumeImage.read(uint2(int2(_7008 + 3, _6996)), 0);
                float4 _7041 = probeVolumeImage.read(uint2(int2(_7008 + 4, _6996)), 0);
                float4 _7048 = probeVolumeImage.read(uint2(int2(_7008 + 5, _6996)), 0);
                float _7084 = 1.09254801273345947265625 * normal.x;
                float3 _7114 = precise::max(((((((((_7013.xyz * 0.2820949852466583251953125) + (float3(_7013.w, _7020.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7020.zw, _7027.x) * (0.48860299587249755859375 * normal.z))) + (_7027.yzw * (0.48860299587249755859375 * normal.x))) + (_7034.xyz * (_7084 * normal.y))) + (float3(_7034.w, _7041.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7041.zw, _7048.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7048.yzw * (_7084 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7008 + 6, _6996)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7119 = (_6255 * _6217) + _6253;
                int _7115;
                if (draw.probeGrid.z > 0.5)
                {
                    _7115 = ((_6217 * _6221) - 1) - _7119;
                }
                else
                {
                    _7115 = _7119;
                }
                int _7127 = _6251 * 7;
                float4 _7132 = probeVolumeImage.read(uint2(int2(_7127, _7115)), 0);
                float4 _7139 = probeVolumeImage.read(uint2(int2(_7127 + 1, _7115)), 0);
                float4 _7146 = probeVolumeImage.read(uint2(int2(_7127 + 2, _7115)), 0);
                float4 _7153 = probeVolumeImage.read(uint2(int2(_7127 + 3, _7115)), 0);
                float4 _7160 = probeVolumeImage.read(uint2(int2(_7127 + 4, _7115)), 0);
                float4 _7167 = probeVolumeImage.read(uint2(int2(_7127 + 5, _7115)), 0);
                float _7203 = 1.09254801273345947265625 * normal.x;
                float3 _7233 = precise::max(((((((((_7132.xyz * 0.2820949852466583251953125) + (float3(_7132.w, _7139.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7139.zw, _7146.x) * (0.48860299587249755859375 * normal.z))) + (_7146.yzw * (0.48860299587249755859375 * normal.x))) + (_7153.xyz * (_7203 * normal.y))) + (float3(_7153.w, _7160.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7160.zw, _7167.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7167.yzw * (_7203 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7127 + 6, _7115)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _6270 = float3(_6260.x);
                float3 _6276 = float3(_6260.y);
                probe = mix(mix(mix(_6400, _6519, _6270), mix(_6638, _6757, _6270), _6276), mix(mix(_6876, _6995, _6270), mix(_7114, _7233, _6270), _6276), float3(_6260.z));
            }
            else
            {
                probe = ((_6167 * _6160.x) + (_6175 * _6160.y)) + (_6157 * _6160.z);
            }
            light = draw.environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        float probeW;
        float3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _7299;
                do
                {
                    float3 _7305 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _7310 = precise::min(precise::min(_7305.x, _7305.y), _7305.z);
                    if (_7310 <= 0.0)
                    {
                        _7299 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7299 = 1.0;
                        break;
                    }
                    _7299 = fast::clamp(_7310 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7299 > 0.0)
                {
                    uint2 _7327 = uint2(reflectionProbeImage.get_width(), reflectionProbeImage.get_height());
                    float2 _7334 = float2(float(_7327.x), float(_7327.y));
                    float3 _7335;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7335 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7335 = normal;
                    }
                    float3 _7336;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _7449;
                        do
                        {
                            float _7450;
                            if (abs(_7335.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7335.x < 0.0)
                                {
                                    _7450 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7450 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7450 = _7335.x;
                            }
                            float _7451;
                            if (abs(_7335.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7335.y < 0.0)
                                {
                                    _7451 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7451 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7451 = _7335.y;
                            }
                            float _7452;
                            if (abs(_7335.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7335.z < 0.0)
                                {
                                    _7452 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7452 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7452 = _7335.z;
                            }
                            float3 _7490 = float3(_7450, _7451, _7452);
                            float3 _7495 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _7490, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _7490);
                            float _7500 = precise::min(precise::min(_7495.x, _7495.y), _7495.z);
                            if (_7500 <= 0.0)
                            {
                                _7449 = _7335;
                                break;
                            }
                            float3 _7506 = (in.input_worldPosition + (_7335 * _7500)) - draw.reflectionOrigin.xyz;
                            float3 _7453;
                            if (dot(_7506, _7506) > 1.0000000133514319600180897396058e-10)
                            {
                                _7453 = fast::normalize(_7506);
                            }
                            else
                            {
                                _7453 = _7335;
                            }
                            _7449 = _7453;
                            break;
                        } while(false);
                        _7336 = _7449;
                    }
                    else
                    {
                        _7336 = _7335;
                    }
                    float3 _7337;
                    if (abs(_7336.y) < 0.89999997615814208984375)
                    {
                        _7337 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7337 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7376 = fast::normalize(cross(_7337, _7336));
                    float3 _7378 = cross(_7336, _7376);
                    float _7379 = roughness * roughness;
                    float3 _7338 = float3(0.0);
                    int _7340 = 0;
                    float3 _7339 = float3(0.0);
                    float3 _7341;
                    float _7342;
                    float3 _7343;
                    float3 _7344;
                    float2 _7516;
                    bool _7544;
                    int _7545;
                    float _7546;
                    float2 _7547;
                    for (;;)
                    {
                        if (!(_7340 < 5))
                        {
                            break;
                        }
                        if (_7340 < 2)
                        {
                            _7341 = _7376;
                        }
                        else
                        {
                            _7341 = _7378;
                        }
                        if ((_7340 & 1) == 0)
                        {
                            _7342 = _7379;
                        }
                        else
                        {
                            _7342 = -_7379;
                        }
                        bool _7401 = _7340 == 4;
                        if (_7401)
                        {
                            _7343 = _7336;
                        }
                        else
                        {
                            _7343 = fast::normalize(_7336 + (_7341 * _7342));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            float3 _7550 = abs(_7343);
                            float _7551 = _7550.x;
                            float _7552 = _7550.y;
                            if (_7551 >= _7552)
                            {
                                _7544 = _7551 >= _7550.z;
                            }
                            else
                            {
                                _7544 = false;
                            }
                            if (_7544)
                            {
                                bool _7603 = _7343.x >= 0.0;
                                if (_7603)
                                {
                                    _7545 = 0;
                                }
                                else
                                {
                                    _7545 = 1;
                                }
                                if (_7603)
                                {
                                    _7546 = -_7343.z;
                                }
                                else
                                {
                                    _7546 = _7343.z;
                                }
                                _7547 = float2(_7546, -_7343.y) / float2(precise::max(_7551, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7561 = _7550.z;
                                if (_7552 >= _7561)
                                {
                                    bool _7584 = _7343.y >= 0.0;
                                    if (_7584)
                                    {
                                        _7545 = 2;
                                    }
                                    else
                                    {
                                        _7545 = 3;
                                    }
                                    if (_7584)
                                    {
                                        _7546 = _7343.z;
                                    }
                                    else
                                    {
                                        _7546 = -_7343.z;
                                    }
                                    _7547 = float2(_7343.x, _7546) / float2(precise::max(_7552, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7565 = _7343.z >= 0.0;
                                    if (_7565)
                                    {
                                        _7545 = 4;
                                    }
                                    else
                                    {
                                        _7545 = 5;
                                    }
                                    if (_7565)
                                    {
                                        _7546 = _7343.x;
                                    }
                                    else
                                    {
                                        _7546 = -_7343.x;
                                    }
                                    _7547 = float2(_7546, -_7343.y) / float2(precise::max(_7561, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            float2 _7623 = float2(0.5) / precise::max(_7334 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                            float2 _7639 = (fast::clamp((_7547 * 0.5) + float2(0.5), _7623, float2(1.0) - _7623) + float2(float(_7545 - 3 * (_7545 / 3)), float(_7545 / 3))) * float2(0.3333333432674407958984375, 0.5);
                            float _7641 = _7639.y;
                            _7516 = float2(_7639.x, mix(_7641, 1.0 - _7641, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7540 = acos(fast::clamp(_7343.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7516 = float2(fract(precise::atan2(_7343.z, _7343.x) * 0.15915493667125701904296875), mix(_7540, 1.0 - _7540, draw.clusterDepthParams.w));
                        }
                        float3 _7529 = reflectionProbeImage.sample(reflectionProbeImageSmplr, _7516, level(0.0)).xyz;
                        if (_7401)
                        {
                            _7344 = _7529;
                        }
                        else
                        {
                            _7344 = _7338;
                            _7339 += _7529;
                        }
                        _7338 = _7344;
                        _7340++;
                        continue;
                    }
                    float3 _7428 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(_7338, _7339 * 0.25, float3(_7379 * 0.800000011920928955078125)) * (_7428 + ((precise::max(float3(1.0 - roughness), _7428) - _7428) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7299));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7299;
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
                float3 _7645;
                if (dot(eye, eye) > 0.0)
                {
                    _7645 = fast::normalize(reflect(-eye, normal));
                }
                else
                {
                    _7645 = normal;
                }
                float3 _7646;
                if (abs(_7645.y) < 0.89999997615814208984375)
                {
                    _7646 = float3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7646 = float3(1.0, 0.0, 0.0);
                }
                float3 _7671 = fast::normalize(cross(_7646, _7645));
                float3 _7673 = cross(_7645, _7671);
                float _7674 = roughness * roughness;
                float _7675 = _7674 * 5.0;
                float _7755 = acos(fast::clamp(_7645.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7648 = 0;
                float3 _7647 = float3(0.0);
                float3 _7649;
                float _7650;
                for (;;)
                {
                    if (!(_7648 < 4))
                    {
                        break;
                    }
                    if (_7648 < 2)
                    {
                        _7649 = _7671;
                    }
                    else
                    {
                        _7649 = _7673;
                    }
                    if ((_7648 & 1) == 0)
                    {
                        _7650 = _7674;
                    }
                    else
                    {
                        _7650 = -_7674;
                    }
                    float3 _7707 = fast::normalize(_7645 + (_7649 * _7650));
                    float _7769 = acos(fast::clamp(_7707.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7648++;
                    _7647 += specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7707.z, _7707.x) * 0.15915493667125701904296875), mix(_7769, 1.0 - _7769, draw.environment.data[21].w)), level(_7675)).xyz;
                    continue;
                }
                float3 _7724 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                reflected += ((((mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7645.z, _7645.x) * 0.15915493667125701904296875), mix(_7755, 1.0 - _7755, draw.environment.data[21].w)), level(_7675)).xyz, _7647 * 0.25, float3(_7674 * 0.800000011920928955078125)) * (_7724 + ((precise::max(float3(1.0 - roughness), _7724) - _7724) * powr(1.0 - fast::clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (float3(1.0) + (_7724 * ((_7674 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
        float3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            float3 _2750 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10597).xyz;
            uint2 _9226 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _9235;
            do
            {
                float3 _9243 = abs(_2750);
                float _9244 = _9243.x;
                float _9245 = _9243.y;
                bool _9236;
                if (_9244 >= _9245)
                {
                    _9236 = _9244 >= _9243.z;
                }
                else
                {
                    _9236 = false;
                }
                int _9237;
                float _9238;
                float3 _9239;
                if (_9236)
                {
                    bool _9290 = _2750.x >= 0.0;
                    if (_9290)
                    {
                        _9237 = 0;
                    }
                    else
                    {
                        _9237 = 1;
                    }
                    if (_9290)
                    {
                        _9238 = _2750.z;
                    }
                    else
                    {
                        _9238 = -_2750.z;
                    }
                    _9239 = float3(_9238, _2750.y, _9244);
                }
                else
                {
                    float _9254 = _9243.z;
                    if (_9245 >= _9254)
                    {
                        bool _9273 = _2750.y >= 0.0;
                        if (_9273)
                        {
                            _9237 = 2;
                        }
                        else
                        {
                            _9237 = 3;
                        }
                        if (_9273)
                        {
                            _9238 = -_2750.z;
                        }
                        else
                        {
                            _9238 = _2750.z;
                        }
                        _9239 = float3(-_2750.x, _9238, _9245);
                    }
                    else
                    {
                        bool _9258 = _2750.z >= 0.0;
                        if (_9258)
                        {
                            _9237 = 4;
                        }
                        else
                        {
                            _9237 = 5;
                        }
                        if (_9258)
                        {
                            _9238 = -_2750.x;
                        }
                        else
                        {
                            _9238 = _2750.x;
                        }
                        _9239 = float3(_9238, _2750.y, _9254);
                    }
                }
                float4 _9364 = float4(_10597, _10597, _10597, draw.shadowView[0][3]);
                float _9305 = _9364.w;
                float4 _9383 = float4(_10597, _10597, _10597, draw.shadowView[1][3]);
                float _9307 = _9383.w;
                if (_9239.z < _9305)
                {
                    _9236 = true;
                }
                else
                {
                    _9236 = _9239.z > _9307;
                }
                if (_9236)
                {
                    _9235 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _9318 = float2(1.5, 1.0) / float2(float(_9226.x), float(_9226.y));
                _9235 = float3((fast::clamp(((_9239.xy * float2(0.5, -0.5)) / float2(_9239.z)) + float2(0.5), _9318, float2(1.0) - _9318) + float2(float(_9237 - 3 * (_9237 / 3)), float(_9237 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9307 / (_9307 - _9305)) * (1.0 - (_9305 / _9239.z)));
                break;
            } while(false);
            float2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = float2(_9235.x, 1.0 - _9235.y);
            }
            else
            {
                _45 = _9235.xy;
            }
            if ((_9235.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _45, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                        sunDir = float3(0.0, 1.0, 0.0);
                        break;
                    }
                    int _2996 = 4 + (2 * radius);
                    if (draw.environment.data[_2996].w == 0.0)
                    {
                        sunDir = fast::normalize(draw.environment.data[_2996].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8325;
                do
                {
                    float _8341 = fast::clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8343 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8326;
                    if (draw.shadow.w == 4.0)
                    {
                        _8326 = true;
                    }
                    else
                    {
                        _8326 = draw.shadow.w == 5.0;
                    }
                    int _8327;
                    int _8328;
                    float _8329;
                    float _8330;
                    if (_8326)
                    {
                        int _8361 = int(draw.cascadeShadow.data[13].x);
                        if (_8361 < 2)
                        {
                            _8325 = 1.0;
                            break;
                        }
                        float4x4 _8722 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        float4x4 _8726 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        float4x4 _8730 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8392 = 1.0 - _8341;
                        float3 _8396 = in.input_worldPosition + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8392)));
                        _8327 = 0;
                        float4x4 _8331;
                        bool _8332;
                        bool _8333;
                        bool _8334;
                        for (;;)
                        {
                            if (!(_8327 < 3))
                            {
                                _8328 = -1;
                                _8329 = 0.0;
                                break;
                            }
                            if (_8327 >= _8361)
                            {
                                _8328 = -1;
                                _8329 = 0.0;
                                break;
                            }
                            if (_8327 == 0)
                            {
                                _8331 = _8722;
                            }
                            else
                            {
                                if (_8327 == 1)
                                {
                                    _8331 = _8726;
                                }
                                else
                                {
                                    _8331 = _8730;
                                }
                            }
                            float4 _8421 = float4(_8396, 1.0) * _8331;
                            float _8423 = _8421.w;
                            float3 _8425 = _8421.xyz / float3(_8423);
                            if (_8423 > 0.0)
                            {
                                _8326 = abs(_8425.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8326 = false;
                            }
                            if (_8326)
                            {
                                _8332 = abs(_8425.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8332 = false;
                            }
                            if (_8332)
                            {
                                _8333 = _8425.z >= 0.0;
                            }
                            else
                            {
                                _8333 = false;
                            }
                            if (_8333)
                            {
                                _8334 = _8425.z <= 1.0;
                            }
                            else
                            {
                                _8334 = false;
                            }
                            if (_8334)
                            {
                                _8328 = _8327;
                                _8329 = precise::max(abs(_8425.x), abs(_8425.y));
                                break;
                            }
                            _8327++;
                            continue;
                        }
                        if (_8328 < 0)
                        {
                            _8325 = 1.0;
                            break;
                        }
                        float _8475 = draw.cascadeShadow.data[14].z / float(_8361);
                        float _8480 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8392));
                        bool _8484 = _8328 == 0;
                        if (_8484)
                        {
                            _8330 = 1.0;
                        }
                        else
                        {
                            if (_8328 == 1)
                            {
                                _8330 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8330 = 3.0;
                            }
                        }
                        float _8494 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8392);
                        if (_8484)
                        {
                            _8331 = _8722;
                        }
                        else
                        {
                            if (_8328 == 1)
                            {
                                _8331 = _8726;
                            }
                            else
                            {
                                _8331 = _8730;
                            }
                        }
                        float4 _8514 = float4(draw.cascadeShadow.data[14].x + (float(_8328) * _8475), draw.cascadeShadow.data[14].y, _8475, draw.cascadeShadow.data[14].w);
                        float _8516 = _8480 * _8330;
                        float _8732;
                        do
                        {
                            float4 _8744 = float4(in.input_worldPosition + (geomNormal * (_8494 * _8330)), 1.0) * _8331;
                            float _8746 = _8744.w;
                            float3 _8748 = _8744.xyz / float3(_8746);
                            bool _8733;
                            if (_8746 <= 0.0)
                            {
                                _8733 = true;
                            }
                            else
                            {
                                _8733 = any(abs(_8748.xy) > float2(0.99500000476837158203125));
                            }
                            if (_8733)
                            {
                                _8733 = true;
                            }
                            else
                            {
                                _8733 = _8748.z < 0.0;
                            }
                            if (_8733)
                            {
                                _8733 = true;
                            }
                            else
                            {
                                _8733 = _8748.z > 1.0;
                            }
                            if (_8733)
                            {
                                _8732 = 1.0;
                                break;
                            }
                            uint2 _8894 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _8901 = float2(float(_8894.x), float(_8894.y));
                            float2 _8774 = _8514.zw * _8901;
                            float2 _8779 = ((_8748.xy * float2(0.5, -0.5)) + float2(0.5)) * _8774;
                            int _8734 = 0;
                            float _8736 = 0.0;
                            int _8735 = 0;
                            for (;;)
                            {
                                if (!(_8734 < 8))
                                {
                                    break;
                                }
                                float _8904 = float(_8734);
                                float _8910 = (_8904 * 2.3999631404876708984375) + _8343;
                                float2 _8800 = _8514.xy + (fast::clamp(_8779 + ((float2(cos(_8910), sin(_8910)) * sqrt((_8904 + 0.5) * 0.125)) * 5.5), float2(0.5), _8774 - float2(0.5)) / _8901);
                                float _8802 = _8800.y;
                                _8800.y = mix(_8802, 1.0 - _8802, draw.options.z);
                                float _8917 = dot(shadowImage.sample(shadowImageSmplr, _8800, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_8917 < (_8748.z - _8516))
                                {
                                    _8736 += _8917;
                                    _8735++;
                                }
                                _8734++;
                                continue;
                            }
                            if (_8735 == 0)
                            {
                                _8732 = 1.0;
                                break;
                            }
                            float _8834 = _8748.z;
                            float _8839 = fast::clamp(1.14999997615814208984375 + (precise::max(_8834 - (_8736 / float(_8735)), 0.0) * (130.0 / _8330)), 1.14999997615814208984375, 7.5);
                            _8734 = 0;
                            float _8738 = 0.0;
                            for (;;)
                            {
                                if (!(_8734 < 16))
                                {
                                    break;
                                }
                                float _8920 = float(_8734);
                                float _8926 = (_8920 * 2.3999631404876708984375) + _8343;
                                float2 _8857 = _8514.xy + (fast::clamp(_8779 + ((float2(cos(_8926), sin(_8926)) * sqrt((_8920 + 0.5) * 0.0625)) * _8839), float2(0.5), _8774 - float2(0.5)) / _8901);
                                float _8859 = _8857.y;
                                _8857.y = mix(_8859, 1.0 - _8859, draw.options.z);
                                if ((_8834 - _8516) > dot(shadowImage.sample(shadowImageSmplr, _8857, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8736 = 1.0;
                                }
                                else
                                {
                                    _8736 = 0.0;
                                }
                                _8734++;
                                _8738 += _8736;
                                continue;
                            }
                            _8732 = 1.0 - (draw.cascadeShadow.data[13].z * (_8738 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8326 = (_8328 + 1) < _8361;
                        }
                        else
                        {
                            _8326 = false;
                        }
                        if (_8326)
                        {
                            float _8535 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8329);
                            if (_8535 > 0.0)
                            {
                                int _8539 = _8328 + 1;
                                bool _8540 = _8539 == 1;
                                float _8335;
                                if (_8540)
                                {
                                    _8335 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8335 = 3.0;
                                }
                                float4x4 _8336;
                                if (_8540)
                                {
                                    _8336 = _8726;
                                }
                                else
                                {
                                    _8336 = _8730;
                                }
                                float4 _8554 = float4(draw.cascadeShadow.data[14].x + (float(_8539) * _8475), draw.cascadeShadow.data[14].y, _8475, draw.cascadeShadow.data[14].w);
                                float _8556 = _8480 * _8335;
                                float _8935;
                                do
                                {
                                    float4 _8947 = float4(in.input_worldPosition + (geomNormal * (_8494 * _8335)), 1.0) * _8336;
                                    float _8949 = _8947.w;
                                    float3 _8951 = _8947.xyz / float3(_8949);
                                    bool _8936;
                                    if (_8949 <= 0.0)
                                    {
                                        _8936 = true;
                                    }
                                    else
                                    {
                                        _8936 = any(abs(_8951.xy) > float2(0.99500000476837158203125));
                                    }
                                    if (_8936)
                                    {
                                        _8936 = true;
                                    }
                                    else
                                    {
                                        _8936 = _8951.z < 0.0;
                                    }
                                    if (_8936)
                                    {
                                        _8936 = true;
                                    }
                                    else
                                    {
                                        _8936 = _8951.z > 1.0;
                                    }
                                    if (_8936)
                                    {
                                        _8935 = 1.0;
                                        break;
                                    }
                                    uint2 _9097 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                    float2 _9104 = float2(float(_9097.x), float(_9097.y));
                                    float2 _8977 = _8554.zw * _9104;
                                    float2 _8982 = ((_8951.xy * float2(0.5, -0.5)) + float2(0.5)) * _8977;
                                    int _8937 = 0;
                                    float _8939 = 0.0;
                                    int _8938 = 0;
                                    for (;;)
                                    {
                                        if (!(_8937 < 8))
                                        {
                                            break;
                                        }
                                        float _9107 = float(_8937);
                                        float _9113 = (_9107 * 2.3999631404876708984375) + _8343;
                                        float2 _9003 = _8554.xy + (fast::clamp(_8982 + ((float2(cos(_9113), sin(_9113)) * sqrt((_9107 + 0.5) * 0.125)) * 5.5), float2(0.5), _8977 - float2(0.5)) / _9104);
                                        float _9005 = _9003.y;
                                        _9003.y = mix(_9005, 1.0 - _9005, draw.options.z);
                                        float _9120 = dot(shadowImage.sample(shadowImageSmplr, _9003, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9120 < (_8951.z - _8556))
                                        {
                                            _8939 += _9120;
                                            _8938++;
                                        }
                                        _8937++;
                                        continue;
                                    }
                                    if (_8938 == 0)
                                    {
                                        _8935 = 1.0;
                                        break;
                                    }
                                    float _9037 = _8951.z;
                                    float _9042 = fast::clamp(1.14999997615814208984375 + (precise::max(_9037 - (_8939 / float(_8938)), 0.0) * (130.0 / _8335)), 1.14999997615814208984375, 7.5);
                                    _8937 = 0;
                                    float _8941 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_8937 < 16))
                                        {
                                            break;
                                        }
                                        float _9123 = float(_8937);
                                        float _9129 = (_9123 * 2.3999631404876708984375) + _8343;
                                        float2 _9060 = _8554.xy + (fast::clamp(_8982 + ((float2(cos(_9129), sin(_9129)) * sqrt((_9123 + 0.5) * 0.0625)) * _9042), float2(0.5), _8977 - float2(0.5)) / _9104);
                                        float _9062 = _9060.y;
                                        _9060.y = mix(_9062, 1.0 - _9062, draw.options.z);
                                        if ((_9037 - _8556) > dot(shadowImage.sample(shadowImageSmplr, _9060, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8939 = 1.0;
                                        }
                                        else
                                        {
                                            _8939 = 0.0;
                                        }
                                        _8937++;
                                        _8941 += _8939;
                                        continue;
                                    }
                                    _8935 = 1.0 - (draw.cascadeShadow.data[13].z * (_8941 * 0.0625));
                                    break;
                                } while(false);
                                _8325 = mix(_8732, _8935, _8535);
                                break;
                            }
                        }
                        _8325 = _8732;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8326 = true;
                    }
                    else
                    {
                        _8326 = draw.shadow.w == 3.0;
                    }
                    if (!_8326)
                    {
                        _8325 = 1.0;
                        break;
                    }
                    float _8578 = 1.0 - _8341;
                    float _8587 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8578));
                    float4 _8591 = draw.shadowView * float4(in.input_worldPosition + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8578))), 1.0);
                    float _8593 = _8591.w;
                    float3 _8595 = _8591.xyz / float3(_8593);
                    if (_8593 <= 0.0)
                    {
                        _8326 = true;
                    }
                    else
                    {
                        _8326 = any(abs(_8595.xy) > float2(0.99500000476837158203125));
                    }
                    if (_8326)
                    {
                        _8326 = true;
                    }
                    else
                    {
                        _8326 = _8595.z < 0.0;
                    }
                    if (_8326)
                    {
                        _8326 = true;
                    }
                    else
                    {
                        _8326 = _8595.z > 1.0;
                    }
                    if (_8326)
                    {
                        _8325 = 1.0;
                        break;
                    }
                    float2 _9142 = (_8595.xy * float2(0.5, -0.5)) + float2(0.5);
                    float2 _9137;
                    if (draw.options.z > 0.0)
                    {
                        _9137 = float2(_9142.x, 1.0 - _9142.y);
                    }
                    else
                    {
                        _9137 = _9142;
                    }
                    uint2 _9161 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8623 = float2(1.0) / float2(float(_9161.x), float(_9161.y));
                    _8327 = 0;
                    _8329 = 0.0;
                    _8328 = 0;
                    for (;;)
                    {
                        if (!(_8327 < 8))
                        {
                            break;
                        }
                        float _9171 = float(_8327);
                        float _9177 = (_9171 * 2.3999631404876708984375) + _8343;
                        float _9184 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9137 + (((float2(cos(_9177), sin(_9177)) * sqrt((_9171 + 0.5) * 0.125)) * 6.5) * _8623), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9184 < (_8595.z - _8587))
                        {
                            _8329 += _9184;
                            _8328++;
                        }
                        _8327++;
                        continue;
                    }
                    if (_8328 == 0)
                    {
                        _8325 = 1.0;
                        break;
                    }
                    float _8662 = _8595.z;
                    float _8671 = fast::clamp(1.25 + (precise::max(_8662 - (_8329 / float(_8328)), 0.0) * 140.0), 1.25, 8.5);
                    _8327 = 0;
                    _8330 = 0.0;
                    for (;;)
                    {
                        if (!(_8327 < 16))
                        {
                            break;
                        }
                        float _9187 = float(_8327);
                        float _9193 = (_9187 * 2.3999631404876708984375) + _8343;
                        if ((_8662 - _8587) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9137 + (((float2(cos(_9193), sin(_9193)) * sqrt((_9187 + 0.5) * 0.0625)) * _8671) * _8623), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8329 = 1.0;
                        }
                        else
                        {
                            _8329 = 0.0;
                        }
                        _8327++;
                        _8330 += _8329;
                        continue;
                    }
                    _8325 = 1.0 - (draw.shadow.y * (_8330 * 0.0625));
                    break;
                } while(false);
                probeW = _8325;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    float4x4 _7853 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _7857 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _7861 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uint2 _7868 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _7875 = float2(float(_7868.x), float(_7868.y));
                    float _7877;
                    do
                    {
                        int _7891 = int(draw.cascadeShadow.data[13].x);
                        if (_7891 < 2)
                        {
                            _7877 = 1.0;
                            break;
                        }
                        int _7878 = 0;
                        int _7879;
                        float4x4 _7880;
                        bool _7881;
                        float _7882;
                        bool _7883;
                        bool _7884;
                        bool _7885;
                        for (;;)
                        {
                            if (!(_7878 < 3))
                            {
                                _7879 = -1;
                                _7882 = 0.0;
                                break;
                            }
                            if (_7878 >= _7891)
                            {
                                _7879 = -1;
                                _7882 = 0.0;
                                break;
                            }
                            if (_7878 == 0)
                            {
                                _7880 = _7853;
                            }
                            else
                            {
                                if (_7878 == 1)
                                {
                                    _7880 = _7857;
                                }
                                else
                                {
                                    _7880 = _7861;
                                }
                            }
                            float4 _7919 = float4(in.input_worldPosition, 1.0) * _7880;
                            float _7921 = _7919.w;
                            float3 _7923 = _7919.xyz / float3(_7921);
                            if (_7921 > 0.0)
                            {
                                _7881 = abs(_7923.x) <= 1.0;
                            }
                            else
                            {
                                _7881 = false;
                            }
                            if (_7881)
                            {
                                _7883 = abs(_7923.y) <= 1.0;
                            }
                            else
                            {
                                _7883 = false;
                            }
                            if (_7883)
                            {
                                _7884 = _7923.z >= 0.0;
                            }
                            else
                            {
                                _7884 = false;
                            }
                            if (_7884)
                            {
                                _7885 = _7923.z <= 1.0;
                            }
                            else
                            {
                                _7885 = false;
                            }
                            if (_7885)
                            {
                                _7879 = _7878;
                                _7882 = precise::max(abs(_7923.x), abs(_7923.y));
                                break;
                            }
                            _7878++;
                            continue;
                        }
                        if (_7879 < 0)
                        {
                            _7877 = 1.0;
                            break;
                        }
                        float _7971 = draw.cascadeShadow.data[14].z / float(_7891);
                        bool _7973 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7879 == 0)
                        {
                            _7880 = _7853;
                        }
                        else
                        {
                            if (_7879 == 1)
                            {
                                _7880 = _7857;
                            }
                            else
                            {
                                _7880 = _7861;
                            }
                        }
                        float4 _7991 = float4(draw.cascadeShadow.data[14].x + (float(_7879) * _7971), draw.cascadeShadow.data[14].y, _7971, draw.cascadeShadow.data[14].w);
                        float _8029;
                        do
                        {
                            float4 _8042 = float4(in.input_worldPosition, 1.0) * _7880;
                            float _8044 = _8042.w;
                            float3 _8030 = _8042.xyz / float3(_8044);
                            bool _8031;
                            if (_8044 <= 0.0)
                            {
                                _8031 = true;
                            }
                            else
                            {
                                _8031 = abs(_8030.x) > 1.0;
                            }
                            if (_8031)
                            {
                                _8031 = true;
                            }
                            else
                            {
                                _8031 = abs(_8030.y) > 1.0;
                            }
                            if (_8031)
                            {
                                _8031 = true;
                            }
                            else
                            {
                                _8031 = _8030.z < 0.0;
                            }
                            if (_8031)
                            {
                                _8031 = true;
                            }
                            else
                            {
                                _8031 = _8030.z > 1.0;
                            }
                            if (_8031)
                            {
                                _8029 = 1.0;
                                break;
                            }
                            float3 _8080 = _8030;
                            float2 _8084 = (_8080.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10532 = _8080;
                            _10532.x = _8084.x;
                            _10532.y = _8084.y;
                            _8030 = _10532;
                            float2 _8090 = _7991.zw * _7875;
                            int _8032;
                            if (_7973)
                            {
                                _8032 = 1;
                            }
                            else
                            {
                                _8032 = 0;
                            }
                            int _8095 = -_8032;
                            int _8033 = _8095;
                            float _8034 = 0.0;
                            float _8037;
                            for (;;)
                            {
                                if (!(_8033 <= _8032))
                                {
                                    break;
                                }
                                int _8035 = _8095;
                                for (;;)
                                {
                                    if (!(_8035 <= _8032))
                                    {
                                        break;
                                    }
                                    float2 _8128 = _7991.xy + (fast::clamp((_8030.xy * _8090) + float2(float(_8035), float(_8033)), float2(0.5), _8090 - float2(0.5)) / _7875);
                                    float _8130 = _8128.y;
                                    _8128.y = mix(_8130, 1.0 - _8130, draw.options.z);
                                    if ((_8030.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8128, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8037 = 1.0;
                                    }
                                    else
                                    {
                                        _8037 = 0.0;
                                    }
                                    _8035++;
                                    _8034 += _8037;
                                    continue;
                                }
                                _8033++;
                                continue;
                            }
                            float _8161 = _8034;
                            if (_8032 == 1)
                            {
                                _8034 = 9.0;
                            }
                            else
                            {
                                _8034 = 1.0;
                            }
                            _8029 = 1.0 - ((draw.cascadeShadow.data[13].z * _8161) / _8034);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7881 = (_7879 + 1) < _7891;
                        }
                        else
                        {
                            _7881 = false;
                        }
                        if (_7881)
                        {
                            float _8008 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7882);
                            if (_8008 > 0.0)
                            {
                                int _8012 = _7879 + 1;
                                float4x4 _7886;
                                if (_8012 == 1)
                                {
                                    _7886 = _7857;
                                }
                                else
                                {
                                    _7886 = _7861;
                                }
                                float4 _8020 = float4(draw.cascadeShadow.data[14].x + (float(_8012) * _7971), draw.cascadeShadow.data[14].y, _7971, draw.cascadeShadow.data[14].w);
                                float _8177;
                                do
                                {
                                    float4 _8190 = float4(in.input_worldPosition, 1.0) * _7886;
                                    float _8192 = _8190.w;
                                    float3 _8178 = _8190.xyz / float3(_8192);
                                    bool _8179;
                                    if (_8192 <= 0.0)
                                    {
                                        _8179 = true;
                                    }
                                    else
                                    {
                                        _8179 = abs(_8178.x) > 1.0;
                                    }
                                    if (_8179)
                                    {
                                        _8179 = true;
                                    }
                                    else
                                    {
                                        _8179 = abs(_8178.y) > 1.0;
                                    }
                                    if (_8179)
                                    {
                                        _8179 = true;
                                    }
                                    else
                                    {
                                        _8179 = _8178.z < 0.0;
                                    }
                                    if (_8179)
                                    {
                                        _8179 = true;
                                    }
                                    else
                                    {
                                        _8179 = _8178.z > 1.0;
                                    }
                                    if (_8179)
                                    {
                                        _8177 = 1.0;
                                        break;
                                    }
                                    float3 _8228 = _8178;
                                    float2 _8232 = (_8228.xy * float2(0.5, -0.5)) + float2(0.5);
                                    float3 _10538 = _8228;
                                    _10538.x = _8232.x;
                                    _10538.y = _8232.y;
                                    _8178 = _10538;
                                    float2 _8238 = _8020.zw * _7875;
                                    int _8180;
                                    if (_7973)
                                    {
                                        _8180 = 1;
                                    }
                                    else
                                    {
                                        _8180 = 0;
                                    }
                                    int _8243 = -_8180;
                                    int _8181 = _8243;
                                    float _8182 = 0.0;
                                    float _8185;
                                    for (;;)
                                    {
                                        if (!(_8181 <= _8180))
                                        {
                                            break;
                                        }
                                        int _8183 = _8243;
                                        for (;;)
                                        {
                                            if (!(_8183 <= _8180))
                                            {
                                                break;
                                            }
                                            float2 _8276 = _8020.xy + (fast::clamp((_8178.xy * _8238) + float2(float(_8183), float(_8181)), float2(0.5), _8238 - float2(0.5)) / _7875);
                                            float _8278 = _8276.y;
                                            _8276.y = mix(_8278, 1.0 - _8278, draw.options.z);
                                            if ((_8178.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8276, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8185 = 1.0;
                                            }
                                            else
                                            {
                                                _8185 = 0.0;
                                            }
                                            _8183++;
                                            _8182 += _8185;
                                            continue;
                                        }
                                        _8181++;
                                        continue;
                                    }
                                    float _8309 = _8182;
                                    if (_8180 == 1)
                                    {
                                        _8182 = 9.0;
                                    }
                                    else
                                    {
                                        _8182 = 1.0;
                                    }
                                    _8177 = 1.0 - ((draw.cascadeShadow.data[13].z * _8309) / _8182);
                                    break;
                                } while(false);
                                _7877 = mix(_8029, _8177, _8008);
                                break;
                            }
                        }
                        _7877 = _8029;
                        break;
                    } while(false);
                    probeW = _7877;
                }
                else
                {
                    if (directionalShadow)
                    {
                        float4 _4360 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                        float _4362 = _4360.w;
                        float3 q = _4360.xyz / float3(_4362);
                        if (_4362 > 0.0)
                        {
                            _38 = all(abs(q.xy) <= float2(1.0));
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
                            float2 _7778 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                            float2 _7773;
                            if (draw.options.z > 0.0)
                            {
                                _7773 = float2(_7778.x, 1.0 - _7778.y);
                            }
                            else
                            {
                                _7773 = _7778;
                            }
                            uint2 _7797 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _4398 = float2(1.0) / float2(float(_7797.x), float(_7797.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4408 = -radius;
                            y = _4408;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4408;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_7773 + (float2(float(x), float(y)) * _4398)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _9387;
        float _9437;
        float3 _9438;
        bool _9439;
        int _9440;
        float _9445;
        float3 _9617;
        bool _9618;
        int _9619;
        float _9620;
        float3 _9621;
        float _9838;
        int _9840;
        float4x4 _9841;
        bool _9842;
        float _9843;
        bool _9844;
        bool _9845;
        bool _9846;
        float4x4 _9847;
        float _9990;
        bool _9992;
        int _9993;
        float _9998;
        float _10138;
        bool _10140;
        int _10141;
        float _10146;
        float3 _10286;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4492 = 2 * radius;
            int _4493 = 4 + _4492;
            bool _4497 = draw.environment.data[_4493].w > 0.0;
            if (_4497)
            {
                sunDir = draw.environment.data[_4493].xyz - in.input_worldPosition;
            }
            else
            {
                sunDir = draw.environment.data[_4493].xyz;
            }
            float _4508 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4497)
            {
                rawIdx = precise::max(1.0 - (_4508 / draw.environment.data[_4493].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4525 = 5 + _4492;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9387 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4525].w, dot(-(sunDir / float3(_4508)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9387 = 1.0;
            }
            float gain = rawIdx * _9387;
            if (directionalShadow)
            {
                _38 = draw.environment.data[_4493].w == 0.0;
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
                    caster = _4497;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4493].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10597).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _4612 = slot + 5;
            if (draw.boundShadow.data[_4612].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4612].z == 5.0;
            }
            if (_48)
            {
                float4x4 _9814 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _9818 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _9822 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _9829 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _9836 = float2(float(_9829.x), float(_9829.y));
                do
                {
                    int _9852 = int(draw.cascadeShadow.data[13].x);
                    if (_9852 < 2)
                    {
                        _9838 = 1.0;
                        break;
                    }
                    int _9839 = 0;
                    for (;;)
                    {
                        if (!(_9839 < 3))
                        {
                            _9840 = -1;
                            _9843 = 0.0;
                            break;
                        }
                        if (_9839 >= _9852)
                        {
                            _9840 = -1;
                            _9843 = 0.0;
                            break;
                        }
                        if (_9839 == 0)
                        {
                            _9841 = _9814;
                        }
                        else
                        {
                            if (_9839 == 1)
                            {
                                _9841 = _9818;
                            }
                            else
                            {
                                _9841 = _9822;
                            }
                        }
                        float4 _9880 = float4(in.input_worldPosition, 1.0) * _9841;
                        float _9882 = _9880.w;
                        float3 _9884 = _9880.xyz / float3(_9882);
                        if (_9882 > 0.0)
                        {
                            _9842 = abs(_9884.x) <= 1.0;
                        }
                        else
                        {
                            _9842 = false;
                        }
                        if (_9842)
                        {
                            _9844 = abs(_9884.y) <= 1.0;
                        }
                        else
                        {
                            _9844 = false;
                        }
                        if (_9844)
                        {
                            _9845 = _9884.z >= 0.0;
                        }
                        else
                        {
                            _9845 = false;
                        }
                        if (_9845)
                        {
                            _9846 = _9884.z <= 1.0;
                        }
                        else
                        {
                            _9846 = false;
                        }
                        if (_9846)
                        {
                            _9840 = _9839;
                            _9843 = precise::max(abs(_9884.x), abs(_9884.y));
                            break;
                        }
                        _9839++;
                        continue;
                    }
                    if (_9840 < 0)
                    {
                        _9838 = 1.0;
                        break;
                    }
                    float _9932 = draw.cascadeShadow.data[14].z / float(_9852);
                    bool _9934 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9840 == 0)
                    {
                        _9841 = _9814;
                    }
                    else
                    {
                        if (_9840 == 1)
                        {
                            _9841 = _9818;
                        }
                        else
                        {
                            _9841 = _9822;
                        }
                    }
                    float4 _9952 = float4(draw.cascadeShadow.data[14].x + (float(_9840) * _9932), draw.cascadeShadow.data[14].y, _9932, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _10003 = float4(in.input_worldPosition, 1.0) * _9841;
                        float _10005 = _10003.w;
                        float3 _9991 = _10003.xyz / float3(_10005);
                        if (_10005 <= 0.0)
                        {
                            _9992 = true;
                        }
                        else
                        {
                            _9992 = abs(_9991.x) > 1.0;
                        }
                        if (_9992)
                        {
                            _9992 = true;
                        }
                        else
                        {
                            _9992 = abs(_9991.y) > 1.0;
                        }
                        if (_9992)
                        {
                            _9992 = true;
                        }
                        else
                        {
                            _9992 = _9991.z < 0.0;
                        }
                        if (_9992)
                        {
                            _9992 = true;
                        }
                        else
                        {
                            _9992 = _9991.z > 1.0;
                        }
                        if (_9992)
                        {
                            _9990 = 1.0;
                            break;
                        }
                        float3 _10041 = _9991;
                        float2 _10045 = (_10041.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _10586 = _10041;
                        _10586.x = _10045.x;
                        _10586.y = _10045.y;
                        _9991 = _10586;
                        float2 _10051 = _9952.zw * _9836;
                        if (_9934)
                        {
                            _9993 = 1;
                        }
                        else
                        {
                            _9993 = 0;
                        }
                        int _10056 = -_9993;
                        int _9994 = _10056;
                        float _9995 = 0.0;
                        for (;;)
                        {
                            if (!(_9994 <= _9993))
                            {
                                break;
                            }
                            int _9996 = _10056;
                            for (;;)
                            {
                                if (!(_9996 <= _9993))
                                {
                                    break;
                                }
                                float2 _10089 = _9952.xy + (fast::clamp((_9991.xy * _10051) + float2(float(_9996), float(_9994)), float2(0.5), _10051 - float2(0.5)) / _9836);
                                float _10091 = _10089.y;
                                _10089.y = mix(_10091, 1.0 - _10091, draw.options.z);
                                if ((_9991.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10089, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9998 = 1.0;
                                }
                                else
                                {
                                    _9998 = 0.0;
                                }
                                _9996++;
                                _9995 += _9998;
                                continue;
                            }
                            _9994++;
                            continue;
                        }
                        float _10122 = _9995;
                        if (_9993 == 1)
                        {
                            _9995 = 9.0;
                        }
                        else
                        {
                            _9995 = 1.0;
                        }
                        _9990 = 1.0 - ((draw.cascadeShadow.data[13].z * _10122) / _9995);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9842 = (_9840 + 1) < _9852;
                    }
                    else
                    {
                        _9842 = false;
                    }
                    if (_9842)
                    {
                        float _9969 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9843);
                        if (_9969 > 0.0)
                        {
                            int _9973 = _9840 + 1;
                            if (_9973 == 1)
                            {
                                _9847 = _9818;
                            }
                            else
                            {
                                _9847 = _9822;
                            }
                            float4 _9981 = float4(draw.cascadeShadow.data[14].x + (float(_9973) * _9932), draw.cascadeShadow.data[14].y, _9932, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10151 = float4(in.input_worldPosition, 1.0) * _9847;
                                float _10153 = _10151.w;
                                float3 _10139 = _10151.xyz / float3(_10153);
                                if (_10153 <= 0.0)
                                {
                                    _10140 = true;
                                }
                                else
                                {
                                    _10140 = abs(_10139.x) > 1.0;
                                }
                                if (_10140)
                                {
                                    _10140 = true;
                                }
                                else
                                {
                                    _10140 = abs(_10139.y) > 1.0;
                                }
                                if (_10140)
                                {
                                    _10140 = true;
                                }
                                else
                                {
                                    _10140 = _10139.z < 0.0;
                                }
                                if (_10140)
                                {
                                    _10140 = true;
                                }
                                else
                                {
                                    _10140 = _10139.z > 1.0;
                                }
                                if (_10140)
                                {
                                    _10138 = 1.0;
                                    break;
                                }
                                float3 _10189 = _10139;
                                float2 _10193 = (_10189.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _10592 = _10189;
                                _10592.x = _10193.x;
                                _10592.y = _10193.y;
                                _10139 = _10592;
                                float2 _10199 = _9981.zw * _9836;
                                if (_9934)
                                {
                                    _10141 = 1;
                                }
                                else
                                {
                                    _10141 = 0;
                                }
                                int _10204 = -_10141;
                                int _10142 = _10204;
                                float _10143 = 0.0;
                                for (;;)
                                {
                                    if (!(_10142 <= _10141))
                                    {
                                        break;
                                    }
                                    int _10144 = _10204;
                                    for (;;)
                                    {
                                        if (!(_10144 <= _10141))
                                        {
                                            break;
                                        }
                                        float2 _10237 = _9981.xy + (fast::clamp((_10139.xy * _10199) + float2(float(_10144), float(_10142)), float2(0.5), _10199 - float2(0.5)) / _9836);
                                        float _10239 = _10237.y;
                                        _10237.y = mix(_10239, 1.0 - _10239, draw.options.z);
                                        if ((_10139.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10237, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10146 = 1.0;
                                        }
                                        else
                                        {
                                            _10146 = 0.0;
                                        }
                                        _10144++;
                                        _10143 += _10146;
                                        continue;
                                    }
                                    _10142++;
                                    continue;
                                }
                                float _10270 = _10143;
                                if (_10141 == 1)
                                {
                                    _10143 = 9.0;
                                }
                                else
                                {
                                    _10143 = 1.0;
                                }
                                _10138 = 1.0 - ((draw.cascadeShadow.data[13].z * _10270) / _10143);
                                break;
                            } while(false);
                            _9838 = mix(_9990, _10138, _9969);
                            break;
                        }
                    }
                    _9838 = _9990;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9838;
            }
            else
            {
                if (draw.boundShadow.data[_4612].z > 0.0)
                {
                    float4x4 _9421 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4646 = slot + 4;
                    uint2 _9428 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _9435 = float2(float(_9428.x), float(_9428.y));
                    do
                    {
                        float2 _9450 = draw.boundShadow.data[_4646].zw * _9435;
                        if (draw.boundShadow.data[_4612].z == 2.0)
                        {
                            float3 _9505 = in.input_worldPosition - float4(_9421[0].w, _9421[1].w, _9421[2].w, _10597).xyz;
                            do
                            {
                                float3 _9625 = abs(_9505);
                                float _9626 = _9625.x;
                                float _9627 = _9625.y;
                                if (_9626 >= _9627)
                                {
                                    _9618 = _9626 >= _9625.z;
                                }
                                else
                                {
                                    _9618 = false;
                                }
                                if (_9618)
                                {
                                    bool _9672 = _9505.x >= 0.0;
                                    if (_9672)
                                    {
                                        _9619 = 0;
                                    }
                                    else
                                    {
                                        _9619 = 1;
                                    }
                                    if (_9672)
                                    {
                                        _9620 = _9505.z;
                                    }
                                    else
                                    {
                                        _9620 = -_9505.z;
                                    }
                                    _9621 = float3(_9620, _9505.y, _9626);
                                }
                                else
                                {
                                    float _9636 = _9625.z;
                                    if (_9627 >= _9636)
                                    {
                                        bool _9655 = _9505.y >= 0.0;
                                        if (_9655)
                                        {
                                            _9619 = 2;
                                        }
                                        else
                                        {
                                            _9619 = 3;
                                        }
                                        if (_9655)
                                        {
                                            _9620 = -_9505.z;
                                        }
                                        else
                                        {
                                            _9620 = _9505.z;
                                        }
                                        _9621 = float3(-_9505.x, _9620, _9627);
                                    }
                                    else
                                    {
                                        bool _9640 = _9505.z >= 0.0;
                                        if (_9640)
                                        {
                                            _9619 = 4;
                                        }
                                        else
                                        {
                                            _9619 = 5;
                                        }
                                        if (_9640)
                                        {
                                            _9620 = -_9505.x;
                                        }
                                        else
                                        {
                                            _9620 = _9505.x;
                                        }
                                        _9621 = float3(_9620, _9505.y, _9636);
                                    }
                                }
                                float4 _9746 = float4(_10597, _10597, _10597, _9421[3].x);
                                float _9687 = _9746.w;
                                float4 _9765 = float4(_10597, _10597, _10597, _9421[3].y);
                                float _9689 = _9765.w;
                                if (_9621.z < _9687)
                                {
                                    _9618 = true;
                                }
                                else
                                {
                                    _9618 = _9621.z > _9689;
                                }
                                if (_9618)
                                {
                                    _9617 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _9700 = float2(1.5, 1.0) / _9450;
                                _9617 = float3((fast::clamp(((_9621.xy * float2(0.5, -0.5)) / float2(_9621.z)) + float2(0.5), _9700, float2(1.0) - _9700) + float2(float(_9619 - 3 * (_9619 / 3)), float(_9619 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9689 / (_9689 - _9687)) * (1.0 - (_9687 / _9621.z)));
                                break;
                            } while(false);
                            _9438 = _9617;
                            if (_9617.z < 0.0)
                            {
                                _9437 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _9455 = float4(in.input_worldPosition, 1.0) * _9421;
                            float _9457 = _9455.w;
                            _9438 = _9455.xyz / float3(_9457);
                            if (_9457 <= 0.0)
                            {
                                _9439 = true;
                            }
                            else
                            {
                                _9439 = abs(_9438.x) > 1.0;
                            }
                            if (_9439)
                            {
                                _9439 = true;
                            }
                            else
                            {
                                _9439 = abs(_9438.y) > 1.0;
                            }
                            if (_9439)
                            {
                                _9439 = true;
                            }
                            else
                            {
                                _9439 = _9438.z < 0.0;
                            }
                            if (_9439)
                            {
                                _9439 = true;
                            }
                            else
                            {
                                _9439 = _9438.z > 1.0;
                            }
                            if (_9439)
                            {
                                _9437 = 1.0;
                                break;
                            }
                            float3 _9493 = _9438;
                            float2 _9497 = (_9493.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10568 = _9493;
                            _10568.x = _9497.x;
                            _10568.y = _9497.y;
                            _9438 = _10568;
                        }
                        if (draw.boundShadow.data[_4612].z == 3.0)
                        {
                            _9440 = 1;
                        }
                        else
                        {
                            _9440 = 0;
                        }
                        int _9517 = -_9440;
                        int _9441 = _9517;
                        float _9442 = 0.0;
                        for (;;)
                        {
                            if (!(_9441 <= _9440))
                            {
                                break;
                            }
                            int _9443 = _9517;
                            for (;;)
                            {
                                if (!(_9443 <= _9440))
                                {
                                    break;
                                }
                                float2 _9550 = draw.boundShadow.data[_4646].xy + (fast::clamp((_9438.xy * _9450) + float2(float(_9443), float(_9441)), float2(0.5), _9450 - float2(0.5)) / _9435);
                                float _9552 = _9550.y;
                                _9550.y = mix(_9552, 1.0 - _9552, draw.options.z);
                                if ((_9438.z - draw.boundShadow.data[_4612].x) > dot(shadowImage.sample(shadowImageSmplr, _9550, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9445 = 1.0;
                                }
                                else
                                {
                                    _9445 = 0.0;
                                }
                                _9443++;
                                _9442 += _9445;
                                continue;
                            }
                            _9441++;
                            continue;
                        }
                        float _9585 = _9442;
                        if (_9440 == 1)
                        {
                            _9442 = 9.0;
                        }
                        else
                        {
                            _9442 = 1.0;
                        }
                        _9437 = 1.0 - ((draw.boundShadow.data[_4612].y * _9585) / _9442);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9437;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_4525].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / float3(_4508);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10291 = precise::max(dot(normal, direction), 0.0);
                    if (_10291 <= 0.0)
                    {
                        _10286 = float3(0.0);
                        break;
                    }
                    float _10296 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _10297 = eye + direction;
                    float3 _10301 = _10297 * rsqrt(precise::max(dot(_10297, _10297), 9.9999999747524270787835121154785e-07));
                    float _10303 = precise::max(dot(normal, _10301), 0.0);
                    float _10306 = precise::max(roughness, 0.0900000035762786865234375);
                    float _10309 = ((_10306 * _10306) * _10306) * _10306;
                    float _10313 = ((_10303 * _10303) * (_10309 - 1.0)) + 1.0;
                    float _10318 = 1.0 - _10309;
                    float3 _10332 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _10337 = _10332 + ((float3(1.0) - _10332) * powr(1.0 - fast::clamp(dot(eye, _10301), 0.0, 1.0), 5.0));
                    _10286 = (((((float3(1.0) - _10337) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10337 * (_10309 / ((3.1415927410125732421875 * _10313) * _10313))) * (0.5 / precise::max((_10291 * sqrt(((_10296 * _10296) * _10318) + _10309)) + (_10296 * sqrt(((_10291 * _10291) * _10318) + _10309)), 9.9999997473787516355514526367188e-06)))) * _10291;
                    break;
                } while(false);
                reflected += (radiance * _10286);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _5006 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_5006 > 0)
        {
            int _5031 = max(int(float2(_10597, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5042 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5047 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5052 = max(int(draw.clusterGridParams.z + 0.5), 1);
                float2 ndc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(precise::max(-dot(draw.clusterViewZ, float4(in.input_worldPosition, 1.0)), draw.clusterDepthParams.x) / precise::max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5052))), 0, _5052 - 1) * (_5042 * _5047)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5047))), 0, _5047 - 1) * _5042)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5042))), 0, _5042 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(float2(_10597, float(uint2(clusterGridImage.get_width(), clusterGridImage.get_height()).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5140 = y;
                y = min(int(clusterGridImage.read(uint2(int2(0, _5140)), 0).x + 0.5), 64);
                x = _5140;
            }
            else
            {
                y = _5006;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            float3 light_1;
            float _10378;
            float3 _10391;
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
                            directionalShadow = e_1 >= _5006;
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
                        row = (_5031 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(0, row)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(1, row)), 0);
                    float4 _sampled_7 = clusterDataImage.read(uint2(int2(2, row)), 0);
                    float _5249 = _sampled_5.w;
                    bool _5250 = _5249 > 0.0;
                    if (_5250)
                    {
                        sunDir = _sampled_5.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5261 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5250)
                    {
                        directionalShadow = _5261 >= _5249;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5250)
                    {
                        rawIdx = precise::max(1.0 - (_5261 / _5249), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    float3 direction_1 = sunDir / float3(_5261);
                    float3 _5282 = _sampled_7.xyz;
                    if (dot(_5282, _5282) > 0.0)
                    {
                        _10378 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5282));
                    }
                    else
                    {
                        _10378 = 1.0;
                    }
                    float gain_1 = rawIdx * _10378;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10396 = precise::max(dot(normal, direction_1), 0.0);
                            if (_10396 <= 0.0)
                            {
                                _10391 = float3(0.0);
                                break;
                            }
                            float _10401 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _10402 = eye + direction_1;
                            float3 _10406 = _10402 * rsqrt(precise::max(dot(_10402, _10402), 9.9999999747524270787835121154785e-07));
                            float _10408 = precise::max(dot(normal, _10406), 0.0);
                            float _10411 = precise::max(roughness, 0.0900000035762786865234375);
                            float _10414 = ((_10411 * _10411) * _10411) * _10411;
                            float _10418 = ((_10408 * _10408) * (_10414 - 1.0)) + 1.0;
                            float _10423 = 1.0 - _10414;
                            float3 _10437 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _10442 = _10437 + ((float3(1.0) - _10437) * powr(1.0 - fast::clamp(dot(eye, _10406), 0.0, 1.0), 5.0));
                            _10391 = (((((float3(1.0) - _10442) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10442 * (_10414 / ((3.1415927410125732421875 * _10418) * _10418))) * (0.5 / precise::max((_10396 * sqrt(((_10401 * _10401) * _10423) + _10414)) + (_10401 * sqrt(((_10396 * _10396) * _10423) + _10414)), 9.9999997473787516355514526367188e-06)))) * _10396;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10391);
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
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _5378 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _5393 = 2 * radius;
                    int _5394 = 4 + _5393;
                    if (draw.environment.data[_5394].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5394].xyz;
                    }
                    float _5432 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5393].xyz * draw.environment.data[3].y) * (1.0 - _5432)) / float3(powr(precise::max((1.0 + _5432) - ((2.0 * draw.environment.data[3].z) * dot(_5378, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        float3 _5485 = mix(mix(sunDir, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _5485, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_5485 * alpha, alpha);
        break;
    } while(false);
    return out;
}

