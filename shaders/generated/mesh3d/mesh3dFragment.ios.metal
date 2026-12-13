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

constant float _10579 = {};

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
    bool _6054 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _10439 = in.input_texcoord;
        float2 _10440 = in.input_texcoord1;
        float2 _10441 = in.input_texcoord2;
        float2 _10442 = in.input_texcoord3;
        float2 _5571;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5571 = _10442;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5571 = _10441;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5571 = _10440;
                break;
            }
            _5571 = _10439;
            break;
        } while(false);
        float3 _5597 = float3(_5571, 1.0);
        float _5601 = dot(draw.uvU.xyz, _5597);
        float _5605 = dot(draw.uvV.xyz, _5597);
        float2 _5594;
        if (draw.options.y > 0.0)
        {
            _5594 = float2(_5601, 1.0 - _5605);
        }
        else
        {
            _5594 = float2(_5601, _5605);
        }
        float4 _sampled = base.sample(baseSmplr, _5594);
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
            float3 _10501 = _542;
            _10501.x = _548.x;
            _10501.y = _548.y;
            out.entryPointParam_mesh3dFragment = float4(_10501, 1.0);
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
            uint2 _5623 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_5623.x), float(_5623.y))) - int2(1)), 0).xy), 0);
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
            float4 _10507 = texel;
            _10507.x = geomNormal.x;
            _10507.y = geomNormal.y;
            _10507.z = geomNormal.z;
            texel = _10507;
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
            float _5650 = abs(draw.mapFlags.x) - 1.0;
            float2 _10447 = in.input_texcoord;
            float2 _10448 = in.input_texcoord1;
            float2 _10449 = in.input_texcoord2;
            float2 _10450 = in.input_texcoord3;
            float2 _5652;
            do
            {
                if (_5650 > 2.5)
                {
                    _5652 = _10450;
                    break;
                }
                if (_5650 > 1.5)
                {
                    _5652 = _10449;
                    break;
                }
                if (_5650 > 0.5)
                {
                    _5652 = _10448;
                    break;
                }
                _5652 = _10447;
                break;
            } while(false);
            float2 _5675;
            if (draw.mapFlags.x < 0.0)
            {
                _5675 = float2(_5652.x, 1.0 - _5652.y);
            }
            else
            {
                _5675 = _5652;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _5675);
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
            float _5690 = abs(draw.mapFlags.y) - 1.0;
            float2 _10455 = in.input_texcoord;
            float2 _10456 = in.input_texcoord1;
            float2 _10457 = in.input_texcoord2;
            float2 _10458 = in.input_texcoord3;
            float2 _5692;
            do
            {
                if (_5690 > 2.5)
                {
                    _5692 = _10458;
                    break;
                }
                if (_5690 > 1.5)
                {
                    _5692 = _10457;
                    break;
                }
                if (_5690 > 0.5)
                {
                    _5692 = _10456;
                    break;
                }
                _5692 = _10455;
                break;
            } while(false);
            float2 _5715;
            if (draw.mapFlags.y < 0.0)
            {
                _5715 = float2(_5692.x, 1.0 - _5692.y);
            }
            else
            {
                _5715 = _5692;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _5715);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _5826;
                do
                {
                    float3 _5835 = in.input_worldTangent.xyz - (geomNormal * dot(geomNormal, in.input_worldTangent.xyz));
                    float _5836 = dot(_5835, _5835);
                    if (_5836 < 9.9999999600419720025001879548654e-13)
                    {
                        _5826 = geomNormal;
                        break;
                    }
                    float3 _5841 = _5835 * rsqrt(_5836);
                    float _5827;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _5827 = -1.0;
                    }
                    else
                    {
                        _5827 = 1.0;
                    }
                    float3 _5852 = (encoded * 2.0) - float3(1.0);
                    float3 _5862 = ((_5841 * (_5852.x * draw.physical.w)) + ((cross(geomNormal, _5841) * _5827) * (_5852.y * draw.physical.w))) + (geomNormal * _5852.z);
                    float3 _5828;
                    if (dot(_5862, _5862) > 9.9999999600419720025001879548654e-13)
                    {
                        _5828 = fast::normalize(_5862);
                    }
                    else
                    {
                        _5828 = geomNormal;
                    }
                    _5826 = _5828;
                    break;
                } while(false);
                normal = _5826;
            }
            else
            {
                float3 _5729 = dfdx(in.input_worldPosition);
                float3 _5736 = dfdy(in.input_worldPosition);
                float3 _5733 = -_5736;
                float2 _5739 = dfdx(_5692);
                float2 _5746 = dfdy(_5692);
                float2 _5743 = -_5746;
                float3 _5748;
                do
                {
                    float _5754 = _5739.x;
                    float _5755 = _5743.y;
                    float _5757 = _5739.y;
                    float _5758 = _5743.x;
                    float _5760 = (_5754 * _5755) - (_5757 * _5758);
                    if (abs(_5760) < 9.999999717180685365747194737196e-10)
                    {
                        _5748 = geomNormal;
                        break;
                    }
                    float _5813;
                    if (_5760 > 0.0)
                    {
                        _5813 = 1.0;
                    }
                    else
                    {
                        if (_5760 < 0.0)
                        {
                            _5813 = -1.0;
                        }
                        else
                        {
                            _5813 = 0.0;
                        }
                    }
                    float3 _5769 = ((_5729 * _5755) - (_5733 * _5757)) * _5813;
                    float3 _5772 = _5769 - (geomNormal * dot(geomNormal, _5769));
                    float _5773 = dot(_5772, _5772);
                    if (_5773 < 9.9999999600419720025001879548654e-13)
                    {
                        _5748 = geomNormal;
                        break;
                    }
                    float3 _5778 = _5772 * rsqrt(_5773);
                    float3 _5779 = cross(geomNormal, _5778);
                    float _5749;
                    if (dot(_5779, ((_5733 * _5754) - (_5729 * _5758)) * _5813) < 0.0)
                    {
                        _5749 = -1.0;
                    }
                    else
                    {
                        _5749 = 1.0;
                    }
                    float3 _5793 = (encoded * 2.0) - float3(1.0);
                    float3 _5803 = ((_5778 * (_5793.x * draw.physical.w)) + ((_5779 * _5749) * (_5793.y * draw.physical.w))) + (geomNormal * _5793.z);
                    float3 _5750;
                    if (dot(_5803, _5803) > 9.9999999600419720025001879548654e-13)
                    {
                        _5750 = fast::normalize(_5803);
                    }
                    else
                    {
                        _5750 = geomNormal;
                    }
                    _5748 = _5750;
                    break;
                } while(false);
                normal = _5748;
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
            float _5875 = abs(draw.mapFlags.z) - 1.0;
            float2 _10463 = in.input_texcoord;
            float2 _10464 = in.input_texcoord1;
            float2 _10465 = in.input_texcoord2;
            float2 _10466 = in.input_texcoord3;
            float2 _5877;
            do
            {
                if (_5875 > 2.5)
                {
                    _5877 = _10466;
                    break;
                }
                if (_5875 > 1.5)
                {
                    _5877 = _10465;
                    break;
                }
                if (_5875 > 0.5)
                {
                    _5877 = _10464;
                    break;
                }
                _5877 = _10463;
                break;
            } while(false);
            float2 _5900;
            if (draw.mapFlags.z < 0.0)
            {
                _5900 = float2(_5877.x, 1.0 - _5877.y);
            }
            else
            {
                _5900 = _5877;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _5900).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _5915 = abs(draw.mapFlags.w) - 1.0;
            float2 _10471 = in.input_texcoord;
            float2 _10472 = in.input_texcoord1;
            float2 _10473 = in.input_texcoord2;
            float2 _10474 = in.input_texcoord3;
            float2 _5917;
            do
            {
                if (_5915 > 2.5)
                {
                    _5917 = _10474;
                    break;
                }
                if (_5915 > 1.5)
                {
                    _5917 = _10473;
                    break;
                }
                if (_5915 > 0.5)
                {
                    _5917 = _10472;
                    break;
                }
                _5917 = _10471;
                break;
            } while(false);
            float2 _5940;
            if (draw.mapFlags.w < 0.0)
            {
                _5940 = float2(_5917.x, 1.0 - _5917.y);
            }
            else
            {
                _5940 = _5917;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _5940).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _5953;
            do
            {
                if (debugView == 1)
                {
                    _5953 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5953 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5953 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5984 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5953 = float4(_5984, _5984, _5984, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5953 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _6045 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _6049 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _6053 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6054 = false;
                int _6055;
                do
                {
                    int _6066 = int(draw.cascadeShadow.data[13].x);
                    if (_6066 < 2)
                    {
                        _6054 = true;
                        _6055 = -1;
                        break;
                    }
                    int _6056 = 0;
                    float4x4 _6057;
                    bool _6058;
                    bool _6059;
                    bool _6060;
                    bool _6061;
                    for (;;)
                    {
                        if (!(_6056 < 3))
                        {
                            break;
                        }
                        if (_6056 >= _6066)
                        {
                            break;
                        }
                        if (_6056 == 0)
                        {
                            _6057 = _6045;
                        }
                        else
                        {
                            if (_6056 == 1)
                            {
                                _6057 = _6049;
                            }
                            else
                            {
                                _6057 = _6053;
                            }
                        }
                        float4 _6094 = float4(in.input_worldPosition, 1.0) * _6057;
                        float _6096 = _6094.w;
                        float3 _6098 = _6094.xyz / float3(_6096);
                        if (_6096 > 0.0)
                        {
                            _6058 = abs(_6098.x) <= 1.0;
                        }
                        else
                        {
                            _6058 = false;
                        }
                        if (_6058)
                        {
                            _6059 = abs(_6098.y) <= 1.0;
                        }
                        else
                        {
                            _6059 = false;
                        }
                        if (_6059)
                        {
                            _6060 = _6098.z >= 0.0;
                        }
                        else
                        {
                            _6060 = false;
                        }
                        if (_6060)
                        {
                            _6061 = _6098.z <= 1.0;
                        }
                        else
                        {
                            _6061 = false;
                        }
                        if (_6061)
                        {
                            _6054 = true;
                            _6055 = _6056;
                            break;
                        }
                        _6056++;
                        continue;
                    }
                    if (_6054)
                    {
                        break;
                    }
                    _6054 = true;
                    _6055 = -1;
                    break;
                } while(false);
                float3 _5954;
                if (_6055 == 0)
                {
                    _5954 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6055 == 1)
                    {
                        _5954 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6055 == 2)
                        {
                            _5954 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5954 = float3(0.5);
                        }
                    }
                }
                _5953 = float4(_5954 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _5953;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _6142 = normal * normal;
        float3 _6139;
        if (normal.x >= 0.0)
        {
            _6139 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6139 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _6149 = _6139;
        if (normal.y >= 0.0)
        {
            _6139 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6139 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _6157 = _6139;
        if (normal.z >= 0.0)
        {
            _6139 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6139 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _10479 = in.input_texcoord;
            float2 _10480 = in.input_texcoord1;
            float2 _10481 = in.input_texcoord2;
            float2 _10482 = in.input_texcoord3;
            float _7243 = abs(draw.lightmap.x) - 1.0;
            float2 _7245;
            do
            {
                if (_7243 > 2.5)
                {
                    _7245 = _10482;
                    break;
                }
                if (_7243 > 1.5)
                {
                    _7245 = _10481;
                    break;
                }
                if (_7243 > 0.5)
                {
                    _7245 = _10480;
                    break;
                }
                _7245 = _10479;
                break;
            } while(false);
            float2 _7229 = (_7245 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _7268;
            if (draw.lightmap.x < 0.0)
            {
                _7268 = float2(_7229.x, 1.0 - _7229.y);
            }
            else
            {
                _7268 = _7229;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _7268).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6199 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6203 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6212 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6214 = _6199 - 1;
                int _6216 = _6203 - 1;
                float3 _6219 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_6212), float(_6214), float(_6216));
                int _6223 = clamp(int(floor(_6219.x)), 0, _6212);
                int _6227 = clamp(int(floor(_6219.y)), 0, _6214);
                int _6231 = clamp(int(floor(_6219.z)), 0, _6216);
                int _6233 = min((_6223 + 1), _6212);
                int _6235 = min((_6227 + 1), _6214);
                int _6237 = min((_6231 + 1), _6216);
                float3 _6242 = _6219 - float3(float(_6223), float(_6227), float(_6231));
                int _6268 = (_6231 * _6199) + _6227;
                int _6264;
                if (draw.probeGrid.z > 0.5)
                {
                    _6264 = ((_6199 * _6203) - 1) - _6268;
                }
                else
                {
                    _6264 = _6268;
                }
                int _6276 = _6223 * 7;
                float4 _6281 = probeVolumeImage.read(uint2(int2(_6276, _6264)), 0);
                float4 _6288 = probeVolumeImage.read(uint2(int2(_6276 + 1, _6264)), 0);
                float4 _6295 = probeVolumeImage.read(uint2(int2(_6276 + 2, _6264)), 0);
                float4 _6302 = probeVolumeImage.read(uint2(int2(_6276 + 3, _6264)), 0);
                float4 _6309 = probeVolumeImage.read(uint2(int2(_6276 + 4, _6264)), 0);
                float4 _6316 = probeVolumeImage.read(uint2(int2(_6276 + 5, _6264)), 0);
                float _6352 = 1.09254801273345947265625 * normal.x;
                float3 _6382 = precise::max(((((((((_6281.xyz * 0.2820949852466583251953125) + (float3(_6281.w, _6288.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6288.zw, _6295.x) * (0.48860299587249755859375 * normal.z))) + (_6295.yzw * (0.48860299587249755859375 * normal.x))) + (_6302.xyz * (_6352 * normal.y))) + (float3(_6302.w, _6309.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6309.zw, _6316.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6316.yzw * (_6352 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6276 + 6, _6264)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6387 = (_6231 * _6199) + _6227;
                int _6383;
                if (draw.probeGrid.z > 0.5)
                {
                    _6383 = ((_6199 * _6203) - 1) - _6387;
                }
                else
                {
                    _6383 = _6387;
                }
                int _6395 = _6233 * 7;
                float4 _6400 = probeVolumeImage.read(uint2(int2(_6395, _6383)), 0);
                float4 _6407 = probeVolumeImage.read(uint2(int2(_6395 + 1, _6383)), 0);
                float4 _6414 = probeVolumeImage.read(uint2(int2(_6395 + 2, _6383)), 0);
                float4 _6421 = probeVolumeImage.read(uint2(int2(_6395 + 3, _6383)), 0);
                float4 _6428 = probeVolumeImage.read(uint2(int2(_6395 + 4, _6383)), 0);
                float4 _6435 = probeVolumeImage.read(uint2(int2(_6395 + 5, _6383)), 0);
                float _6471 = 1.09254801273345947265625 * normal.x;
                float3 _6501 = precise::max(((((((((_6400.xyz * 0.2820949852466583251953125) + (float3(_6400.w, _6407.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6407.zw, _6414.x) * (0.48860299587249755859375 * normal.z))) + (_6414.yzw * (0.48860299587249755859375 * normal.x))) + (_6421.xyz * (_6471 * normal.y))) + (float3(_6421.w, _6428.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6428.zw, _6435.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6435.yzw * (_6471 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6395 + 6, _6383)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6506 = (_6231 * _6199) + _6235;
                int _6502;
                if (draw.probeGrid.z > 0.5)
                {
                    _6502 = ((_6199 * _6203) - 1) - _6506;
                }
                else
                {
                    _6502 = _6506;
                }
                int _6514 = _6223 * 7;
                float4 _6519 = probeVolumeImage.read(uint2(int2(_6514, _6502)), 0);
                float4 _6526 = probeVolumeImage.read(uint2(int2(_6514 + 1, _6502)), 0);
                float4 _6533 = probeVolumeImage.read(uint2(int2(_6514 + 2, _6502)), 0);
                float4 _6540 = probeVolumeImage.read(uint2(int2(_6514 + 3, _6502)), 0);
                float4 _6547 = probeVolumeImage.read(uint2(int2(_6514 + 4, _6502)), 0);
                float4 _6554 = probeVolumeImage.read(uint2(int2(_6514 + 5, _6502)), 0);
                float _6590 = 1.09254801273345947265625 * normal.x;
                float3 _6620 = precise::max(((((((((_6519.xyz * 0.2820949852466583251953125) + (float3(_6519.w, _6526.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6526.zw, _6533.x) * (0.48860299587249755859375 * normal.z))) + (_6533.yzw * (0.48860299587249755859375 * normal.x))) + (_6540.xyz * (_6590 * normal.y))) + (float3(_6540.w, _6547.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6547.zw, _6554.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6554.yzw * (_6590 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6514 + 6, _6502)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6625 = (_6231 * _6199) + _6235;
                int _6621;
                if (draw.probeGrid.z > 0.5)
                {
                    _6621 = ((_6199 * _6203) - 1) - _6625;
                }
                else
                {
                    _6621 = _6625;
                }
                int _6633 = _6233 * 7;
                float4 _6638 = probeVolumeImage.read(uint2(int2(_6633, _6621)), 0);
                float4 _6645 = probeVolumeImage.read(uint2(int2(_6633 + 1, _6621)), 0);
                float4 _6652 = probeVolumeImage.read(uint2(int2(_6633 + 2, _6621)), 0);
                float4 _6659 = probeVolumeImage.read(uint2(int2(_6633 + 3, _6621)), 0);
                float4 _6666 = probeVolumeImage.read(uint2(int2(_6633 + 4, _6621)), 0);
                float4 _6673 = probeVolumeImage.read(uint2(int2(_6633 + 5, _6621)), 0);
                float _6709 = 1.09254801273345947265625 * normal.x;
                float3 _6739 = precise::max(((((((((_6638.xyz * 0.2820949852466583251953125) + (float3(_6638.w, _6645.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6645.zw, _6652.x) * (0.48860299587249755859375 * normal.z))) + (_6652.yzw * (0.48860299587249755859375 * normal.x))) + (_6659.xyz * (_6709 * normal.y))) + (float3(_6659.w, _6666.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6666.zw, _6673.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6673.yzw * (_6709 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6633 + 6, _6621)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6744 = (_6237 * _6199) + _6227;
                int _6740;
                if (draw.probeGrid.z > 0.5)
                {
                    _6740 = ((_6199 * _6203) - 1) - _6744;
                }
                else
                {
                    _6740 = _6744;
                }
                int _6752 = _6223 * 7;
                float4 _6757 = probeVolumeImage.read(uint2(int2(_6752, _6740)), 0);
                float4 _6764 = probeVolumeImage.read(uint2(int2(_6752 + 1, _6740)), 0);
                float4 _6771 = probeVolumeImage.read(uint2(int2(_6752 + 2, _6740)), 0);
                float4 _6778 = probeVolumeImage.read(uint2(int2(_6752 + 3, _6740)), 0);
                float4 _6785 = probeVolumeImage.read(uint2(int2(_6752 + 4, _6740)), 0);
                float4 _6792 = probeVolumeImage.read(uint2(int2(_6752 + 5, _6740)), 0);
                float _6828 = 1.09254801273345947265625 * normal.x;
                float3 _6858 = precise::max(((((((((_6757.xyz * 0.2820949852466583251953125) + (float3(_6757.w, _6764.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6764.zw, _6771.x) * (0.48860299587249755859375 * normal.z))) + (_6771.yzw * (0.48860299587249755859375 * normal.x))) + (_6778.xyz * (_6828 * normal.y))) + (float3(_6778.w, _6785.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6785.zw, _6792.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6792.yzw * (_6828 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6752 + 6, _6740)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6863 = (_6237 * _6199) + _6227;
                int _6859;
                if (draw.probeGrid.z > 0.5)
                {
                    _6859 = ((_6199 * _6203) - 1) - _6863;
                }
                else
                {
                    _6859 = _6863;
                }
                int _6871 = _6233 * 7;
                float4 _6876 = probeVolumeImage.read(uint2(int2(_6871, _6859)), 0);
                float4 _6883 = probeVolumeImage.read(uint2(int2(_6871 + 1, _6859)), 0);
                float4 _6890 = probeVolumeImage.read(uint2(int2(_6871 + 2, _6859)), 0);
                float4 _6897 = probeVolumeImage.read(uint2(int2(_6871 + 3, _6859)), 0);
                float4 _6904 = probeVolumeImage.read(uint2(int2(_6871 + 4, _6859)), 0);
                float4 _6911 = probeVolumeImage.read(uint2(int2(_6871 + 5, _6859)), 0);
                float _6947 = 1.09254801273345947265625 * normal.x;
                float3 _6977 = precise::max(((((((((_6876.xyz * 0.2820949852466583251953125) + (float3(_6876.w, _6883.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6883.zw, _6890.x) * (0.48860299587249755859375 * normal.z))) + (_6890.yzw * (0.48860299587249755859375 * normal.x))) + (_6897.xyz * (_6947 * normal.y))) + (float3(_6897.w, _6904.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6904.zw, _6911.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6911.yzw * (_6947 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6871 + 6, _6859)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6982 = (_6237 * _6199) + _6235;
                int _6978;
                if (draw.probeGrid.z > 0.5)
                {
                    _6978 = ((_6199 * _6203) - 1) - _6982;
                }
                else
                {
                    _6978 = _6982;
                }
                int _6990 = _6223 * 7;
                float4 _6995 = probeVolumeImage.read(uint2(int2(_6990, _6978)), 0);
                float4 _7002 = probeVolumeImage.read(uint2(int2(_6990 + 1, _6978)), 0);
                float4 _7009 = probeVolumeImage.read(uint2(int2(_6990 + 2, _6978)), 0);
                float4 _7016 = probeVolumeImage.read(uint2(int2(_6990 + 3, _6978)), 0);
                float4 _7023 = probeVolumeImage.read(uint2(int2(_6990 + 4, _6978)), 0);
                float4 _7030 = probeVolumeImage.read(uint2(int2(_6990 + 5, _6978)), 0);
                float _7066 = 1.09254801273345947265625 * normal.x;
                float3 _7096 = precise::max(((((((((_6995.xyz * 0.2820949852466583251953125) + (float3(_6995.w, _7002.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7002.zw, _7009.x) * (0.48860299587249755859375 * normal.z))) + (_7009.yzw * (0.48860299587249755859375 * normal.x))) + (_7016.xyz * (_7066 * normal.y))) + (float3(_7016.w, _7023.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7023.zw, _7030.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7030.yzw * (_7066 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6990 + 6, _6978)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7101 = (_6237 * _6199) + _6235;
                int _7097;
                if (draw.probeGrid.z > 0.5)
                {
                    _7097 = ((_6199 * _6203) - 1) - _7101;
                }
                else
                {
                    _7097 = _7101;
                }
                int _7109 = _6233 * 7;
                float4 _7114 = probeVolumeImage.read(uint2(int2(_7109, _7097)), 0);
                float4 _7121 = probeVolumeImage.read(uint2(int2(_7109 + 1, _7097)), 0);
                float4 _7128 = probeVolumeImage.read(uint2(int2(_7109 + 2, _7097)), 0);
                float4 _7135 = probeVolumeImage.read(uint2(int2(_7109 + 3, _7097)), 0);
                float4 _7142 = probeVolumeImage.read(uint2(int2(_7109 + 4, _7097)), 0);
                float4 _7149 = probeVolumeImage.read(uint2(int2(_7109 + 5, _7097)), 0);
                float _7185 = 1.09254801273345947265625 * normal.x;
                float3 _7215 = precise::max(((((((((_7114.xyz * 0.2820949852466583251953125) + (float3(_7114.w, _7121.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7121.zw, _7128.x) * (0.48860299587249755859375 * normal.z))) + (_7128.yzw * (0.48860299587249755859375 * normal.x))) + (_7135.xyz * (_7185 * normal.y))) + (float3(_7135.w, _7142.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7142.zw, _7149.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7149.yzw * (_7185 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7109 + 6, _7097)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _6252 = float3(_6242.x);
                float3 _6258 = float3(_6242.y);
                probe = mix(mix(mix(_6382, _6501, _6252), mix(_6620, _6739, _6252), _6258), mix(mix(_6858, _6977, _6252), mix(_7096, _7215, _6252), _6258), float3(_6242.z));
            }
            else
            {
                probe = ((_6149 * _6142.x) + (_6157 * _6142.y)) + (_6139 * _6142.z);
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
                float _7281;
                do
                {
                    float3 _7287 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _7292 = precise::min(precise::min(_7287.x, _7287.y), _7287.z);
                    if (_7292 <= 0.0)
                    {
                        _7281 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7281 = 1.0;
                        break;
                    }
                    _7281 = fast::clamp(_7292 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7281 > 0.0)
                {
                    uint2 _7309 = uint2(reflectionProbeImage.get_width(), reflectionProbeImage.get_height());
                    float2 _7316 = float2(float(_7309.x), float(_7309.y));
                    float3 _7317;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7317 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7317 = normal;
                    }
                    float3 _7318;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _7431;
                        do
                        {
                            float _7432;
                            if (abs(_7317.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7317.x < 0.0)
                                {
                                    _7432 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7432 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7432 = _7317.x;
                            }
                            float _7433;
                            if (abs(_7317.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7317.y < 0.0)
                                {
                                    _7433 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7433 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7433 = _7317.y;
                            }
                            float _7434;
                            if (abs(_7317.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7317.z < 0.0)
                                {
                                    _7434 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7434 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7434 = _7317.z;
                            }
                            float3 _7472 = float3(_7432, _7433, _7434);
                            float3 _7477 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _7472, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _7472);
                            float _7482 = precise::min(precise::min(_7477.x, _7477.y), _7477.z);
                            if (_7482 <= 0.0)
                            {
                                _7431 = _7317;
                                break;
                            }
                            float3 _7488 = (in.input_worldPosition + (_7317 * _7482)) - draw.reflectionOrigin.xyz;
                            float3 _7435;
                            if (dot(_7488, _7488) > 1.0000000133514319600180897396058e-10)
                            {
                                _7435 = fast::normalize(_7488);
                            }
                            else
                            {
                                _7435 = _7317;
                            }
                            _7431 = _7435;
                            break;
                        } while(false);
                        _7318 = _7431;
                    }
                    else
                    {
                        _7318 = _7317;
                    }
                    float3 _7319;
                    if (abs(_7318.y) < 0.89999997615814208984375)
                    {
                        _7319 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7319 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7358 = fast::normalize(cross(_7319, _7318));
                    float3 _7360 = cross(_7318, _7358);
                    float _7361 = roughness * roughness;
                    float3 _7320 = float3(0.0);
                    int _7322 = 0;
                    float3 _7321 = float3(0.0);
                    float3 _7323;
                    float _7324;
                    float3 _7325;
                    float3 _7326;
                    float2 _7498;
                    bool _7526;
                    int _7527;
                    float _7528;
                    float2 _7529;
                    for (;;)
                    {
                        if (!(_7322 < 5))
                        {
                            break;
                        }
                        if (_7322 < 2)
                        {
                            _7323 = _7358;
                        }
                        else
                        {
                            _7323 = _7360;
                        }
                        if ((_7322 & 1) == 0)
                        {
                            _7324 = _7361;
                        }
                        else
                        {
                            _7324 = -_7361;
                        }
                        bool _7383 = _7322 == 4;
                        if (_7383)
                        {
                            _7325 = _7318;
                        }
                        else
                        {
                            _7325 = fast::normalize(_7318 + (_7323 * _7324));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            float3 _7532 = abs(_7325);
                            float _7533 = _7532.x;
                            float _7534 = _7532.y;
                            if (_7533 >= _7534)
                            {
                                _7526 = _7533 >= _7532.z;
                            }
                            else
                            {
                                _7526 = false;
                            }
                            if (_7526)
                            {
                                bool _7585 = _7325.x >= 0.0;
                                if (_7585)
                                {
                                    _7527 = 0;
                                }
                                else
                                {
                                    _7527 = 1;
                                }
                                if (_7585)
                                {
                                    _7528 = -_7325.z;
                                }
                                else
                                {
                                    _7528 = _7325.z;
                                }
                                _7529 = float2(_7528, -_7325.y) / float2(precise::max(_7533, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7543 = _7532.z;
                                if (_7534 >= _7543)
                                {
                                    bool _7566 = _7325.y >= 0.0;
                                    if (_7566)
                                    {
                                        _7527 = 2;
                                    }
                                    else
                                    {
                                        _7527 = 3;
                                    }
                                    if (_7566)
                                    {
                                        _7528 = _7325.z;
                                    }
                                    else
                                    {
                                        _7528 = -_7325.z;
                                    }
                                    _7529 = float2(_7325.x, _7528) / float2(precise::max(_7534, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7547 = _7325.z >= 0.0;
                                    if (_7547)
                                    {
                                        _7527 = 4;
                                    }
                                    else
                                    {
                                        _7527 = 5;
                                    }
                                    if (_7547)
                                    {
                                        _7528 = _7325.x;
                                    }
                                    else
                                    {
                                        _7528 = -_7325.x;
                                    }
                                    _7529 = float2(_7528, -_7325.y) / float2(precise::max(_7543, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            float2 _7605 = float2(0.5) / precise::max(_7316 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                            float2 _7621 = (fast::clamp((_7529 * 0.5) + float2(0.5), _7605, float2(1.0) - _7605) + float2(float(_7527 - 3 * (_7527 / 3)), float(_7527 / 3))) * float2(0.3333333432674407958984375, 0.5);
                            float _7623 = _7621.y;
                            _7498 = float2(_7621.x, mix(_7623, 1.0 - _7623, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7522 = acos(fast::clamp(_7325.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7498 = float2(fract(precise::atan2(_7325.z, _7325.x) * 0.15915493667125701904296875), mix(_7522, 1.0 - _7522, draw.clusterDepthParams.w));
                        }
                        float3 _7511 = reflectionProbeImage.sample(reflectionProbeImageSmplr, _7498, level(0.0)).xyz;
                        if (_7383)
                        {
                            _7326 = _7511;
                        }
                        else
                        {
                            _7326 = _7320;
                            _7321 += _7511;
                        }
                        _7320 = _7326;
                        _7322++;
                        continue;
                    }
                    float3 _7410 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(_7320, _7321 * 0.25, float3(_7361 * 0.800000011920928955078125)) * (_7410 + ((precise::max(float3(1.0 - roughness), _7410) - _7410) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7281));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7281;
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
                float3 _7627;
                if (dot(eye, eye) > 0.0)
                {
                    _7627 = fast::normalize(reflect(-eye, normal));
                }
                else
                {
                    _7627 = normal;
                }
                float3 _7628;
                if (abs(_7627.y) < 0.89999997615814208984375)
                {
                    _7628 = float3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7628 = float3(1.0, 0.0, 0.0);
                }
                float3 _7653 = fast::normalize(cross(_7628, _7627));
                float3 _7655 = cross(_7627, _7653);
                float _7656 = roughness * roughness;
                float _7657 = _7656 * 5.0;
                float _7737 = acos(fast::clamp(_7627.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7630 = 0;
                float3 _7629 = float3(0.0);
                float3 _7631;
                float _7632;
                for (;;)
                {
                    if (!(_7630 < 4))
                    {
                        break;
                    }
                    if (_7630 < 2)
                    {
                        _7631 = _7653;
                    }
                    else
                    {
                        _7631 = _7655;
                    }
                    if ((_7630 & 1) == 0)
                    {
                        _7632 = _7656;
                    }
                    else
                    {
                        _7632 = -_7656;
                    }
                    float3 _7689 = fast::normalize(_7627 + (_7631 * _7632));
                    float _7751 = acos(fast::clamp(_7689.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7630++;
                    _7629 += specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7689.z, _7689.x) * 0.15915493667125701904296875), mix(_7751, 1.0 - _7751, draw.environment.data[21].w)), level(_7657)).xyz;
                    continue;
                }
                float3 _7706 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                reflected += ((((mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7627.z, _7627.x) * 0.15915493667125701904296875), mix(_7737, 1.0 - _7737, draw.environment.data[21].w)), level(_7657)).xyz, _7629 * 0.25, float3(_7656 * 0.800000011920928955078125)) * (_7706 + ((precise::max(float3(1.0 - roughness), _7706) - _7706) * powr(1.0 - fast::clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (float3(1.0) + (_7706 * ((_7656 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
            float3 _2740 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10579).xyz;
            uint2 _9208 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _9217;
            do
            {
                float3 _9225 = abs(_2740);
                float _9226 = _9225.x;
                float _9227 = _9225.y;
                bool _9218;
                if (_9226 >= _9227)
                {
                    _9218 = _9226 >= _9225.z;
                }
                else
                {
                    _9218 = false;
                }
                int _9219;
                float _9220;
                float3 _9221;
                if (_9218)
                {
                    bool _9272 = _2740.x >= 0.0;
                    if (_9272)
                    {
                        _9219 = 0;
                    }
                    else
                    {
                        _9219 = 1;
                    }
                    if (_9272)
                    {
                        _9220 = _2740.z;
                    }
                    else
                    {
                        _9220 = -_2740.z;
                    }
                    _9221 = float3(_9220, _2740.y, _9226);
                }
                else
                {
                    float _9236 = _9225.z;
                    if (_9227 >= _9236)
                    {
                        bool _9255 = _2740.y >= 0.0;
                        if (_9255)
                        {
                            _9219 = 2;
                        }
                        else
                        {
                            _9219 = 3;
                        }
                        if (_9255)
                        {
                            _9220 = -_2740.z;
                        }
                        else
                        {
                            _9220 = _2740.z;
                        }
                        _9221 = float3(-_2740.x, _9220, _9227);
                    }
                    else
                    {
                        bool _9240 = _2740.z >= 0.0;
                        if (_9240)
                        {
                            _9219 = 4;
                        }
                        else
                        {
                            _9219 = 5;
                        }
                        if (_9240)
                        {
                            _9220 = -_2740.x;
                        }
                        else
                        {
                            _9220 = _2740.x;
                        }
                        _9221 = float3(_9220, _2740.y, _9236);
                    }
                }
                float4 _9346 = float4(_10579, _10579, _10579, draw.shadowView[0][3]);
                float _9287 = _9346.w;
                float4 _9365 = float4(_10579, _10579, _10579, draw.shadowView[1][3]);
                float _9289 = _9365.w;
                if (_9221.z < _9287)
                {
                    _9218 = true;
                }
                else
                {
                    _9218 = _9221.z > _9289;
                }
                if (_9218)
                {
                    _9217 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _9300 = float2(1.5, 1.0) / float2(float(_9208.x), float(_9208.y));
                _9217 = float3((fast::clamp(((_9221.xy * float2(0.5, -0.5)) / float2(_9221.z)) + float2(0.5), _9300, float2(1.0) - _9300) + float2(float(_9219 - 3 * (_9219 / 3)), float(_9219 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9289 / (_9289 - _9287)) * (1.0 - (_9287 / _9221.z)));
                break;
            } while(false);
            float2 _45;
            if (draw.options.z > 0.0)
            {
                _45 = float2(_9217.x, 1.0 - _9217.y);
            }
            else
            {
                _45 = _9217.xy;
            }
            if ((_9217.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _45, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                    int _2986 = 4 + (2 * radius);
                    if (draw.environment.data[_2986].w == 0.0)
                    {
                        sunDir = fast::normalize(draw.environment.data[_2986].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8307;
                do
                {
                    float _8323 = fast::clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8325 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8308;
                    if (draw.shadow.w == 4.0)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = draw.shadow.w == 5.0;
                    }
                    int _8309;
                    int _8310;
                    float _8311;
                    float _8312;
                    if (_8308)
                    {
                        int _8343 = int(draw.cascadeShadow.data[13].x);
                        if (_8343 < 2)
                        {
                            _8307 = 1.0;
                            break;
                        }
                        float4x4 _8704 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        float4x4 _8708 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        float4x4 _8712 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8374 = 1.0 - _8323;
                        float3 _8378 = in.input_worldPosition + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8374)));
                        _8309 = 0;
                        float4x4 _8313;
                        bool _8314;
                        bool _8315;
                        bool _8316;
                        for (;;)
                        {
                            if (!(_8309 < 3))
                            {
                                _8310 = -1;
                                _8311 = 0.0;
                                break;
                            }
                            if (_8309 >= _8343)
                            {
                                _8310 = -1;
                                _8311 = 0.0;
                                break;
                            }
                            if (_8309 == 0)
                            {
                                _8313 = _8704;
                            }
                            else
                            {
                                if (_8309 == 1)
                                {
                                    _8313 = _8708;
                                }
                                else
                                {
                                    _8313 = _8712;
                                }
                            }
                            float4 _8403 = float4(_8378, 1.0) * _8313;
                            float _8405 = _8403.w;
                            float3 _8407 = _8403.xyz / float3(_8405);
                            if (_8405 > 0.0)
                            {
                                _8308 = abs(_8407.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8308 = false;
                            }
                            if (_8308)
                            {
                                _8314 = abs(_8407.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8314 = false;
                            }
                            if (_8314)
                            {
                                _8315 = _8407.z >= 0.0;
                            }
                            else
                            {
                                _8315 = false;
                            }
                            if (_8315)
                            {
                                _8316 = _8407.z <= 1.0;
                            }
                            else
                            {
                                _8316 = false;
                            }
                            if (_8316)
                            {
                                _8310 = _8309;
                                _8311 = precise::max(abs(_8407.x), abs(_8407.y));
                                break;
                            }
                            _8309++;
                            continue;
                        }
                        if (_8310 < 0)
                        {
                            _8307 = 1.0;
                            break;
                        }
                        float _8457 = draw.cascadeShadow.data[14].z / float(_8343);
                        float _8462 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8374));
                        bool _8466 = _8310 == 0;
                        if (_8466)
                        {
                            _8312 = 1.0;
                        }
                        else
                        {
                            if (_8310 == 1)
                            {
                                _8312 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8312 = 3.0;
                            }
                        }
                        float _8476 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8374);
                        if (_8466)
                        {
                            _8313 = _8704;
                        }
                        else
                        {
                            if (_8310 == 1)
                            {
                                _8313 = _8708;
                            }
                            else
                            {
                                _8313 = _8712;
                            }
                        }
                        float4 _8496 = float4(draw.cascadeShadow.data[14].x + (float(_8310) * _8457), draw.cascadeShadow.data[14].y, _8457, draw.cascadeShadow.data[14].w);
                        float _8498 = _8462 * _8312;
                        float _8714;
                        do
                        {
                            float4 _8726 = float4(in.input_worldPosition + (geomNormal * (_8476 * _8312)), 1.0) * _8313;
                            float _8728 = _8726.w;
                            float3 _8730 = _8726.xyz / float3(_8728);
                            bool _8715;
                            if (_8728 <= 0.0)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                _8715 = any(abs(_8730.xy) > float2(0.99500000476837158203125));
                            }
                            if (_8715)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                _8715 = _8730.z < 0.0;
                            }
                            if (_8715)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                _8715 = _8730.z > 1.0;
                            }
                            if (_8715)
                            {
                                _8714 = 1.0;
                                break;
                            }
                            uint2 _8876 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _8883 = float2(float(_8876.x), float(_8876.y));
                            float2 _8756 = _8496.zw * _8883;
                            float2 _8761 = ((_8730.xy * float2(0.5, -0.5)) + float2(0.5)) * _8756;
                            int _8716 = 0;
                            float _8718 = 0.0;
                            int _8717 = 0;
                            for (;;)
                            {
                                if (!(_8716 < 8))
                                {
                                    break;
                                }
                                float _8886 = float(_8716);
                                float _8892 = (_8886 * 2.3999631404876708984375) + _8325;
                                float2 _8782 = _8496.xy + (fast::clamp(_8761 + ((float2(cos(_8892), sin(_8892)) * sqrt((_8886 + 0.5) * 0.125)) * 5.5), float2(0.5), _8756 - float2(0.5)) / _8883);
                                float _8784 = _8782.y;
                                _8782.y = mix(_8784, 1.0 - _8784, draw.options.z);
                                float _8899 = dot(shadowImage.sample(shadowImageSmplr, _8782, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_8899 < (_8730.z - _8498))
                                {
                                    _8718 += _8899;
                                    _8717++;
                                }
                                _8716++;
                                continue;
                            }
                            if (_8717 == 0)
                            {
                                _8714 = 1.0;
                                break;
                            }
                            float _8816 = _8730.z;
                            float _8821 = fast::clamp(1.14999997615814208984375 + (precise::max(_8816 - (_8718 / float(_8717)), 0.0) * (130.0 / _8312)), 1.14999997615814208984375, 7.5);
                            _8716 = 0;
                            float _8720 = 0.0;
                            for (;;)
                            {
                                if (!(_8716 < 16))
                                {
                                    break;
                                }
                                float _8902 = float(_8716);
                                float _8908 = (_8902 * 2.3999631404876708984375) + _8325;
                                float2 _8839 = _8496.xy + (fast::clamp(_8761 + ((float2(cos(_8908), sin(_8908)) * sqrt((_8902 + 0.5) * 0.0625)) * _8821), float2(0.5), _8756 - float2(0.5)) / _8883);
                                float _8841 = _8839.y;
                                _8839.y = mix(_8841, 1.0 - _8841, draw.options.z);
                                if ((_8816 - _8498) > dot(shadowImage.sample(shadowImageSmplr, _8839, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8718 = 1.0;
                                }
                                else
                                {
                                    _8718 = 0.0;
                                }
                                _8716++;
                                _8720 += _8718;
                                continue;
                            }
                            _8714 = 1.0 - (draw.cascadeShadow.data[13].z * (_8720 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8308 = (_8310 + 1) < _8343;
                        }
                        else
                        {
                            _8308 = false;
                        }
                        if (_8308)
                        {
                            float _8517 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8311);
                            if (_8517 > 0.0)
                            {
                                int _8521 = _8310 + 1;
                                bool _8522 = _8521 == 1;
                                float _8317;
                                if (_8522)
                                {
                                    _8317 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8317 = 3.0;
                                }
                                float4x4 _8318;
                                if (_8522)
                                {
                                    _8318 = _8708;
                                }
                                else
                                {
                                    _8318 = _8712;
                                }
                                float4 _8536 = float4(draw.cascadeShadow.data[14].x + (float(_8521) * _8457), draw.cascadeShadow.data[14].y, _8457, draw.cascadeShadow.data[14].w);
                                float _8538 = _8462 * _8317;
                                float _8917;
                                do
                                {
                                    float4 _8929 = float4(in.input_worldPosition + (geomNormal * (_8476 * _8317)), 1.0) * _8318;
                                    float _8931 = _8929.w;
                                    float3 _8933 = _8929.xyz / float3(_8931);
                                    bool _8918;
                                    if (_8931 <= 0.0)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        _8918 = any(abs(_8933.xy) > float2(0.99500000476837158203125));
                                    }
                                    if (_8918)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        _8918 = _8933.z < 0.0;
                                    }
                                    if (_8918)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        _8918 = _8933.z > 1.0;
                                    }
                                    if (_8918)
                                    {
                                        _8917 = 1.0;
                                        break;
                                    }
                                    uint2 _9079 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                    float2 _9086 = float2(float(_9079.x), float(_9079.y));
                                    float2 _8959 = _8536.zw * _9086;
                                    float2 _8964 = ((_8933.xy * float2(0.5, -0.5)) + float2(0.5)) * _8959;
                                    int _8919 = 0;
                                    float _8921 = 0.0;
                                    int _8920 = 0;
                                    for (;;)
                                    {
                                        if (!(_8919 < 8))
                                        {
                                            break;
                                        }
                                        float _9089 = float(_8919);
                                        float _9095 = (_9089 * 2.3999631404876708984375) + _8325;
                                        float2 _8985 = _8536.xy + (fast::clamp(_8964 + ((float2(cos(_9095), sin(_9095)) * sqrt((_9089 + 0.5) * 0.125)) * 5.5), float2(0.5), _8959 - float2(0.5)) / _9086);
                                        float _8987 = _8985.y;
                                        _8985.y = mix(_8987, 1.0 - _8987, draw.options.z);
                                        float _9102 = dot(shadowImage.sample(shadowImageSmplr, _8985, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9102 < (_8933.z - _8538))
                                        {
                                            _8921 += _9102;
                                            _8920++;
                                        }
                                        _8919++;
                                        continue;
                                    }
                                    if (_8920 == 0)
                                    {
                                        _8917 = 1.0;
                                        break;
                                    }
                                    float _9019 = _8933.z;
                                    float _9024 = fast::clamp(1.14999997615814208984375 + (precise::max(_9019 - (_8921 / float(_8920)), 0.0) * (130.0 / _8317)), 1.14999997615814208984375, 7.5);
                                    _8919 = 0;
                                    float _8923 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_8919 < 16))
                                        {
                                            break;
                                        }
                                        float _9105 = float(_8919);
                                        float _9111 = (_9105 * 2.3999631404876708984375) + _8325;
                                        float2 _9042 = _8536.xy + (fast::clamp(_8964 + ((float2(cos(_9111), sin(_9111)) * sqrt((_9105 + 0.5) * 0.0625)) * _9024), float2(0.5), _8959 - float2(0.5)) / _9086);
                                        float _9044 = _9042.y;
                                        _9042.y = mix(_9044, 1.0 - _9044, draw.options.z);
                                        if ((_9019 - _8538) > dot(shadowImage.sample(shadowImageSmplr, _9042, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8921 = 1.0;
                                        }
                                        else
                                        {
                                            _8921 = 0.0;
                                        }
                                        _8919++;
                                        _8923 += _8921;
                                        continue;
                                    }
                                    _8917 = 1.0 - (draw.cascadeShadow.data[13].z * (_8923 * 0.0625));
                                    break;
                                } while(false);
                                _8307 = mix(_8714, _8917, _8517);
                                break;
                            }
                        }
                        _8307 = _8714;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = draw.shadow.w == 3.0;
                    }
                    if (!_8308)
                    {
                        _8307 = 1.0;
                        break;
                    }
                    float _8560 = 1.0 - _8323;
                    float _8569 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8560));
                    float4 _8573 = draw.shadowView * float4(in.input_worldPosition + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8560))), 1.0);
                    float _8575 = _8573.w;
                    float3 _8577 = _8573.xyz / float3(_8575);
                    if (_8575 <= 0.0)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = any(abs(_8577.xy) > float2(0.99500000476837158203125));
                    }
                    if (_8308)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = _8577.z < 0.0;
                    }
                    if (_8308)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = _8577.z > 1.0;
                    }
                    if (_8308)
                    {
                        _8307 = 1.0;
                        break;
                    }
                    float2 _9124 = (_8577.xy * float2(0.5, -0.5)) + float2(0.5);
                    float2 _9119;
                    if (draw.options.z > 0.0)
                    {
                        _9119 = float2(_9124.x, 1.0 - _9124.y);
                    }
                    else
                    {
                        _9119 = _9124;
                    }
                    uint2 _9143 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8605 = float2(1.0) / float2(float(_9143.x), float(_9143.y));
                    _8309 = 0;
                    _8311 = 0.0;
                    _8310 = 0;
                    for (;;)
                    {
                        if (!(_8309 < 8))
                        {
                            break;
                        }
                        float _9153 = float(_8309);
                        float _9159 = (_9153 * 2.3999631404876708984375) + _8325;
                        float _9166 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9119 + (((float2(cos(_9159), sin(_9159)) * sqrt((_9153 + 0.5) * 0.125)) * 6.5) * _8605), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9166 < (_8577.z - _8569))
                        {
                            _8311 += _9166;
                            _8310++;
                        }
                        _8309++;
                        continue;
                    }
                    if (_8310 == 0)
                    {
                        _8307 = 1.0;
                        break;
                    }
                    float _8644 = _8577.z;
                    float _8653 = fast::clamp(1.25 + (precise::max(_8644 - (_8311 / float(_8310)), 0.0) * 140.0), 1.25, 8.5);
                    _8309 = 0;
                    _8312 = 0.0;
                    for (;;)
                    {
                        if (!(_8309 < 16))
                        {
                            break;
                        }
                        float _9169 = float(_8309);
                        float _9175 = (_9169 * 2.3999631404876708984375) + _8325;
                        if ((_8644 - _8569) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9119 + (((float2(cos(_9175), sin(_9175)) * sqrt((_9169 + 0.5) * 0.0625)) * _8653) * _8605), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8311 = 1.0;
                        }
                        else
                        {
                            _8311 = 0.0;
                        }
                        _8309++;
                        _8312 += _8311;
                        continue;
                    }
                    _8307 = 1.0 - (draw.shadow.y * (_8312 * 0.0625));
                    break;
                } while(false);
                probeW = _8307;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    float4x4 _7835 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _7839 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _7843 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uint2 _7850 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _7857 = float2(float(_7850.x), float(_7850.y));
                    float _7859;
                    do
                    {
                        int _7873 = int(draw.cascadeShadow.data[13].x);
                        if (_7873 < 2)
                        {
                            _7859 = 1.0;
                            break;
                        }
                        int _7860 = 0;
                        int _7861;
                        float4x4 _7862;
                        bool _7863;
                        float _7864;
                        bool _7865;
                        bool _7866;
                        bool _7867;
                        for (;;)
                        {
                            if (!(_7860 < 3))
                            {
                                _7861 = -1;
                                _7864 = 0.0;
                                break;
                            }
                            if (_7860 >= _7873)
                            {
                                _7861 = -1;
                                _7864 = 0.0;
                                break;
                            }
                            if (_7860 == 0)
                            {
                                _7862 = _7835;
                            }
                            else
                            {
                                if (_7860 == 1)
                                {
                                    _7862 = _7839;
                                }
                                else
                                {
                                    _7862 = _7843;
                                }
                            }
                            float4 _7901 = float4(in.input_worldPosition, 1.0) * _7862;
                            float _7903 = _7901.w;
                            float3 _7905 = _7901.xyz / float3(_7903);
                            if (_7903 > 0.0)
                            {
                                _7863 = abs(_7905.x) <= 1.0;
                            }
                            else
                            {
                                _7863 = false;
                            }
                            if (_7863)
                            {
                                _7865 = abs(_7905.y) <= 1.0;
                            }
                            else
                            {
                                _7865 = false;
                            }
                            if (_7865)
                            {
                                _7866 = _7905.z >= 0.0;
                            }
                            else
                            {
                                _7866 = false;
                            }
                            if (_7866)
                            {
                                _7867 = _7905.z <= 1.0;
                            }
                            else
                            {
                                _7867 = false;
                            }
                            if (_7867)
                            {
                                _7861 = _7860;
                                _7864 = precise::max(abs(_7905.x), abs(_7905.y));
                                break;
                            }
                            _7860++;
                            continue;
                        }
                        if (_7861 < 0)
                        {
                            _7859 = 1.0;
                            break;
                        }
                        float _7953 = draw.cascadeShadow.data[14].z / float(_7873);
                        bool _7955 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7861 == 0)
                        {
                            _7862 = _7835;
                        }
                        else
                        {
                            if (_7861 == 1)
                            {
                                _7862 = _7839;
                            }
                            else
                            {
                                _7862 = _7843;
                            }
                        }
                        float4 _7973 = float4(draw.cascadeShadow.data[14].x + (float(_7861) * _7953), draw.cascadeShadow.data[14].y, _7953, draw.cascadeShadow.data[14].w);
                        float _8011;
                        do
                        {
                            float4 _8024 = float4(in.input_worldPosition, 1.0) * _7862;
                            float _8026 = _8024.w;
                            float3 _8012 = _8024.xyz / float3(_8026);
                            bool _8013;
                            if (_8026 <= 0.0)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = abs(_8012.x) > 1.0;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = abs(_8012.y) > 1.0;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = _8012.z < 0.0;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = _8012.z > 1.0;
                            }
                            if (_8013)
                            {
                                _8011 = 1.0;
                                break;
                            }
                            float3 _8062 = _8012;
                            float2 _8066 = (_8062.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10514 = _8062;
                            _10514.x = _8066.x;
                            _10514.y = _8066.y;
                            _8012 = _10514;
                            float2 _8072 = _7973.zw * _7857;
                            int _8014;
                            if (_7955)
                            {
                                _8014 = 1;
                            }
                            else
                            {
                                _8014 = 0;
                            }
                            int _8077 = -_8014;
                            int _8015 = _8077;
                            float _8016 = 0.0;
                            float _8019;
                            for (;;)
                            {
                                if (!(_8015 <= _8014))
                                {
                                    break;
                                }
                                int _8017 = _8077;
                                for (;;)
                                {
                                    if (!(_8017 <= _8014))
                                    {
                                        break;
                                    }
                                    float2 _8110 = _7973.xy + (fast::clamp((_8012.xy * _8072) + float2(float(_8017), float(_8015)), float2(0.5), _8072 - float2(0.5)) / _7857);
                                    float _8112 = _8110.y;
                                    _8110.y = mix(_8112, 1.0 - _8112, draw.options.z);
                                    if ((_8012.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8110, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8019 = 1.0;
                                    }
                                    else
                                    {
                                        _8019 = 0.0;
                                    }
                                    _8017++;
                                    _8016 += _8019;
                                    continue;
                                }
                                _8015++;
                                continue;
                            }
                            float _8143 = _8016;
                            if (_8014 == 1)
                            {
                                _8016 = 9.0;
                            }
                            else
                            {
                                _8016 = 1.0;
                            }
                            _8011 = 1.0 - ((draw.cascadeShadow.data[13].z * _8143) / _8016);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7863 = (_7861 + 1) < _7873;
                        }
                        else
                        {
                            _7863 = false;
                        }
                        if (_7863)
                        {
                            float _7990 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7864);
                            if (_7990 > 0.0)
                            {
                                int _7994 = _7861 + 1;
                                float4x4 _7868;
                                if (_7994 == 1)
                                {
                                    _7868 = _7839;
                                }
                                else
                                {
                                    _7868 = _7843;
                                }
                                float4 _8002 = float4(draw.cascadeShadow.data[14].x + (float(_7994) * _7953), draw.cascadeShadow.data[14].y, _7953, draw.cascadeShadow.data[14].w);
                                float _8159;
                                do
                                {
                                    float4 _8172 = float4(in.input_worldPosition, 1.0) * _7868;
                                    float _8174 = _8172.w;
                                    float3 _8160 = _8172.xyz / float3(_8174);
                                    bool _8161;
                                    if (_8174 <= 0.0)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = abs(_8160.x) > 1.0;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = abs(_8160.y) > 1.0;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = _8160.z < 0.0;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = _8160.z > 1.0;
                                    }
                                    if (_8161)
                                    {
                                        _8159 = 1.0;
                                        break;
                                    }
                                    float3 _8210 = _8160;
                                    float2 _8214 = (_8210.xy * float2(0.5, -0.5)) + float2(0.5);
                                    float3 _10520 = _8210;
                                    _10520.x = _8214.x;
                                    _10520.y = _8214.y;
                                    _8160 = _10520;
                                    float2 _8220 = _8002.zw * _7857;
                                    int _8162;
                                    if (_7955)
                                    {
                                        _8162 = 1;
                                    }
                                    else
                                    {
                                        _8162 = 0;
                                    }
                                    int _8225 = -_8162;
                                    int _8163 = _8225;
                                    float _8164 = 0.0;
                                    float _8167;
                                    for (;;)
                                    {
                                        if (!(_8163 <= _8162))
                                        {
                                            break;
                                        }
                                        int _8165 = _8225;
                                        for (;;)
                                        {
                                            if (!(_8165 <= _8162))
                                            {
                                                break;
                                            }
                                            float2 _8258 = _8002.xy + (fast::clamp((_8160.xy * _8220) + float2(float(_8165), float(_8163)), float2(0.5), _8220 - float2(0.5)) / _7857);
                                            float _8260 = _8258.y;
                                            _8258.y = mix(_8260, 1.0 - _8260, draw.options.z);
                                            if ((_8160.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8258, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8167 = 1.0;
                                            }
                                            else
                                            {
                                                _8167 = 0.0;
                                            }
                                            _8165++;
                                            _8164 += _8167;
                                            continue;
                                        }
                                        _8163++;
                                        continue;
                                    }
                                    float _8291 = _8164;
                                    if (_8162 == 1)
                                    {
                                        _8164 = 9.0;
                                    }
                                    else
                                    {
                                        _8164 = 1.0;
                                    }
                                    _8159 = 1.0 - ((draw.cascadeShadow.data[13].z * _8291) / _8164);
                                    break;
                                } while(false);
                                _7859 = mix(_8011, _8159, _7990);
                                break;
                            }
                        }
                        _7859 = _8011;
                        break;
                    } while(false);
                    probeW = _7859;
                }
                else
                {
                    if (directionalShadow)
                    {
                        float4 _4350 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                        float _4352 = _4350.w;
                        float3 q = _4350.xyz / float3(_4352);
                        if (_4352 > 0.0)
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
                            float2 _7760 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                            float2 _7755;
                            if (draw.options.z > 0.0)
                            {
                                _7755 = float2(_7760.x, 1.0 - _7760.y);
                            }
                            else
                            {
                                _7755 = _7760;
                            }
                            uint2 _7779 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _4388 = float2(1.0) / float2(float(_7779.x), float(_7779.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4398 = -radius;
                            y = _4398;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4398;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_7755 + (float2(float(x), float(y)) * _4388)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _9369;
        float _9419;
        float3 _9420;
        bool _9421;
        int _9422;
        float _9427;
        float3 _9599;
        bool _9600;
        int _9601;
        float _9602;
        float3 _9603;
        float _9820;
        int _9822;
        float4x4 _9823;
        bool _9824;
        float _9825;
        bool _9826;
        bool _9827;
        bool _9828;
        float4x4 _9829;
        float _9972;
        bool _9974;
        int _9975;
        float _9980;
        float _10120;
        bool _10122;
        int _10123;
        float _10128;
        float3 _10268;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4482 = 2 * radius;
            int _4483 = 4 + _4482;
            bool _4487 = draw.environment.data[_4483].w > 0.0;
            if (_4487)
            {
                sunDir = draw.environment.data[_4483].xyz - in.input_worldPosition;
            }
            else
            {
                sunDir = draw.environment.data[_4483].xyz;
            }
            float _4498 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4487)
            {
                rawIdx = precise::max(1.0 - (_4498 / draw.environment.data[_4483].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4515 = 5 + _4482;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9369 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4515].w, dot(-(sunDir / float3(_4498)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9369 = 1.0;
            }
            float gain = rawIdx * _9369;
            if (directionalShadow)
            {
                _38 = draw.environment.data[_4483].w == 0.0;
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
                    caster = _4487;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw.environment.data[_4483].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10579).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _4602 = slot + 5;
            if (draw.boundShadow.data[_4602].z == 4.0)
            {
                _48 = true;
            }
            else
            {
                _48 = draw.boundShadow.data[_4602].z == 5.0;
            }
            if (_48)
            {
                float4x4 _9796 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _9800 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _9804 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _9811 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _9818 = float2(float(_9811.x), float(_9811.y));
                do
                {
                    int _9834 = int(draw.cascadeShadow.data[13].x);
                    if (_9834 < 2)
                    {
                        _9820 = 1.0;
                        break;
                    }
                    int _9821 = 0;
                    for (;;)
                    {
                        if (!(_9821 < 3))
                        {
                            _9822 = -1;
                            _9825 = 0.0;
                            break;
                        }
                        if (_9821 >= _9834)
                        {
                            _9822 = -1;
                            _9825 = 0.0;
                            break;
                        }
                        if (_9821 == 0)
                        {
                            _9823 = _9796;
                        }
                        else
                        {
                            if (_9821 == 1)
                            {
                                _9823 = _9800;
                            }
                            else
                            {
                                _9823 = _9804;
                            }
                        }
                        float4 _9862 = float4(in.input_worldPosition, 1.0) * _9823;
                        float _9864 = _9862.w;
                        float3 _9866 = _9862.xyz / float3(_9864);
                        if (_9864 > 0.0)
                        {
                            _9824 = abs(_9866.x) <= 1.0;
                        }
                        else
                        {
                            _9824 = false;
                        }
                        if (_9824)
                        {
                            _9826 = abs(_9866.y) <= 1.0;
                        }
                        else
                        {
                            _9826 = false;
                        }
                        if (_9826)
                        {
                            _9827 = _9866.z >= 0.0;
                        }
                        else
                        {
                            _9827 = false;
                        }
                        if (_9827)
                        {
                            _9828 = _9866.z <= 1.0;
                        }
                        else
                        {
                            _9828 = false;
                        }
                        if (_9828)
                        {
                            _9822 = _9821;
                            _9825 = precise::max(abs(_9866.x), abs(_9866.y));
                            break;
                        }
                        _9821++;
                        continue;
                    }
                    if (_9822 < 0)
                    {
                        _9820 = 1.0;
                        break;
                    }
                    float _9914 = draw.cascadeShadow.data[14].z / float(_9834);
                    bool _9916 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9822 == 0)
                    {
                        _9823 = _9796;
                    }
                    else
                    {
                        if (_9822 == 1)
                        {
                            _9823 = _9800;
                        }
                        else
                        {
                            _9823 = _9804;
                        }
                    }
                    float4 _9934 = float4(draw.cascadeShadow.data[14].x + (float(_9822) * _9914), draw.cascadeShadow.data[14].y, _9914, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _9985 = float4(in.input_worldPosition, 1.0) * _9823;
                        float _9987 = _9985.w;
                        float3 _9973 = _9985.xyz / float3(_9987);
                        if (_9987 <= 0.0)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = abs(_9973.x) > 1.0;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = abs(_9973.y) > 1.0;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = _9973.z < 0.0;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = _9973.z > 1.0;
                        }
                        if (_9974)
                        {
                            _9972 = 1.0;
                            break;
                        }
                        float3 _10023 = _9973;
                        float2 _10027 = (_10023.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _10568 = _10023;
                        _10568.x = _10027.x;
                        _10568.y = _10027.y;
                        _9973 = _10568;
                        float2 _10033 = _9934.zw * _9818;
                        if (_9916)
                        {
                            _9975 = 1;
                        }
                        else
                        {
                            _9975 = 0;
                        }
                        int _10038 = -_9975;
                        int _9976 = _10038;
                        float _9977 = 0.0;
                        for (;;)
                        {
                            if (!(_9976 <= _9975))
                            {
                                break;
                            }
                            int _9978 = _10038;
                            for (;;)
                            {
                                if (!(_9978 <= _9975))
                                {
                                    break;
                                }
                                float2 _10071 = _9934.xy + (fast::clamp((_9973.xy * _10033) + float2(float(_9978), float(_9976)), float2(0.5), _10033 - float2(0.5)) / _9818);
                                float _10073 = _10071.y;
                                _10071.y = mix(_10073, 1.0 - _10073, draw.options.z);
                                if ((_9973.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10071, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9980 = 1.0;
                                }
                                else
                                {
                                    _9980 = 0.0;
                                }
                                _9978++;
                                _9977 += _9980;
                                continue;
                            }
                            _9976++;
                            continue;
                        }
                        float _10104 = _9977;
                        if (_9975 == 1)
                        {
                            _9977 = 9.0;
                        }
                        else
                        {
                            _9977 = 1.0;
                        }
                        _9972 = 1.0 - ((draw.cascadeShadow.data[13].z * _10104) / _9977);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9824 = (_9822 + 1) < _9834;
                    }
                    else
                    {
                        _9824 = false;
                    }
                    if (_9824)
                    {
                        float _9951 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9825);
                        if (_9951 > 0.0)
                        {
                            int _9955 = _9822 + 1;
                            if (_9955 == 1)
                            {
                                _9829 = _9800;
                            }
                            else
                            {
                                _9829 = _9804;
                            }
                            float4 _9963 = float4(draw.cascadeShadow.data[14].x + (float(_9955) * _9914), draw.cascadeShadow.data[14].y, _9914, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10133 = float4(in.input_worldPosition, 1.0) * _9829;
                                float _10135 = _10133.w;
                                float3 _10121 = _10133.xyz / float3(_10135);
                                if (_10135 <= 0.0)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = abs(_10121.x) > 1.0;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = abs(_10121.y) > 1.0;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = _10121.z < 0.0;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = _10121.z > 1.0;
                                }
                                if (_10122)
                                {
                                    _10120 = 1.0;
                                    break;
                                }
                                float3 _10171 = _10121;
                                float2 _10175 = (_10171.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _10574 = _10171;
                                _10574.x = _10175.x;
                                _10574.y = _10175.y;
                                _10121 = _10574;
                                float2 _10181 = _9963.zw * _9818;
                                if (_9916)
                                {
                                    _10123 = 1;
                                }
                                else
                                {
                                    _10123 = 0;
                                }
                                int _10186 = -_10123;
                                int _10124 = _10186;
                                float _10125 = 0.0;
                                for (;;)
                                {
                                    if (!(_10124 <= _10123))
                                    {
                                        break;
                                    }
                                    int _10126 = _10186;
                                    for (;;)
                                    {
                                        if (!(_10126 <= _10123))
                                        {
                                            break;
                                        }
                                        float2 _10219 = _9963.xy + (fast::clamp((_10121.xy * _10181) + float2(float(_10126), float(_10124)), float2(0.5), _10181 - float2(0.5)) / _9818);
                                        float _10221 = _10219.y;
                                        _10219.y = mix(_10221, 1.0 - _10221, draw.options.z);
                                        if ((_10121.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10219, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10128 = 1.0;
                                        }
                                        else
                                        {
                                            _10128 = 0.0;
                                        }
                                        _10126++;
                                        _10125 += _10128;
                                        continue;
                                    }
                                    _10124++;
                                    continue;
                                }
                                float _10252 = _10125;
                                if (_10123 == 1)
                                {
                                    _10125 = 9.0;
                                }
                                else
                                {
                                    _10125 = 1.0;
                                }
                                _10120 = 1.0 - ((draw.cascadeShadow.data[13].z * _10252) / _10125);
                                break;
                            } while(false);
                            _9820 = mix(_9972, _10120, _9951);
                            break;
                        }
                    }
                    _9820 = _9972;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9820;
            }
            else
            {
                if (draw.boundShadow.data[_4602].z > 0.0)
                {
                    float4x4 _9403 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4636 = slot + 4;
                    uint2 _9410 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _9417 = float2(float(_9410.x), float(_9410.y));
                    do
                    {
                        float2 _9432 = draw.boundShadow.data[_4636].zw * _9417;
                        if (draw.boundShadow.data[_4602].z == 2.0)
                        {
                            float3 _9487 = in.input_worldPosition - float4(_9403[0].w, _9403[1].w, _9403[2].w, _10579).xyz;
                            do
                            {
                                float3 _9607 = abs(_9487);
                                float _9608 = _9607.x;
                                float _9609 = _9607.y;
                                if (_9608 >= _9609)
                                {
                                    _9600 = _9608 >= _9607.z;
                                }
                                else
                                {
                                    _9600 = false;
                                }
                                if (_9600)
                                {
                                    bool _9654 = _9487.x >= 0.0;
                                    if (_9654)
                                    {
                                        _9601 = 0;
                                    }
                                    else
                                    {
                                        _9601 = 1;
                                    }
                                    if (_9654)
                                    {
                                        _9602 = _9487.z;
                                    }
                                    else
                                    {
                                        _9602 = -_9487.z;
                                    }
                                    _9603 = float3(_9602, _9487.y, _9608);
                                }
                                else
                                {
                                    float _9618 = _9607.z;
                                    if (_9609 >= _9618)
                                    {
                                        bool _9637 = _9487.y >= 0.0;
                                        if (_9637)
                                        {
                                            _9601 = 2;
                                        }
                                        else
                                        {
                                            _9601 = 3;
                                        }
                                        if (_9637)
                                        {
                                            _9602 = -_9487.z;
                                        }
                                        else
                                        {
                                            _9602 = _9487.z;
                                        }
                                        _9603 = float3(-_9487.x, _9602, _9609);
                                    }
                                    else
                                    {
                                        bool _9622 = _9487.z >= 0.0;
                                        if (_9622)
                                        {
                                            _9601 = 4;
                                        }
                                        else
                                        {
                                            _9601 = 5;
                                        }
                                        if (_9622)
                                        {
                                            _9602 = -_9487.x;
                                        }
                                        else
                                        {
                                            _9602 = _9487.x;
                                        }
                                        _9603 = float3(_9602, _9487.y, _9618);
                                    }
                                }
                                float4 _9728 = float4(_10579, _10579, _10579, _9403[3].x);
                                float _9669 = _9728.w;
                                float4 _9747 = float4(_10579, _10579, _10579, _9403[3].y);
                                float _9671 = _9747.w;
                                if (_9603.z < _9669)
                                {
                                    _9600 = true;
                                }
                                else
                                {
                                    _9600 = _9603.z > _9671;
                                }
                                if (_9600)
                                {
                                    _9599 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _9682 = float2(1.5, 1.0) / _9432;
                                _9599 = float3((fast::clamp(((_9603.xy * float2(0.5, -0.5)) / float2(_9603.z)) + float2(0.5), _9682, float2(1.0) - _9682) + float2(float(_9601 - 3 * (_9601 / 3)), float(_9601 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9671 / (_9671 - _9669)) * (1.0 - (_9669 / _9603.z)));
                                break;
                            } while(false);
                            _9420 = _9599;
                            if (_9599.z < 0.0)
                            {
                                _9419 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _9437 = float4(in.input_worldPosition, 1.0) * _9403;
                            float _9439 = _9437.w;
                            _9420 = _9437.xyz / float3(_9439);
                            if (_9439 <= 0.0)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = abs(_9420.x) > 1.0;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = abs(_9420.y) > 1.0;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = _9420.z < 0.0;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = _9420.z > 1.0;
                            }
                            if (_9421)
                            {
                                _9419 = 1.0;
                                break;
                            }
                            float3 _9475 = _9420;
                            float2 _9479 = (_9475.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10550 = _9475;
                            _10550.x = _9479.x;
                            _10550.y = _9479.y;
                            _9420 = _10550;
                        }
                        if (draw.boundShadow.data[_4602].z == 3.0)
                        {
                            _9422 = 1;
                        }
                        else
                        {
                            _9422 = 0;
                        }
                        int _9499 = -_9422;
                        int _9423 = _9499;
                        float _9424 = 0.0;
                        for (;;)
                        {
                            if (!(_9423 <= _9422))
                            {
                                break;
                            }
                            int _9425 = _9499;
                            for (;;)
                            {
                                if (!(_9425 <= _9422))
                                {
                                    break;
                                }
                                float2 _9532 = draw.boundShadow.data[_4636].xy + (fast::clamp((_9420.xy * _9432) + float2(float(_9425), float(_9423)), float2(0.5), _9432 - float2(0.5)) / _9417);
                                float _9534 = _9532.y;
                                _9532.y = mix(_9534, 1.0 - _9534, draw.options.z);
                                if ((_9420.z - draw.boundShadow.data[_4602].x) > dot(shadowImage.sample(shadowImageSmplr, _9532, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9427 = 1.0;
                                }
                                else
                                {
                                    _9427 = 0.0;
                                }
                                _9425++;
                                _9424 += _9427;
                                continue;
                            }
                            _9423++;
                            continue;
                        }
                        float _9567 = _9424;
                        if (_9422 == 1)
                        {
                            _9424 = 9.0;
                        }
                        else
                        {
                            _9424 = 1.0;
                        }
                        _9419 = 1.0 - ((draw.boundShadow.data[_4602].y * _9567) / _9424);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9419;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_4515].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / float3(_4498);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10273 = precise::max(dot(normal, direction), 0.0);
                    if (_10273 <= 0.0)
                    {
                        _10268 = float3(0.0);
                        break;
                    }
                    float _10278 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _10279 = eye + direction;
                    float3 _10283 = _10279 * rsqrt(precise::max(dot(_10279, _10279), 9.9999999747524270787835121154785e-07));
                    float _10285 = precise::max(dot(normal, _10283), 0.0);
                    float _10288 = precise::max(roughness, 0.0900000035762786865234375);
                    float _10291 = ((_10288 * _10288) * _10288) * _10288;
                    float _10295 = ((_10285 * _10285) * (_10291 - 1.0)) + 1.0;
                    float _10300 = 1.0 - _10291;
                    float3 _10314 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _10319 = _10314 + ((float3(1.0) - _10314) * powr(1.0 - fast::clamp(dot(eye, _10283), 0.0, 1.0), 5.0));
                    _10268 = (((((float3(1.0) - _10319) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10319 * (_10291 / ((3.1415927410125732421875 * _10295) * _10295))) * (0.5 / precise::max((_10273 * sqrt(((_10278 * _10278) * _10300) + _10291)) + (_10278 * sqrt(((_10273 * _10273) * _10300) + _10291)), 9.9999997473787516355514526367188e-06)))) * _10273;
                    break;
                } while(false);
                reflected += (radiance * _10268);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4996 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_4996 > 0)
        {
            int _5021 = max(int(float2(_10579, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5032 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5037 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5042 = max(int(draw.clusterGridParams.z + 0.5), 1);
                float2 ndc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(precise::max(-dot(draw.clusterViewZ, float4(in.input_worldPosition, 1.0)), draw.clusterDepthParams.x) / precise::max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5042))), 0, _5042 - 1) * (_5032 * _5037)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5037))), 0, _5037 - 1) * _5032)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5032))), 0, _5032 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(float2(_10579, float(uint2(clusterGridImage.get_width(), clusterGridImage.get_height()).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5130 = y;
                y = min(int(clusterGridImage.read(uint2(int2(0, _5130)), 0).x + 0.5), 64);
                x = _5130;
            }
            else
            {
                y = _4996;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            float3 light_1;
            float _10360;
            float3 _10373;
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
                            directionalShadow = e_1 >= _4996;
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
                        row = (_5021 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(0, row)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(1, row)), 0);
                    float4 _sampled_7 = clusterDataImage.read(uint2(int2(2, row)), 0);
                    float _5239 = _sampled_5.w;
                    bool _5240 = _5239 > 0.0;
                    if (_5240)
                    {
                        sunDir = _sampled_5.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5251 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5240)
                    {
                        directionalShadow = _5251 >= _5239;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5240)
                    {
                        rawIdx = precise::max(1.0 - (_5251 / _5239), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    float3 direction_1 = sunDir / float3(_5251);
                    float3 _5272 = _sampled_7.xyz;
                    if (dot(_5272, _5272) > 0.0)
                    {
                        _10360 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5272));
                    }
                    else
                    {
                        _10360 = 1.0;
                    }
                    float gain_1 = rawIdx * _10360;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10378 = precise::max(dot(normal, direction_1), 0.0);
                            if (_10378 <= 0.0)
                            {
                                _10373 = float3(0.0);
                                break;
                            }
                            float _10383 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _10384 = eye + direction_1;
                            float3 _10388 = _10384 * rsqrt(precise::max(dot(_10384, _10384), 9.9999999747524270787835121154785e-07));
                            float _10390 = precise::max(dot(normal, _10388), 0.0);
                            float _10393 = precise::max(roughness, 0.0900000035762786865234375);
                            float _10396 = ((_10393 * _10393) * _10393) * _10393;
                            float _10400 = ((_10390 * _10390) * (_10396 - 1.0)) + 1.0;
                            float _10405 = 1.0 - _10396;
                            float3 _10419 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _10424 = _10419 + ((float3(1.0) - _10419) * powr(1.0 - fast::clamp(dot(eye, _10388), 0.0, 1.0), 5.0));
                            _10373 = (((((float3(1.0) - _10424) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10424 * (_10396 / ((3.1415927410125732421875 * _10400) * _10400))) * (0.5 / precise::max((_10378 * sqrt(((_10383 * _10383) * _10405) + _10396)) + (_10383 * sqrt(((_10378 * _10378) * _10405) + _10396)), 9.9999997473787516355514526367188e-06)))) * _10378;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10373);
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
        float3 _5368 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _5383 = 2 * radius;
                    int _5384 = 4 + _5383;
                    if (draw.environment.data[_5384].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5384].xyz;
                    }
                    float _5422 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5383].xyz * draw.environment.data[3].y) * (1.0 - _5422)) / float3(powr(precise::max((1.0 + _5422) - ((2.0 * draw.environment.data[3].z) * dot(_5368, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float3 _5475 = mix(mix(sunDir, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _5475, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_5475 * alpha, alpha);
        break;
    } while(false);
    return out;
}

